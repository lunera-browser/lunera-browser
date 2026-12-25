import Combine
import CryptoKit
import SwiftUI
import UIKit
import WebKit

struct LoadFailure: Equatable {
  enum Kind { case offline, notFound, insecure, danger, other }
  let url: URL, kind: Kind

  // Steht auf der Liste gefaehrlicher Seiten.
  init(danger url: URL) {
    self.url = url
    kind = .danger
  }

  init(url: URL, code: Int) {
    self.url = url
    switch code {
    case NSURLErrorNotConnectedToInternet, NSURLErrorNetworkConnectionLost, NSURLErrorDataNotAllowed, NSURLErrorInternationalRoamingOff:
      kind = .offline
    case NSURLErrorCannotFindHost, NSURLErrorDNSLookupFailed: kind = .notFound
    case NSURLErrorSecureConnectionFailed, NSURLErrorServerCertificateHasBadDate, NSURLErrorServerCertificateUntrusted,
      NSURLErrorServerCertificateHasUnknownRoot, NSURLErrorServerCertificateNotYetValid:
      kind = .insecure
    default: kind = .other
    }
  }
}

@MainActor
final class Tab: NSObject, ObservableObject, Identifiable {
  let id: UUID
  @Published var space: String
  @Published private(set) var url: URL?
  @Published private(set) var title: String
  @Published private(set) var loading = false
  @Published private(set) var progress = 0.0
  @Published private(set) var canGoBack = false
  @Published private(set) var canGoForward = false
  @Published private(set) var failure: LoadFailure? {
    didSet {
      // Von der Warnung fuehrt Zurueck immer weg, auch wenn WebKit davor nichts kennt.
      let stop = failure?.kind == .danger
      if stop || oldValue?.kind == .danger { canGoBack = stop || view?.canGoBack ?? false }
    }
  }
  // Es laeuft gerade hoerbarer Ton. Stummes und Videos ohne Ton zaehlen nicht.
  @Published private(set) var sounding = false
  // iPhone: Die Leisten sind beim Lesen weggeschoben.
  @Published private(set) var reading = false
  // Vom Werbeblocker auf dieser Seite aufgehaltene Anfragen. Null auch dann, wenn WebKit nichts dazu sagt.
  private(set) var blocked = 0
  // Auf dem iPad kommen Seiten wie am Computer.
  @Published private(set) var desktop = Pad.on

  var lastUsed = Date.distantPast
  var typed = false
  var touchedImage: URL?
  // Zuletzt gezeigte Zertifikate, damit eine Ausnahme nur fuer genau dieses gilt.
  private var certificates: [String: Data] = [:]
  private(set) var view: WKWebView?
  private var interaction: Any?
  private var watchers: [AnyCancellable] = []
  private var crown: Crown?
  private var glide = Glide()
  // Websites, die volle Hoehe wollen, aber etwas hinter der Leiste liegen lassen.
  private var tight: Set<String> = []
  // Website, fuer die die volle Hoehe zuletzt gefragt war, und ob die jetzige Seite sich schon gemeldet hat.
  private var covered: String?
  private var asked = false
  private var loads = 0
  // Zuletzt fuer die Tastatur geschoben, und das Feld, bei dem es nichts bringt.
  private struct Lifted {
    let turn: Int, at: Date, top: CGFloat, from: CGFloat, to: CGFloat
    // Danach war das Feld schon einmal frei.
    var worked = false
  }
  private var lifted: Lifted?
  private var stays: Int?
  // Einmal je Feld zurueckgenommen, weil die Seite sich nach dem Schieben selbst umgestellt hat.
  private var undone: (turn: Int, at: Date)?
  // Haengt das Feld am Fenster, geht die Seite nach der Tastatur dorthin zurueck, wo sie vor dem Schieben stand.
  private var parked: (from: CGFloat, to: CGFloat, size: CGFloat)?
  // Stand der Seite beim Antippen des ersten Feldes. WebKit schiebt oft schon, bevor die Tastatur gemeldet ist.
  private var begun: (turn: Int, at: CGFloat?)?
  // Zusaetzlicher Platz unter der Seite und der Rand, der damit gesetzt wurde.
  private var extra: CGFloat = 0
  private var padded: CGFloat?
  let dusk = Dusk()
  private var pending: URL?
  // Adresse der gezeigten Seite und der letzte Aufruf aus der App.
  private var home: URL?
  private var mine: WKNavigation?
  unowned let browser: Browser
  // Die Seite, die diesen Tab als Fenster geoeffnet hat. Beim Schliessen geht es dorthin zurueck.
  weak var opener: Tab?
  static let blank = URL(string: "about:blank")!

  init(browser: Browser, id: UUID = UUID(), url: URL? = nil, title: String = "", space: String) {
    self.browser = browser
    self.id = id
    self.url = url
    self.title = title
    self.space = space
  }

