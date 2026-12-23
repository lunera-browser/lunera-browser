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

  @ViewBuilder
  func body(content: Content) -> some View {
    if let menu {
      content.popover(isPresented: menu.open) {
        MenuSheet(go: menu.go).environment(\.palette, p).tint(p.accent).onDisappear(perform: menu.gone)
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
  var on = true

  func body(content: Content) -> some View { content.padding(.leading, on ? size.corner.width : 0) }
}

struct Rounded: Shape {
  let radius: CGFloat, corners: UIRectCorner

  func path(in r: CGRect) -> Path {
    Path(UIBezierPath(roundedRect: r, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius)).cgPath)
  }
}

// MARK: Seitenleiste

enum Side {
  // Breiten mit dem Abstand rundherum, die Seite beginnt direkt daneben.
  static let list: CGFloat = 292, drawer: CGFloat = 332
  static let radius: CGFloat = 26, gap: CGFloat = 8
  // So viel Platz haelt die Seite ganz oben fuer das schwebende Feld frei.
  static let top: CGFloat = 50

  // Breite der Adresse samt Pfeilen und Neu laden. Sie sitzt immer in der Fenstermitte, ob die Seitenleiste offen ist oder nicht.
  static func field(_ s: BarSize, beside: Bool) -> CGFloat {
    let lead: CGFloat = beside ? list : max(88, s.corner.width + 44)
    return max(0, min(360, s.width - 2 * lead - 16))
  }

  // Karten nehmen den Platz bis kurz vor das Feld.
  static func cards(_ s: BarSize) -> CGFloat { min(438, (s.width - field(s, beside: true)) / 2 - 4) }
}

// Einklappen: Die Leiste zieht sich zum Tropfen zusammen, schwebt zum Suchfeld und ploppt hinein. Aufklappen laeuft zurueck.
struct Drop {
  struct Box: Equatable { var x: CGFloat, y: CGFloat, w: CGFloat, h: CGFloat, r: CGFloat }

  static let time = 1.2
  var panel: Box?, field: Box?
  // Ab diesem Abstand fliessen die Glasflaechen zusammen.
  var near: CGFloat = 0
  // 1: Glas der Seitenleiste, 0: Glas des Feldes.
  var side = 1.0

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

  // panel: Glas der offenen Leiste. field: nur die Adresse, die Knoepfe kommen links mit 44 und rechts mit 88 dazu.
  static func at(_ z: Double, closing: Bool, panel: CGRect?, field: CGRect) -> Drop {
    // a: Leiste 0 bis Tropfen 1. b: Tropfen 0 bis am Feld 1. e: rechtes Ende. sway: Wackeln der Hoehe.
    var a = closing ? 1.0 : 0.0, b = a, e = a, sway = 0.0, touch = closing
    if z < time {
      let z = max(0, z)
      if closing {
        a = smooth(z / 0.32)
        b = spring(z - 0.24, 15, 0.5)
        e = spring(z - 0.44, 17, 0.42)
        let s = z - 0.4
        if s > 0 { sway = exp(-7 * s) * sin(24 * s) }
        // Hier beruehrt der Tropfen das Feld zum ersten Mal, ab da ist es eine Flaeche.
        touch = z >= 0.4013
      } else {
        a = 1 - spring(z - 0.2, 11, 0.66)
        b = 1 - smooth((z - 0.04) / 0.24)
        e = 1 - smooth(z / 0.16)
        let s = z - 0.2
        if s > 0 { sway = -0.7 * exp(-8 * s) * sin(24 * s) }
        touch = z <= 0.04
      }
    }
    var d = Drop()
    let high: CGFloat = 38 * CGFloat(1 - 0.16 * sway), top: CGFloat = field.midY - high / 2, bulge: CGFloat = 6 * CGFloat(sway)
    let left: CGFloat = touch ? mix(field.minX - 96, field.minX - 44, b) : field.minX - bulge
    let wide: CGFloat = field.maxX + 88 * CGFloat(e) + bulge - left
    if field.width > 0 || wide >= 28 { d.field = Box(x: left, y: top, w: wide, h: high, r: max(0, min(14, wide / 2, high / 2))) }
    guard let panel, !touch else { return d }

    let q = clamp(a), run = smooth(q * 1.05), past = a < 0 ? a : run
    let squeeze: Double = 1 - pow(1 - clamp(q * 1.25), 1.6)
    let round: Double = q > 0.3 ? 30 * sin(Double.pi * clamp((q - 0.3) / 0.7)) : 0
    let k: Double = clamp(b), hump: Double = 8 * sin(Double.pi * k), pull: Double = 46 * sin(Double.pi * pow(k, 0.6))
    let moving = k > 0 && k < 1, swell: CGFloat = moving ? CGFloat(hump) : 0
    let land: CGFloat = min(62, 44 + field.width)
    var x = mix(panel.minX, field.minX - 96, past), y = mix(panel.minY, field.midY - 21, run)
    var w = mix(panel.width, 42, past), h = mix(panel.height, 42, squeeze)
    var r = min(w / 2, h / 2, mix(Side.radius, 21, q) + CGFloat(round))
    x = mix(x, field.minX - 44, b) - swell
    y = mix(y, top, k) + swell * 0.35
    w = mix(w, land, k) + swell * 1.6
    h = mix(h, high, k) - swell * 0.7
    r = min(mix(r, 14, k), w / 2, h / 2)
    d.panel = Box(x: x, y: y, w: w, h: h, r: r)
    d.near = moving ? CGFloat(pull) : 0
    d.side = 1 - q
    return d
  }
}

// Seite und Leiste in allen Aufteilungen. Der Aufbau bleibt beim Drehen gleich, damit die Seite nicht neu laedt.
struct PadPage<Page: View, Bar: View>: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.barSize) private var size
  @Environment(\.accessibilityReduceTransparency) private var solid
  @Environment(\.colorSchemeContrast) private var contrast
  @ObservedObject var tab: Tab
  let layout: PadLayout, side: CGFloat?, covered: Bool
  // Breite der Seitenleiste, auch wenn sie gerade eingeklappt ist.
  let panel: CGFloat?, drip: Drip
  let search: () -> Void, sidebar: () -> Void, menu: () -> Void
  // Verdeckt unten, verdeckt oben, unter der Seitenleiste gespiegelt.
  @ViewBuilder let page: (CGFloat, CGFloat, Bool) -> Page
  @ViewBuilder let bar: Bar

  var body: some View {
    let head = layout.header, glass = GlassMode.on
    let under = head ? 0 : size.inset(layout == .corner ? .curve : s.barLook)
    // Ohne Glas endet die Seite ueber der Leiste. Die Ecke verdeckt nur ein Stueck, dort laeuft sie durch.
    let ends = layout == .phone && !glass
    // Auch bei zugeklappter Leiste gespiegelt, sonst springt die Farbe beim Zuklappen.
    let mirror = layout == .side && glass && !solid && contrast == .standard
    ZStack(alignment: .bottom) {
      page(ends ? 0 : under, head && glass ? Side.top : 0, mirror)
        .padding(.leading, side ?? 0)
        .padding(.top, head ? (glass ? 0 : Side.top) : size.corner.height)
        .padding(.bottom, ends ? under : 0)
        .ignoresSafeArea(.container, edges: ends ? [] : .bottom)
      if mirror, tab.url != nil, tab.failure == nil, let side { SideVeil(width: side).transition(AnyTransition.offset(x: -side)) }
      if head {
        PageHead(tab: tab, open: side != nil, panel: panel, drip: drip, search: search, sidebar: sidebar, menu: menu)
      } else if layout == .corner {
        if !covered {
          bar
            .frame(width: tab.url == nil ? 200 : CornerPanel.bar)
            .frame(maxWidth: .infinity, alignment: s.cornerLeft ? .leading : .trailing)
        }
      } else {
        bar
      }
    }
  }
}

