import SwiftUI
import UIKit
import WebKit

enum Panel: String, Identifiable {
  case menu, history, bookmarks, downloads, settings
  var id: String { rawValue }
}

struct RootView: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @EnvironmentObject private var downloads: Downloads
  @EnvironmentObject private var news: News
  @Environment(\.horizontalSizeClass) private var width
  @Environment(\.accessibilityReduceMotion) private var still
  @State private var panel: Panel?
  @State private var next: Panel?
  @State private var showTabs = false
  @State private var tabsSeen = false
  @State private var searching = false
  // iPhone: Das Suchfeld bleibt noch stehen, bis es zurueck in der Leiste ist.
  @State private var lifted = false
  @State private var round = 0
  // Nur iPad: Fenster, geoeffnete Tabs, Menue am Knopf, Space aus der Seitenleiste.
  @State private var area = CGSize.zero
  @State private var open = false
  @State private var menuOpen = false
  @State private var editing: Space?
  @State private var drip = Drip()
  @State private var calm = Dusk()

  private var panelDusk: Dusk { Dusk.panels ? browser.current?.dusk ?? calm : calm }
  private var layout: PadLayout { .of(area, pad: Pad.on, compact: width == .compact, look: s.padLook) }
  private var panelWidth: CGFloat? { layout == .side ? (cards ? Side.cards(BarSize(width: area.width)) : Side.list) : nil }
  private var sideWidth: CGFloat? { s.sideOpen ? panelWidth : nil }
  private var roomy: Bool { layout == .side && area.width >= 1000 && s.tabLook == .images }
  private var cards: Bool { roomy && s.sideWide }

  private func move(_ change: () -> Void) { withAnimation(still ? nil : .easeOut(duration: 0.17), change) }

  // Startseite und Hinweise ruecken nach, sobald der Tropfen unterwegs ist. Webseiten bleiben stehen.
  private func slide(_ on: Bool) {
    guard s.sideOpen != on else { return }
    let now = Date()
    // Laeuft es noch, geht es von derselben Stelle aus zurueck.
    let old: Double? = drip.start.map { now.timeIntervalSince($0) * Drop.pace }
    let from: Double = old.map { Drop.turn($0, closing: !on) } ?? 0
    let begin = now.addingTimeInterval(-from / Drop.pace)
    let ease: Animation = on ? Animation.easeOut(duration: 0.36 / Drop.pace).delay(max(0, 0.2 - from) / Drop.pace) : Animation.easeOut(duration: 0.34 / Drop.pace)
    withAnimation(still ? nil : ease) {
      s.sideOpen = on
      drip = still ? Drip() : Drip(start: begin, old: old ?? 0, turned: old == nil ? nil : now)
    }
    DispatchQueue.main.asyncAfter(deadline: .now() + (Drop.time - from) / Drop.pace + 0.05) { if drip.start == begin { drip = Drip() } }
  }

  private func showAll() {
    if let tab = browser.current { browser.previews.capture(tab) }
    menuOpen = false
    if open { move { open = false } }
    tabs(true)
  }

  // iOS schiebt eine volle Ansicht eine halbe Sekunde lang herein. Hier blendet sie nur kurz ein und aus.
  private func tabs(_ on: Bool) {
    if on {
      if showTabs { tabsSeen = true } else { atOnce { showTabs = true } }
      return
    }
    tabsSeen = false
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { if !tabsSeen { atOnce { showTabs = false } } }
  }

  private func lift(_ on: Bool) {
    #if DEBUG
    Demo.note("Suche \(on ? "auf" : "zu")")
    #endif
    if on {
      open = false
      // Noch auf dem Rueckweg: Ein neues Feld nimmt die Eingabe von vorn an.
      if lifted { round += 1 }
      lifted = layout == .phone
      return
    }
    let now = round
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { if !searching, round == now { lifted = false } }
  }

  private func showHistory() {
    menuOpen = false
    if open { move { open = false } }
    panel = .history
  }

  private func overview() {
    if let tab = browser.current { browser.previews.capture(tab) }
    switch layout {
    case .phone: tabs(true)
    case .side: slide(true)
    case .drawer, .corner: move { open = true }
    }
  }

  private func toggle() {
    searching = false
    menuOpen = false
    if layout == .side, s.sideOpen { slide(false) } else if open { move { open = false } } else { overview() }
  }

  private func menu() {
    #if DEBUG
    Demo.note("Menue angetippt, vorher \(menuOpen ? "offen" : "zu"), Liste \(open ? "offen" : "zu")")
    #endif
    if layout == .phone { panel = .menu } else { menuOpen = true }
  }

  // Erst wenn das Menue weg ist, nimmt iOS das naechste Blatt an.
  private func menuGone() {
    guard next != nil else { return }
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
      guard let n = next else { return }
      next = nil
      panel = n
    }
  }

  private func sidebar(_ hide: @escaping () -> Void, done: @escaping () -> Void) -> some View {
    SideBar(cards: cards, switchable: roomy, hide: s.topWide ? nil : hide, done: done, menu: layout == .side && !s.topWide ? menu : nil, all: showAll, history: showHistory, edit: { editing = $0 })
  }

  var body: some View {
    let p = browser.palette, layout = self.layout
    let corner: Corner? = layout == .corner ? (s.cornerLeft ? .left : .right) : nil
    let padMenu: PadMenu? = layout == .phone ? nil
      : PadMenu(open: $menuOpen, go: { n in next = n; atOnce { menuOpen = false } }, gone: menuGone)
    ZStack {
      Ground(palette: p, fade: s.backdrop == .stripes || s.backdrop == .stars).ignoresSafeArea()
      if let tab = browser.current {
        TabScreen(tab: tab, layout: layout, side: sideWidth, panel: panelWidth, drip: drip, covered: open || (layout == .corner && searching), searching: searching,
                  search: { searching = true }, tabs: layout.header ? toggle : overview, menu: menu)
          // Bei der breiten Leiste schliesst der Knopf oben die Tabs wieder.
          .accessibilityHidden(searching || showTabs || (open && !(layout == .drawer && s.topWide)))
      }
      if let w = panelWidth, s.sideOpen || drip.start != nil {
        SidePanel(width: w, glass: false, full: s.topWide) { sidebar({ slide(false) }, done: {}) }
          .overlay(alignment: .trailing) { if roomy { SideGrip(cards: cards, full: s.topWide) } }
          .modifier(BarLight(dusk: panelDusk))
          .frame(maxWidth: .infinity, alignment: .leading)
          .modifier(Ride(drip: drip, closing: !s.sideOpen, panel: w, back: toggle))
          .environment(\.padMenu, s.sideOpen ? padMenu : padMenu?.quiet)
          .transition(.identity)
          .accessibilityHidden(searching || showTabs || !s.sideOpen)
      }
      if layout == .drawer {
        // Bleibt stehen und laesst geschlossen jeden Finger durch.
        DrawerShade(full: s.topWide)
          .opacity(open ? 1 : 0)
          .onTapGesture { move { open = false } }
          .allowsHitTesting(open)
          .accessibilityHidden(true)
      }
      if open, layout == .drawer {
        SidePanel(width: Side.drawer, full: s.topWide) { sidebar({ move { open = false } }, done: { move { open = false } }) }
          .modifier(BarLight(dusk: panelDusk))
          .frame(maxWidth: .infinity, alignment: .leading)
          .accessibilityAction(.escape) { move { open = false } }
          .transition(.move(edge: .leading))
      }
      if open, layout == .corner {
        CornerPanel(close: { move { open = false } }).transition(.move(edge: .bottom).combined(with: .opacity))
      }
      if searching || lifted, layout == .phone, let tab = browser.current {
        SearchLift(tab: tab, on: searching, close: { searching = false }).id(round).transition(.identity)
      } else if searching, let tab = browser.current {
        SearchCard(tab: tab, layout: layout, close: { searching = false }).id(tab.id).transition(.opacity)
      }
    }
    .overlay(alignment: .bottom) { if !searching, !showTabs, !(open && layout == .corner) { notice } }
    .modifier(ClockLight(on: panel != nil))
    .modifier(PrivateCover())
    .animation(.easeOut(duration: 0.15), value: searching)
    .background {
      if Pad.on {
        GeometryReader { g in
          Color.clear.onAppear { area = g.size }.onChange(of: g.size) { area = $0 }
        }
        .ignoresSafeArea()
        Shortcuts(searching: $searching, tabs: toggle)
      }
    }
    .onChange(of: layout) { _ in
      open = false
      menuOpen = false
    }
    .onChange(of: searching, perform: lift)
    .onChange(of: browser.current?.id) { _ in if searching, layout == .phone { round += 1 } }
    .environment(\.corner, corner)
    .environment(\.padMenu, padMenu)
    .environment(\.palette, p)
    .tint(p.accent)
    .fullScreenCover(isPresented: $showTabs) {
      TabsScreen(leave: { tabs(false) })
        .opacity(tabsSeen ? 1 : 0)
        .animation(.easeOut(duration: 0.13), value: tabsSeen)
        .allowsHitTesting(tabsSeen)
        .onAppear { tabsSeen = true }
        .presentationBackground(.clear)
        .modifier(PrivateCover()).modifier(MeasureBar()).environment(\.palette, p).tint(p.accent)
    }
    .sheet(item: $panel, onDismiss: {
      if let n = next {
        next = nil
        panel = n
      }
    }) { which in
      Group {
        switch which {
        case .menu: MenuSheet(go: { n in next = n; atOnce { panel = nil } })
        case .history: LibraryScreen(start: .history)
        case .bookmarks: LibraryScreen(start: .bookmarks)
        case .downloads: LibraryScreen(start: .downloads)
        case .settings: SettingsScreen()
        }
      }
      .environment(\.palette, p.over(home: browser.current?.url == nil && !open && !(cards && s.sideOpen)))
      .tint(p.accent)
    }
    .background {
      Color.clear.sheet(item: $editing) { SpaceEditor(space: $0).data(browser).environment(\.palette, p).tint(p.accent) }
    }
    .modifier(MeasureBar())
  }

  @ViewBuilder
  private var notice: some View {
    Group {
      if browser.closed != nil {
        ClosedNotice()
      } else if let n = downloads.notice {
        switch n {
        case .started(let name):
          NoticeBar(text: s.t("\(name) wird geladen", "Downloading \(name)"), action: s.t("Anzeigen", "Show")) {
            downloads.hideNotice()
            panel = .downloads
          }
        case .saved(let name):
          NoticeBar(text: s.t("Gespeichert in Dateien: \(name)", "Saved to Files: \(name)"), action: s.t("Öffnen", "Open")) { downloads.open(name) }
        case .failed: NoticeBar(text: s.t("Der Download ist fehlgeschlagen.", "The download failed."))
        }
      } else if news.notice, let v = news.version {
        NoticeBar(text: s.t("Lunera \(v) ist verfügbar", "Lunera \(v) is available"), action: s.t("Ansehen", "View")) {
          news.hide()
          browser.newTab(News.page)
        }
      } else {
        DroppedNotice()
      }
    }
    .modifier(AboveBar(layout: layout, side: sideWidth))
  }
}

