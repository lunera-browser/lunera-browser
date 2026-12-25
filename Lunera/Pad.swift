import SwiftUI
import UIKit

// MARK: Aufteilung auf dem iPad

enum Pad {
  #if targetEnvironment(macCatalyst)
  static let on = false
  #else
  @MainActor static let on = UIDevice.current.userInterfaceIdiom == .pad
  #endif
}

enum PadLook: String, CaseIterable { case side, corner }

// Schmale Fenster und iPhones: phone. Hohe Fenster: Tabs gleiten von links herein.
enum PadLayout: Equatable {
  case phone, drawer, side, corner

  // Suchleiste oben ueber der Seite.
  var header: Bool { self == .side || self == .drawer }

  static func of(_ size: CGSize, pad: Bool, compact: Bool, look: PadLook) -> PadLayout {
    guard pad, !compact, size.width >= 600 else { return .phone }
    if look == .corner { return .corner }
    return size.width >= 900 && size.width > size.height ? .side : .drawer
  }
}

enum Corner { case left, right }

struct PadMenu {
  let open: Binding<Bool>, go: (Panel) -> Void, gone: () -> Void
}

extension PadMenu {
  // Fuer den Knopf, der gerade verschwindet. Sonst zeigten kurz zwei Knoepfe dasselbe Menue.
  var quiet: PadMenu { PadMenu(open: .constant(false), go: go, gone: {}) }
}

private struct CornerKey: EnvironmentKey { static let defaultValue: Corner? = nil }
private struct PadMenuKey: EnvironmentKey { static let defaultValue: PadMenu? = nil }
private struct PanelCloseKey: EnvironmentKey { static let defaultValue: (() -> Void)? = nil }

extension EnvironmentValues {
  // Gesetzt, wenn die Kurve in einer Ecke liegt.
  var corner: Corner? {
    get { self[CornerKey.self] }
    set { self[CornerKey.self] = newValue }
  }
  // Gesetzt, wenn das Menue am Knopf aufgeht statt als Blatt von unten.
  var padMenu: PadMenu? {
    get { self[PadMenuKey.self] }
    set { self[PadMenuKey.self] = newValue }
  }
  // Gesetzt, wenn die Tab-Uebersicht in der Ecke aufgeht statt den Bildschirm zu fuellen.
  var panelClose: (() -> Void)? {
    get { self[PanelCloseKey.self] }
    set { self[PanelCloseKey.self] = newValue }
  }
}

struct MenuPopover: ViewModifier {
  @Environment(\.padMenu) private var menu
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  @Environment(\.outerScheme) private var outer

  @ViewBuilder
  func body(content: Content) -> some View {
    if let menu {
      content.popover(isPresented: menu.open) {
        MenuSheet(go: menu.go).environment(\.palette, p).tint(p.accent).environment(\.colorScheme, outer ?? scheme).onDisappear(perform: menu.gone)
      }
    } else {
      content
    }
  }
}

// Am Knopf gibt der Inhalt die Groesse vor, bei wenig Platz laesst er sich schieben.
struct MenuFrame: ViewModifier {
  let height: CGFloat?

  @ViewBuilder
  func body(content: Content) -> some View {
    if let height {
      content.frame(minWidth: 320, idealWidth: 320, maxWidth: 320, minHeight: 200, idealHeight: height, maxHeight: height)
    } else {
      content
    }
  }
}

// Misst, wie weit die Fensterknoepfe von iPadOS 26 in den Inhalt ragen.
struct CornerProbe: UIViewRepresentable {
  let found: (CGSize) -> Void

  final class Probe: UIView {
    var found: (CGSize) -> Void = { _ in }
    private var last = CGSize.zero

    override func layoutSubviews() {
      super.layoutSubviews()
      read()
    }

    override func safeAreaInsetsDidChange() {
      super.safeAreaInsetsDidChange()
      read()
    }

    func read() {
      #if !targetEnvironment(macCatalyst)
      guard #available(iOS 26.0, *), window != nil else { return }
      let below = edgeInsets(for: .safeArea(cornerAdaptation: .vertical)).top - safeAreaInsets.top
      let beside = edgeInsets(for: .safeArea(cornerAdaptation: .horizontal)).left - safeAreaInsets.left
      let n = below > 0.5 ? CGSize(width: max(0, beside), height: below) : .zero
      guard n != last else { return }
      last = n
      DispatchQueue.main.async { [weak self] in self?.found(n) }
      #endif
    }
  }

  func makeUIView(context: Context) -> Probe {
    let v = Probe()
    v.isUserInteractionEnabled = false
    v.found = found
    return v
  }

  func updateUIView(_ v: Probe, context: Context) { v.found = found }
}

// Rueckt eine Kopfzeile neben die Fensterknoepfe.
struct WindowCorner: ViewModifier {
  @Environment(\.barSize) private var size

  func body(content: Content) -> some View { content.padding(.leading, size.corner.width) }
}

struct Rounded: Shape {
  let radius: CGFloat, corners: UIRectCorner

  func path(in r: CGRect) -> Path {
    Path(UIBezierPath(roundedRect: r, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius)).cgPath)
  }
}

// MARK: Seitenleiste

enum Side {
  // Breiten mit dem Abstand rundherum. Die Leiste liegt ueber der Seite.
  static let list: CGFloat = 292, drawer: CGFloat = 332
  static let radius: CGFloat = 26, gap: CGFloat = 8
  // So viel Platz haelt die Seite ganz oben fuer das schwebende Feld frei.
  static let top: CGFloat = 50

  // Breite der Adresse samt Pfeilen und Neu laden. Sie sitzt immer in der Fenstermitte, ob die Seitenleiste offen ist oder nicht.
  static func field(_ s: BarSize, beside: Bool) -> CGFloat {
    let lead: CGFloat = beside ? list : max(88, s.corner.width + 44)
    return max(0, min(360, s.width - 2 * lead - 16))
  }

