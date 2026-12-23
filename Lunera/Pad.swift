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
  // Breiten mit Linie, die Seite beginnt direkt daneben.
  static let list: CGFloat = 292, cards: CGFloat = 438, drawer: CGFloat = 332
  // Kurve wie auf dem iPhone, aufgestellt an der linken Kante. Der Rand daneben ist schmaler: 3 Luft, 3 Linie.
  static let radius: CGFloat = 44, line: CGFloat = 6, stroke: CGFloat = 3
  // So viel Platz haelt die Seite ganz oben fuer das schwebende Feld frei.
  static let top: CGFloat = 50

  static func field(_ s: BarSize, _ lead: CGFloat?) -> CGFloat {
    let most: CGFloat = lead == nil ? 480 : 360
    let free: CGFloat = s.width - (lead ?? 0) - 2 * s.corner.width - 32
    return min(most, free)
  }
}

// Entscheidet beim Scrollen, ob das Feld klein wird. Runter macht klein, hoch oder ganz oben wieder gross.
struct Shrink {
  private(set) var small = false
  private var mark: CGFloat = 0

  mutating func move(_ y: CGFloat, end: CGFloat) {
    let y = min(y, max(0, end))
    if y <= 40 {
      small = false
      mark = y
    } else if small {
      mark = max(mark, y)
      if y < mark - 24 { small = false; mark = y }
    } else {
      mark = min(mark, y)
      if y > mark + 24 { small = true; mark = y }
    }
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
      if head {
        PageHead(tab: tab, side: side, search: search, sidebar: sidebar, menu: menu)
          .frame(maxHeight: .infinity, alignment: .top)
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

// Schwebt ueber der Seite, beim Scrollen bleibt nur die Adresse. Auf der Startseite steht das Suchfeld in der Mitte.
private struct PageHead: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  @Environment(\.accessibilityReduceMotion) private var still
  @Environment(\.padMenu) private var padMenu
  @ObservedObject var tab: Tab
  let side: CGFloat?
  let search: () -> Void, sidebar: () -> Void, menu: () -> Void

  var body: some View {
    let page = tab.url != nil
    // Solange das Menue am Knopf haengt, bleibt der Knopf da.
    let small = page && tab.small && !tab.loading && GlassMode.on && padMenu?.open.wrappedValue != true
    let shape = RoundedRectangle(cornerRadius: small ? 10 : 14, style: .continuous)
    let wide: CGFloat? = small ? 190 : page ? Side.field(size, side) : nil
    if page || side == nil {
      HStack(spacing: 0) {
        if side == nil, !small {
          IconButton("sidebar", s.t("Tabs zeigen", "Show tabs"), action: sidebar)
            .accessibilityIdentifier("tabs")
            .accessibilityValue(s.t("\(browser.spaceTabs.count) offen", "\(browser.spaceTabs.count) open"))
        }
        if page { AddressField(tab: tab, height: 44, centered: true, small: small, search: search) }
        if side == nil, !small {
          IconButton("plus", browser.isPrivate ? s.t("Neuer privater Tab", "New private tab") : s.t("Neuer Tab", "New tab")) { browser.addTab() }
            .accessibilityIdentifier("plus")
            .contextMenu { Button(s.t("Neuer privater Tab", "New private tab")) { browser.newPrivateTab() } }
          IconButton("dots", s.t("Menü", "Menu"), action: menu)
            .accessibilityIdentifier("menue")
            .modifier(MenuPopover())
        }
      }
      .frame(width: wide)
      // Knoepfe bleiben fuer den Finger 44 hoch und ragen unsichtbar hinaus.
      .frame(height: small ? 28 : 38)
      .background {
        shape.fill(.clear).modifier(BarGlass(shape: shape))
          .overlay(alignment: .bottomLeading) {
            if tab.loading, side == nil {
              GeometryReader { g in
                Rectangle().fill(BarTint.accent(p))
                  .frame(width: g.size.width * max(0.05, min(1, tab.progress)), height: 3)
                  .frame(maxHeight: .infinity, alignment: .bottom)
              }
              .clipShape(shape)
              .allowsHitTesting(false)
            }
          }
          .accessibilityHidden(true)
      }
      .padding(.top, small ? 4 : 6)
      .frame(maxWidth: .infinity)
      .padding(.leading, side ?? 0)
      .animation(still ? nil : .easeOut(duration: 0.2), value: small)
    }
  }
}

// Die iPhone-Leiste aufgestellt: Glas an der linken Kante, daneben laeuft die Linie und fuellt sich beim Laden.
struct SidePanel<Content: View>: View {
  @Environment(\.barSize) private var size
  @Environment(\.palette) private var p
  let width: CGFloat, tab: Tab?
  // Steht fest neben der Seite, nicht darueber.
  var fixed = false
  @ViewBuilder let content: Content

  var body: some View {
    let shape = CurveShape(radius: Side.radius, flip: true)
    content
      .padding(.top, Side.line).padding(.trailing, Side.line)
      .frame(width: width)
      .frame(maxHeight: .infinity)
      .background {
        ZStack {
          shape.fill(.clear)
            .contentShape(shape)
            .onTapGesture {}
            .modifier(BarGlass(shape: shape))
            .padding(.top, Side.line).padding(.trailing, Side.line)
          if let tab { SideLine(tab: tab) }
        }
        .ignoresSafeArea(edges: [.leading, .bottom])
        .accessibilityHidden(true)
      }
      // Unter den Fensterknoepfen von iPadOS 26.
      .padding(.top, size.corner.height)
      .background(alignment: .top) {
        if fixed { p.bg.frame(height: size.corner.height).accessibilityHidden(true) }
      }
      .ignoresSafeArea(.keyboard)
  }
}

private struct SideLine: View {
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab

  var body: some View {
    let line = CurveLine(radius: Side.radius + Side.line, width: Side.stroke, flip: true)
    ZStack {
      line.stroke(p.bg, lineWidth: Side.stroke)
      line.stroke(p.edge, lineWidth: Side.stroke)
      if tab.loading {
        line.trim(from: 0, to: 0.2 + 0.8 * max(0.05, min(1, tab.progress)))
          .stroke(p.accent, style: StrokeStyle(lineWidth: Side.stroke, lineCap: .round))
          .animation(.linear(duration: 0.2), value: tab.progress)
      }
    }
    .allowsHitTesting(false)
  }
}

struct SideBar: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  var cards = false
  // Umschalten zwischen Liste und Karten, wenn das Fenster dafuer breit genug ist.
  var switchable = false
  let hide: () -> Void, done: () -> Void
  // Nur wenn die Leiste fest steht, sonst liegt das Menue am Feld oben.
  let menu: (() -> Void)?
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
      SpaceSlider(shift: 0, edit: edit, done: done)
        .frame(height: 46)
        .padding(.top, 10)
    }
    .padding(.horizontal, 12)
    .padding(.bottom, size.home ? 4 : 10)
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
          TabTile(tab: t, selected: t === browser.current, head: p.strong, ring: BarTint.accent(p), ratio: 1.25, open: { open(t) }, close: { browser.close(t) })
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
    .background(selected ? p.field : hover ? p.text.opacity(0.06) : .clear, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
    .onHover { hover = $0 }
    .modifier(TabActions(tab: tab, close: close))
  }
}