// Macht die gespiegelte Seite nach links hin weich. An der Kante zur echten Seite bleibt sie scharf, so gibt es keine Naht.
private struct SideVeil: View {
  let width: CGFloat

  var body: some View {
    // Weich bis zum Rand der Leiste, sonst stehen dort gespiegelte Buchstaben.
    let end: CGFloat = 1 - Side.gap / max(width, 1)
    let fade = Gradient(stops: [.init(color: .black, location: 0), .init(color: .black, location: end), .init(color: .clear, location: 1)])
    Rectangle().fill(.ultraThinMaterial)
      .mask(LinearGradient(gradient: fade, startPoint: .leading, endPoint: .trailing))
      .frame(width: width)
      .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
      .ignoresSafeArea(.container, edges: .bottom)
      .allowsHitTesting(false)
      .accessibilityHidden(true)
  }
}

// Beginn des letzten Ein- oder Ausklappens, leer sobald der Tropfen zur Ruhe gekommen ist.
struct Drip: Equatable { var start: Date? }

// Glas der Seitenleiste und des Suchfelds. Beide liegen in einer Gruppe, damit sie ineinanderfliessen.
private struct HeadGlass: View {
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  // Sekunden seit dem Umschalten.
  let z: Double, closing: Bool
  let panel: CGRect?, field: CGRect