  var isPrivate: Bool { space == Browser.privateID }
  var record: TabRecord { TabRecord(id: id, url: url == Tab.blank ? nil : url, title: title, space: space) }

  // MARK: Ansicht

  func activate() {
    lastUsed = Date()
    showBars()
    crown?.look()
    dusk.look()
    guard view == nil, let url else { return }
    let w = attach(PageView(frame: .zero, configuration: browser.makeConfiguration(for: space)))
    if let interaction {
      w.interactionState = interaction
      self.interaction = nil
    } else {
      start(url)
    }
  }

  func adopt(_ configuration: WKWebViewConfiguration) -> WKWebView {
    lastUsed = Date()
    url = Tab.blank
    home = Tab.blank
    if isPrivate { browser.separate(configuration) }
    return attach(PageView(frame: .zero, configuration: configuration))
  }

  private func attach(_ w: WKWebView) -> WKWebView {
    w.navigationDelegate = self
    w.uiDelegate = self
    w.allowsBackForwardNavigationGestures = true
    w.isFindInteractionEnabled = true
    // Statt des Hakens laesst sich die Tastatur nach unten wegziehen.
    w.scrollView.keyboardDismissMode = .interactive
    if desktop { w.customUserAgent = Browser.desktopAgent }
    w.isOpaque = false
    w.backgroundColor = UIColor { $0.userInterfaceStyle == .dark ? Palette.of(.sturm).bgPair.dark.ui : .white }
    #if DEBUG
    w.isInspectable = true
    #endif
    #if !targetEnvironment(macCatalyst)
    let refresh = UIRefreshControl()
    refresh.addAction(UIAction { [weak self, weak refresh] _ in
      self?.reload()
      refresh?.endRefreshing()
    }, for: .valueChanged)
    w.scrollView.refreshControl = refresh
    #endif
    crown = Crown(w)
    crown?.painted = { [weak self] in self?.dusk.look() }
    dusk.touched = { [weak self] in self?.crown?.touched() }
    dusk.attach(w)
    view = w
    watchers = [
      w.publisher(for: \.isLoading).sink { [weak self] in self?.loading = $0 },
      w.publisher(for: \.estimatedProgress).sink { [weak self] in self?.progress = $0 },
      w.publisher(for: \.canGoBack).sink { [weak self] in self?.canGoBack = $0 },
      w.publisher(for: \.canGoForward).sink { [weak self] in self?.canGoForward = $0 },
      w.publisher(for: \.title).dropFirst().sink { [weak self] in self?.retitled($0) },
      w.publisher(for: \.url).dropFirst().sink { [weak self] in self?.moved(to: $0) },
      w.scrollView.publisher(for: \.contentOffset).dropFirst().sink { [weak self] _ in self?.scrolled() },
    ]
    // WebKit raeumt beim selben Ereignis seinen eigenen Platz weg, deshalb erst danach.
    let gone = NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification).receive(on: DispatchQueue.main)
    watchers.append(gone.sink { [weak self] _ in
      self?.lower()
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) { self?.level() }
    })
    let shut = NotificationCenter.default.publisher(for: UIResponder.keyboardDidHideNotification).receive(on: DispatchQueue.main)
    watchers.append(shut.sink { [weak self] _ in
      DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { self?.level() }
      self?.crown?.touched()
    })
    return w
  }

  // Nach unten lesen schiebt die Leisten weg, zurueckwischen holt sie wieder.
  private func scrolled() {
    guard let scroll = view?.scrollView else { return }
    // Wer selbst schiebt, bleibt dort.
    if scroll.isTracking || scroll.isDecelerating {
      parked = nil
      if let b = begun { begun = (turn: b.turn, at: nil) }
    }
    let on = browser.settings.hideBars && !Pad.on && !UIAccessibility.isVoiceOverRunning && !UIAccessibility.isSwitchControlRunning && failure == nil
    if !on { return showBars() }
    let top: CGFloat = -scroll.adjustedContentInset.top
    let end: CGFloat = scroll.contentSize.height + scroll.adjustedContentInset.bottom - scroll.bounds.height
    let hand = scroll.isTracking || scroll.isDecelerating
    let next = glide.step(scroll.contentOffset.y, top: top, end: end, hand: hand, hidden: reading)
    if next != reading { reading = next }
  }

  // Holt das Feld, in das getippt wird, ueber die Tastatur. Der Finger geht vor. turn zaehlt, wie oft ein Feld gewaehlt wurde.
  // high und low zaehlen ab dem Anfang der Seite, contentOffset sagt, wie viel davon oben hinausgeschoben ist.
  func lift(_ turn: Int, high: Double, low: Double, pinned: Bool, start: Double?) {
    guard let w = view, browser.current === self, let keys = Keys.shared.top(in: w) else { return }
    let scroll = w.scrollView
    guard !scroll.isTracking, !scroll.isDecelerating, !scroll.isZooming else { return }
    let zoom: CGFloat = scroll.zoomScale, now: CGFloat = scroll.contentOffset.y
    var above: CGFloat = scroll.adjustedContentInset.top
    if #available(iOS 26.0, *), GlassMode.on { above = w.obscuredContentInsets.top }
    let top: CGFloat = CGFloat(high) * zoom - now
    let bottom: CGFloat = CGFloat(low) * zoom - now
    let by: CGFloat = min(bottom + 8 - keys, top - above - 8)
    let end: CGFloat = scroll.contentSize.height + scroll.adjustedContentInset.bottom - scroll.bounds.height
    let hidden: Bool = bottom > keys + 1
    let size: CGFloat = scroll.contentSize.height
    if begun == nil { begun = (turn: turn, at: start.map { -CGFloat($0) * zoom - above }) }
    // Nur so weit, wie WebKit fuer die Tastatur schiebt. Alles andere war die Seite selbst.
    var first: CGFloat?
    if let b = begun, b.turn == turn, let at = b.at, now - at > 2, now - at < w.bounds.height - keys + 60 { first = at }
    // Hat WebKit das Feld allein freigeschoben, geht es nachher ebenso zurueck.
    if pinned, !hidden, lifted?.turn != turn, let first { parked = (from: first, to: now, size: parked?.size ?? size) }
    var animated = true
    #if DEBUG
    let edge: CGFloat = w.convert(CGPoint(x: 0, y: keys), to: nil).y
    Demo.note("Feld \(Int(bottom)), Tastatur \(Int(keys)), fehlt \(Int(by)), Stand \(Int(now)), Ende \(Int(end)), Kante \(Int(edge))")
    animated = Demo.glides
    #endif
    if let last = lifted, last.turn == turn {
      // So lange kann die letzte Bewegung noch laufen.
      if Date().timeIntervalSince(last.at) < 0.7 { return }
      if !hidden {
        lifted?.worked = true
        return
      }
      lifted = nil
      let went: CGFloat = last.to - last.from
      if abs(now - last.to) < 2 {
        // Ein Feld, das am Fenster haengt, liegt tiefer als erwartet: Die Seite hat es selbst umgesetzt und rechnet mit unserem Schieben.
        if pinned, top - (last.top - went) > 8, undone?.turn != turn {
          undone = (turn: turn, at: Date())
          parked = nil
          return giveBack(to: last.from)
        }
        // Die Seite haelt ihr Feld fest. Weiter zu schieben hilft nicht.
        if !last.worked, last.top - top < went / 2 { stays = turn }
      }
    }
    if let u = undone, u.turn == turn, Date().timeIntervalSince(u.at) < 0.5 { return }
    guard hidden, stays != turn, by > 4, by < w.bounds.height else { return }
    let to: CGFloat = now + by
    if to > end {
      let old: CGFloat = padded == scroll.contentInset.bottom ? extra : 0
      extra = old + to - end
      scroll.contentInset.bottom += to - end
      padded = scroll.contentInset.bottom
    }
    lifted = Lifted(turn: turn, at: Date(), top: top, from: now, to: to)
    if pinned {
      if let p = parked, abs(now - p.to) < 2 {
        parked = (from: p.from, to: to, size: p.size)
      } else {
        parked = (from: first ?? now, to: to, size: size)
      }
    } else {
      parked = nil
    }
    scroll.setContentOffset(CGPoint(x: scroll.contentOffset.x, y: to), animated: animated)
  }

  // Die Tastatur geht zu: Der zusaetzliche Platz unter der Seite verschwindet mit ihr.
  private func lower() {
    lifted = nil
    stays = nil
    undone = nil
    let back: CGFloat? = origin()
    parked = nil
    begun = nil
    if extra > 0 || back != nil { giveBack(to: back) }
  }

  // Nur wenn die Seite noch dort steht, wohin sie geschoben wurde, oder WebKit sie seitdem ans Ende gerueckt hat.
  private func origin() -> CGFloat? {
    // Ist die Seite gewachsen, steht unten Neues, etwa die eben gesendete Nachricht.
    guard let p = parked, let scroll = view?.scrollView, !scroll.isZooming, scroll.contentSize.height <= p.size + 1 else { return nil }
    let now: CGFloat = scroll.contentOffset.y
    let end: CGFloat = scroll.contentSize.height + scroll.adjustedContentInset.bottom - scroll.bounds.height
    return abs(now - p.to) < 2 || (now < p.to && abs(now - end) < 2) ? p.from : nil
  }

  // Raeumt WebKit seinen Platz fuer die Tastatur erst nach uns weg, bliebe die Seite zu weit oben stehen und darunter alles leer.
  private func level() {
    guard let w = view, browser.current === self, Keys.shared.top(in: w) == nil else { return }
    let scroll = w.scrollView
    guard !scroll.isTracking, !scroll.isDecelerating, !scroll.isZooming else { return }
    let edge: UIEdgeInsets = scroll.adjustedContentInset
    var low: CGFloat = edge.bottom
    // Nur der Platz einer ganzen Tastatur ist uebrig geblieben. Eine schmale Leiste von iOS steht zu Recht noch da.
    if #available(iOS 26.0, *), GlassMode.on, !reading, low - w.obscuredContentInsets.bottom > 100 { low = w.obscuredContentInsets.bottom }
    let end: CGFloat = max(-edge.top, scroll.contentSize.height + low - scroll.bounds.height)
    if scroll.contentOffset.y > end + 1 { scroll.setContentOffset(CGPoint(x: scroll.contentOffset.x, y: end), animated: false) }
  }

  // Nimmt den zusaetzlichen Platz weg, mit to geht es dabei zurueck an diese Stelle.
  private func giveBack(to: CGFloat? = nil) {
    let more: CGFloat = extra, mine = padded
    extra = 0
    padded = nil
    guard let scroll = view?.scrollView else { return }
    UIView.animate(withDuration: 0.25) {
      // Wurden die Raender inzwischen neu gesetzt, ist der Platz schon weg.
      if more > 0, scroll.contentInset.bottom == mine { scroll.contentInset.bottom -= more }
      let edge: UIEdgeInsets = scroll.adjustedContentInset
      let end: CGFloat = max(-edge.top, scroll.contentSize.height + edge.bottom - scroll.bounds.height)
      let want: CGFloat = min(to ?? scroll.contentOffset.y, end)
      if scroll.contentOffset.y != want { scroll.contentOffset.y = want }
    }
  }

  func showBars() {
    glide = Glide()
    if reading { reading = false }
  }

  // host kommt von der Seite selbst. page.url ist waehrend eines Aufrufs schon die naechste Adresse.
  func cover(_ on: Bool, host: String) {
    guard let page = view as? PageView else { return }
    let now = on && !tight.contains(host)
    asked = true
    covered = host
    if now, page.cover { page.again() } else { page.cover = now }
  }

  func uncover(_ host: String) {
    tight.insert(host)
    if host == covered { (view as? PageView)?.cover = false }
  }

  func repainted(_ foot: String?, bare: Bool) {
    #if DEBUG
    if ProcessInfo.processInfo.environment["LUNERA_TAKT"] != nil { Marks.add("Rand gemeldet \(foot ?? ""), leer \(bare)") }
    #endif
    crown?.follow(foot, bare: bare)
  }

  // Schlafen legen, ausser es laeuft Ton, eine Aufnahme oder es steht Text in einem Feld.
  func rest() {
    guard let w = view, !typed, w.cameraCaptureState == .none, w.microphoneCaptureState == .none else { return }
    w.requestMediaPlaybackState { [weak self] state in
      MainActor.assumeIsolated {
        guard let self, self.view === w, !self.typed, state != .playing, self.browser.current !== self else { return }
        self.sleep()
      }
    }
  }

  // Dafuer gibt es nichts Oeffentliches. WebKit weiss es aber und sagt es, sonst bleibt das Zeichen einfach weg.
  private static let playing = NSSelectorFromString("_isPlayingAudio")

  func listen() {
    var now = false
    if let w = view, w.responds(to: Tab.playing), let ask = w.method(for: Tab.playing) {
      typealias Ask = @convention(c) (AnyObject, Selector) -> Bool
      now = unsafeBitCast(ask, to: Ask.self)(w, Tab.playing)
    }
    if now != sounding { sounding = now }
  }

  func sleep() {
    guard let w = view else { return }
    if sounding { sounding = false }
    showBars()
    // Ohne geladene Seite gibt es nichts wiederherzustellen, dann zaehlt die Adresse.
    interaction = w.backForwardList.currentItem == nil ? nil : w.interactionState
    w.stopLoading()
    w.navigationDelegate = nil
    w.uiDelegate = nil
    w.removeFromSuperview()
    watchers = []
    crown = nil
    dusk.detach()
    view = nil
    home = nil
    mine = nil
    typed = false
    loading = false
  }

  private func retitled(_ t: String?) {
    guard let t, !t.isEmpty, t != title else { return }
    title = t
    if let page = home ?? url, !isPrivate { browser.store.retitle(page, t) }
    browser.persist()
  }

  // Zurueck zur gezeigten Seite, etwa nach einer Fehlerseite.
  private func settle() {
    if failure != nil { failure = nil }
    guard let home, url != home || title.isEmpty else { return }
    let name = view?.title ?? ""
    guard url != home || !name.isEmpty else { return }
    url = home
    title = name
    browser.persist()
  }

  // Diese Angabe ist nicht oeffentlich, ohne sie zaehlt w.url.
  private static let committed = NSSelectorFromString("_committedURL")

  private static func shown(_ w: WKWebView) -> URL? {
    guard w.responds(to: committed) else { return w.url }
    return w.perform(committed)?.takeUnretainedValue() as? URL ?? w.url
  }

  static func sameSite(_ a: URL?, _ b: URL?) -> Bool {
    guard let a, let b, let h = a.host?.lowercased(), !h.isEmpty else { return false }
    return h == b.host?.lowercased() && a.scheme?.lowercased() == b.scheme?.lowercased() && a.port == b.port
  }

  // WebKit nennt schon beim Laden die naechste Adresse.
  // Uebernommen wird sie mit dem Inhalt.
  private func moved(to u: URL?) {
    guard failure == nil else { return }
    let inPage = view?.isLoading == false
    guard let u, u != Tab.blank else {
      // Leeres Fenster ohne Aufruf.
      if inPage, home == Tab.blank, url != Tab.blank { url = Tab.blank }
      return
    }
    guard inPage || Tab.sameSite(u, home) else { return }
    home = u
    guard u != url else { return }
    url = u
    if inPage {
      crown?.look()
      dusk.look()
    }
    if inPage, !isPrivate { browser.store.visited(u, title: title) }
    browser.persist()
  }

  // MARK: Befehle

  func open(_ u: URL) {
    failure = nil
    title = ""
    url = u
    if view == nil {
      interaction = nil
      activate()
    } else {
      start(u)
    }
    browser.persist()
  }

  // Regeln des Werbeblockers passend zur Seite.
  func fitRules(for u: URL? = nil) {
    guard let w = view else { return }
    browser.blocker.attach(to: w.configuration.userContentController, spare: browser.isSpared(u ?? w.url ?? url, in: self))
  }

  // Nur private Ausnahmen haengen an der Seite, sonst passen die Regeln immer.
  private func refitRules(for u: URL? = nil) {
    if isPrivate, !browser.privateHosts.isEmpty { fitRules(for: u) }
  }

  private func start(_ u: URL) {
    pending = u
    loading = true
    Marks.add("Aufruf")
    browser.blocker.whenReady { [weak self] in
      guard let self, self.pending == u, let w = self.view else { return }
      self.pending = nil
      self.fitRules(for: u)
      Marks.add("Anfrage an WebKit")
      self.mine = w.load(URLRequest(url: u))
    }
  }

  func goBack() {
    // Eine gefaehrliche Seite wurde nie geladen. Darunter steht noch die davor.
    if failure?.kind == .danger { return retreat() }
    settle()
    view?.goBack()
  }

  func retreat() {
    failure = nil
    // Kam sie erst beim Neuladen auf die Liste, steht sie selbst noch darunter.
    if let w = view, browser.safety.warns(home ?? w.url), w.canGoBack { w.goBack(); return }
    if let w = view, let u = home, u != Tab.blank, w.backForwardList.currentItem != nil, !browser.safety.warns(u) {
      url = u
      title = w.title ?? ""
    } else {
      sleep()
      interaction = nil
      url = nil
      title = ""
    }
    browser.persist()
  }

  func goForward() {
    settle()
    view?.goForward()
  }

  func reload() {
    // Neu laden gibt der Website eine neue Gelegenheit fuer die volle Hoehe.
    tight.remove(view?.url?.host ?? "")
    if let f = failure {
      settle()
      start(f.url)
    } else if view?.url == nil, let url {
      start(url)
    } else {
      view?.reload()
    }
  }

  func canTrust(_ u: URL) -> Bool { Browser.host(u).map { certificates[$0] != nil } ?? false }

  func openAnyway(_ u: URL) {
    guard let h = Browser.host(u), let c = certificates[h] else { return }
    browser.trust(h, c)
    reload()
  }

  func openDanger(_ u: URL) {
    browser.safety.allow(u)
    reload()
  }

  func print() {
    guard let w = view else { return }
    let info = UIPrintInfo.printInfo()
    info.outputType = .general
    info.jobName = Address.title(title, url)
    let c = UIPrintInteractionController.shared
    c.printInfo = info
    let page = UIPrintPageRenderer()
    page.addPrintFormatter(w.viewPrintFormatter(), startingAtPageAt: 0)
    c.printPageRenderer = page
    if Pad.on, let top = Browser.topController()?.view {
      c.present(from: CGRect(x: top.bounds.midX, y: top.bounds.midY, width: 1, height: 1), in: top, animated: true, completionHandler: nil)
    } else {
      c.present(animated: true, completionHandler: nil)
    }
  }

  func stop() {
    pending = nil
    view?.stopLoading()
    loading = false
    if failure == nil { settle() }
  }

  func setDesktop(_ on: Bool) {
    desktop = on
    view?.customUserAgent = on ? Browser.desktopAgent : nil
    view?.reload()
  }

  func save(_ image: URL) {
    view?.startDownload(using: URLRequest(url: image)) { [weak self] d in
      guard let self else { return }
      self.browser.downloads.take(d, secret: self.isPrivate)
    }
  }

  func find() { view?.findInteraction?.presentFindNavigator(showingReplace: false) }

  private func halt(_ u: URL) {
    showBars()
    failure = LoadFailure(danger: u)
    url = u
    title = ""
    loading = false
    browser.persist()
  }

  private func failed(_ error: Error) {
    // Das Anhalten einer gefaehrlichen Seite meldet WebKit noch einmal als Fehler.
    if failure?.kind == .danger { return }
    let e = error as NSError
    if e.domain == "WebKitErrorDomain" && (e.code == 102 || e.code == 104 || e.code == 204) { return }
    if e.domain == NSURLErrorDomain && e.code == NSURLErrorCancelled { return }
    let u = (e.userInfo[NSURLErrorFailingURLErrorKey] as? URL) ?? url
    guard let u else { return }
    failure = LoadFailure(url: u, code: e.domain == NSURLErrorDomain ? e.code : 0)
    url = u
    title = ""
    loading = false
    browser.persist()
  }
}