// Unsichtbarer Griff auf der Linie: nach rechts ziehen zeigt Karten, nach links die Liste.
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
      ZStack(alignment: .top) {
        Color.clear.contentShape(Rectangle()).ignoresSafeArea().onTapGesture(perform: close).accessibilityHidden(true)
        Color.black.opacity(0.2)
          .padding(.leading, lead)
          .ignoresSafeArea(edges: head ? .bottom : .all)
          .allowsHitTesting(false)
        SearchScreen(tab: tab, inline: true, rows: { rows = $0 }, close: close)
          .frame(width: min(560, g.size.width - lead - 2 * size.corner.width - 32))
          .frame(height: max(46, min(46 + list, 480, g.size.height - top - 16)))
          .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
          .shadow(color: .black.opacity(0.25), radius: 24, y: 8)
          .padding(.leading, lead).padding(.top, top)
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
        CurveShape(radius: 12, flip: true).fill(p.surface).frame(width: 40).padding(.top, 8)
        CurveLine(radius: 16, width: 2, flip: true).stroke(p.text3, lineWidth: 2).frame(width: 45).padding(.top, 3)
        VStack(spacing: 6) {
          ForEach(0..<4, id: \.self) { _ in RoundedRectangle(cornerRadius: 3).fill(p.text3).frame(width: 26, height: 6) }
        }
        .padding(.leading, 7).padding(.top, 20)
        RoundedRectangle(cornerRadius: 4).fill(p.text3).frame(width: 34, height: 8)
          .frame(maxWidth: .infinity).padding(.leading, 45).padding(.top, 7)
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