  // Leiste ueber das ganze Fenster, neben den Fensterknoepfen.
  static func bar(_ s: BarSize) -> CGRect {
    let left: CGFloat = max(gap, s.corner.width + 4)
    return CGRect(x: left, y: 6, width: max(0, s.width - gap - left), height: 38)
  }

  // Adresse darin: mittig im Fenster, zwischen den Knoepfen links (132) und rechts (88).
  static func address(_ s: BarSize) -> CGFloat {
    let b = bar(s), mid: CGFloat = s.width / 2
    let half: CGFloat = min(mid - b.minX - 134, b.maxX - 90 - mid)
    return max(0, min(560, 2 * half - 16))
  }

  // Oberer Rand der Seitenleiste ohne ihren Abstand.
  static func head(_ s: BarSize, full: Bool) -> CGFloat { full ? max(s.corner.height, 42) : s.corner.height }

  // Ruhende Lagen: Glas der Seitenleiste, Adresse oder Leiste ueber das ganze Fenster, darin die Mitte des Knopfs links.
  static func places(_ s: BarSize, room: CGSize, full: Bool, panel: CGFloat?) -> (panel: CGRect?, field: CGRect, knob: CGFloat?) {
    let wide: CGFloat = field(s, beside: panel != nil), top: CGFloat = head(s, full: full)
    let line: CGRect = full ? bar(s) : CGRect(x: (room.width - wide) / 2, y: 6, width: wide, height: 38)
    let glass: CGRect? = panel.map { CGRect(x: gap, y: gap + top, width: $0 - 2 * gap, height: max(0, room.height - top - 2 * gap)) }
    return (glass, line, full ? line.minX + 24 : nil)
  }

  // Karten nehmen den Platz bis kurz vor das Feld.
  static func cards(_ s: BarSize) -> CGFloat { min(438, (s.width - field(s, beside: true)) / 2 - 4) }
}

// Einklappen: Die Leiste zieht sich zum Tropfen zusammen, schwebt zum Suchfeld und ploppt hinein. Aufklappen laeuft zurueck.
struct Drop {
  struct Box: Equatable { var x: CGFloat, y: CGFloat, w: CGFloat, h: CGFloat, r: CGFloat }

  static let time = 1.2
  // So viel schneller als gerechnet laeuft es ab. Der Weg bleibt gleich.
  static let pace = 1.6
  var panel: Box?, field: Box?
  // Ab diesem Abstand fliessen die Glasflaechen zusammen.
  var near: CGFloat = 0
  // 1: Glas der Seitenleiste, 0: Glas des Feldes.
  var side = 1.0
  // So deutlich ist der Inhalt der Seitenleiste auf seinem Glas zu sehen, ebenso der Knopf links am Feld.
  var show = 0.0, grip = 0.0

  private static func clamp(_ v: Double) -> Double { max(0, min(1, v)) }
  private static func mix(_ a: CGFloat, _ b: CGFloat, _ k: Double) -> CGFloat { a + (b - a) * CGFloat(k) }

  private static func smooth(_ v: Double) -> Double {
    let k = clamp(v)
    return k * k * (3 - 2 * k)
  }

  private static func spring(_ t: Double, _ speed: Double, _ damping: Double) -> Double {
    if t <= 0 { return 0 }
    let root: Double = (1 - damping * damping).squareRoot()
    let turn: Double = speed * root * t
    let fade: Double = exp(-damping * speed * t)
    let wave: Double = cos(turn) + damping / root * sin(turn)
    return 1 - fade * wave
  }

  // a: Leiste 0 bis Tropfen 1. b: Tropfen 0 bis am Feld 1. e: rechtes Ende.
  // Beim Aufklappen kaum Nachfedern, der Inhalt faehrt mit und soll nicht wackeln.
  private static func stage(_ z: Double, closing: Bool) -> (a: Double, b: Double, e: Double) {
    if z >= time {
      let end = closing ? 1.0 : 0.0
      return (end, end, end)
    }
    let z = max(0, z)
    if closing { return (smooth(z / 0.32), spring(z - 0.24, 15, 0.5), spring(z - 0.44, 17, 0.42)) }
    return (1 - spring(z - 0.2, 11, 0.85), 1 - smooth((z - 0.04) / 0.24), 1 - smooth(z / 0.16))
  }

  // Wer mitten in der Bewegung noch einmal tippt, dreht sie um. Gesucht ist die Stelle, an der es andersherum gleich aussieht.
  static func turn(_ z: Double, closing: Bool) -> Double {
    let old = stage(z, closing: !closing)
    var best = 0.0, least = Double.infinity
    for i in 0...Int(time * 100) {
      let t = Double(i) / 100, new = stage(t, closing: closing)
      let a: Double = clamp(old.a) - clamp(new.a), b: Double = clamp(old.b) - clamp(new.b), e: Double = clamp(old.e) - clamp(new.e)
      let off: Double = 2 * a * a + 2 * b * b + e * e
      if off < least - 0.000001 {
        least = off
        best = t
      }
    }
    return best
  }