  var body: some View {
    let d = Drop.at(z, closing: closing, panel: panel, field: field)
    GlassGroup(spacing: d.near) {
      ZStack(alignment: .topLeading) {
        Color.clear
        if let b = d.panel { piece(b, side: d.side).offset(x: b.x, y: b.y) }
        if let b = d.field { piece(b, side: 0).overlay { loading(b) }.offset(x: b.x, y: b.y) }
      }
    }
    // Jedes Bild ist fertig gerechnet und soll nicht noch einmal nachlaufen.
    .transaction { if z < Drop.time { $0.animation = nil } }
    .allowsHitTesting(false)
    .accessibilityHidden(true)
  }

  private func piece(_ b: Drop.Box, side: Double) -> some View {
    let shape = RoundedRectangle(cornerRadius: b.r, style: .continuous)
    return shape.fill(.clear).modifier(BarGlass(shape: shape, side: side)).frame(width: b.w, height: b.h)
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

// Schwebt fest ueber der Seite. Auf der Startseite steht das Suchfeld in der Mitte.
private struct PageHead: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.barSize) private var size
  @Environment(\.accessibilityReduceMotion) private var still
  @ObservedObject var tab: Tab
  let open: Bool, panel: CGFloat?, drip: Drip
  let search: () -> Void, sidebar: () -> Void, menu: () -> Void

  private func pop(_ delay: Double) -> AnyTransition {
    if still || panel == nil { return .identity }
    let late: AnyTransition = drip.start == nil ? .identity : .opacity.animation(.easeOut(duration: 0.12).delay(delay))
    return .asymmetric(insertion: late, removal: .opacity.animation(.easeOut(duration: 0.1)))
  }

  var body: some View {
    let page = tab.url != nil, wide: CGFloat = page ? Side.field(size, beside: panel != nil) : 0
    GeometryReader { g in
      // Ohne Adresse stehen die drei Knoepfe allein in der Mitte.
      let left: CGFloat = (g.size.width - wide) / 2 - (page ? 0 : 22)
      ZStack(alignment: .topLeading) {
        TimelineView(.animation(minimumInterval: nil, paused: drip.start == nil)) { now in
          HeadGlass(tab: tab, z: drip.start.map { now.date.timeIntervalSince($0) } ?? Drop.time, closing: !open,
                    panel: panel.map { glass($0, g.size.height) }, field: CGRect(x: left, y: 6, width: wide, height: 38))
        }
        // Knoepfe bleiben fuer den Finger 44 hoch und ragen unsichtbar hinaus.
        HStack(spacing: 0) {
          Color.clear.frame(width: 44, height: 44).overlay { if !open { tabs.transition(pop(0.36)) } }
          if page {
            arrows
            AddressField(tab: tab, height: 44, centered: true, trail: wide < 340 ? 0 : 44, search: search)
              .frame(width: max(0, wide - 88))
          }
          Color.clear.frame(width: 88, height: 44).overlay { if !open { tools.transition(pop(0.5)) } }
        }
        .offset(x: left - 44, y: 3)
      }
    }
    .ignoresSafeArea(.container, edges: .bottom)
  }