// Entscheidet beim Schieben der Seite, ob die Leisten zu sehen sind.
struct Glide {
  static let away: CGFloat = 28, back: CGFloat = 14, room: CGFloat = 280
  private var turn: CGFloat?

  // hand: Die Seite wird gerade von Hand geschoben oder laeuft aus. Spruenge der Seite selbst zaehlen nicht.
  mutating func step(_ y: CGFloat, top: CGFloat, end: CGFloat, hand: Bool, hidden: Bool) -> Bool {
    // Ganz oben und ganz unten sind sie immer da.
    if y <= top + 1 || (hidden && y >= end - 1) {
      turn = nil
      return false
    }
    guard hand, let from = turn else {
      turn = y
      return hidden
    }
    if hidden {
      if y > from { turn = y } else if from - y >= Glide.back {
        turn = y
        return false
      }
      return true
    }
    if y < from { turn = y } else if y - from >= Glide.away, end - y >= Glide.room {
      turn = y
      return true
    }
    return false
  }
}

// MARK: - Navigation

extension Tab: WKNavigationDelegate {
  // Meldung von WebKit ueber jede aufgehaltene Anfrage. Sie steht nicht in der Anleitung von Apple. Faellt sie weg, fehlt nur die Zahl.
  @objc(_webView:contentRuleListWithIdentifier:performedAction:forURL:)
  func webView(_ w: WKWebView, ruleList: String, performed action: NSObject, for url: URL) {
    guard w === view, action.responds(to: NSSelectorFromString("blockedLoad")), action.value(forKey: "blockedLoad") as? Bool == true else { return }
    blocked += 1
  }