// Ohne die Bewegung, mit der iOS Boegen und volle Ansichten schiebt.
func atOnce(_ change: () -> Void) {
  var t = Transaction()
  t.disablesAnimations = true
  withTransaction(t, change)
}

struct AboveBar: ViewModifier {
  @EnvironmentObject private var s: Settings
  @Environment(\.barSize) private var size
  var layout = PadLayout.phone
  var side: CGFloat?

  func body(content: Content) -> some View {
    content.padding(.horizontal, 16)
      .padding(.bottom, layout.header ? 12 : size.inset(layout == .corner ? .curve : s.barLook) + 8)
      .padding(.leading, side ?? 0)
  }
}

// Verdeckt private Tabs, bevor iOS das Bild fuer den App-Umschalter aufnimmt.
struct PrivateCover: ViewModifier {
  @EnvironmentObject private var browser: Browser
  @Environment(\.scenePhase) private var phase

  func body(content: Content) -> some View {
    content.overlay { if browser.isPrivate, phase != .active { browser.palette.bg.ignoresSafeArea() } }
  }
}

struct TabScreen: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  @ObservedObject var tab: Tab
  var layout = PadLayout.phone
  // Breite der festen Seitenleiste, wenn sie steht.
  var side: CGFloat?
  var panel: CGFloat?
  var drip = Drip()
  // Die Tab-Uebersicht waechst aus der Ecke, darunter faellt die Leiste weg.
  var covered = false, searching = false
  let search: () -> Void, tabs: () -> Void, menu: () -> Void

  var body: some View {
    Group {
      if Pad.on {
        PadPage(tab: tab, layout: layout, side: side, covered: covered, searching: searching, panel: panel, drip: drip, search: search, sidebar: tabs, menu: menu) { inset, top in page(inset: inset, top: top) } bar: { foot }
      } else if GlassMode.on {
        ZStack(alignment: .bottom) {
          // Auch die Tastatur zaehlt hier nicht, sonst wird die Seite beim Tippen niedriger und springt.
          page(inset: size.inset(s.barLook), top: s.fieldTop ? TopField.high : 0).ignoresSafeArea(.all, edges: .bottom)
          foot.modifier(Away(on: tab.reading, by: 180))
          if s.fieldTop { head.modifier(Away(on: tab.reading, by: -140)).frame(maxHeight: .infinity, alignment: .top) }
        }
      } else {
        VStack(spacing: 0) {
          if s.fieldTop { head }
          page(inset: 0)
          if !tab.reading { foot }
        }
      }
    }
    .ignoresSafeArea(.keyboard)
    .modifier(DuskWatch(tab: tab, layout: layout, side: side, covered: covered))
  }

  private var head: some View {
    TopField(tab: tab, search: search).modifier(BarLight(dusk: tab.dusk, live: p.clarity > 0)).opacity(searching ? 0 : 1).animation(.easeOut(duration: 0.18), value: searching)
  }

  // Beim Suchen uebernimmt SearchLift das Feld.
  private var foot: some View {
    bar.opacity(searching ? 0 : 1).animation(.easeOut(duration: 0.18), value: searching)
  }

  private var bar: some View {
    PageBar(tab: tab, search: search, tabs: tabs, menu: menu).modifier(BarLight(dusk: tab.dusk))
      .background {
        // Vor iOS 26 endet die Startseite ueber der Leiste, neben der Kurve gehen die Wellen weiter.
        if !GlassMode.on, layout == .phone, tab.url == nil, s.backdrop == .waves {
          p.mark.opacity(Palette.waveSum).ignoresSafeArea(.container, edges: .bottom)
        }
      }
  }

  private func page(inset: CGFloat, top: CGFloat = 0) -> some View {
    ZStack {
      WebHost(view: tab.url == nil ? nil : tab.view, inset: inset, top: top, reading: tab.reading)
      if tab.url == nil {
        StartScreen(phone: layout == .phone, side: side ?? 0, top: Pad.on ? 0 : top, bottom: inset == 0 ? 16 : inset + 38, searching: searching)
          // Die Tastatur schiebt Kacheln und Hintergrund nicht hoch.
          .ignoresSafeArea(.keyboard, edges: .bottom)
      } else if let f = tab.failure {
        FailureScreen(tab: tab, failure: f, side: side ?? 0).id(f.url)
      }
    }
  }
}