  // panel: Glas der offenen Leiste. field: nur die Adresse, die Knoepfe kommen links mit 44 und rechts mit 88 dazu.
  // knob: Mitte des Knopfs in der Leiste ueber das ganze Fenster. Dort ploppt der Tropfen hinein, die Leiste bleibt stehen.
  static func at(_ z: Double, closing: Bool, panel: CGRect?, field: CGRect, knob: CGFloat? = nil) -> Drop {
    let (a, b, e) = stage(z, closing: closing)
    // sway: Wackeln der Hoehe.
    var sway = 0.0, touch = closing, grip = closing ? 1.0 : 0.0
    if z < time {
      let z = max(0, z)
      if closing {
        let s = z - 0.4
        if s > 0 { sway = exp(-7 * s) * sin(24 * s) }
        // Hier beruehrt der Tropfen das Feld zum ersten Mal, ab da ist es eine Flaeche.
        touch = z >= 0.4013
        grip = smooth((z - 0.4) / 0.12)
      } else {
        let s = z - 0.2
        if s > 0 { sway = -0.7 * exp(-8 * s) * sin(24 * s) }
        touch = z <= 0.04
        grip = 1 - smooth(z / 0.08)
      }
    }
    var d = Drop()
    d.grip = grip
    let soft: Double = knob == nil ? 0.16 : 0.07
    let high: CGFloat = 38 * CGFloat(1 - soft * sway), top: CGFloat = field.midY - high / 2, bulge: CGFloat = 6 * CGFloat(sway)
    let left: CGFloat = touch ? mix(field.minX - 96, field.minX - 44, b) : field.minX - bulge
    let wide: CGFloat = field.maxX + 88 * CGFloat(e) + bulge - left
    if knob != nil {
      d.field = Box(x: field.minX, y: top, w: field.width, h: high, r: 14)
    } else if field.width > 0 || wide >= 28 { d.field = Box(x: left, y: top, w: wide, h: high, r: max(0, min(14, wide / 2, high / 2))) }
    guard let panel, !touch else { return d }

    let q = clamp(a), run = smooth(q * 1.05), past = a < 0 ? a : run
    let squeeze: Double = 1 - pow(1 - clamp(q * 1.25), 1.6)
    let round: Double = q > 0.3 ? 30 * sin(Double.pi * clamp((q - 0.3) / 0.7)) : 0
    let k: Double = clamp(b), hump: Double = 8 * sin(Double.pi * k), pull: Double = 46 * sin(Double.pi * pow(k, 0.6))
    let moving = k > 0 && k < 1, swell: CGFloat = moving ? CGFloat(hump) : 0
    let land: CGFloat = knob == nil ? min(62, 44 + field.width) : 44
    // Zuerst schwebt der Tropfen neben dem Feld, bei der breiten Leiste unter dem Knopf.
    let waitX: CGFloat = knob.map { $0 - 21 } ?? (field.minX - 96), waitY: CGFloat = knob == nil ? field.midY - 21 : field.maxY + 16
    let landX: CGFloat = knob.map { $0 - 22 } ?? (field.minX - 44)
    var x = mix(panel.minX, waitX, past), y = mix(panel.minY, waitY, run)
    var w = mix(panel.width, 42, past), h = mix(panel.height, 42, squeeze)
    var r = min(w / 2, h / 2, mix(Side.radius, 21, q) + CGFloat(round))
    x = mix(x, landX, b) - swell
    y = mix(y, top, k) + swell * 0.35
    w = mix(w, land, k) + swell * 1.6
    h = mix(h, high, k) - swell * 0.7
    r = min(mix(r, 14, k), w / 2, h / 2)
    d.panel = Box(x: x, y: y, w: w, h: h, r: r)
    d.near = moving ? CGFloat(pull) : 0
    d.side = 1 - q
    d.show = 1 - smooth((q - 0.45) / 0.45)
    return d
  }

  // Weicher Uebergang beim Umkehren, k von 0 bis 1. Fehlt der Tropfen auf einer Seite, steckt er dort im linken Ende des Feldes.
  static func blend(_ old: Drop, _ new: Drop, _ k: Double) -> Drop {
    func mid(_ a: Box, _ b: Box) -> Box {
      Box(x: mix(a.x, b.x, k), y: mix(a.y, b.y, k), w: mix(a.w, b.w, k), h: mix(a.h, b.h, k), r: mix(a.r, b.r, k))
    }
    func tip(_ d: Drop) -> Box? { d.panel ?? d.field.map { Box(x: $0.x, y: $0.y, w: min(44, $0.w), h: $0.h, r: min(14, $0.r)) } }
    var d = new
    if let a = old.field, let b = new.field { d.field = mid(a, b) }
    if old.panel != nil || new.panel != nil, let a = tip(old), let b = tip(new) { d.panel = mid(a, b) }
    d.near = mix(old.near, new.near, k)
    d.side = old.side + (new.side - old.side) * k
    d.show = old.show + (new.show - old.show) * k
    d.grip = old.grip + (new.grip - old.grip) * k
    return d
  }
}

// Der Inhalt der Seitenleiste faehrt mit ihrem Glas mit und ist nur darauf zu sehen. So waechst nie eine leere Flaeche.
struct Ride: ViewModifier {
  @EnvironmentObject private var s: Settings
  @Environment(\.barSize) private var size
  let drip: Drip, closing: Bool, panel: CGFloat
  // Dreht die Bewegung um.
  let back: () -> Void

  func body(content: Content) -> some View {
    GeometryReader { g in
      let rest = Side.places(size, room: g.size, full: s.topWide, panel: panel)
      ZStack(alignment: .topLeading) {
        TimelineView(.animation(minimumInterval: nil, paused: drip.start == nil)) { now in
          let d: Drop? = drip.start == nil ? nil : drip.drop(now.date, closing: closing, panel: rest.panel, field: rest.field, knob: rest.knob)
          content
            .offset(way(d?.panel, rest.panel))
            .clipShape(Cutout(box: d?.panel))
            .opacity(d?.show ?? 1)
            .transaction { if drip.start != nil { $0.animation = nil } }
        }
        .allowsHitTesting(!closing)
        // Der Knopf wechselt zwischen Leiste und Feld. Wer gleich noch einmal auf dieselbe Stelle tippt, trifft ihn trotzdem.
        TimelineView(.animation(minimumInterval: nil, paused: drip.start == nil)) { now in
          ZStack(alignment: .topLeading) {
            Color.clear.allowsHitTesting(false)
            if !s.topWide, drip.again(now.date) {
              spot(x: rest.field.minX - 44, y: 3)
              spot(x: Side.gap + 10, y: Side.gap + Side.head(size, full: false) + 7)
            }
          }
        }
      }
    }
    .ignoresSafeArea(.all, edges: .bottom)
  }

