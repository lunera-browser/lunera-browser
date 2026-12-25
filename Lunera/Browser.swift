import SwiftUI
import UIKit
import WebKit

@MainActor
final class Browser: ObservableObject {
  static let liveLimit = 8
  static let desktopAgent = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Safari/605.1.15"

  let settings: Settings
  let store: Store
  let blocker = Blocker()
  let icons: SiteIcons
  let downloads: Downloads
  let previews: Previews
  let safety: Safety
  let news: News
  private let dataStore: WKWebsiteDataStore
  static let privateID = "#privat"
  // Lebt nur, solange private Tabs offen sind, und wird nie gespeichert.
  private var privateStore: WKWebsiteDataStore?
  // Ausnahmen vom Werbeblocker aus privaten Tabs. Auch die gebauten Regeln liegen auf dem Geraet, deshalb stehen sie dort nicht drin.
  @Published private(set) var privateHosts: Set<String> = []
  private var lastSpace: String
  private var profiles: [UUID: WKWebsiteDataStore] = [:]
  private var warm: WKWebView?
  private let watcher = PageWatcher()

  @Published private(set) var spaces: [Space]
  @Published private(set) var tabs: [Tab] = []
  @Published private(set) var spaceID: String {
    didSet { if spaceID != Browser.privateID { lastSpace = spaceID } }
  }
  @Published private var selected: [String: UUID] = [:]

  struct Closed: Identifiable {
    let id = UUID()
    let items: [(tab: Tab, at: Int)]
    let space: String, selected: UUID?
    // Startseite, die nur als Ersatz fuer den letzten Tab entstand.
    let blank: UUID?
  }
  @Published private(set) var closed: Closed?

  init(settings: Settings, store: Store, icons: SiteIcons, previews: Previews, dataStore: WKWebsiteDataStore, defaults: UserDefaults) {
    safety = Safety(directory: store.directory, defaults: defaults)
    news = News(defaults: defaults)
    self.settings = settings
    self.store = store
    self.icons = icons
    self.previews = previews
    self.dataStore = dataStore
    downloads = Downloads(store: store, settings: settings)
    let s = store.loadSession()
    var list = s?.spaces ?? []
    if list.isEmpty { list = [Space(id: Space.homeID, icon: "home")] }
    spaces = list
    let begin = list.contains { $0.id == s?.current } ? s!.current : list[0].id
    lastSpace = begin
    spaceID = begin
    selected = s?.selected ?? [:]
    tabs = (s?.tabs ?? []).map { r in
      Tab(browser: self, id: r.id, url: r.url, title: r.title, space: list.contains { $0.id == r.space } ? r.space : list[0].id)
    }
    watcher.browser = self
    _ = Keys.shared
    _ = Shots.shared
    Marks.add("Start")
    ensureTab()
    tidy()
    refreshBlocker(reload: false)
    Task { @MainActor [weak self] in
      try? await Task.sleep(nanoseconds: 300_000_000)
      self?.warmUp()
      try? await Task.sleep(nanoseconds: 60_000_000_000)
      self?.warm = nil
    }
    // Welche Seite gerade Ton macht, meldet WebKit nicht von selbst.
    Task { @MainActor [weak self] in
      while true {
        try? await Task.sleep(nanoseconds: 1_000_000_000)
        guard let self else { return }
        if UIApplication.shared.applicationState == .active { self.tabs.forEach { $0.listen() } }
      }
    }
  }

  // Warnliste und neue Fassungen. Nur in der echten App, nicht in Tests.
  func watch() {
    Task { @MainActor [weak self] in
      try? await Task.sleep(nanoseconds: 20_000_000_000)
      while true {
        guard let self else { return }
        if UIApplication.shared.applicationState == .active {
          if self.settings.warn { await self.safety.refresh() }
          if self.settings.news { await self.news.refresh() }
        }
        try? await Task.sleep(nanoseconds: 600_000_000_000)
      }
    }
  }

  // Startet die WebKit-Prozesse, solange noch die Startseite steht.
  private func warmUp() {
    guard warm == nil, tabs.allSatisfy({ $0.view == nil }) else { return }
    let c = WKWebViewConfiguration()
    c.websiteDataStore = dataStore
    let w = WKWebView(frame: .zero, configuration: c)
    w.loadHTMLString("", baseURL: nil)
    warm = w
  }

  // MARK: Tabs

  var spaceTabs: [Tab] { tabs(in: spaceID) }
  func tabs(in id: String) -> [Tab] { tabs.filter { $0.space == id } }

  var current: Tab? {
    let list = spaceTabs
    return list.first { $0.id == selected[spaceID] } ?? list.last
  }

  private func ensureTab() {
    if tabs(in: Browser.privateID).isEmpty {
      privateStore = nil
      if !privateHosts.isEmpty { privateHosts = [] }
      if isPrivate { spaceID = lastSpace }
    }
    if spaceTabs.isEmpty {
      let t = Tab(browser: self, space: spaceID)
      tabs.append(t)
      selected[spaceID] = t.id
    }
    current?.activate()
    trim(Browser.liveLimit)
  }

  func select(_ tab: Tab) {
    spaceID = tab.space
    selected[tab.space] = tab.id
    ensureTab()
    persist()
  }

