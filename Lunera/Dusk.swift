import Combine
import SwiftUI
import UIKit.UIGestureRecognizerSubclass
import WebKit

// Klares Glas nimmt im hellen Modus die Farbe der Seite an. Ist es dahinter zu dunkel fuer dunkle Schrift,
// bekommt die ganze Leiste ihr dunkles Aussehen. Das ist ueber jeder Seite lesbar, deshalb im Zweifel dunkel.
@MainActor
final class Dusk: ObservableObject {
  // Dunkel unter 0,46, wieder hell ab 0,56, in Graustufen. Sekunden zwischen zwei Messungen, Groesse eines Messfelds.
  nonisolated static let least = 0.46 * 255, gap = 0.1 * 255, pause = 0.5, cell: CGFloat = 24
  // Aus: Die Seitenleiste behaelt ihr helles Aussehen, das Feld oben daneben ebenso.
  nonisolated static let panels = true

  // Merkt nur, dass die Seite beruehrt wurde. Was in ihr scrollt oder aufgeht, bewegt die Seite selbst nicht.
  private final class Touch: UIGestureRecognizer {
    var begun: () -> Void = {}

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent) {
      begun()
      state = .failed
    }
  }

  // Ein Stueck hinter der Leiste. Ohne top liegt es am unteren Rand, ohne width reicht es ueber die ganze Breite.
  struct Zone: Equatable {
    var x: CGFloat = 0
    var width: CGFloat?
    var top: CGFloat?
    var height: CGFloat?
    // So hell laesst eine Abdunklung darueber die Seite noch durch.
    var shade = 1.0

    func rect(in size: CGSize, safe: CGFloat) -> CGRect {
      let w: CGFloat = width ?? size.width
      let r: CGRect
      if let top {
        r = CGRect(x: x, y: top, width: w, height: height ?? max(0, size.height - top))
      } else {
        let h: CGFloat = (height ?? 0) + safe
        r = CGRect(x: x, y: size.height - h, width: w, height: h)
      }
      return r.intersection(CGRect(origin: .zero, size: size))
    }
  }

  // Leer: nicht messen, die Leiste behaelt das Aussehen des Geraets. level: ab diesem Grau reicht dunkle Schrift.
  struct Plan: Equatable { var zones: [Zone] = [], level = 0.0 }

  @Published private(set) var on = false
  // Nach dem Laden gilt der erste Wert sofort, danach wechselt die Leiste weich.
  private(set) var soft = false
  // Die Seite wurde beruehrt.
  var touched: () -> Void = {}
  private weak var web: WKWebView?
  private var watchers: [AnyCancellable] = []
  private var plan = Plan()
  private var waiting: Task<Void, Never>?
  private var looking: Task<Void, Never>?
  private var last = Date.distantPast
  private var round = 0
  // Neue Seite, noch kein Bild gemessen: Bis dahin zaehlt ihr Hintergrund.
  private var fresh = true

  #if DEBUG
  private static let forced = ProcessInfo.processInfo.environment["LUNERA_DUSK"] == "1"
  #else
  private static let forced = false
  #endif

  func attach(_ w: WKWebView) {
    web = w
    fresh = true
    let touch = Touch()
    touch.cancelsTouchesInView = false
    touch.begun = { [weak self] in
      self?.look()
      self?.touched()
    }
    w.addGestureRecognizer(touch)
    watchers = [
      w.scrollView.publisher(for: \.contentOffset).dropFirst().sink { [weak self] _ in self?.ask() },
      w.publisher(for: \.underPageBackgroundColor).sink { [weak self] _ in
        self?.guess()
        self?.ask()
      },
    ]
  }

  func detach() {
    watchers = []
    waiting?.cancel()
    waiting = nil
    looking?.cancel()
    looking = nil
    web = nil
  }

  func set(_ p: Plan) {
    plan = p
    if p.zones.isEmpty {
      round += 1
      fresh = true
      return turn(false)
    }
    if Dusk.forced { return turn(true) }
    guess()
    look()
  }

  func begin() {
    fresh = true
    guess()
    look()
  }

  // Mehrmals, weil Bilder oft erst nachgeladen werden und manche Seiten spaet gezeichnet werden.
  func look() {
    round += 1
    let mine = round
    looking?.cancel()
    // Gemessen wird nach 0,1, 0,9, 3, 8, 20 und 41 Sekunden.
    looking = Task { [weak self] in
      for wait in [0.1, 0.8, 2.1, 5, 12, 21] {
        try? await Task.sleep(nanoseconds: UInt64(wait * 1_000_000_000))
        guard !Task.isCancelled, let self, self.round == mine else { return }
        self.ask()
      }
    }
  }

  // Beim Scrollen kommt das sehr oft. Es wartet immer nur eine Messung, die letzte folgt nach dem Ende.
  private func ask() {
    guard !plan.zones.isEmpty, !Dusk.forced, waiting == nil, let w = web, w.window != nil else { return }
    let wait = max(0.05, min(Dusk.pause, Dusk.pause - Date().timeIntervalSince(last)))
    waiting = Task { [weak self] in
      try? await Task.sleep(nanoseconds: UInt64(wait * 1_000_000_000))
      guard !Task.isCancelled, let self else { return }
      self.last = Date()
      self.waiting = nil
      await self.measure()
    }
  }

  private func measure() async {
    guard let w = web, w.window != nil, !w.isHidden, w.bounds.width > 0 else { return }
    let used = plan, safe = w.window?.safeAreaInsets.bottom ?? 0
    var low = 255.0
    for z in used.zones {
      let r = z.rect(in: w.bounds.size, safe: safe)
      guard !r.isNull, r.width >= 1, r.height >= 1 else { continue }
      guard let image = await shot(w, r) else { return }
      low = min(low, Dusk.darkest(image, size: r.size) * z.shade)
    }
    guard plan == used, web === w, !used.zones.isEmpty else { return }
    turn(Dusk.next(on, gray: low, level: used.level))
    fresh = false
  }

  private func shot(_ w: WKWebView, _ r: CGRect) async -> CGImage? {
    let c = WKSnapshotConfiguration()
    c.rect = r
    c.snapshotWidth = NSNumber(value: Double(min(r.width, 120)))
    c.afterScreenUpdates = false
    return await withCheckedContinuation { (done: CheckedContinuation<CGImage?, Never>) in
      w.takeSnapshot(with: c) { image, _ in done.resume(returning: image?.cgImage) }
    }
  }

  private func guess() {
    guard fresh, !plan.zones.isEmpty, !Dusk.forced, let w = web else { return }
    let ground: UIColor? = w.underPageBackgroundColor
    guard let color = ground else { return }
    var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
    guard color.resolvedColor(with: w.traitCollection).getRed(&r, green: &g, blue: &b, alpha: &a) else { return }
    // Ohne eigenen Hintergrund ist eine Seite weiss.
    let full = Double(a)
    turn((Dusk.gray(Double(r), Double(g), Double(b)) * full + 1 - full) * 255 < plan.level)
  }

  private func turn(_ v: Bool) {
    guard on != v else { return }
    soft = !fresh
    on = v
  }

  // MARK: Rechnen

  nonisolated static func next(_ on: Bool, gray: Double, level: Double) -> Bool { gray < (on ? level + gap : level) }

  nonisolated static func gray(_ r: Double, _ g: Double, _ b: Double) -> Double { 0.2126 * r + 0.7152 * g + 0.0722 * b }

  // Dunkelster Bereich etwa in der Groesse der Unschaerfe. Einzelne Zeilen Text zaehlen dadurch nicht.
  nonisolated static func darkest(_ image: CGImage, size: CGSize) -> Double {
    let cols = max(1, Int((size.width / cell).rounded())), rows = max(1, Int((size.height / cell).rounded())), fine = 4
    let w = cols * fine, h = rows * fine
    // Ohne eigenen Hintergrund ist eine Seite weiss.
    var data = [UInt8](repeating: 255, count: w * h * 4)
    data.withUnsafeMutableBytes { raw in
      guard let space = CGColorSpace(name: CGColorSpace.sRGB),
            let x = CGContext(data: raw.baseAddress, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4,
                              space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return }
      x.interpolationQuality = .high
      x.draw(image, in: CGRect(x: 0, y: 0, width: w, height: h))
    }
    var cells = [Double](repeating: 0, count: cols * rows)
    for y in 0..<h {
      for x in 0..<w {
        let i = (y * w + x) * 4
        let v: Double = gray(Double(data[i]), Double(data[i + 1]), Double(data[i + 2]))
        cells[(y / fine) * cols + x / fine] += v / Double(fine * fine)
      }
    }
    return darkest(cells, cols: cols, rows: rows)
  }

  nonisolated static func darkest(_ cells: [Double], cols: Int, rows: Int) -> Double {
    let a = min(2, cols), b = min(2, rows)
    var low = 255.0
    for y in 0...(rows - b) {
      for x in 0...(cols - a) {
        var sum = 0.0
        for v in 0..<b { for u in 0..<a { sum += cells[(y + v) * cols + x + u] } }
        low = min(low, sum / Double(a * b))
      }
    }
    return low
  }
}