  private func spot(x: CGFloat, y: CGFloat) -> some View {
    Color.clear.frame(width: 44, height: 44).contentShape(Rectangle()).onTapGesture(perform: back)
      .accessibilityHidden(true).offset(x: x, y: y)
  }

  // Ohne box ist alles zu sehen. Ein Ausschnitt statt einer Maske, damit Glas darin Glas bleibt.
  private struct Cutout: Shape {
    let box: Drop.Box?

    func path(in r: CGRect) -> Path {
      guard let b = box else { return Path(r.insetBy(dx: -200, dy: -200)) }
      return Path(roundedRect: CGRect(x: b.x, y: b.y, width: b.w, height: b.h), cornerRadius: b.r, style: .continuous)
    }
  }

  private func way(_ box: Drop.Box?, _ rest: CGRect?) -> CGSize {
    guard let box, let rest else { return .zero }
    return CGSize(width: box.x - rest.minX, height: box.y - rest.minY)
  }
}

// Seite und Leiste in allen Aufteilungen. Der Aufbau bleibt beim Drehen gleich, damit die Seite nicht neu laedt.
struct PadPage<Page: View, Bar: View>: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.barSize) private var size
  @ObservedObject var tab: Tab
  let layout: PadLayout, side: CGFloat?, covered: Bool, searching: Bool
  // Breite der Seitenleiste, auch wenn sie gerade eingeklappt ist.
  let panel: CGFloat?, drip: Drip
  let search: () -> Void, sidebar: () -> Void, menu: () -> Void
  // Verdeckt unten, verdeckt oben. Die Seitenleiste schwebt darueber, die Seite behaelt ihre volle Breite.
  @ViewBuilder let page: (CGFloat, CGFloat) -> Page
  @ViewBuilder let bar: Bar

  var body: some View {
    let head = layout.header, glass = GlassMode.on
    let under = head ? 0 : size.inset(layout == .corner ? .curve : s.barLook)
    // Ohne Glas endet die Seite ueber der Leiste. Die Ecke verdeckt nur ein Stueck, dort laeuft sie durch.
    let ends = layout == .phone && !glass
    ZStack(alignment: .bottom) {
      page(ends ? 0 : under, head && glass ? Side.top : 0)
        .padding(.top, head ? (glass ? 0 : Side.top) : size.corner.height)
        .padding(.bottom, ends ? under : 0)
        .ignoresSafeArea(.container, edges: ends ? [] : .bottom)
      if head {
        PageHead(tab: tab, open: side != nil, shown: side != nil || covered, searching: searching, panel: panel, drip: drip, search: search, sidebar: sidebar, menu: menu)
          .modifier(BarLight(dusk: tab.dusk))
      } else if layout == .corner {
        if !covered {
          bar
            .frame(width: CornerPanel.bar)
            .frame(maxWidth: .infinity, alignment: s.cornerLeft ? .leading : .trailing)
        }
      } else {
        bar
      }
    }
  }
}

// Beginn des letzten Ein- oder Ausklappens, leer sobald der Tropfen zur Ruhe gekommen ist.
struct Drip: Equatable {
  // Dauer des Uebergangs beim Umkehren in Sekunden.
  static let soft = 0.1
  var start: Date?
  // Umgekehrt: Stelle in der alten Bewegung und Zeitpunkt.
  var old = 0.0
  var turned: Date?

  // So lange zaehlt ein weiteres Tippen auf die alte Stelle des Knopfs noch, danach gehoert sie der Seite.
  func again(_ now: Date) -> Bool {
    guard let tapped = turned ?? start else { return false }
    return now.timeIntervalSince(tapped) < 0.3
  }

  func drop(_ now: Date, closing: Bool, panel: CGRect?, field: CGRect, knob: CGFloat?) -> Drop {
    let z: Double = start.map { now.timeIntervalSince($0) * Drop.pace } ?? Drop.time
    let new = Drop.at(z, closing: closing, panel: panel, field: field, knob: knob)
    guard start != nil, let turned else { return new }
    let k: Double = now.timeIntervalSince(turned) / Drip.soft
    if k >= 1 { return new }
    return Drop.blend(Drop.at(old, closing: !closing, panel: panel, field: field, knob: knob), new, max(0, k))
  }
}

// Glas der Seitenleiste und des Suchfelds. Beide liegen in einer Gruppe, damit sie ineinanderfliessen.
private struct HeadGlass: View {
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  let d: Drop, moving: Bool

  var body: some View {
    GlassGroup(spacing: d.near) {
      ZStack(alignment: .topLeading) {
        Color.clear
        if let b = d.panel { piece(b, side: d.side).overlay { seam(b) }.offset(x: b.x, y: b.y) }
        if let b = d.field { piece(b, side: 0).overlay { loading(b) }.offset(x: b.x, y: b.y) }
      }
    }
    // Jedes Bild ist fertig gerechnet und soll nicht noch einmal nachlaufen.
    .transaction { if moving { $0.animation = nil } }
    .allowsHitTesting(false)
    .accessibilityHidden(true)
  }

  private func piece(_ b: Drop.Box, side: Double) -> some View {
    let shape = RoundedRectangle(cornerRadius: b.r, style: .continuous)
    return shape.fill(.clear).modifier(BarGlass(shape: shape, side: side)).frame(width: b.w, height: b.h)
  }

  // Auf der Startseite trennt eine feine Linie die Leiste vom Grund.
  @ViewBuilder
  private func seam(_ b: Drop.Box) -> some View {
    if tab.url == nil {
      RoundedRectangle(cornerRadius: b.r, style: .continuous).strokeBorder(p.seam, lineWidth: 1).opacity(d.side)
    }
  }

  @ViewBuilder
  private func loading(_ b: Drop.Box) -> some View {
    if tab.loading, tab.url != nil {
      Rectangle().fill(BarTint.accent(p))
        .frame(width: b.w * max(0.05, min(1, tab.progress)), height: 3)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
        .clipShape(RoundedRectangle(cornerRadius: b.r, style: .continuous))
    }
  }
}