  // Fuer Knoepfe: Zuerst wechselt die Ansicht, eine schlafende Seite wacht einen Moment spaeter auf. Das haelt sonst alles kurz an.
  func show(_ tab: Tab) {
    spaceID = tab.space
    selected[tab.space] = tab.id
    settle()
  }

  func show(space id: String) {
    guard spaces.contains(where: { $0.id == id }) else { return }
    spaceID = id
    settle()
  }

  private func settle() {
    guard let t = current, t.view == nil, t.url != nil else {
      ensureTab()
      persist()
      return
    }
    Task { [weak self, weak t] in
      try? await Task.sleep(nanoseconds: 160_000_000)
      guard let self, let t, self.current === t else { return }
      self.ensureTab()
      self.persist()
    }
  }

  // iPhone: Steht schon ein leerer Tab offen, reicht der. Auf dem iPad oeffnet jeder Druck auf Plus einen weiteren.
  private func reuse(in space: String) -> Bool {
    #if targetEnvironment(macCatalyst)
    return false
    #else
    guard !Pad.on, let t = tabs(in: space).last(where: { $0.url == nil }) else { return false }
    select(t)
    return true
    #endif
  }

  func newTab(_ url: URL? = nil) {
    if url == nil, reuse(in: spaceID) { return }
    let t = Tab(browser: self, url: url, space: spaceID)
    tabs.append(t)
    select(t)
  }

  var isPrivate: Bool { spaceID == Browser.privateID }
  var palette: Palette {
    var p: Palette = isPrivate ? .privat : .of(settings.tint)
    p.glass = settings.glass
    return p
  }
  var spaceName: String { isPrivate ? settings.t("Privat", "Private") : name(space) }

  // Noch kein eigener Space angelegt: nichts zum Umschalten.
  var bare: Bool { spaces == [Space(id: Space.homeID, icon: "home")] && stops.count == 1 }
  // Alle Spaces der Reihe nach. Private Tabs gehoeren nicht dazu.
  var stops: [String] { spaces.map(\.id) }
  var hasPrivate: Bool { !tabs(in: Browser.privateID).isEmpty }

  func stopName(_ id: String) -> String { spaces.first { $0.id == id }.map(name) ?? "" }

  func addTab() { if isPrivate { newPrivateTab() } else { newTab() } }

  func newPrivateTab() {
    if reuse(in: Browser.privateID) { return }
    let t = Tab(browser: self, space: Browser.privateID)
    tabs.append(t)
    select(t)
  }

  func togglePrivate() { select(space: isPrivate ? lastSpace : Browser.privateID) }

  func closePrivate() {
    let gone = tabs(in: Browser.privateID)
    gone.forEach { $0.sleep() }
    tabs.removeAll { $0.space == Browser.privateID }
    selected[Browser.privateID] = nil
    ensureTab()
    tidy()
    persist()
  }

  // Oeffnet ausserhalb der privaten Tabs.
  func newNormalTab(_ url: URL? = nil) {
    if isPrivate { spaceID = lastSpace }
    newTab(url)
  }

  @discardableResult
  func insertTab(after tab: Tab, url: URL? = nil, private secret: Bool = false) -> Tab {
    let t = Tab(browser: self, url: url, title: "", space: secret ? Browser.privateID : tab.space)
    let i = tabs.firstIndex { $0 === tab } ?? tabs.count - 1
    tabs.insert(t, at: i + 1)
    persist()
    return t
  }

  func close(_ tab: Tab, undo: Bool = true) {
    let list = tabs(in: tab.space)
    let at = tabs.firstIndex { $0 === tab } ?? 0, chosen = selected[tab.space]
    if selected[tab.space] == tab.id, let i = list.firstIndex(where: { $0 === tab }) {
      let next: Tab? = list.first { $0 === tab.opener } ?? (i + 1 < list.count ? list[i + 1] : i > 0 ? list[i - 1] : nil)
      selected[tab.space] = next?.id
    }
    tab.sleep()
    tabs.removeAll { $0 === tab }
    ensureTab()
    if undo { remember([(tab, at)], space: tab.space, selected: chosen, emptied: list.count == 1) }
    tidy()
    persist()
  }

  func closeOthers(than tab: Tab) {
    let chosen = selected[tab.space]
    selected[tab.space] = tab.id
    let gone = tabs.enumerated().filter { $0.element.space == tab.space && $0.element !== tab }.map { (tab: $0.element, at: $0.offset) }
    gone.forEach { $0.tab.sleep() }
    tabs.removeAll { $0.space == tab.space && $0 !== tab }
    ensureTab()
    remember(gone, space: tab.space, selected: chosen, emptied: false)
    tidy()
    persist()
  }

  // So lange laesst sich ein geschlossener Tab zurueckholen, in Sekunden.
  static var undoTime: Double = 7

  private func remember(_ items: [(tab: Tab, at: Int)], space: String, selected: UUID?, emptied: Bool) {
    guard space != Browser.privateID, items.contains(where: { $0.tab.url != nil }) else { return }
    let left = tabs(in: space)
    let c = Closed(items: items, space: space, selected: selected, blank: emptied && left.count == 1 ? left[0].id : nil)
    closed = c
    Task { [weak self] in
      try? await Task.sleep(nanoseconds: UInt64(Browser.undoTime * 1_000_000_000))
      guard let self, self.closed?.id == c.id else { return }
      self.closed = nil
      self.tidy()
    }
  }