  func webView(_ w: WKWebView, decidePolicyFor action: WKNavigationAction, preferences: WKWebpagePreferences,
               decisionHandler: @escaping @MainActor @Sendable (WKNavigationActionPolicy, WKWebpagePreferences) -> Void) {
    #if targetEnvironment(macCatalyst)
    preferences.preferredContentMode = .desktop
    #else
    preferences.preferredContentMode = desktop ? .desktop : .mobile
    #endif
    guard let u = action.request.url, let scheme = u.scheme?.lowercased() else { return decisionHandler(.cancel, preferences) }
    if action.shouldPerformDownload { return decisionHandler(.download, preferences) }
    if ["http", "https", "about", "data", "blob"].contains(scheme) {
      if action.targetFrame?.isMainFrame == true {
        if browser.settings.warn, browser.safety.warns(u) {
          decisionHandler(.cancel, preferences)
          return halt(u)
        }
        refitRules(for: u)
      }
      return decisionHandler(.allow, preferences)
    }
    decisionHandler(.cancel, preferences)
    if scheme != "javascript", scheme != "file", action.navigationType == .linkActivated || action.targetFrame?.isMainFrame == true {
      browser.askExternal(u, from: Address.display(home ?? w.url))
    }
  }

  func webView(_ w: WKWebView, decidePolicyFor response: WKNavigationResponse,
               decisionHandler: @escaping @MainActor @Sendable (WKNavigationResponsePolicy) -> Void) {
    let attachment = (response.response as? HTTPURLResponse)?.value(forHTTPHeaderField: "Content-Disposition")?
      .lowercased().hasPrefix("attachment") ?? false
    let shown = response.canShowMIMEType && !attachment
    // Bricht der Aufruf eine andere Seite ab, haben deren Regeln die passenden inzwischen ersetzt.
    if shown, response.isForMainFrame { refitRules(for: response.response.url) }
    decisionHandler(shown ? .allow : .download)
  }