// Schiebt eine Leiste aus dem Bild, solange gelesen wird.
private struct Away: ViewModifier {
  @Environment(\.accessibilityReduceMotion) private var still
  let on: Bool, by: CGFloat

  func body(content: Content) -> some View {
    content.offset(y: on ? by : 0).allowsHitTesting(!on).accessibilityHidden(on)
      .animation(still ? nil : .easeOut(duration: 0.2), value: on)
  }
}

// Die Farbe zeigt den Space, die Zahl die offenen Tabs.
struct TabsMark: View {
  @Environment(\.palette) private var p
  let count: Int, color: Color

  var body: some View {
    Icon("tabs", size: 28).foregroundStyle(color)
      .overlay {
        Text(count > 99 ? "∞" : "\(count)").font(.system(size: 12, weight: .semibold).monospacedDigit())
          .foregroundStyle(p.text).fixedSize().offset(x: -2.6, y: 2.3)
      }
      .accessibilityHidden(true)
  }
}

// cover: Die Seite sieht selbst eine sichere Zone vor. Dann reicht sie bis zum Bildschirmrand, und die Leiste zaehlt als diese Zone.
final class PageView: WKWebView {
  var cover = false {
    didSet {
      guard cover != oldValue else { return }
      told = nil
      (superview as? WebHost.Container)?.fit()
    }
  }
  private(set) var zone: CGFloat = 0
  private var told: CGSize?

  override var safeAreaInsets: UIEdgeInsets {
    var e = super.safeAreaInsets
    if zone > 0 { e.bottom = zone }
    return e
  }

  // Die Pfeile und der Haken von iOS schweben seit iOS 26 ueber der Seite. Keine Seite weiss davon, sie laegen mitten auf dem Eingabefeld.
  override var inputAccessoryView: UIView? {
    if #available(iOS 26.0, *) { return nil }
    return super.inputAccessoryView
  }