  // Vorschaubilder geschlossener Tabs entfernen, sobald sie nicht mehr zurueckgeholt werden koennen.
  private func tidy(without gone: [UUID] = []) {
    previews.keep(Set(tabs.map(\.id) + (closed?.items.map(\.tab.id) ?? [])).subtracting(gone))
  }

  func undoClose() {
    guard let c = closed else { return }
    closed = nil
    if let b = c.blank { tabs.removeAll { $0.id == b && $0.url == nil } }
    let there = spaces.contains { $0.id == c.space }
    for (tab, at) in c.items {
      if !there { tab.space = lastSpace }
      tabs.insert(tab, at: min(at, tabs.count))
    }
    if there, let s = c.selected { selected[c.space] = s }
    ensureTab()
    persist()
  }

  func move(_ tab: Tab, to space: String) {
    guard tab.space != space else { return }
    let old = tab.space
    if selected[old] == tab.id { selected[old] = nil }
    objectWillChange.send()
    if cookies(for: old) !== cookies(for: space) { tab.sleep() }
    tab.space = space
    ensureTab()
    persist()
  }

  func trim(_ limit: Int) {
    let live = tabs.filter { $0.view != nil && $0 !== current }.sorted { $0.lastUsed > $1.lastUsed }
    live.dropFirst(max(0, limit - 1)).forEach { $0.rest() }
  }

  func open(_ url: URL) {
    if let t = current { t.open(url) } else { newTab(url) }
  }

  // MARK: Spaces

  var space: Space { spaces.first { $0.id == spaceID } ?? spaces[0] }

  func name(_ s: Space) -> String {
    !s.name.isEmpty ? s.name : s.id == Space.homeID ? settings.t("Persönlich", "Personal") : "Space"
  }

  func select(space id: String) {
    guard spaces.contains(where: { $0.id == id }) || (id == Browser.privateID && hasPrivate) else { return }
    spaceID = id
    ensureTab()
    persist()
  }

  // Wer schon mehr hat, behaelt sie alle.
  static let spaceLimit = 20
  var roomForSpace: Bool { spaces.count < Browser.spaceLimit }

  func save(_ s: Space) {
    if let i = spaces.firstIndex(where: { $0.id == s.id }) {
      spaces[i] = s
      persist()
    } else if roomForSpace {
      spaces.append(s)
      select(space: s.id)
    }
  }

  func neighbour(of s: Space) -> Space? {
    guard let i = spaces.firstIndex(where: { $0.id == s.id }), spaces.count > 1 else { return nil }
    return i > 0 ? spaces[i - 1] : spaces[1]
  }

  func delete(_ s: Space) {
    guard let target = neighbour(of: s) else { return }
    let foreign = cookies(for: s.id) !== cookies(for: target.id)
    let moved = tabs.filter { $0.space == s.id }
    moved.forEach {
      if foreign { $0.sleep() }
      $0.space = target.id
    }
    selected[s.id] = nil
    spaces.removeAll { $0.id == s.id }
    if let key = s.profile { discard(key) }
    if foreign { tidy(without: moved.map(\.id)) }
    if lastSpace == s.id { lastSpace = target.id }
    if spaceID == s.id { spaceID = target.id }
    ensureTab()
    persist()
  }

  // MARK: Werbeblocker

  func refreshBlocker(reload: Bool) {
    blocker.rebuild(settings) { [weak self] in
      guard let self else { return }
      self.tabs.forEach { $0.fitRules() }
      if reload { self.current?.reload() }
    }
  }

  func applyPageText() { tabs.compactMap(\.view).forEach(watcher.resize) }

  func isAllowed(_ url: URL?, in tab: Tab) -> Bool {
    guard let h = BlockRules.cleanHost(url?.host) else { return false }
    return settings.allowedHosts.contains(h) || (tab.isPrivate && privateHosts.contains(h))
  }

  // Gilt wie eine gespeicherte Ausnahme auch fuer Unterseiten wie m.example.org.
  func isSpared(_ url: URL?, in tab: Tab) -> Bool {
    guard tab.isPrivate, !privateHosts.isEmpty, let h = BlockRules.cleanHost(url?.host) else { return false }
    return privateHosts.contains { h == $0 || h.hasSuffix("." + $0) }
  }

  func setAllowed(_ on: Bool, for url: URL?, in tab: Tab) {
    guard let h = BlockRules.cleanHost(url?.host) else { return }
    if tab.isPrivate {
      if on { privateHosts.insert(h) } else { privateHosts.remove(h) }
      if on || !settings.allowedHosts.contains(h) {
        tabs.filter(\.isPrivate).forEach { $0.fitRules() }
        tab.reload()
        return
      }
    }
    settings.allowedHosts.removeAll { $0 == h }
    if on { settings.allowedHosts.append(h) }
    refreshBlocker(reload: true)
  }

  // MARK: Ausnahmen fuer Zertifikate, nur bis Lunera beendet wird

  @Published private(set) var trusted: [String: Data] = [:]

  static func host(_ u: URL) -> String? {
    guard u.scheme?.lowercased() == "https", let h = u.host?.lowercased() else { return nil }
    return "\(h):\(u.port ?? 443)"
  }

  func trust(_ host: String, _ certificate: Data) { trusted[host] = certificate }

  func isSecure(_ u: URL?) -> Bool {
    guard let u, let h = Browser.host(u) else { return false }
    return trusted[h] == nil
  }