  private func glass(_ width: CGFloat, _ height: CGFloat) -> CGRect {
    CGRect(x: Side.gap, y: Side.gap + size.corner.height, width: width - 2 * Side.gap,
           height: max(0, height - size.corner.height - 2 * Side.gap))
  }

  private var tabs: some View {
    IconButton("sidebar", s.t("Tabs zeigen", "Show tabs"), action: sidebar)
      .accessibilityIdentifier("tabs")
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
      .padding(.top, size.corner.height)
      .ignoresSafeArea(.all, edges: .bottom)
  }
}

struct SideBar: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  var cards = false
  // Umschalten zwischen Liste und Karten, wenn das Fenster dafuer breit genug ist.
  var switchable = false
  let hide: () -> Void, done: () -> Void
  // Nur wenn die Leiste fest steht, sonst liegt das Menue am Feld oben.
  let menu: (() -> Void)?
  // Alle Tabs gross ueber das ganze Fenster.
  let all: () -> Void
  let edit: (Space) -> Void

  private func open(_ t: Tab) {
    browser.select(t)
    done()
  }

  var body: some View {
    VStack(spacing: 0) {
      HStack(spacing: 0) {
        IconButton("sidebar", s.t("Seitenleiste ausblenden", "Hide sidebar"), action: hide)
          .accessibilityIdentifier("seitenleiste")
          .contextMenu {
            if switchable {
              Button(cards ? s.t("Tabs als Liste", "Tabs as list") : s.t("Tabs als Karten", "Tabs as cards")) { s.sideWide = !cards }
            }
          }
        Spacer(minLength: 0)
        PrivateButton(done: done)
        IconButton("sheets", s.t("Alle Tabs zeigen", "Show all tabs"), action: all)
          .accessibilityIdentifier("alle-tabs")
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
      SpaceSlider(shift: 0, edit: edit)
        .frame(height: 46)
        .padding(.top, 10)
    }
    .padding(.horizontal, 10)
    .padding(.bottom, 10)
    .ignoresSafeArea(.keyboard)
  }

  private var list: some View {
    List {
      ForEach(browser.spaceTabs) { t in
        SideRow(tab: t, selected: t === browser.current, open: { open(t) }, close: { browser.close(t) })
          .id(t.id)
          .listRowInsets(EdgeInsets(top: 1, leading: 0, bottom: 1, trailing: 0))
          .listRowSeparator(.hidden)
          .listRowBackground(Color.clear)
          .swipeActions(edge: .trailing) {
            Button(s.t("Schließen", "Close"), role: .destructive) { browser.close(t) }
          }
      }
    }
    .listStyle(.plain)
    .scrollContentBackground(.hidden)
    .environment(\.defaultMinListRowHeight, 44)
  }

  private var grid: some View {
    ScrollView {
      LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2), spacing: 12) {
        ForEach(browser.spaceTabs) { t in
          TabTile(tab: t, selected: t === browser.current, head: p.strong, ring: BarTint.accent(p, side: true), ratio: 1.25, open: { open(t) }, close: { browser.close(t) })
            .id(t.id)
        }
      }
      .padding(3)
    }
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

  private var title: String { tab.url == nil ? s.t("Startseite", "Start page") : Address.title(tab.title, tab.url) }

  var body: some View {
    HStack(spacing: 0) {
      Button(action: open) {
        HStack(spacing: 12) {
          SiteIcon(url: tab.url, size: 24)
          Text(title).typo(.body, selected ? .semibold : .regular).foregroundStyle(p.text).lineLimit(1)
          Spacer(minLength: 0)
        }
        .padding(.leading, 12).padding(.trailing, selected || hover ? 0 : 12)
        .frame(minHeight: 48)
        .contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityLabel(title)
      .accessibilityAddTraits(selected ? .isSelected : [])
      if selected || hover {
        Button(action: close) {
          Icon("x", size: 16).foregroundStyle(p.text2).frame(width: 44, height: 44).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(s.t("Tab schließen", "Close tab"))
      }
    }
    .background(selected ? p.field : hover ? p.text.opacity(0.06) : .clear, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
    .onHover { hover = $0 }
    .modifier(TabActions(tab: tab, close: close))
  }
}

// Unsichtbarer Griff an der rechten Kante: nach rechts ziehen zeigt Karten, nach links die Liste.
struct SideGrip: View {
  @EnvironmentObject private var s: Settings
  let cards: Bool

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
  }
}

// MARK: Kurve in der Ecke

// Die Leiste waechst nach oben zur Tab-Uebersicht, die Seite daneben bleibt sichtbar.
struct CornerPanel: View {
  static let bar: CGFloat = 474
  @Environment(\.palette) private var p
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
          .background { shape.fill(p.bg).shadow(color: .black.opacity(0.18), radius: 24) }
          .background {
            ZStack {
              CurveLine(radius: 78, width: 4, flip: left).stroke(p.bg, lineWidth: 4)
              CurveLine(radius: 78, width: 4, flip: left).stroke(p.edge, lineWidth: 4)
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

// Steht dort, wo die Suchleiste war, die Vorschlaege klappen darunter auf.
struct SearchCard: View {
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  let tab: Tab, layout: PadLayout, side: CGFloat?, close: () -> Void
  @State private var rows = 0

  var body: some View {
    let head = layout.header, lead = side ?? 0
    let list = rows == 0 ? 0 : CGFloat(rows) * 52 + 12
    let top = head ? 4 : 16 + size.corner.height
    GeometryReader { g in
      let room: CGFloat = side == nil ? g.size.width - 2 * size.corner.width - 32 : g.size.width - 2 * lead - 8
      ZStack(alignment: .top) {
        Color.clear.contentShape(Rectangle()).ignoresSafeArea().onTapGesture(perform: close).accessibilityHidden(true)
        Color.black.opacity(0.2)
          .padding(.leading, lead)
          .ignoresSafeArea(edges: head ? .bottom : .all)
          .allowsHitTesting(false)
        SearchScreen(tab: tab, inline: true, rows: { rows = $0 }, close: close)
          .frame(width: max(0, min(560, room)))
          .frame(height: max(46, min(46 + list, 480, g.size.height - top - 16)))
          .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
          .shadow(color: .black.opacity(0.25), radius: 24, y: 8)
          .padding(.top, top)
      }
      .frame(width: g.size.width, height: g.size.height, alignment: .top)
    }
  }
}

// MARK: Tastatur

struct Shortcuts: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Binding var searching: Bool
  let tabs: () -> Void

  var body: some View {
    Group {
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
        Button(s.t("Auf der Seite suchen", "Find on page")) { browser.current?.find() }.keyboardShortcut("f")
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
        Button("Tab \(i)") { browser.pick(i) }.keyboardShortcut(KeyEquivalent(Character("\(i)")))
      }
    }
    .frame(width: 0, height: 0)
    .opacity(0)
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
    if s.padLook == .corner {
      Segments(options: [(true, s.t("Links", "Left")), (false, s.t("Rechts", "Right"))], value: $s.cornerLeft)
    }
  }

  private func choice(_ look: PadLook, _ name: String) -> some View {
    let on = s.padLook == look
    return Button { s.padLook = look } label: {
      VStack(spacing: 8) {
        sketch(look).frame(height: 96).frame(maxWidth: .infinity)
          .background(p.bg).clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        Text(name).typo(.body, .medium).foregroundStyle(on ? p.text : p.text2).lineLimit(1).minimumScaleFactor(0.75)
      }
      .padding(8)
      .background(on ? p.raised : p.field, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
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
        RoundedRectangle(cornerRadius: 8, style: .continuous).fill(p.surface).frame(width: 40).padding(5)
        VStack(spacing: 6) {
          ForEach(0..<4, id: \.self) { _ in RoundedRectangle(cornerRadius: 3).fill(p.text3).frame(width: 26, height: 6) }
        }
        .padding(.leading, 12).padding(.top, 16)
        RoundedRectangle(cornerRadius: 4).fill(p.text3).frame(width: 34, height: 8)
          .frame(maxWidth: .infinity).padding(.top, 7)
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