private struct OuterSchemeKey: EnvironmentKey { static let defaultValue: ColorScheme? = nil }

extension EnvironmentValues {
  // Aussehen ausserhalb der Leiste, fuer alles, was aus ihr aufgeht.
  var outerScheme: ColorScheme? {
    get { self[OuterSchemeKey.self] }
    set { self[OuterSchemeKey.self] = newValue }
  }
}

struct BarLight: ViewModifier {
  @Environment(\.colorScheme) private var scheme
  @Environment(\.accessibilityReduceMotion) private var still
  @ObservedObject var dusk: Dusk

  func body(content: Content) -> some View {
    content
      .environment(\.colorScheme, dusk.on ? .dark : scheme)
      .environment(\.outerScheme, scheme)
      .animation(dusk.soft && !still ? .easeInOut(duration: 0.25) : nil, value: dusk.on)
  }
}

// Sagt dem Tab, welcher Teil der Seite gerade hinter einer Leiste liegt.
struct DuskWatch: ViewModifier {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  @Environment(\.colorScheme) private var scheme
  @Environment(\.glassy) private var glassy
  @ObservedObject var tab: Tab
  let layout: PadLayout, side: CGFloat?, covered: Bool

  private struct Key: Equatable { let tab: UUID, plan: Dusk.Plan }