// Schwebt fest ueber der Seite, auch im leeren Tab.
private struct PageHead: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  @Environment(\.padMenu) private var padMenu
  @ObservedObject var tab: Tab
  // open: Die feste Leiste steht. shown: Tabs sind zu sehen, auch hereingeschoben.
  let open: Bool, shown: Bool, searching: Bool, panel: CGFloat?, drip: Drip
  let search: () -> Void, sidebar: () -> Void, menu: () -> Void

  var body: some View {
    let full = s.topWide
    let wide: CGFloat = full ? Side.address(size) : Side.field(size, beside: panel != nil)
    // Solange sich die Flaeche bewegt, bleiben die Knoepfe da. Zu sehen sind sie nur auf ihr.
    let ends = !open || drip.start != nil
    GeometryReader { g in
      let left: CGFloat = (g.size.width - wide) / 2
      let rest = Side.places(size, room: g.size, full: full, panel: panel), bar = rest.field
      ZStack(alignment: .topLeading) {
        TimelineView(.animation(minimumInterval: nil, paused: drip.start == nil)) { now in
          HeadGlass(tab: tab, d: drip.drop(now.date, closing: !open, panel: rest.panel, field: bar, knob: rest.knob), moving: drip.start != nil)
        }
        // Knoepfe bleiben fuer den Finger 44 hoch und ragen unsichtbar hinaus.
        if full {
          // Der Knopf der Seitenleiste steht offen wie zu an derselben Stelle.
          HStack(spacing: 0) {
            tabs
            arrows
          }
          .offset(x: bar.minX + 2, y: 3)
          address(-44)
            .background { RoundedRectangle(cornerRadius: 10, style: .continuous).fill(p.field.opacity(p.well)).padding(.vertical, 7) }
            .frame(width: wide).offset(x: left, y: 3)
          tools.offset(x: bar.maxX - 90, y: 3)
        } else {
          HStack(spacing: 0) {
            Color.clear.frame(width: 44, height: 44).overlay { if ends { tabs.transition(.identity) } }
              // Ein "nicht ausgeblendet" gilt hier auch dann, wenn die ganze Seite ausgeblendet ist.
              .accessibilityHidden(shown || searching).allowsHitTesting(!open)
            arrows
            address(wide < 340 ? 0 : 44).frame(width: max(0, wide - 88))
            Color.clear.frame(width: 88, height: 44).overlay { if ends { tools.transition(.identity) } }
              .environment(\.padMenu, open ? padMenu?.quiet : padMenu)
              .accessibilityHidden(shown || searching).allowsHitTesting(!open)
          }
          .mask(alignment: .topLeading) { reach(rest.panel, bar) }
          .offset(x: left - 44, y: 3)
        }
      }
    }
    .ignoresSafeArea(.container, edges: .bottom)
  }

  // Beim Suchen steht der Text im Suchfeld, nicht zweimal.
  private func address(_ trail: CGFloat) -> some View {
    AddressField(tab: tab, height: 44, centered: true, trail: trail, search: search)
      .opacity(searching ? 0 : 1)
  }

  // So weit reicht das Glas gerade, links beginnt es mit dem Knopf fuer die Tabs.
  private func reach(_ panel: CGRect?, _ field: CGRect) -> some View {
    TimelineView(.animation(minimumInterval: nil, paused: drip.start == nil)) { now in
      if drip.start != nil {
        let d = drip.drop(now.date, closing: !open, panel: panel, field: field, knob: nil)
        let from: CGFloat = max(d.field?.x ?? field.minX, field.minX), to: CGFloat = d.field.map { $0.x + $0.w } ?? field.maxX
        HStack(spacing: 0) {
          Rectangle().frame(width: 44 + from - field.minX).opacity(d.grip)
          Rectangle().frame(width: max(0, to - from))
        }
        .frame(height: 44)
        .transaction { $0.animation = nil }
      } else {
        Rectangle().padding(-60)
      }
    }
  }

  private var tabs: some View {
    IconButton("sidebar", shown ? s.t("Seitenleiste ausblenden", "Hide sidebar") : s.t("Tabs zeigen", "Show tabs"), action: sidebar)
      .accessibilityIdentifier(shown ? "seitenleiste" : "tabs")
      .accessibilityValue(s.t("\(browser.spaceTabs.count) offen", "\(browser.spaceTabs.count) open"))
  }

  private var arrows: some View {
    HStack(spacing: 0) {
      IconButton("back", s.t("Zurück", "Back")) { tab.goBack() }
        .disabled(!tab.canGoBack)
        .accessibilityIdentifier("zurueck")
      IconButton("forward", s.t("Vorwärts", "Forward")) { tab.goForward() }
        .disabled(!tab.canGoForward)
        .accessibilityIdentifier("vorwaerts")
    }
  }

  private var tools: some View {
    HStack(spacing: 0) {
      IconButton("plus", browser.isPrivate ? s.t("Neuer privater Tab", "New private tab") : s.t("Neuer Tab", "New tab")) { browser.addTab() }
        .accessibilityIdentifier("plus")
        .contextMenu { Button(s.t("Neuer privater Tab", "New private tab")) { browser.newPrivateTab() } }
      IconButton("dots", s.t("Menü", "Menu"), action: menu)
        .accessibilityIdentifier("menue")
        .modifier(MenuPopover())
    }
  }
}

// Schwebt mit runden Ecken neben der Seite, hereingeschoben darueber.
struct SidePanel<Content: View>: View {
  @Environment(\.barSize) private var size
  let width: CGFloat
  // Fest neben der Seite zeichnet HeadGlass das Glas, damit es zum Tropfen werden kann.
  var glass = true
  // Unter der Leiste ueber das ganze Fenster.
  var full = false
  @ViewBuilder let content: Content