  // Neue Groesse oder neue Raender.
  var moved: () -> Void = {}

  override func layoutSubviews() {
    super.layoutSubviews()
    moved()
  }

  func reserve(_ height: CGFloat) {
    if height != zone {
      zone = height
      safeAreaInsetsDidChange()
    }
    let now = CGSize(width: zone, height: bounds.height)
    guard cover, now != told else { return }
    told = now
    PageWatcher.tell(self, zone: zone, height: bounds.height)
  }

  // Eine neue Seite derselben Website kennt ihre Zone noch nicht.
  func again() {
    told = nil
    (superview as? WebHost.Container)?.fit()
  }
}

// Alle wachen Seiten bleiben in einer Flaeche, sichtbar ist nur die gewaehlte.
struct WebHost: UIViewRepresentable {
  let view: WKWebView?
  let inset: CGFloat
  var top: CGFloat = 0
  var reading = false

  // Verdeckt sind die Leiste und darunter der sichere Bereich des Bildschirms. Ohne Leiste unten reicht die Seite bis zum Rand.
  final class Container: UIView {
    weak var web: WKWebView?
    var top: CGFloat = 0, bar: CGFloat = 0
    // Die Leisten sind weggeschoben: Was die Seite selbst unten oder oben festhaelt, rueckt an den Rand.
    var reading = false
    // Die Seite, deren Leisten zuletzt weggeschoben waren. Ein anderer Tab bekommt immer alle Raender.
    private weak var slid: WKWebView?
    private let applied = NSMapTable<WKWebView, NSNumber>.weakToStrongObjects()

    override func didMoveToWindow() {
      super.didMoveToWindow()
      fit()
    }

    override func safeAreaInsetsDidChange() {
      super.safeAreaInsetsDidChange()
      fit()
    }

    override func layoutSubviews() {
      super.layoutSubviews()
      fit()
    }

    func fit() {
      // Nur der Unterschied zaehlt, WebKit rechnet hier selbst die Tastatur dazu.
      if Pad.on, !GlassMode.on, let web {
        let old = CGFloat(applied.object(forKey: web)?.doubleValue ?? 0)
        if old != bar {
          web.scrollView.contentInset.bottom += bar - old
          applied.setObject(NSNumber(value: Double(bar)), forKey: web)
        }
      }
      guard #available(iOS 26.0, *), GlassMode.on, let web, let window else { return }
      let page = web as? PageView
      let low: CGFloat = bar > 0 ? bar + window.safeAreaInsets.bottom : 0
      let full = page?.cover == true && low > 0
      let edges = UIEdgeInsets(top: top, left: 0, bottom: full ? 0 : low, right: 0)
      let turned = page.map { $0.zone != (full ? low : 0) } ?? false
      page?.reserve(full ? low : 0)
      // Die Leiste ist immer gleich hoch: svh und lvh meinen beide den freien Platz. vh bleibt bei WebKit die ganze Flaeche.
      if web.bounds.height > edges.top + edges.bottom + 60, web.bounds.width > 60,
         web.minimumViewportInset != edges || web.maximumViewportInset != edges {
        web.setMinimumViewportInset(edges, maximumViewportInset: edges)
      }
      let slide = reading && !full
      let hidden = slide ? UIEdgeInsets(top: 0, left: 0, bottom: min(low, window.safeAreaInsets.bottom), right: 0) : edges
      let old = web.obscuredContentInsets
      let was = slid === web
      defer { slid = slide ? web : nil }
      // Der freie Platz am Anfang und Ende bleibt, sonst spraenge die Seite beim Lesen.
      if slide || (was && web.scrollView.contentInset == edges) {
        if old != hidden { web.obscuredContentInsets = hidden }
        return
      }
      // Eine Seite mit voller Hoehe kann auch als erstes hierher kommen. Dann stimmen die Raender schon, nur iOS darf nichts dazurechnen.
      let loose = full && web.scrollView.contentInsetAdjustmentBehavior != .never
      guard old != edges || loose || turned else { return }
      let scroll = web.scrollView, start = scroll.contentOffset.y <= 1 - old.top
      web.scrollView.contentInsetAdjustmentBehavior = edges == .zero && !full ? .automatic : .never
      web.scrollView.contentInset = edges
      web.scrollView.verticalScrollIndicatorInsets = UIEdgeInsets(top: top, left: 0, bottom: low, right: 0)
      web.obscuredContentInsets = edges
      page?.moved()
      // Wer ganz oben war, bleibt ganz oben, sonst laege der Anfang unter dem Feld.
      if start, old.top != edges.top { scroll.contentOffset.y = -edges.top }
    }
  }

  func makeUIView(context: Context) -> Container {
    let c = Container()
    c.clipsToBounds = true
    return c
  }

  func updateUIView(_ c: Container, context: Context) {
    c.top = top
    c.bar = inset
    c.reading = reading
    c.web = view
    if let view, view.superview !== c {
      view.frame = c.bounds
      view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
      c.addSubview(view)
    }
    for v in c.subviews where v.isHidden != (v !== view) { v.isHidden = v !== view }
    c.fit()
  }
}