  private var plan: Dusk.Plan {
    guard glassy, scheme == .light, tab.url != nil, tab.failure == nil else { return Dusk.Plan() }
    let zones = DuskWatch.zones(layout, size: size, look: s.barLook, full: s.topWide, left: s.cornerLeft, side: side, covered: covered)
    let level = BarTint.level(p, side: layout.header)
    return zones.isEmpty || level == 0 ? Dusk.Plan() : Dusk.Plan(zones: zones, level: level)
  }

  func body(content: Content) -> some View {
    let plan = self.plan
    content.task(id: Key(tab: tab.id, plan: plan)) { tab.dusk.set(plan) }
  }

  // Einzelne Knoepfe brauchen das nicht, kleines Glas dreht die Schrift selbst um.
  static func zones(_ layout: PadLayout, size: BarSize, look: BarLook, full: Bool, left: Bool, side: CGFloat?, covered: Bool) -> [Dusk.Zone] {
    switch layout {
    case .phone:
      return look == .curve ? [Dusk.Zone(height: size.inset(.curve))] : []
    case .corner:
      return [Dusk.Zone(x: left ? 0 : max(0, size.width - CornerPanel.bar), width: CornerPanel.bar, height: size.inset(.curve))]
    case .side, .drawer:
      let drawer = layout == .drawer && covered
      if !Dusk.panels, side != nil { return [] }
      let head: Dusk.Zone
      if full {
        let b = Side.bar(size)
        head = Dusk.Zone(x: b.minX, width: b.width, top: b.minY, height: b.height)
      } else {
        // Offen stehen die Knoepfe in der Seitenleiste, sonst links und rechts am Feld.
        let wide = Side.field(size, beside: layout == .side), more: CGFloat = side == nil ? 44 : 0
        head = Dusk.Zone(x: (size.width - wide) / 2 - more, width: wide + 3 * more, top: 6, height: 38)
      }
      guard Dusk.panels, let panel = drawer ? Side.drawer : side else { return [head] }
      let top: CGFloat = Side.gap + Side.head(size, full: full)
      return [head, Dusk.Zone(x: Side.gap, width: panel - 2 * Side.gap, top: top, shade: drawer ? 0.7 : 1)]
    }
  }
}