  // MARK: Web

  private func cookies(for space: String) -> WKWebsiteDataStore {
    if space == Browser.privateID {
      let s = privateStore ?? .nonPersistent()
      privateStore = s
      return s
    }
    guard let key = spaces.first(where: { $0.id == space })?.profile else { return dataStore }
    if let s = profiles[key] { return s }
    var s = dataStore
    if !dataStore.isPersistent {
      s = .nonPersistent()
    } else if #available(iOS 17.0, *) {
      s = WKWebsiteDataStore(forIdentifier: key)
    }
    profiles[key] = s
    return s
  }

  static var canSplit: Bool { if #available(iOS 17.0, *) { return true } else { return false } }

  // Anmeldungen eines geloeschten Space entfernen, sobald keine Seite sie mehr benutzt.
  private func discard(_ key: UUID) {
    let old = profiles.removeValue(forKey: key)
    old?.removeData(ofTypes: WKWebsiteDataStore.allWebsiteDataTypes(), modifiedSince: .distantPast) {}
    guard dataStore.isPersistent, #available(iOS 17.0, *) else { return }
    Task {
      try? await Task.sleep(nanoseconds: 3_000_000_000)
      WKWebsiteDataStore.remove(forIdentifier: key) { _ in }
    }
  }

  func makeConfiguration(for space: String) -> WKWebViewConfiguration {
    let c = WKWebViewConfiguration()
    c.websiteDataStore = cookies(for: space)
    c.allowsInlineMediaPlayback = true
    c.ignoresViewportScaleLimits = true
    let major = UIDevice.current.systemVersion.split(separator: ".").prefix(2).joined(separator: ".")
    #if targetEnvironment(macCatalyst)
    c.applicationNameForUserAgent = "Version/26.0 Safari/605.1.15"
    #else
    c.applicationNameForUserAgent = "Version/\(major) Mobile/15E148 Safari/604.1"
    #endif
    equip(c.userContentController)
    return c
  }

  private func equip(_ c: WKUserContentController) {
    blocker.attach(to: c)
    watcher.install(on: c)
  }

  // Ein neues Fenster teilt sich die Regeln sonst mit seiner Ursprungsseite. Eine private Ausnahme wuerde dort mitgelten.
  func separate(_ c: WKWebViewConfiguration) {
    let own = WKUserContentController()
    equip(own)
    c.userContentController = own
  }

  struct Trash: OptionSet {
    let rawValue: Int
    static let history = Trash(rawValue: 1), cookies = Trash(rawValue: 2), cache = Trash(rawValue: 4), downloads = Trash(rawValue: 8)
  }

  static let cacheTypes: Set<String> = [WKWebsiteDataTypeDiskCache, WKWebsiteDataTypeMemoryCache, WKWebsiteDataTypeFetchCache]

  // since ist leer fuer den gesamten Zeitraum.
  func clear(_ what: Trash, since: Date?, done: @escaping () -> Void) {
    if what.contains(.history) { store.clearHistory(since: since) }
    // Symbole und Bilder der Tabs verraten besuchte Seiten. Sie entstehen von selbst neu.
    if !what.isDisjoint(with: [.history, .cache]) {
      icons.clear()
      previews.clear()
    }
    if what.contains(.downloads) { downloads.forget(since: since) }
    var types: Set<String> = []
    if what.contains(.cache) { types.formUnion(Browser.cacheTypes) }
    if what.contains(.cookies) { types.formUnion(WKWebsiteDataStore.allWebsiteDataTypes().subtracting(Browser.cacheTypes)) }
    guard !types.isEmpty else { return done() }
    let all = [dataStore] + spaces.filter { $0.profile != nil }.map { cookies(for: $0.id) } + (privateStore.map { [$0] } ?? [])
    let group = DispatchGroup()
    for d in all {
      group.enter()
      d.removeData(ofTypes: types, modifiedSince: since ?? .distantPast) { group.leave() }
    }
    group.notify(queue: .main) { MainActor.assumeIsolated { done() } }
  }

  // MARK: Sitzung

  func persist() {
    let kept = tabs.filter { !$0.isPrivate }.map(\.record)
    store.saveSession(Session(spaces: spaces, tabs: kept, current: lastSpace, selected: selected.filter { $0.key != Browser.privateID }))
  }

  // MARK: Systemdialoge

  // Freier Rand unten am Bildschirm, unabhaengig von der Tastatur.
  static var edge: CGFloat { window?.safeAreaInsets.bottom ?? 0 }

  static var window: UIWindow? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    let windows = scenes.flatMap(\.windows)
    return windows.first { $0.isKeyWindow } ?? windows.first
  }

  static func topController() -> UIViewController? {
    let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
    let window = scenes.flatMap(\.windows).first { $0.isKeyWindow } ?? scenes.first?.windows.first
    var c = window?.rootViewController
    while let n = c?.presentedViewController, !n.isBeingDismissed { c = n }
    // Auch waehrend etwas schliesst, nimmt iOS keinen neuen Dialog an.
    return c is UIAlertController || c?.presentedViewController != nil ? nil : c
  }

  // Wartet bis zu 30 s auf einen freien Platz fuer einen Dialog.
  static func freeController() async -> UIViewController? {
    for _ in 0..<120 {
      if let c = topController() { return c }
      try? await Task.sleep(nanoseconds: 250_000_000)
    }
    return nil
  }

  func share(_ url: URL) {
    guard let top = Browser.topController() else { return }
    let a = UIActivityViewController(activityItems: [url], applicationActivities: nil)
    if let place = a.popoverPresentationController {
      place.sourceView = top.view
      place.sourceRect = CGRect(x: top.view.bounds.midX, y: top.view.bounds.midY, width: 0, height: 0)
      place.permittedArrowDirections = []
    }
    top.present(a, animated: true)
  }

  func askExternal(_ url: URL, from host: String) {
    guard let top = Browser.topController() else { return }
    let a = UIAlertController(
      title: settings.t("In anderer App öffnen?", "Open in another app?"),
      message: settings.t("\(host) möchte eine andere App öffnen.", "\(host) wants to open another app."),
      preferredStyle: .alert)
    a.addAction(UIAlertAction(title: settings.t("Abbrechen", "Cancel"), style: .cancel))
    a.addAction(UIAlertAction(title: settings.t("Öffnen", "Open"), style: .default) { _ in UIApplication.shared.open(url) })
    top.present(a, animated: true)
  }
}