struct FailureScreen: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  let tab: Tab, failure: LoadFailure
  // Breite der Seitenleiste, die darueber schwebt.
  var side: CGFloat = 0
  @State private var more = false

  private var stop: Bool { failure.kind == .danger }

  private func plain(_ title: String, _ run: @escaping () -> Void) -> some View {
    Button(action: run) {
      Text(title).typo(.body, .medium).foregroundStyle(p.text).frame(minHeight: 44).contentShape(Rectangle())
    }
    .buttonStyle(Press())
  }

  private var danger: String {
    let host = Safety.host(failure.url) ?? ""
    return s.t("\(host) ist als Betrugs- oder Schadseite gemeldet. Dort könnten Passwörter oder Geld gestohlen werden. Lunera hat die Seite nicht geöffnet.",
               "\(host) has been reported as a scam or malware site. Passwords or money could be stolen there. Lunera did not open the page.")
  }

  private var words: (String, String) {
    switch failure.kind {
    case .offline: return (s.t("Keine Internetverbindung", "No internet connection"), "")
    case .notFound: return (s.t("Seite nicht gefunden", "Page not found"),
                            s.t("Zu dieser Adresse gibt es keinen Server.", "There is no server at this address."))
    case .insecure: return (s.t("Keine sichere Verbindung", "No secure connection"),
                            s.t("Das Zertifikat dieser Seite ist ungültig. Lunera hat sie nicht geladen.",
                                "This page’s certificate is not valid. Lunera did not load it."))
    case .danger: return (s.t("Gefährliche Seite", "Dangerous page"), danger)
    case .other: return (s.t("Seite lädt nicht", "Page does not load"),
                         s.t("Der Server antwortet nicht.", "The server does not respond."))
    }
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(words.0).typo(.title, .semibold).foregroundStyle(p.text)
      if !stop { Text(Address.display(failure.url)).typo(.body).foregroundStyle(p.text2).lineLimit(2) }
      if !words.1.isEmpty { Text(words.1).typo(.body).foregroundStyle(p.text2).fixedSize(horizontal: false, vertical: true) }
      Button { if stop { tab.goBack() } else { tab.reload() } } label: {
        Text(stop ? s.t("Zurück", "Back") : s.t("Erneut versuchen", "Try again")).typo(.body, .semibold)
          .padding(.horizontal, 16).frame(minHeight: 44)
          .modifier(Strong(shape: RoundedRectangle(cornerRadius: 10, style: .continuous)))
      }
      .buttonStyle(.plain)
      .padding(.top, 12)
      .accessibilityIdentifier("fehler-weiter")
      if stop { plain(s.t("Trotzdem öffnen", "Open anyway")) { tab.openDanger(failure.url) } }
      if failure.kind == .insecure, tab.canTrust(failure.url) {
        if more {
          Text(s.t("Öffne die Seite nur, wenn das Gerät dir gehört, etwa ein Router oder Server zu Hause. Sonst kann jemand mitlesen, was du eingibst.",
                   "Only open this page if the device is yours, such as a router or server at home. Otherwise someone may read what you enter."))
            .typo(.body).foregroundStyle(p.danger).fixedSize(horizontal: false, vertical: true).padding(.top, 8)
          plain(s.t("Trotzdem öffnen", "Open anyway")) { tab.openAnyway(failure.url) }
        } else {
          plain(s.t("Erweitert", "Advanced")) { more = true }
        }
      }
    }
    .padding(24).padding(.leading, side)
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    .background(p.bg)
  }
}