  func webView(_ w: WKWebView, navigationAction: WKNavigationAction, didBecome download: WKDownload) {
    browser.downloads.take(download, secret: isPrivate)
  }

  func webView(_ w: WKWebView, navigationResponse: WKNavigationResponse, didBecome download: WKDownload) {
    browser.downloads.take(download, secret: isPrivate)
  }

  func webView(_ w: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
    failure = nil
    Marks.add("WebKit laedt")
    if navigation !== mine { settle() }
  }

  func webView(_ w: WKWebView, didCommit navigation: WKNavigation!) {
    Marks.add("Inhalt da")
    typed = false
    certificates = [:]
    // Die neue Seite zaehlt ihre Felder wieder von vorn.
    lifted = nil
    stays = nil
    undone = nil
    parked = nil
    begun = nil
    // Innerhalb einer Website bleibt die Hoehe, bis die neue Seite sich meldet. Sonst springt sie bei jedem Laden.
    asked = false
    loads += 1
    blocked = 0
    showBars()
    let now = Tab.shown(w)
    if (now?.host ?? "") != covered { (w as? PageView)?.cover = false }
    crown?.begin(now)
    dusk.begin()
    guard let u = now else { return }
    home = u
    refitRules(for: u)
    // Eine andere Seite kann dieses Fenster leeren und selbst fuellen. Dann darf die alte Adresse nicht stehen bleiben.
    if u == Tab.blank {
      url = u
      title = w.title ?? ""
      return browser.persist()
    }
    if url != u { url = u }
    if let t = w.title, !t.isEmpty { title = t }
    if !isPrivate { browser.store.visited(u, title: title) }
    browser.persist()
  }