// Meldet Eingaben auf Webseiten, damit Tabs mit angefangenem Text wach bleiben. Der Text selbst bleibt auf der Seite.
@MainActor
final class PageWatcher: NSObject, WKScriptMessageHandler {
  private static let world = WKContentWorld.world(name: "lunera")
  private static let script = """
  (() => {
    let last = 0;
    document.addEventListener('touchstart', e => {
      const i = e.target.closest && e.target.closest('img');
      webkit.messageHandlers.lunera.postMessage({ image: i ? i.currentSrc || i.src : '' });
    }, { capture: true, passive: true });
    addEventListener('input', e => {
      if (!e.isTrusted || Date.now() - last < 1000) return;
      last = Date.now();
      webkit.messageHandlers.lunera.postMessage({ typed: true });
    }, true);
    if (window !== window.top) return;
    // Meldet, wenn die Seite oben oder unten eine andere Farbe bekommt.
    let key = '', kept = false, looked = 0, busy = 0, timer = 0, seen = 0, until = 0;
    // Die Farbe gilt nur, wenn sie sicher ist: deckend, ohne Bild, Verlauf oder Durchsicht darueber. Sonst entscheidet allein das Bild.
    const row = y => {
      let all = '', plain = true, first = null;
      for (const x of [0.02, 0.25, 0.5, 0.75, 0.98]) {
        let ground = '', e = document.elementFromPoint(innerWidth * x, y);
        for (; e; e = e.parentElement) {
          const c = getComputedStyle(e), b = c.backgroundColor;
          all += b + c.opacity;
          if (c.opacity !== '1' || c.filter !== 'none' || c.mixBlendMode !== 'normal') plain = false;
          if (ground) continue;
          if (c.backgroundImage !== 'none') { all += c.backgroundImage.slice(0, 80); plain = false; }
          if (/^(img|video|canvas|iframe|svg|object|embed)$/i.test(e.tagName) || e.shadowRoot) plain = false;
          if (b.startsWith('rgb(')) ground = b;
          else if (b !== 'rgba(0, 0, 0, 0)') plain = false;
        }
        if (first === null) first = ground;
        if (ground !== first) plain = false;
        all += '|';
      }
      return { all, color: plain && first ? first : '' };
    };
    // Manche Seiten passen genau in den freien Platz, ihr Dokument ist aber etwas hoeher. Unter dem Inhalt malt es dann nur seinen Grund, oft Weiss.
    // Sagt, ob es so eine Seite ist. Hinter der Leiste ist dann nichts zu sehen.
    const rest = () => {
      const doc = document.scrollingElement, body = document.body, edge = innerHeight;
      if (!doc || !body || (window.visualViewport && visualViewport.scale > 1.01)) return false;
      const more = doc.scrollHeight - edge;
      if (more < 1 || more > 200) return false;
      // Verschoben ist nicht mehr zu sehen, was vorher unter dem Rand lag. Es gilt weiter, was oben galt.
      if (scrollY > 1) return kept;
      // Viele Elemente anzusehen kostet Zeit, deshalb hoechstens zweimal je Sekunde.
      const now = Date.now();
      if (now - looked < 500) { until = Math.max(until, now + 300); return kept; }
      looked = now;
      let left = 3000, low = 0;
      const words = (n, cut) => {
        for (const t of n.childNodes) {
          if (t.nodeType !== 3 || !t.data.trim()) continue;
          const r = document.createRange();
          r.selectNodeContents(t);
          for (const b of r.getClientRects()) low = Math.max(low, Math.min(b.bottom, cut));
        }
      };
      const free = e => {
        for (const n of e.children) {
          if (--left < 0) return false;
          const c = getComputedStyle(n);
          if (c.display === 'none' || c.opacity === '0') continue;
          const r = n.getBoundingClientRect();
          if (c.visibility === 'visible') {
            const paints = r.width >= 1 && r.height >= 1 && (!/^rgba\\(.*, 0\\)$|^transparent$/.test(c.backgroundColor) || c.backgroundImage !== 'none' || c.boxShadow !== 'none' || parseFloat(c.borderBottomWidth) > 0
              || /^(img|svg|canvas|video|iframe|input|textarea|select|button|object|embed)$/i.test(n.tagName) || n.shadowRoot);
            if (paints) low = Math.max(low, r.bottom);
            words(n, c.overflowY === 'visible' ? Infinity : r.bottom);
            if (low > edge + 2) return false;
          }
          // Was ein Behaelter abschneidet, ist darunter nicht zu sehen.
          if (c.overflowY !== 'visible' && r.bottom <= edge + 2) continue;
          if (!free(n)) return false;
        }
        return true;
      };
      words(body, Infinity);
      return low <= edge + 2 && free(body) && low >= edge - 2;
    };
    // Seiten mit viewport-fit=cover reichen bis zum Bildschirmrand, die Leiste ist ihre sichere Zone.
    // Liegt trotzdem etwas Bedienbares oder Text laenger dahinter, meldet es die Seite und bekommt wieder die normale Hoehe.
    let said = null, zone = 0, full = 0, bad = 0, born = 0, told = 0, there = false;
    globalThis.luneraZone = (z, h) => { zone = z; full = h; bad = 0; born = told = Date.now(); there = false; ride(); };
    const wants = () => {
      const m = document.querySelectorAll('meta[name="viewport" i]');
      return m.length > 0 && /viewport-fit\\s*=\\s*cover/i.test(m[m.length - 1].content);
    };
    const hit = (x, y) => {
      let e = document.elementFromPoint(x, y);
      while (e && e.shadowRoot) {
        const n = e.shadowRoot.elementFromPoint(x, y);
        if (!n || n === e) break;
        e = n;
      }
      return e;
    };
    // Sagt, ob etwas hinter der Leiste bleibt, auch wenn man alles darunter hochschiebt.
    // Bei Text zaehlt auch, was sich in e selbst schieben laesst. Ein Feld bleibt dagegen stehen, wenn man seinen Text schiebt.
    const held = (e, low, own) => {
      let over = low - (innerHeight - zone);
      for (let n = e; n && n !== document.documentElement; n = n.parentElement || (n.getRootNode().host || null)) {
        const c = getComputedStyle(n);
        if ((own || n !== e) && n !== document.body && /auto|scroll/.test(c.overflowY)) over -= c.flexDirection === 'column-reverse' ? -n.scrollTop : n.scrollHeight - n.clientHeight - n.scrollTop;
        if (over <= 2) return false;
        if (c.position === 'fixed' || (c.position === 'sticky' && c.bottom !== 'auto')) return true;
      }
      const doc = document.scrollingElement, html = getComputedStyle(document.documentElement).overflowY, body = getComputedStyle(document.body).overflowY;
      const still = /hidden|clip/.test(html) || (html === 'visible' && /hidden|clip/.test(body));
      return over - (still ? 0 : doc.scrollHeight - innerHeight - scrollY) > 2;
    };
    const stuck = (e, x, top, hand) => {
      const tool = e.closest('input,textarea,select,button,a[href],label,summary,iframe,video,audio,[role=button],[role=link],[role=textbox],[role=tab],[onclick],[contenteditable]:not([contenteditable=false])')
        || ((e.tagName.includes('-') && !e.shadowRoot) || (hand && getComputedStyle(e).cursor === 'pointer') ? e : null);
      if (tool) {
        const r = tool.getBoundingClientRect();
        // Was weit genug ueber die Leiste ragt, laesst sich dort bedienen. In fremde Rahmen ist nicht hineinzusehen, sie zaehlen immer.
        const blind = tool.tagName === 'IFRAME' || (tool.tagName.includes('-') && !tool.shadowRoot && !tool.childElementCount);
        if ((blind || r.top > innerHeight - zone - 44) && held(tool, r.bottom, false)) return true;
      }
      let low = 0;
      for (const t of e.childNodes) {
        if (t.nodeType !== 3 || !t.data.trim()) continue;
        const r = document.createRange();
        r.selectNodeContents(t);
        for (const b of r.getClientRects()) if (b.bottom > top && b.top < innerHeight && b.left <= x + 16 && b.right >= x - 16) low = Math.max(low, b.bottom);
      }
      return low > 0 && held(e, low, true);
    };
    // Das Feld, in das gerade getippt werden kann.
    const field = () => {
      let e = document.activeElement;
      while (e && e.shadowRoot && e.shadowRoot.activeElement) e = e.shadowRoot.activeElement;
      return e && (e.isContentEditable || /^(input|textarea)$/i.test(e.tagName)) ? e : null;
    };
    const tight = () => {
      const view = window.visualViewport;
      // Schiebt die App ein Feld ueber die Tastatur, wird auch innerHeight kleiner. Dann zaehlt die ganze Hoehe.
      const whole = field() ? Math.max(innerHeight, full) : innerHeight;
      // Vergroessert oder mit offener Tastatur rueckt iOS die Seite selbst zurecht. Der Fokus allein sagt nichts, die Tastatur kann trotzdem zu sein.
      if (!document.body || (view && (view.scale > 1.01 || view.height < whole - 100))) return false;
      if (Math.abs(innerHeight - full) > 3) {
        until = Math.max(until, Date.now() + 300);
        return Date.now() - born > 1500;
      }
      const top = innerHeight - zone + 6;
      // Eingabefelder auch dann, wenn etwas Durchsichtiges darueber liegt.
      for (const e of document.querySelectorAll('input:not([type=hidden]),textarea,select,[contenteditable]:not([contenteditable=false])')) {
        const r = e.getBoundingClientRect();
        if (r.width > 1 && r.height > 1 && r.bottom > top && r.top < innerHeight && r.right > 0 && r.left < innerWidth && getComputedStyle(e).visibility === 'visible' && held(e, r.bottom, false)) return true;
      }
      // Manche Seiten setzen den Zeiger fuer alles, dann sagt er nichts.
      const hand = getComputedStyle(document.body).cursor !== 'pointer';
      for (let y = top; y < innerHeight - 2; y += 14) for (let x = 8; x < innerWidth; x += 16) {
        const e = hit(x, y);
        if (e && stuck(e, x, top, hand)) return true;
      }
      return false;
    };
    // Kennt die Seite den Abstand zur Leiste schon? WebKit reicht ihn getrennt nach, auf langsamen Geraeten erst nach Sekunden.
    const reached = () => {
      if (Math.abs(innerHeight - full) > 3) return false;
      const p = document.createElement('i');
      p.style.cssText = 'all:initial!important;display:block!important;position:fixed!important;top:0!important;width:0!important;height:env(safe-area-inset-bottom)!important;visibility:hidden!important';
      document.documentElement.append(p);
      const h = p.getBoundingClientRect().height;
      p.remove();
      return h >= zone - 2;
    };
    const fits = () => {
      const w = wants();
      // Vor dem Inhalt steht noch nicht fest, was die Seite will.
      if (w !== said && (w || document.body)) {
        said = w;
        webkit.messageHandlers.lunera.postMessage({ cover: w });
      }
      if (!zone) return;
      if (!tight()) { bad = 0; return; }
      const now = Date.now();
      if (!bad) bad = now;
      // Vorher ist kein Urteil moeglich. Kommt der Abstand gar nicht an, gilt es trotzdem.
      if (!there) {
        // Verkleinert gezeigte Seiten haben immer eine andere Hoehe, dort lohnt kein Warten.
        there = (window.visualViewport && visualViewport.scale < 0.99) || reached();
        if (!there && now - told < 8000) { until = Math.max(until, now + 300); return; }
        there = true;
        bad = now;
      }
      // Kurz nach dem Laden kann der Abstand zur Leiste noch unterwegs sein.
      if (now - bad < (now - born < 3000 ? 1200 : 450)) { until = Math.max(until, now + 300); return; }
      zone = 0;
      webkit.messageHandlers.lunera.postMessage({ tight: true, seen: [now - told, innerHeight, full, scrollY].map(Math.round).join(' ') });
    };
    // Nur wenn die Seite ganz unten steht, ist die unterste sichtbare Zeile auch ihre letzte.
    const atEnd = () => {
      const zoomed = window.visualViewport && visualViewport.scale > 1.01;
      if (zoomed) return false;
      return kept ? scrollY <= 1 : document.scrollingElement.scrollHeight - innerHeight - scrollY <= 1;
    };
    const check = () => {
      timer = 0;
      if (document.hidden) return;
      const before = seen;
      seen = Date.now();
      busy = seen - before < 700 ? busy + 1 : 0;
      fits();
      if (innerHeight > 20) {
        kept = rest();
        const foot = row(innerHeight - 3), now = row(1).all + '/' + foot.all + '/' + kept;
        if (now !== key) {
          key = now;
          webkit.messageHandlers.lunera.postMessage({ painted: document.scrollingElement && atEnd() ? foot.color : '', bare: kept });
        }
      }
      if (seen < until) kick();
    };
    const kick = () => { if (!timer) timer = setTimeout(check, Math.max(0, (busy > 10 ? 500 : 150) - (Date.now() - seen))); };
    // Uebergaenge aendern die Farbe, ohne dass sich an der Seite etwas aendert.
    const ride = () => { until = Date.now() + 1000; kick(); };
    new MutationObserver(kick).observe(document, { subtree: true, childList: true, attributes: true, attributeFilter: ['class', 'style', 'hidden', 'open', 'data-theme', 'data-mode', 'data-color-mode', 'data-color-scheme', 'data-bs-theme'] });
    for (const n of ['load', 'transitionrun', 'transitionend', 'animationstart', 'animationend']) document.addEventListener(n, ride, { capture: true, passive: true });
    for (const n of ['load', 'pageshow', 'popstate', 'resize']) addEventListener(n, ride, { passive: true });
    document.addEventListener('scroll', () => { if (kept || zone) kick(); }, { capture: true, passive: true });
    document.addEventListener('touchend', ride, { capture: true, passive: true });
    document.addEventListener('focusout', () => { born = Date.now(); ride(); }, true);
    // iOS schiebt ein Feld ueber die Tastatur, bevor sie ihre volle Hoehe hat. Was danach noch verdeckt ist, kommt hier hinterher.
    let turn = 0, chosen = 0, tall = 0, start = null;
    // Anfang der Seite. visualViewport hinkt beim Schieben hinterher und passt dann nicht zu den Massen der Felder.
    const begin = () => {
      const root = document.documentElement, look = getComputedStyle(root);
      return look.position === 'fixed' ? null : root.getBoundingClientRect().top - (parseFloat(look.marginTop) || 0);
    };
    // Haengt das Feld am Fenster statt an der Seite?
    const pinned = e => {
      for (; e && e !== document.documentElement; e = e.assignedSlot || e.parentElement || (e.getRootNode() || {}).host) if (getComputedStyle(e).position === 'fixed') return e;
      return null;
    };
    // Knoepfe unter dem Feld im selben Kasten, etwa zum Senden, gehoeren dazu.
    const lowest = (r, box) => {
      let low = r.bottom;
      if (box) for (const b of Array.from(box.querySelectorAll('button,select,[role=button],input:not([type=hidden])')).slice(0, 60)) {
        const n = b.getBoundingClientRect();
        if (n.width > 1 && n.height > 1 && n.bottom > low && n.bottom - r.bottom < 120 && getComputedStyle(b).visibility === 'visible') low = n.bottom;
      }
      return low;
    };
    const lift = () => {
      const v = window.visualViewport;
      // Solange WebKit die Tastatur nicht eingerechnet hat, stellt sich manche Seite noch selbst um. Kommt nichts, geht es spaeter ohne.
      tall = Math.max(tall, innerHeight);
      if (v && Date.now() - chosen < 1450 && v.height > tall - 60) return;
      const e = field();
      if (!v || !e || v.scale > 1.01) return;
      const r = e.getBoundingClientRect();
      const zero = begin() || 0, box = pinned(e);
      if (r.width > 1) webkit.messageHandlers.lunera.postMessage({ lift: turn, high: r.top - zero, low: lowest(r, box) - zero, pinned: !!box, start: Date.now() - chosen < 6000 ? start : null, seen: [r.bottom, zero, v.offsetTop, v.height, innerHeight].map(Math.round).join(' ') });
    };
    let lifts = [];
    const raise = () => { lifts.forEach(clearTimeout); lifts = [350, 900, 1500, 2300, 3200, 4100].map(t => setTimeout(lift, t)); };
    document.addEventListener('focusin', () => { turn++; chosen = Date.now(); tall = innerHeight; start = begin(); raise(); }, true);
    document.addEventListener('input', raise, true);
    // Geht die Tastatur zu, meldet WebKit das oft nur hier. Ohne neue Pruefung bliebe der Rand, wie er mit Tastatur war.
    if (window.visualViewport) visualViewport.addEventListener('resize', () => { raise(); ride(); });
    addEventListener('pageshow', e => { if (e.persisted) { key = ''; said = null; zone = 0; ride(); } });
    document.addEventListener('visibilitychange', ride);
    ride();
  })();
  """
  weak var browser: Browser?