// Nur Verknuepfungen, das Suchfeld steht immer in der Leiste.
struct StartScreen: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var store: Store
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  @Environment(\.corner) private var corner
  let phone: Bool
  // Breite der Seitenleiste, die darueber schwebt.
  var side: CGFloat = 0
  // Das Feld liegt oben darueber.
  var top: CGFloat = 0
  let bottom: CGFloat
  var searching = false
  @State private var draft: Draft?
  // Von der Tastatur bis sie ganz weg ist.
  @State private var typing = false
  @State private var still = Still()

  // iOS nimmt der Seite mit der Tastatur unten kurz ein Stueck weg. Dann bleibt das alte Mass, sonst springen die Kacheln.
  struct Still: Equatable {
    var size = CGSize.zero, bottom: CGFloat = 0

    func holds(_ new: CGSize, _ foot: CGFloat) -> Bool {
      new.width == size.width && foot == bottom && new.height < size.height && size.height - new.height <= 40
    }
  }

  private struct Draft: Identifiable {
    let id = UUID()
    var mark: Bookmark?
  }

  var body: some View {
    GeometryReader { g in
      let hold = searching || typing
      let size = hold && still.holds(g.size, bottom) ? still.size : g.size
      ZStack {
        // Im Querformat laeuft der Hintergrund bis zu den Seiten des Bildschirms.
        Group {
          switch s.backdrop {
          case .stripes: Stripes(bar: bottom > 16 && !apart(size) ? bottom : nil)
          case .stars: Stars()
          case .waves: Waves()
          case .plain: Color.clear
          }
        }
        .ignoresSafeArea(.container, edges: .horizontal)
        ScrollView {
          if phone { middle(size) } else { wide(size) }
        }
        .scrollBounceBehavior(.basedOnSize)
      }
      .frame(width: size.width, height: size.height)
      .onAppear { still = Still(size: g.size, bottom: bottom) }
      .onChange(of: g.size) { if !(hold && still.holds($0, bottom)) { still = Still(size: $0, bottom: bottom) } }
      .onChange(of: bottom) { still = Still(size: g.size, bottom: $0) }
      .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)) { _ in typing = true }
      .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardDidHideNotification)) { _ in
        typing = false
        still = Still(size: g.size, bottom: bottom)
      }
    }
    .task(id: browser.isPrivate ? [] : store.shortcuts.map(\.url)) {
      if !browser.isPrivate { browser.icons.want(store.shortcuts.map(\.url)) }
    }
    .sheet(item: $draft) { d in
      BookmarkEditor(bookmark: d.mark, heading: d.mark == nil ? s.t("Verknüpfung hinzufügen", "Add shortcut") : s.t("Verknüpfung bearbeiten", "Edit shortcut")) { store.saveShortcut($0) }
        .data(browser).environment(\.palette, p).tint(p.accent)
    }
  }

  // iPhone: Die Kacheln stehen in der Mitte.
  private func middle(_ size: CGSize) -> some View {
    let fit = size.width > size.height ? 6 : 4
    let room: CGFloat = max(200, min(620, size.width - 32))
    let cell: CGFloat = min(88, room / CGFloat(fit) - 4)
    let begin: CGFloat = top == 0 ? 0 : top + 8
    return VStack(spacing: 0) {
      Color.clear.frame(minHeight: max(size.height * 0.08, begin))
      centered(fit, cell)
      if browser.isPrivate { secret.padding(.horizontal, 24).padding(.top, 16) }
      // Fester Abstand, damit stehen die Kacheln etwas ueber der Mitte.
      Color.clear.frame(height: 24)
      Color.clear
    }
    .padding(.bottom, bottom)
    .frame(maxWidth: .infinity, minHeight: size.height)
  }

  // Auf hellen Sternen braucht kleine Schrift die volle Textfarbe.
  private var ink: Color { s.backdrop == .stars ? p.text : p.text2 }

  // Kurve in der linken Ecke: Ab dieser Breite haben Leiste und Bogen nebeneinander Platz.
  private func apart(_ size: CGSize) -> Bool { corner == .left && size.width >= 984 }

  private var secret: some View {
    Text(s.t("Verlauf, Cookies und Eingaben aus privaten Tabs werden beim Schließen gelöscht. Downloads und Lesezeichen bleiben.",
             "History, cookies and form entries from private tabs are deleted when you close them. Downloads and bookmarks stay."))
      .typo(.body).foregroundStyle(ink).multilineTextAlignment(.center)
      .fixedSize(horizontal: false, vertical: true)
      .frame(maxWidth: 520)
  }

  private func wide(_ size: CGSize) -> some View {
    let room: CGFloat = max(200, min(620, size.width - 32 - 2 * side))
    let head: CGFloat = size.height > 420 ? 0.26 : 0.2
    let fit = max(2, min(6, Int(room / 92)))
    let cell: CGFloat = min(104, room / CGFloat(fit) - 8)
    return VStack(spacing: 24) {
      centered(fit, cell, gap: 8)
      if browser.isPrivate { secret }
    }
    .frame(maxWidth: room)
    .padding(.horizontal, 16)
    .padding(.top, size.height * head)
    .padding(.bottom, bottom)
    .frame(maxWidth: .infinity, minHeight: size.height, alignment: .top)
  }

  // Reihen fuer count Verknuepfungen und das Plus dahinter.
  nonisolated static func rows(_ count: Int, _ fit: Int) -> [Range<Int>] {
    stride(from: 0, through: count, by: fit).map { $0..<min($0 + fit, count + 1) }
  }

  // Auch die letzte, unvollstaendige Reihe steht mittig.
  private func centered(_ fit: Int, _ cell: CGFloat, gap: CGFloat = 4) -> some View {
    let marks = store.shortcuts
    let rows = StartScreen.rows(marks.count, fit)
    return VStack(spacing: 8) {
      ForEach(rows, id: \.lowerBound) { row in
        GlassGroup(spacing: 0) {
          HStack(alignment: .top, spacing: gap) {
            ForEach(marks[row.clamped(to: 0..<marks.count)]) { b in tile(b).frame(width: cell) }
            if row.upperBound > marks.count { adder.frame(width: cell) }
          }
        }
      }
    }
  }

  private var adder: some View {
    Button { draft = Draft() } label: {
      face(s.t("Hinzufügen", "Add")) { Icon("plus", size: 24).foregroundStyle(p.text2) }
    }
    .buttonStyle(Press(quiet: glassy))
    .accessibilityLabel(s.t("Verknüpfung hinzufügen", "Add shortcut"))
    .accessibilityIdentifier("neue-verknuepfung")
  }

  private func face<C: View>(_ name: String, @ViewBuilder content: () -> C) -> some View {
    let side: CGFloat = Pad.on ? 60 : 48
    return VStack(spacing: 8) {
      content()
        .frame(width: side, height: side)
        .glass(RoundedRectangle(cornerRadius: Pad.on ? 16 : 10, style: .continuous), tint: p.field.opacity(GlassTint.tile(p, clear: true)), fallback: p.field, clear: true)
      Text(name).typo(.meta).foregroundStyle(ink).lineLimit(1)
    }
    .padding(.vertical, 8)
    .frame(maxWidth: .infinity)
    .contentShape(Rectangle())
  }

  private func tile(_ b: Bookmark) -> some View {
    let name = Address.title(b.title, b.url)
    return Button { browser.open(b.url) } label: {
      face(name) { SiteIcon(url: b.url, size: Pad.on ? 32 : 26) }
    }
    .buttonStyle(Press(quiet: glassy))
    .accessibilityLabel(name)
    .accessibilityIdentifier("verknuepfung")
    .contextMenu {
      Button(s.t("Bearbeiten …", "Edit …")) { draft = Draft(mark: b) }
      Button(s.t("Entfernen", "Remove"), role: .destructive) { store.removeShortcut(b.id) }
    }
  }
}

