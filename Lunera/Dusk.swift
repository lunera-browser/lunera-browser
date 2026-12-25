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
  // So lange muss das andere Aussehen durchgehend besser passen, sonst springt die Leiste beim Scrollen ueber Bilder hin und her.
  nonisolated static let hold = 0.9
  // So weit ueber und unter der Leiste zaehlt klares Glas beim Scrollen mit.
  nonisolated static let ahead: CGFloat = 96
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
  // clear: Das Glas ist klar, dann zaehlen alle Farben dahinter, auch im dunklen Modus. rest: Schleier, solange nicht gemessen wird.
  struct Plan: Equatable {
    var zones: [Zone] = [], level = 0.0, rest = 0.0
    var clear: Veil?
  }

  // on: Die Leiste ist dunkel, obwohl das Geraet hell ist. lit: umgekehrt, nur bei klarem Glas.
  @Published private(set) var on = false
  @Published private(set) var lit = false
  // Eigene Farbe, die klares Glas gerade braucht.
  @Published private(set) var veil = 0.0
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
  // Klares Glas: bis dahin gilt die Seite als bewegt, und das wurde zuletzt gemessen.
  private var moving = Date.distantPast
  // Bis dahin wird weiter gemessen, weil sich die Farben von selbst geaendert haben. Ein Video hat auch ruhige Stellen.
  private var lively = Date.distantPast
  private var trail: [[RGBA]] = []
  private var round = 0
  // Neue Seite, noch kein Bild gemessen: Bis dahin zaehlt ihr Hintergrund.
  private var fresh = true
  // Seit wann das andere Aussehen besser passt.
  private var wish: Date?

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
      // Was in der Seite selbst scrollt, meldet sich nicht.
      self?.moving = Date().addingTimeInterval(1.4)
      self?.look()
      self?.touched()
    }
    w.addGestureRecognizer(touch)
    watchers = [
      w.scrollView.publisher(for: \.contentOffset).dropFirst().sink { [weak self] _ in
        guard let self else { return }
        self.moving = max(self.moving, Date().addingTimeInterval(0.4))
        self.ask()
      },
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
    wish = nil
    trail = []
    lively = .distantPast
    if p.zones.isEmpty {
      round += 1
      fresh = true
      return show(false, lit: false, veil: p.rest)
    }
    if Dusk.forced { return show(true, lit: false, veil: p.clear.map { Veil.need($0.dark, [Veil.gray(255)]) } ?? 0) }
    guess()
    look()
  }

  func begin() {
    fresh = true
    trail = []
    lively = .distantPast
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
    let pause = plan.clear != nil && moving > Date() ? Dusk.pause / 2 : Dusk.pause
    let wait = max(0.05, min(pause, pause - Date().timeIntervalSince(last)))
    waiting = Task { [weak self] in
      try? await Task.sleep(nanoseconds: UInt64(wait * 1_000_000_000))
      await Shots.shared.ready()
      guard !Task.isCancelled, let self else { return }
      self.last = Date()
      self.waiting = nil
      await self.measure()
    }
  }

  private func measure() async {
    guard let w = web, w.window != nil, !w.isHidden, w.bounds.width > 0 else { return }
    let used = plan, safe = w.window?.safeAreaInsets.bottom ?? 0
    let moves = used.clear != nil && moving > Date()
    var low = 255.0, seen: [RGBA] = []
    for z in used.zones {
      var r = z.rect(in: w.bounds.size, safe: safe)
      // Beim Scrollen zaehlt schon, was gleich hinter die Leiste kommt.
      if moves, !r.isNull { r = r.insetBy(dx: 0, dy: -Dusk.ahead).intersection(CGRect(origin: .zero, size: w.bounds.size)) }
      guard !r.isNull, r.width >= 1, r.height >= 1 else { continue }
      guard let image = await shot(w, r) else { return }
      if used.clear != nil {
        let k: Double = z.shade
        for c in Dusk.cells(image, size: r.size).values { seen.append(RGBA(c.r * k, c.g * k, c.b * k)) }
      } else {
        low = min(low, Dusk.darkest(image, size: r.size) * z.shade)
      }
    }
    guard plan == used, web === w, !used.zones.isEmpty else { return }
    if let clear = used.clear {
      if !seen.isEmpty {
        let other = Dusk.differs(trail.last, seen), busy = moves || other
        if other, !moves, trail.last?.count == seen.count { lively = Date().addingTimeInterval(10) }
        trail = busy ? Array((trail + [seen]).suffix(4)) : [seen]
        show(clear, Array(trail.joined()))
        if busy || lively > Date() { ask() }
      }
    } else {
      turn(Dusk.next(on, gray: low, level: used.level))
    }
    fresh = false
  }

  private func shot(_ w: WKWebView, _ r: CGRect) async -> CGImage? {
    let c = WKSnapshotConfiguration()
    c.rect = r
    c.snapshotWidth = NSNumber(value: Double(min(r.width, 120)))
    c.afterScreenUpdates = false
    return await withCheckedContinuation { (done: CheckedContinuation<CGImage?, Never>) in
      Shots.shared.time { w.takeSnapshot(with: c) { image, _ in done.resume(returning: image?.cgImage) } }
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
    if let clear = plan.clear {
      let rest: Double = 1 - full
      let red: Double = Double(r) * full + rest
      let green: Double = Double(g) * full + rest
      let blue: Double = Double(b) * full + rest
      return show(clear, [RGBA(red, green, blue)])
    }
    turn((Dusk.gray(Double(r), Double(g), Double(b)) * full + 1 - full) * 255 < plan.level)
  }

  private func turn(_ v: Bool) { show(v, lit: false, veil: 0) }

  private func show(_ dark: Bool, lit light: Bool, veil v: Double) {
    guard on != dark || lit != light || veil != v else { return }
    soft = !fresh
    if on != dark { on = dark }
    if lit != light { lit = light }
    if veil != v { veil = v }
  }

  private func show(_ clear: Veil, _ seen: [RGBA]) {
    let now = clear.night ? !lit : on
    var next = clear.choose(dark: now, seen)
    if fresh || next.dark == now {
      wish = nil
    } else {
      let since = wish ?? Date()
      if Date().timeIntervalSince(since) < Dusk.hold {
        // Bis dahin haelt mehr Schleier die Schrift lesbar.
        wish = since
        next = (dark: now, veil: clear.need(dark: now, seen))
        ask()
      } else {
        wish = nil
      }
    }
    // Mehr Schleier gilt sofort, etwas weniger lohnt keinen Wechsel. Sonst flackert es beim Scrollen.
    let keep = !fresh && next.dark == now && next.veil < veil && next.veil > max(0, veil - 0.06)
    show(next.dark && !clear.night, lit: !next.dark && clear.night, veil: keep ? veil : next.veil)
  }

  // MARK: Rechnen

  nonisolated static func differs(_ a: [RGBA]?, _ b: [RGBA]) -> Bool {
    guard let a else { return false }
    if a.count != b.count { return true }
    for (x, y) in zip(a, b) {
      let r: Double = abs(x.r - y.r), g: Double = abs(x.g - y.g), u: Double = abs(x.b - y.b)
      if r + g + u > 0.15 { return true }
    }
    return false
  }

  nonisolated static func next(_ on: Bool, gray: Double, level: Double) -> Bool { gray < (on ? level + gap : level) }

  nonisolated static func gray(_ r: Double, _ g: Double, _ b: Double) -> Double { 0.2126 * r + 0.7152 * g + 0.0722 * b }

  // Dunkelster Bereich etwa in der Groesse der Unschaerfe. Einzelne Zeilen Text zaehlen dadurch nicht.
  nonisolated static func darkest(_ image: CGImage, size: CGSize) -> Double {
    let c = cells(image, size: size)
    return darkest(c.values.map { gray($0.r, $0.g, $0.b) * 255 }, cols: c.cols, rows: c.rows)
  }

  // Farbe jedes Messfelds.
  nonisolated static func cells(_ image: CGImage, size: CGSize) -> (values: [RGBA], cols: Int, rows: Int) {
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
    var cells = [RGBA](repeating: RGBA(0, 0, 0), count: cols * rows)
    let part = 1 / Double(255 * fine * fine)
    for y in 0..<h {
      for x in 0..<w {
        let i = (y * w + x) * 4, k = (y / fine) * cols + x / fine
        cells[k].r += Double(data[i]) * part
        cells[k].g += Double(data[i + 1]) * part
        cells[k].b += Double(data[i + 2]) * part
      }
    }
    return (cells, cols, rows)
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
  // Aus: Hinter dieser Leiste misst gerade niemand.
  var live = true

  private var shown: ColorScheme {
    guard live else { return scheme }
    if dusk.on { return .dark }
    return dusk.lit ? .light : scheme
  }

  func body(content: Content) -> some View {
    let ease: Animation? = dusk.soft && !still ? .easeInOut(duration: 0.25) : nil
    content
      .environment(\.colorScheme, shown)
      .environment(\.outerScheme, scheme)
      .environment(\.glassVeil, live ? dusk.veil : nil)
      .animation(ease, value: dusk.on)
      .animation(ease, value: dusk.lit)
      .animation(ease, value: dusk.veil)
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
    let clear = p.clarity > 0
    let shade: Double = layout == .drawer && covered ? 0.7 : 1
    let rest: Double = glassy && clear ? Veil.rest(p, night: scheme == .dark, shade: shade) : 0
    guard glassy, clear || scheme == .light, tab.url != nil, tab.failure == nil else { return Dusk.Plan(rest: rest) }
    var zones = DuskWatch.zones(layout, size: size, look: s.barLook, full: s.topWide, left: s.cornerLeft, side: side, covered: covered)
    if clear {
      // Klares Glas dreht die Schrift nie selbst um, deshalb zaehlen hier auch einzelne Knoepfe und das Feld oben.
      if layout == .phone, s.barLook == .buttons { zones = [Dusk.Zone(height: size.inset(.buttons))] }
      if layout == .phone, s.fieldTop { zones.append(Dusk.Zone(top: 0, height: TopField.high)) }
      return Dusk.Plan(zones: zones, rest: zones.isEmpty ? rest : 0, clear: Veil(p, night: scheme == .dark))
    }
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