  var body: some View {
    let shape = RoundedRectangle(cornerRadius: Side.radius, style: .continuous)
    content
      .frame(maxWidth: .infinity, maxHeight: .infinity)
      .background {
        Group {
          if glass { shape.fill(.clear).modifier(BarGlass(shape: shape, side: 1)) } else { Color.clear }
        }
        .contentShape(shape)
        .onTapGesture {}
        .accessibilityHidden(true)
      }
      .padding(Side.gap)
      .frame(width: width)
      // Unter den Fensterknoepfen von iPadOS 26.
      .padding(.top, Side.head(size, full: full))
      .ignoresSafeArea(.all, edges: .bottom)
  }
}

// Dunkelt die Seite neben den hereingeschobenen Tabs ab. Die breite Leiste oben bleibt frei und bedienbar.
struct DrawerShade: View {
  @Environment(\.barSize) private var size
  let full: Bool

  var body: some View {
    Color.black.opacity(0.3)
      .padding(.top, full ? Side.head(size, full: true) + 6 : 0)
      .ignoresSafeArea(edges: full ? [.horizontal, .bottom] : .all)
  }
}

struct SideBar: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  var cards = false
  // Umschalten zwischen Liste und Karten, wenn das Fenster dafuer breit genug ist.
  var switchable = false
  // Leer, wenn der Knopf dafuer oben in der Leiste steht.
  let hide: (() -> Void)?, done: () -> Void
  // Nur wenn die Leiste fest steht, sonst liegt das Menue am Feld oben.
  let menu: (() -> Void)?
  // Alle Tabs gross ueber das ganze Fenster.
  let all: () -> Void
  let history: () -> Void
  let edit: (Space) -> Void

  private func open(_ t: Tab) {
    browser.show(t)
    done()
  }

  var body: some View {
    VStack(spacing: 0) {
      HStack(spacing: 0) {
        if let hide {
          IconButton("sidebar", s.t("Seitenleiste ausblenden", "Hide sidebar"), action: hide)
            .accessibilityIdentifier("seitenleiste")
            .contextMenu { switcher }
        }
        Spacer(minLength: 0)
        IconButton("history", s.t("Verlauf zeigen", "Show history"), action: history)
          .accessibilityIdentifier("verlauf")
        PrivateButton(done: done)
        IconButton("sheets", s.t("Alle Tabs zeigen", "Show all tabs"), action: all)
          .accessibilityIdentifier("alle-tabs")
          .contextMenu { switcher }
        if let menu {
          IconButton("dots", s.t("Menü", "Menu"), action: menu)
            .accessibilityIdentifier("menue")
            .modifier(MenuPopover())
        }
      }
      .frame(height: 46)
      .padding(.top, 6).padding(.bottom, 4)
      NewTabRow(done: done).padding(.bottom, 2)
      ScrollViewReader { scroll in
        Group { if cards { grid } else { list } }
          .onAppear { if let c = browser.current { scroll.scrollTo(c.id, anchor: .center) } }
          .onChange(of: browser.current?.id) { id in if let id { scroll.scrollTo(id) } }
          .id(browser.spaceID)
      }
      SpaceSlider(edit: edit)
        .frame(height: 46)
        .padding(.top, 10)
    }
    .padding(.horizontal, 10)
    .padding(.bottom, 10)
    .ignoresSafeArea(.keyboard)
  }

  @ViewBuilder
  private var switcher: some View {
    if switchable {
      Button(cards ? s.t("Tabs als Liste", "Tabs as list") : s.t("Tabs als Karten", "Tabs as cards")) { s.sideWide = !cards }
    }
  }

  private var list: some View {
    List {
      ForEach(browser.spaceTabs) { t in
        SideRow(tab: t, selected: t === browser.current, open: { open(t) }, close: { browser.close(t) })
          .id(t.id)
          .listRowInsets(EdgeInsets(top: 1, leading: 0, bottom: 1, trailing: 0))
          .listRowSeparator(.hidden)
          .listRowBackground(Color.clear)
      }
    }
    .listStyle(.plain)
    .scrollContentBackground(.hidden)
    .scrollBounceBehavior(.basedOnSize)
    .environment(\.defaultMinListRowHeight, 44)
  }

  private var grid: some View {
    ScrollView {
      LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2), spacing: 12) {
        ForEach(browser.spaceTabs) { t in
          TabTile(tab: t, selected: t === browser.current, head: p.strong, ratio: 1.25, open: { open(t) }, close: { browser.close(t) })
            .id(t.id)
        }
      }
      .padding(3)
      .background { Rolling() }
    }
    .scrollBounceBehavior(.basedOnSize)
    .padding(.horizontal, -3)
  }
}

// Erste Zeile ueber den Tabs, weit weg vom Plus der Spaces.
private struct NewTabRow: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  let done: () -> Void

  var body: some View {
    let name = browser.isPrivate ? s.t("Neuer privater Tab", "New private tab") : s.t("Neuer Tab", "New tab")
    Button {
      browser.addTab()
      done()
    } label: {
      HStack(spacing: 12) {
        Icon("plus", size: 20).frame(width: 24)
        Text(name).typo(.body).lineLimit(1)
        Spacer(minLength: 0)
      }
      .foregroundStyle(p.text)
      .padding(.horizontal, 12)
      .frame(minHeight: 48)
      .contentShape(Rectangle())
    }
    .buttonStyle(Press())
    .accessibilityLabel(name)
    .accessibilityIdentifier("neuer-tab")
    .contextMenu {
      Button(s.t("Neuer privater Tab", "New private tab")) {
        browser.newPrivateTab()
        done()
      }
    }
  }
}