// iPhone: Das Feld faehrt mit der Tastatur aus der Leiste hoch, steht direkt ueber ihr und faehrt beim Schliessen zurueck.
struct SearchLift: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.barSize) private var size
  @Environment(\.accessibilityReduceMotion) private var still
  let tab: Tab, on: Bool, close: () -> Void
  @State private var up = false
  @State private var rows = 0
  // Oberkante der Tastatur im Fenster.
  @State private var keys: CGFloat?

  // Dieselbe Feder, mit der iOS die Tastatur bewegt.
  private static let glide = Animation.interpolatingSpring(mass: 3, stiffness: 1000, damping: 110, initialVelocity: 0)

  // Platz links und rechts neben dem Feld in der Leiste und sein Abstand vom Rand des Bildschirms.
  private func home(_ width: CGFloat) -> (left: CGFloat, right: CGFloat, below: CGFloat) {
    let plus = tab.url != nil && !size.narrow
    let edge = Browser.edge
    if s.fieldTop { return (12, 12, 0) }
    if s.barLook == .curve {
      let k = Kurve(size)
      return (k.leading, plus ? 152 : 104, edge + k.bottom)
    }
    let gap: CGFloat = size.narrow ? 6 : 10, rim: CGFloat = size.narrow ? 10 : 16
    // Die Leiste ist hoechstens 640 breit und steht mittig.
    let side: CGFloat = max(rim, (width - 640) / 2)
    return (side + size.tall + gap, side + size.tall + gap + (plus ? 50 : 0), edge + size.bottom + (size.tall - 46) / 2)
  }

  private func top(_ note: Notification) -> CGFloat? {
    guard let f = note.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect,
          let window = Browser.window else { return nil }
    let r = window.convert(f, from: window.screen.coordinateSpace)
    return r.height > 0 && r.minY < window.bounds.height - 1 ? r.minY : nil
  }

  // Platz unter dem Feld. Steht die Adresse oben, bleibt es dort.
  private func foot(_ all: CGRect, _ rest: CGFloat) -> CGFloat {
    if s.fieldTop { return 0 }
    guard let keys else { return rest }
    return max(all.maxY - keys + 8, 8)
  }

  private func room(_ all: CGRect, _ below: CGFloat) -> CGFloat {
    guard s.fieldTop else { return all.height - below - 8 }
    let end: CGFloat = keys ?? all.maxY
    return end - all.minY - 14
  }

  var body: some View {
    let open = up && on
    let shape = RoundedRectangle(cornerRadius: 20, style: .continuous)
    let list: CGFloat = rows == 0 ? 0 : CGFloat(rows) * 52 + 12
    GeometryReader { g in
      let all = g.frame(in: .global), rest = home(g.size.width)
      // Steht die Adresse oben, bleibt das Feld dort und die Vorschlaege klappen nach unten auf.
      let above = s.fieldTop
      let below: CGFloat = foot(all, rest.below)
      let high: CGFloat = open ? max(46, min(46 + list, room(all, below))) : 46
      ZStack(alignment: above ? .top : .bottom) {
        Color.black.opacity(open ? 0.2 : 0).ignoresSafeArea().allowsHitTesting(false)
        Color.clear.contentShape(Rectangle()).ignoresSafeArea().onTapGesture(perform: close).accessibilityHidden(true)
        SearchScreen(tab: tab, inline: true, low: !above, rows: { rows = $0 }, close: close)
          .frame(height: high)
          .clipShape(shape)
          .modifier(BarGlass(shape: shape, cover: .sheet))
          .opacity(open ? 1 : 0)
          .animation(.easeOut(duration: open ? 0.12 : 0.3), value: open)
          .frame(maxWidth: open ? 640 : max(640, g.size.width))
          .padding(.leading, open ? 12 : rest.left).padding(.trailing, open ? 12 : rest.right)
          .padding(.top, above ? 6 : 0).padding(.bottom, below)
      }
      .frame(width: g.size.width, height: g.size.height, alignment: above ? .top : .bottom)
      .animation(.easeOut(duration: 0.18), value: rows)
      .animation(still ? nil : SearchLift.glide, value: open)
      .animation(SearchLift.glide, value: keys)
    }
    .ignoresSafeArea(.all, edges: .bottom)
    .allowsHitTesting(on)
    .accessibilityHidden(!on)
    .accessibilityAction(.escape, close)
    .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillChangeFrameNotification)) { keys = top($0) }
    .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)) { _ in keys = nil }
    .onAppear { up = true }
    .onChange(of: on) { if !$0 { UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil) } }
  }
}