  private func sizing(_ t: PageText) -> String {
    let style = "document.documentElement.style"
    return t == .normal ? "\(style).removeProperty('-webkit-text-size-adjust')"
      : "\(style).setProperty('-webkit-text-size-adjust', '\(t.rawValue)%', 'important')"
  }

  func install(on c: WKUserContentController) {
    c.add(self, contentWorld: PageWatcher.world, name: "lunera")
    scripts(on: c)
  }

  // Hoehe der Leiste und der ganzen Flaeche, damit die Seite nachsehen kann, ob dahinter etwas liegt.
  static func tell(_ w: WKWebView, zone: CGFloat, height: CGFloat) {
    w.evaluateJavaScript("globalThis.luneraZone && luneraZone(\(Double(zone)), \(Double(height)))", in: nil, in: world)
  }

  func resize(_ w: WKWebView) {
    guard let browser else { return }
    scripts(on: w.configuration.userContentController)
    w.evaluateJavaScript(sizing(browser.settings.pageText), in: nil, in: PageWatcher.world)
  }

  private func scripts(on c: WKUserContentController) {
    c.removeAllUserScripts()
    if let t = browser?.settings.pageText, t != .normal {
      c.addUserScript(WKUserScript(source: sizing(t), injectionTime: .atDocumentStart, forMainFrameOnly: false, in: PageWatcher.world))
    }
    c.addUserScript(WKUserScript(source: PageWatcher.script, injectionTime: .atDocumentStart, forMainFrameOnly: false, in: PageWatcher.world))
  }