private struct SideRow: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  let selected: Bool
  let open: () -> Void, close: () -> Void
  @State private var hover = false
  @State private var swipe = Swipe()

  private var title: String { tab.url == nil ? s.t("Startseite", "Start page") : Address.title(tab.title, tab.url) }

  private var fill: Color {
    if selected { return p.chosen }
    return hover ? p.text.opacity(0.06) : .clear
  }

  var body: some View {
    HStack(spacing: 0) {
      Button { if !swipe.busy { open() } } label: {
        HStack(spacing: 12) {
          SiteIcon(url: tab.url, size: 24, chosen: selected)
          Text(title).typo(.body).foregroundStyle(selected ? p.onChosen : p.text).lineLimit(1)
          Spacer(minLength: 0)
          if tab.sounding { SoundMark(chosen: selected) }
        }
        .padding(.leading, 12).padding(.trailing, selected || hover ? 0 : 12)
        .frame(minHeight: 48)
        .contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityLabel(title)
      .accessibilityValue(tab.sounding ? s.t("Spielt Ton", "Playing sound") : "")
      .accessibilityAddTraits(selected ? .isSelected : [])
      .accessibilityAction(named: s.t("Tab schließen", "Close tab"), close)
      if selected || hover {
        Button { if !swipe.busy { close() } } label: {
          Icon("x", size: 16).foregroundStyle(selected ? p.onChosen : p.text).frame(width: 44, height: 44).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(s.t("Tab schließen", "Close tab"))
      }
    }
    .background(fill, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    .onHover { hover = $0 }
    .modifier(TabActions(tab: tab, close: close))
    .modifier(SwipeAway(swipe: swipe, close: close))
  }
}

// Unsichtbarer Griff an der rechten Kante: nach rechts ziehen zeigt Karten, nach links die Liste.
struct SideGrip: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.barSize) private var size
  let cards: Bool
  var full = false

  var body: some View {
    Color.clear
      .frame(width: 18)
      .contentShape(Rectangle())
      .gesture(DragGesture(minimumDistance: 4, coordinateSpace: .global).onChanged { v in
        if !cards, v.translation.width > 40 { s.sideWide = true }
        if cards, v.translation.width < -40 { s.sideWide = false }
      })
      .accessibilityElement()
      .accessibilityLabel(s.t("Breite der Seitenleiste", "Sidebar width"))
      .accessibilityValue(cards ? s.t("Karten", "Cards") : s.t("Liste", "List"))
      .accessibilityAdjustableAction { d in s.sideWide = d == .increment }
      // Nur neben der Seitenleiste, sonst laege der Griff ueber der Adresse.
      .padding(.top, Side.head(size, full: full))
  }
}

// MARK: Kurve in der Ecke

// Die Leiste waechst nach oben zur Tab-Uebersicht, die Seite daneben bleibt sichtbar.
struct CornerPanel: View {
  static let bar: CGFloat = 474
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  @Environment(\.corner) private var corner
  let close: () -> Void

  var body: some View {
    let left = corner == .left
    let shape = CurveShape(radius: 64, flip: left)
    GeometryReader { g in
      ZStack(alignment: left ? .bottomLeading : .bottomTrailing) {
        Color.clear.contentShape(Rectangle()).onTapGesture(perform: close).accessibilityHidden(true)
        TabsScreen()
          .environment(\.panelClose, close)
          .frame(width: Self.bar - 14, height: min(800, g.size.height * 0.82))
          .clipShape(shape)
          .background {
            if glassy {
              // Faengt Beruehrungen zwischen den Knoepfen ab, sonst schliessen sie die Tabs.
              shape.fill(.clear).modifier(BarGlass(shape: shape, cover: .sheet))
                .contentShape(shape).onTapGesture {}.accessibilityHidden(true)
            } else {
              shape.fill(p.bg).shadow(color: .black.opacity(0.18), radius: 24)
            }
          }
          .background {
            ZStack {
              CurveLine(radius: 78, width: 4, flip: left).stroke(p.bg, lineWidth: 4)
              CurveLine(radius: 78, width: 4, flip: left).stroke(p.seam, lineWidth: 4)
            }
            .padding(.top, -14).padding(left ? .trailing : .leading, -14)
            .accessibilityHidden(true)
          }
      }
      .frame(width: g.size.width, height: g.size.height)
    }
    .ignoresSafeArea(edges: .bottom)
    .accessibilityAction(.escape, close)
  }
}

// MARK: Suche

// Beginnt dort, wo die Suchleiste steht, und gleitet mit der Bildschirmtastatur direkt darueber.
// Mit angeschlossener Tastatur bleibt sie oben.
struct SearchCard: View {
  @Environment(\.barSize) private var size
  @Environment(\.accessibilityReduceMotion) private var still
  let tab: Tab, layout: PadLayout, close: () -> Void
  @State private var rows = 0

  var body: some View {
    let shape = RoundedRectangle(cornerRadius: 20, style: .continuous)
    let list: CGFloat = rows == 0 ? 0 : CGFloat(rows) * 52 + 12
    let top: CGFloat = layout.header ? 4 : 16 + size.corner.height
    GeometryReader { g in
      // Die Leiste mit den Kuerzeln einer angeschlossenen Tastatur ist viel niedriger.
      let keys = g.safeAreaInsets.bottom > 150, low = layout == .corner || keys
      let high: CGFloat = max(46, min(46 + list, 480, g.size.height - top - 16))
      let wide: CGFloat = max(0, min(560, g.size.width - 2 * size.corner.width - 32))
      ZStack(alignment: .top) {
        Color.black.opacity(0.2).ignoresSafeArea().allowsHitTesting(false)
        Color.clear.contentShape(Rectangle()).ignoresSafeArea().onTapGesture(perform: close).accessibilityHidden(true)
        SearchScreen(tab: tab, inline: true, low: low, rows: { rows = $0 }, close: close)
          .frame(width: wide, height: high)
          .clipShape(shape)
          .modifier(BarGlass(shape: shape, cover: .sheet))
          .offset(y: low ? g.size.height - high - 10 : top)
      }
      .frame(width: g.size.width, height: g.size.height, alignment: .top)
      .animation(still ? nil : .spring(response: 0.34, dampingFraction: 0.78), value: keys)
    }
    .accessibilityAction(.escape, close)
  }
}