struct SearchScreen: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var store: Store
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  let tab: Tab, close: () -> Void
  let filled: (Bool) -> Void
  // Als schwebendes Feld auf dem iPad. low: Es liegt ueber der Tastatur, die Vorschlaege stehen darueber.
  let inline: Bool, low: Bool
  let rows: (Int) -> Void
  @State private var text = ""
  @State private var original = ""
  @State private var hits: [Store.Hit] = []
  @State private var copied = false
  @StateObject private var tips = Tips()

  init(tab: Tab, filled: @escaping (Bool) -> Void = { _ in }, inline: Bool = false, low: Bool = false, rows: @escaping (Int) -> Void = { _ in }, close: @escaping () -> Void) {
    self.tab = tab
    self.filled = filled
    self.inline = inline
    self.low = low
    self.rows = rows
    self.close = close
    let u = tab.url?.absoluteString ?? ""
    _text = State(initialValue: u)
    _original = State(initialValue: u)
  }

  private var query: String { text.trimmingCharacters(in: .whitespacesAndNewlines) }
  private var offersCopied: Bool { copied && (query.isEmpty || text == original) }
  private var offersSearch: Bool { !query.isEmpty && text != original }

  // Erkennt nur, dass eine Adresse kopiert ist. Gelesen wird sie erst beim Antippen.
  private func lookForCopied() {
    let wanted: Set<UIPasteboard.DetectionPattern> = [.probableWebURL]
    UIPasteboard.general.detectPatterns(for: wanted) { result in
      let found = ((try? result.get()) ?? []).contains(.probableWebURL)
      DispatchQueue.main.async { copied = found }
    }
  }

  private func go(_ url: URL?) {
    guard let url else { return }
    close()
    browser.open(url)
  }

  private var slim: some View {
    HStack(spacing: 10) {
      Icon("search", size: 18).foregroundStyle(p.text2)
      AddressInput(text: $text, prompt: s.t("Suchen oder Adresse", "Search or address"), palette: p, cancel: close) { go(Address.resolve(text)) }
      Button { if text.isEmpty { close() } else { text = "" } } label: {
        Icon("x", size: 18).foregroundStyle(p.text2).frame(width: 44, height: 44).contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityLabel(text.isEmpty ? s.t("Abbrechen", "Cancel") : s.t("Eingabe löschen", "Clear text"))
      .accessibilityIdentifier(text.isEmpty ? "abbrechen" : "leeren")
    }
    .padding(.leading, 14)
    .frame(height: 46)
  }

  var body: some View {
    Group {
      if inline {
        ZStack(alignment: low ? .bottom : .top) {
          results.padding(low ? .bottom : .top, 46)
          slim
        }
      } else {
        VStack(spacing: 0) {
          wide
          results
        }
        .background(p.bg.ignoresSafeArea())
      }
    }
    .onAppear(perform: lookForCopied)
    .onChange(of: text) { t in
      hits = t == original ? [] : store.suggestions(t)
      tips.ask(t, on: s.suggest && !tab.isPrivate && t != original)
      filled(!query.isEmpty && t != original)
    }
    .onChange(of: rowCount) { rows($0) }
  }

  private var rowCount: Int {
    var n = hits.count + tips.words.count
    if offersCopied { n += 1 }
    if offersSearch { n += 1 }
    return n
  }

  private var wide: some View {
    HStack(spacing: 4) {
      HStack(spacing: 10) {
        Icon("search", size: 18).foregroundStyle(glassy ? p.text2 : p.text3)
        AddressInput(text: $text, prompt: s.t("Suchen oder Adresse", "Search or address"), palette: p, cancel: close) { go(Address.resolve(text)) }
        if !text.isEmpty {
          Button { text = "" } label: {
            Icon("x", size: 18).foregroundStyle(p.text2).frame(width: 36, height: 44).contentShape(Rectangle())
          }
          .accessibilityLabel(s.t("Eingabe löschen", "Clear text"))
          .accessibilityIdentifier("leeren")
        }
      }
      .padding(.leading, 14)
      .padding(.trailing, 4)
      .frame(height: 50)
      .glass(RoundedRectangle(cornerRadius: 14, style: .continuous), tint: p.field.opacity(GlassTint.tile(p)), fallback: p.field, interactive: false)
      Button(action: close) {
        Text(s.t("Abbrechen", "Cancel")).typo(.body, .medium).foregroundStyle(p.text)
          .padding(.horizontal, 8).frame(minHeight: 44).contentShape(Rectangle())
      }
      .buttonStyle(.plain)
    }
    .padding(.leading, 12).padding(.trailing, 4).padding(.vertical, 8)
    .modifier(WindowCorner())
  }

  private var results: some View {
    ScrollView {
      LazyVStack(spacing: 0) {
        if offersCopied {
          Button { go(Address.pick(from: UIPasteboard.general.string ?? UIPasteboard.general.url?.absoluteString ?? "")) } label: {
            HStack(spacing: 12) {
              Icon("copy", size: 20).foregroundStyle(p.text2).frame(width: 22)
              Text(s.t("Kopierte Adresse öffnen", "Open copied address")).typo(.body).foregroundStyle(p.text)
              Spacer(minLength: 0)
            }
            .padding(.horizontal, 12).frame(minHeight: 52).contentShape(Rectangle())
          }
          .buttonStyle(Press())
        }
        if offersSearch {
          Button { go(Address.search(query)) } label: {
            HStack(spacing: 12) {
              Icon("search", size: 20).foregroundStyle(p.text2).frame(width: 22)
              VStack(alignment: .leading, spacing: 2) {
                Text(query).typo(.body).foregroundStyle(p.text).lineLimit(1)
                Text(s.t("Mit \(s.engine.name) suchen", "Search with \(s.engine.name)")).typo(.meta).foregroundStyle(p.text2)
              }
              Spacer(minLength: 0)
            }
            .padding(.horizontal, 12).frame(minHeight: 52).contentShape(Rectangle())
          }
          .buttonStyle(Press())
          .accessibilityIdentifier("suche-start")
        }
        ForEach(tips.words, id: \.self) { word in
          Button { go(Address.search(word)) } label: {
            HStack(spacing: 12) {
              Icon("search", size: 20).foregroundStyle(p.text2).frame(width: 22)
              Text(word).typo(.body).foregroundStyle(p.text).lineLimit(1)
              Spacer(minLength: 0)
            }
            .padding(.horizontal, 12).frame(minHeight: 52).contentShape(Rectangle())
          }
          .buttonStyle(Press())
          .accessibilityIdentifier("vorschlag")
        }
        ForEach(hits) { h in
          Button { go(h.url) } label: {
            SiteRow(url: h.url, title: Address.title(h.title, h.url), detail: Address.display(h.url))
          }
          .buttonStyle(Press())
        }
      }
      .padding(.horizontal, 8).padding(.top, inline ? 4 : 0)
    }
    // Ueber der Tastatur wuerde das Schieben der Liste sie sonst zuklappen.
    .scrollDismissesKeyboard(inline ? .never : .interactively)
  }
}

// iOS faerbt die Uhrzeit nach dem Grund darunter. Hinter einem offenen Blatt ist er beim Wechsel auf Hell zu dunkel,
// die Uhrzeit bliebe weiss. Kurz aufgehellt wird sie schwarz und bleibt es danach.
private struct ClockLight: ViewModifier {
  @Environment(\.colorScheme) private var scheme
  let on: Bool
  @State private var lit = false
  @State private var turn = 0

  func body(content: Content) -> some View {
    content
      .overlay { Color.white.opacity(lit ? 0.45 : 0).ignoresSafeArea().allowsHitTesting(false).accessibilityHidden(true) }
      .onChange(of: scheme) { now in
        let mine = turn + 1, bright = on && now == .light
        turn = mine
        lit = bright
        guard bright else { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
          if turn == mine { withAnimation(.easeOut(duration: 0.5)) { lit = false } }
        }
      }
  }
}