  func userContentController(_ c: WKUserContentController, didReceive message: WKScriptMessage) {
    guard let body = message.body as? [String: Any], let w = message.webView,
          let tab = browser?.tabs.first(where: { $0.view === w }) else { return }
    if body["typed"] != nil { tab.typed = true }
    if message.frameInfo.isMainFrame, let c = body["painted"] as? String { tab.repainted(c, bare: body["bare"] as? Bool ?? false) }
    if message.frameInfo.isMainFrame, let on = body["cover"] as? Bool { tab.cover(on, host: message.frameInfo.securityOrigin.host) }
    if message.frameInfo.isMainFrame, body["tight"] != nil {
      #if DEBUG
      Demo.note("Volle Hoehe weg: \(body["seen"] as? String ?? "")")
      #endif
      tab.uncover(message.frameInfo.securityOrigin.host)
    }
    if message.frameInfo.isMainFrame, let turn = body["lift"] as? Int, let high = body["high"] as? Double, let low = body["low"] as? Double {
      #if DEBUG
      Demo.note("Seite \(body["seen"] as? String ?? "")")
      #endif
      tab.lift(turn, high: high, low: low, pinned: body["pinned"] as? Bool ?? false, start: body["start"] as? Double)
    }
    if let i = body["image"] as? String { tab.touchedImage = i.count < 100_000 ? URL(string: i) : nil }
  }
}