// MARK: Tastatur

struct Shortcuts: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Binding var searching: Bool
  let tabs: () -> Void

  var body: some View {
    // Ein Behaelter statt einer Gruppe: Sonst gilt das Ausblenden je Knopf, und VoiceOver faende sie doch.
    ZStack {
      Group {
        Button(s.t("Neuer Tab", "New tab")) {
          browser.addTab()
          searching = true
        }
        .keyboardShortcut("t")
        Button(s.t("Neuer privater Tab", "New private tab")) {
          browser.newPrivateTab()
          searching = true
        }
        .keyboardShortcut("n", modifiers: [.command, .shift])
        Button(s.t("Tab schließen", "Close tab")) { if let t = browser.current { browser.close(t) } }.keyboardShortcut("w")
        Button(s.t("Adresse", "Address")) { searching = true }.keyboardShortcut("l")
        Button(s.t("Neu laden", "Reload")) { browser.current?.reload() }.keyboardShortcut("r")
        Button(s.t("Auf der Seite suchen", "Find in page")) { browser.current?.find() }.keyboardShortcut("f")
      }
      Group {
        Button(s.t("Zurück", "Back")) { browser.current?.goBack() }.keyboardShortcut("[")
        Button(s.t("Vorwärts", "Forward")) { browser.current?.goForward() }.keyboardShortcut("]")
        Button(s.t("Nächster Tab", "Next tab")) { browser.step(1) }.keyboardShortcut(.tab, modifiers: .control)
        Button(s.t("Voriger Tab", "Previous tab")) { browser.step(-1) }.keyboardShortcut(.tab, modifiers: [.control, .shift])
        Button(s.t("Tabs zeigen", "Show tabs"), action: tabs).keyboardShortcut("s", modifiers: [.command, .shift])
        Button(s.t("Abbrechen", "Cancel")) { searching = false }.keyboardShortcut(.cancelAction).disabled(!searching)
      }
      ForEach(1..<10, id: \.self) { i in
        Button(s.t("Tab \(i)", "Tab \(i)")) { browser.pick(i) }.keyboardShortcut(KeyEquivalent(Character("\(i)")))
      }
    }
    .frame(width: 0, height: 0)
    .opacity(0)
    .accessibilityElement(children: .ignore)
    .accessibilityHidden(true)
  }
}

extension Browser {
  func step(_ n: Int) {
    let list = spaceTabs
    guard list.count > 1, let i = list.firstIndex(where: { $0 === current }) else { return }
    select(list[(i + n + list.count) % list.count])
  }

  // 1 bis 8 der Reihe nach, 9 ist der letzte Tab.
  func pick(_ n: Int) {
    let list = spaceTabs
    if n == 9, let last = list.last { select(last) } else if n <= list.count { select(list[n - 1]) }
  }
}

// MARK: Vorschau in den Einstellungen

struct PadChoice: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p

  var body: some View {
    HStack(spacing: 8) {
      choice(.side, s.t("Seitenleiste", "Sidebar"))
      choice(.corner, s.t("Kurve in der Ecke", "Curve in the corner"))
    }
    if s.padLook == .side {
      Text(s.t("Leiste oben", "Top bar")).typo(.meta).foregroundStyle(p.text2).padding(.top, 8)
      Segments(options: [(false, s.t("Kompakt", "Compact")), (true, s.t("Ganze Breite", "Full width"))], value: $s.topWide)
    } else {
      Segments(options: [(true, s.t("Links", "Left")), (false, s.t("Rechts", "Right"))], value: $s.cornerLeft)
    }
  }

  private func choice(_ look: PadLook, _ name: String) -> some View {
    let on = s.padLook == look
    return Button { s.padLook = look } label: {
      VStack(spacing: 8) {
        sketch(look).frame(height: 96).frame(maxWidth: .infinity)
          .background(p.bg).clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        Text(name).typo(.body, .medium).foregroundStyle(on ? p.onChosen : p.text2).lineLimit(1).minimumScaleFactor(0.75)
      }
      .padding(8)
      .modifier(Pane(shape: RoundedRectangle(cornerRadius: 14, style: .continuous), chosen: on, live: true))
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(name)
    .accessibilityAddTraits(on ? .isSelected : [])
  }

  @ViewBuilder
  private func sketch(_ look: PadLook) -> some View {
    switch look {
    case .side:
      ZStack(alignment: .topLeading) {
        p.bg
        RoundedRectangle(cornerRadius: 8, style: .continuous).fill(p.surface).frame(width: 40).padding(5).padding(.top, s.topWide ? 14 : 0)
        VStack(spacing: 6) {
          ForEach(0..<4, id: \.self) { _ in RoundedRectangle(cornerRadius: 3).fill(p.text3).frame(width: 26, height: 6) }
        }
        .padding(.leading, 12).padding(.top, s.topWide ? 28 : 16)
        RoundedRectangle(cornerRadius: 4).fill(p.text3).frame(maxWidth: s.topWide ? .infinity : 34).frame(height: 8)
          .frame(maxWidth: .infinity).padding(.top, 7).padding(.horizontal, 5)
      }
    case .corner:
      let left = s.cornerLeft
      ZStack {
        CurveLine(radius: 22, width: 2, flip: left).stroke(p.text3, lineWidth: 2)
        CurveShape(radius: 17, flip: left).fill(p.surface).padding(.top, 5).padding(left ? .trailing : .leading, 5)
        HStack(spacing: 5) {
          RoundedRectangle(cornerRadius: 4).fill(p.text3).frame(height: 8)
          Circle().fill(p.text3).frame(width: 5, height: 5)
          Circle().fill(p.text3).frame(width: 5, height: 5)
        }
        .padding(.horizontal, 14).padding(.top, 5)
      }
      .frame(width: 84, height: 34)
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: left ? .bottomLeading : .bottomTrailing)
    }
  }
}