  func webView(_ w: WKWebView, didFinish navigation: WKNavigation!) {
    // Dateien wie PDF melden sich nie und brauchen die normale Hoehe. Schnelle Seiten melden sich erst kurz nach dem Laden.
    let mine = loads
    Task { [weak self, weak w] in
      try? await Task.sleep(nanoseconds: 700_000_000)
      if let self, self.loads == mine, !self.asked { (w as? PageView)?.cover = false }
    }
    crown?.look()
    dusk.look()
    if !isPrivate { browser.icons.fetch(from: w) }
    #if !targetEnvironment(macCatalyst)
    Task { [weak self] in
      try? await Task.sleep(nanoseconds: 700_000_000)
      if let self { self.browser.previews.capture(self) }
    }
    #endif
  }

  func webView(_ w: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
    // Die bisherige Seite steht weiter da.
    refitRules()
    failed(error)
  }
  func webView(_ w: WKWebView, didFail navigation: WKNavigation!, withError error: Error) { failed(error) }

  func webView(_ w: WKWebView, didReceive challenge: URLAuthenticationChallenge,
               completionHandler: @escaping @MainActor @Sendable (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
    let place = challenge.protectionSpace
    switch place.authenticationMethod {
    case NSURLAuthenticationMethodServerTrust:
      guard let trust = place.serverTrust, let chain = SecTrustCopyCertificateChain(trust) as? [SecCertificate], let leaf = chain.first else {
        return completionHandler(.performDefaultHandling, nil)
      }
      let mark = Data(SHA256.hash(data: SecCertificateCopyData(leaf) as Data)), host = "\(place.host.lowercased()):\(place.port)"
      certificates[host] = mark
      if browser.trusted[host] == mark { return completionHandler(.useCredential, URLCredential(trust: trust)) }
      completionHandler(.performDefaultHandling, nil)
    case NSURLAuthenticationMethodHTTPBasic, NSURLAuthenticationMethodHTTPDigest:
      signIn(challenge, completionHandler)
    default:
      completionHandler(.performDefaultHandling, nil)
    }
  }

  private func signIn(_ challenge: URLAuthenticationChallenge,
                      _ done: @escaping @MainActor @Sendable (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
    let s = browser.settings, place = challenge.protectionSpace
    var lines: [String] = []
    if challenge.previousFailureCount > 0 { lines.append(s.t("Name oder Passwort stimmt nicht.", "Name or password is wrong.")) }
    if !place.receivesCredentialSecurely { lines.append(s.t("Die Verbindung ist nicht verschlüsselt. Andere im Netz können das Passwort mitlesen.", "The connection is not encrypted. Others on the network can read the password.")) }
    let a = UIAlertController(title: s.t("Anmelden bei \(place.host)", "Sign in to \(place.host)"), message: lines.isEmpty ? nil : lines.joined(separator: "\n"), preferredStyle: .alert)
    a.addTextField { f in
      f.placeholder = s.t("Benutzername", "User name")
      f.textContentType = .username
      f.autocapitalizationType = .none
      f.autocorrectionType = .no
    }
    a.addTextField { f in
      f.placeholder = s.t("Passwort", "Password")
      f.textContentType = .password
      f.isSecureTextEntry = true
    }
    a.addAction(UIAlertAction(title: s.t("Abbrechen", "Cancel"), style: .cancel) { _ in done(.performDefaultHandling, nil) })
    a.addAction(UIAlertAction(title: s.t("Anmelden", "Sign in"), style: .default) { [weak a] _ in
      let f = a?.textFields ?? []
      done(.useCredential, URLCredential(user: f.first?.text ?? "", password: f.last?.text ?? "", persistence: .forSession))
    })
    Task { [weak self] in
      guard let top = await Browser.freeController(), let self, self.browser.current === self else {
        return done(.performDefaultHandling, nil)
      }
      top.present(a, animated: true)
    }
  }

  func webViewWebContentProcessDidTerminate(_ w: WKWebView) {
    if browser.current === self { w.reload() } else { sleep() }
  }
}

// MARK: - Fenster und Dialoge der Seite

extension Tab: WKUIDelegate {
  func webView(_ w: WKWebView, createWebViewWith configuration: WKWebViewConfiguration, for action: WKNavigationAction,
               windowFeatures: WKWindowFeatures) -> WKWebView? {
    if let s = action.request.url?.scheme?.lowercased(), !["http", "https", "about", "blob", "data", ""].contains(s) {
      if let u = action.request.url, s != "javascript", s != "file" { browser.askExternal(u, from: Address.display(home ?? w.url)) }
      return nil
    }
    let tab = browser.insertTab(after: self)
    tab.opener = self
    let view = tab.adopt(configuration)
    if browser.current === self { browser.select(tab) }
    return view
  }

  func webViewDidClose(_ w: WKWebView) { browser.close(self, undo: false) }

  // Name der Website im Titel eines Dialogs.
  private func speaker(_ frame: WKFrameInfo) -> String {
    let from = frame.securityOrigin
    if from.host.isEmpty { return Address.display(home) }
    let host = from.host.hasPrefix("www.") ? String(from.host.dropFirst(4)) : from.host
    return from.port > 0 ? "\(host):\(from.port)" : host
  }

  private func dialog(_ frame: WKFrameInfo, _ message: String, _ build: (UIAlertController) -> Void, fallback: () -> Void) {
    guard browser.current === self, let top = Browser.topController() else { return fallback() }
    let a = UIAlertController(title: speaker(frame), message: String(message.prefix(1000)), preferredStyle: .alert)
    build(a)
    top.present(a, animated: true)
  }

  func webView(_ w: WKWebView, runJavaScriptAlertPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo,
               completionHandler: @escaping @MainActor @Sendable () -> Void) {
    dialog(frame, message, { a in
      a.addAction(UIAlertAction(title: browser.settings.t("OK", "OK"), style: .default) { _ in completionHandler() })
    }, fallback: { completionHandler() })
  }

  func webView(_ w: WKWebView, runJavaScriptConfirmPanelWithMessage message: String, initiatedByFrame frame: WKFrameInfo,
               completionHandler: @escaping @MainActor @Sendable (Bool) -> Void) {
    dialog(frame, message, { a in
      a.addAction(UIAlertAction(title: browser.settings.t("Abbrechen", "Cancel"), style: .cancel) { _ in completionHandler(false) })
      a.addAction(UIAlertAction(title: browser.settings.t("OK", "OK"), style: .default) { _ in completionHandler(true) })
    }, fallback: { completionHandler(false) })
  }

  func webView(_ w: WKWebView, runJavaScriptTextInputPanelWithPrompt prompt: String, defaultText: String?,
               initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping @MainActor @Sendable (String?) -> Void) {
    dialog(frame, prompt, { a in
      a.addTextField { $0.text = defaultText }
      a.addAction(UIAlertAction(title: browser.settings.t("Abbrechen", "Cancel"), style: .cancel) { _ in completionHandler(nil) })
      a.addAction(UIAlertAction(title: browser.settings.t("OK", "OK"), style: .default) { [weak a] _ in completionHandler(a?.textFields?.first?.text) })
    }, fallback: { completionHandler(nil) })
  }

  func webView(_ w: WKWebView, contextMenuConfigurationForElement element: WKContextMenuElementInfo,
               completionHandler: @escaping @MainActor @Sendable (UIContextMenuConfiguration?) -> Void) {
    guard let link = element.linkURL, ["http", "https"].contains(link.scheme?.lowercased() ?? "") else { return completionHandler(nil) }
    let s = browser.settings, image = touchedImage
    completionHandler(UIContextMenuConfiguration(identifier: nil, previewProvider: nil) { [weak self] suggested in
      guard let self else { return nil }
      var items: [UIMenuElement] = [
        UIAction(title: s.t("In neuem Tab öffnen", "Open in new tab")) { _ in
          self.browser.select(self.browser.insertTab(after: self, url: link))
        },
        UIAction(title: s.t("Im Hintergrund öffnen", "Open in background")) { _ in
          self.browser.insertTab(after: self, url: link)
        },
        UIAction(title: s.t("In privatem Tab öffnen", "Open in private tab")) { _ in
          self.browser.select(self.browser.insertTab(after: self, url: link, private: true))
        },
        UIAction(title: s.t("Link kopieren", "Copy link")) { _ in UIPasteboard.general.url = link },
        UIAction(title: s.t("Teilen", "Share")) { _ in self.browser.share(link) },
      ]
      if let image {
        items.append(UIAction(title: s.t("Bild herunterladen", "Download image")) { _ in self.save(image) })
      }
      let name = link.absoluteString
      return UIMenu(title: name.count > 120 ? String(name.prefix(120)) + "…" : name, children: items)
    })
  }
}
