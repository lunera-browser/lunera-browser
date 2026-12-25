#if DEBUG
import Foundation
import UIKit
import UIKit.UIGestureRecognizerSubclass
import WebKit

// Schreibt fuer den Test mit, wo eine Beruehrung landet, und haelt sie nicht auf.
final class Spy: UIGestureRecognizer {
  override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent) {
    if let t = touches.first {
      let at = t.location(in: nil)
      Demo.note("Finger \(Int(at.x)) \(Int(at.y)) auf \(t.view.map { String(describing: type(of: $0)).prefix(60) } ?? "nichts")")
    }
    state = .failed
  }
}

@MainActor
enum Demo {
  static let long = "Donaudampfschifffahrtsgesellschaftskapitänsmütze und andere sehr lange Wörter: Wie sich zusammengesetzte Hauptwörter in der deutschen Sprache über zweihundert Jahre hinweg entwickelt haben und was das für Suchfelder bedeutet"

  static func state() -> AppState? {
    let env = ProcessInfo.processInfo.environment
    guard env["LUNERA_DEMO"] == "1" else { return nil }
    let keep = env["LUNERA_KEEP"] == "1"
    let suite = "lunera-demo"
    let defaults = UserDefaults(suiteName: suite)!
    let dir = FileManager.default.temporaryDirectory.appendingPathComponent("demo", isDirectory: true)
    if !keep {
      defaults.removePersistentDomain(forName: suite)
      try? FileManager.default.removeItem(at: dir)
      if let l = env["LUNERA_LANG"] { defaults.set(l, forKey: "lang") }
      if let l = env["LUNERA_LOOK"] { defaults.set(l, forKey: "look") }
      if let l = env["LUNERA_TINT"] { defaults.set(l, forKey: "tint") }
      if let l = env["LUNERA_BAR"] { defaults.set(l, forKey: "barLook") }
      if let l = env["LUNERA_BACKDROP"] { defaults.set(l, forKey: "backdrop") }
      if let l = env["LUNERA_PAD"] { defaults.set(l, forKey: "padLook") }
      if let l = env["LUNERA_GLASS"].flatMap(Double.init) { defaults.set(l, forKey: "glass") }
      if env["LUNERA_TOP"] == "wide" { defaults.set(true, forKey: "topWide") }
      if env["LUNERA_ADDRESS"] == "top" { defaults.set(true, forKey: "addressTop") }
      // Leisten, die beim Schieben verschwinden, stoeren die meisten Tests.
      defaults.set(env["LUNERA_HIDE"] == "1", forKey: "hideBars")
      if let l = env["LUNERA_COLORS"] { defaults.set(l.split(separator: ",").compactMap { Int($0, radix: 16) }, forKey: "ownColors") }
    }
    if let path = env["LUNERA_TRACE"] { trace(path) }
    if env["LUNERA_LIFT"] != nil { watch() }
    if let n = env["LUNERA_UNDO"].flatMap(Double.init) { Browser.undoTime = n }
    let count = Int(env["LUNERA_COUNT"] ?? "0") ?? 0
    let app = AppState(defaults: defaults, directory: dir, caches: dir.appendingPathComponent("symbole"), dataStore: .nonPersistent()) { _, store in
      if !keep, env["LUNERA_FILM"] == "1" { return film(store) }
      guard !keep, count > 0 else { return }
      seed(store, count, spaces: Int(env["LUNERA_SPACES"] ?? "0") ?? 0, links: Int(env["LUNERA_LINKS"] ?? "8") ?? 8)
    }
    if let l = env["LUNERA_DANGER"] { app.browser.safety.seed(l.split(separator: ",").map(String.init)) }
    if env["LUNERA_TAKT"] != nil { pulse(app.browser) }
    if let v = env["LUNERA_NEWS"] {
      News.stay = 90
      app.browser.news.take(v)
    }
    return app
  }

  private static func watch() {
    Task { @MainActor in
      for _ in 0..<40 {
        if let w = Browser.window {
          let spy = Spy(target: nil, action: nil)
          spy.cancelsTouchesInView = false
          spy.delaysTouchesEnded = false
          return w.addGestureRecognizer(spy)
        }
        try? await Task.sleep(nanoseconds: 250_000_000)
      }
    }
  }

  // Trennt, wer nach dem Antippen haengt. "Rechner": Auch ein leerer Faden wacht zu spaet auf. "Hauptfaden": Er rechnet oder wartet, etwa auf
  // einen Dienst von iOS. Was davon stimmt, zeigt nur die Aufzeichnung von tools/stapel.sh.
  // "Seite": Der Prozess der Seite antwortet nicht. Dazu steht jeder Wechsel von Feld, Hoehe und Tastatur im Protokoll.
  private static func pulse(_ browser: Browser) {
    let main = pthread_self()
    _ = hangFrames
    signal(SIGUSR2) { _ in hangCount = backtrace(hangFrames, 96) }
    Thread.detachNewThread {
      func now() -> Double { ProcessInfo.processInfo.systemUptime }
      while true {
        let done = DispatchSemaphore(value: 0), from = now()
        var late = 0.0, told = false, looks = [2.0, 5, 10, 20, 40, 80]
        DispatchQueue.main.async { done.signal() }
        while true {
          let a = now()
          if done.wait(timeout: .now() + 0.25) == .success { break }
          late += max(0, now() - a - 0.25)
          if let next = looks.first, now() - from > next {
            looks.removeFirst()
            Marks.add("Stapel nach \(Int(next)) s, \(Demo.load()): " + Demo.stack(of: main))
          }
          // Bittet tools/stapel.sh um eine Aufzeichnung von aussen.
          if !told, now() - from > 2 {
            told = true
            let pid = ProcessInfo.processInfo.processIdentifier
            try? Data().write(to: URL(fileURLWithPath: "/tmp/lunera-haengt-\(pid)"))
            Marks.add("Hauptfaden steht, Aufzeichnung bestellt")
          }
        }
        let held = now() - from
        if held > 1 { Marks.add(String(format: "Hauptfaden %.1f s belegt, davon Rechner %.1f s, ", held, late) + Demo.load()) }
        let a = now()
        Thread.sleep(forTimeInterval: 0.25)
        let over = now() - a - 0.25
        if over > 0.7 { Marks.add(String(format: "Rechner %.1f s", over)) }
      }
    }
    let names: [(Notification.Name, String)] = [
      (UIResponder.keyboardWillShowNotification, "kommt"), (UIResponder.keyboardDidShowNotification, "da"),
      (UIResponder.keyboardWillHideNotification, "geht"), (UIResponder.keyboardDidHideNotification, "weg"),
    ]
    for (name, word) in names {
      NotificationCenter.default.addObserver(forName: name, object: nil, queue: nil) { _ in
        // Wer schliesst sie?
        let who = word == "geht" ? ": " + Demo.brief(Thread.callStackSymbols) : ""
        Marks.add("Tastatur " + word + who)
      }
    }
    let states: [(Notification.Name, String)] = [
      (UIApplication.willResignActiveNotification, "App inaktiv"), (UIApplication.didBecomeActiveNotification, "App aktiv"),
      (UIWindow.didResignKeyNotification, "Fenster verliert Eingabe"), (UIWindow.didBecomeKeyNotification, "Fenster hat Eingabe"),
    ]
    for (name, word) in states {
      NotificationCenter.default.addObserver(forName: name, object: nil, queue: nil) { note in
        Marks.add(word + " " + (note.object.map { String(describing: type(of: $0)) } ?? ""))
      }
    }
    Task { @MainActor in
      var last = ""
      while true {
        try? await Task.sleep(nanoseconds: 700_000_000)
        guard let w = browser.current?.view else { continue }
        let begin = Date()
        let state: String = await withCheckedContinuation { go in
          w.evaluateJavaScript("[document.activeElement && document.activeElement.tagName, innerHeight, Math.round(visualViewport.height), Math.round(scrollY), document.documentElement.scrollHeight].join(' ')") { r, _ in
            go.resume(returning: r as? String ?? "keine Antwort")
          }
        }
        let took = Date().timeIntervalSince(begin)
        if took > 1 { Marks.add(String(format: "Seite %.1f s ohne Antwort", took)) }
        if state != last { Marks.add("Seite " + state + (w.isFirstResponder ? "" : ", Ansicht ohne Fokus")) }
        last = state
      }
    }
  }

  nonisolated private static func load() -> String {
    var l = [0.0, 0, 0]
    getloadavg(&l, 3)
    return "Last \(Int(l[0]))"
  }

  // Je Zeile nur Bibliothek und Funktion, die innerste zuerst.
  nonisolated private static func brief(_ lines: [String]) -> String {
    lines.prefix(60).map { (line: String) -> String in
      let p = line.split(separator: " ", omittingEmptySubsequences: true).map(String.init)
      return p.count > 3 ? p[1] + " " + String(p[3...].joined(separator: " ").prefix(90)) : line
    }.joined(separator: " < ")
  }

  // Unterbricht den Hauptfaden kurz und liest, wo er steht. "sample" von aussen kommt auf den langsamen Rechnern zu spaet.
  nonisolated private static func stack(of main: pthread_t) -> String {
    hangCount = 0
    pthread_kill(main, SIGUSR2)
    for _ in 0..<40 where hangCount == 0 { usleep(25_000) }
    let n = hangCount
    guard n > 0, let names = backtrace_symbols(hangFrames, n) else { return "keine Antwort" }
    defer { free(names) }
    return brief((0..<Int(n)).compactMap { names[$0].map { String(cString: $0) } })
  }

  // Zum Vergleich im Test: ohne Bewegung an die Stelle springen.
  static var glides: Bool { ProcessInfo.processInfo.environment["LUNERA_GLIDE"] != "0" }

  // Eine Zeile fuer das Protokoll des Tests.
  static func note(_ line: String) {
    guard let path = ProcessInfo.processInfo.environment["LUNERA_LIFT"] else { return }
    let old = (try? String(contentsOfFile: path, encoding: .utf8)) ?? ""
    try? (old + line + "\n").write(toFile: path, atomically: true, encoding: .utf8)
  }

  // Schreibt alle 5 Sekunden, welche Bewegungen noch laufen. Kommt die App nicht zur Ruhe, steht hier der Grund.
  private static func trace(_ path: String) {
    try? "".write(toFile: path, atomically: true, encoding: .utf8)
    let begin = Date()
    Task { @MainActor in
      while true {
        try? await Task.sleep(nanoseconds: 5_000_000_000)
        var found: [String] = []
        for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
          for w in scene.windows { moving(w.layer, "\(type(of: w))", &found) }
        }
        let line = "\(Int(Date().timeIntervalSince(begin))) s: " + (found.isEmpty ? "ruhig" : found.prefix(6).joined(separator: " | ")) + "\n"
        guard let h = FileHandle(forWritingAtPath: path) else { continue }
        h.seekToEndOfFile()
        h.write(Data(line.utf8))
        try? h.close()
      }
    }
  }

  private static func moving(_ layer: CALayer, _ way: String, _ found: inout [String]) {
    for key in layer.animationKeys() ?? [] {
      guard let a = layer.animation(forKey: key) else { continue }
      found.append("\(way) \(key) \(type(of: a)) Dauer \(a.duration) mal \(a.repeatCount) bleibt \(!a.isRemovedOnCompletion)")
    }
    for l in layer.sublayers ?? [] {
      let name = l.delegate.map { "\(type(of: $0))" } ?? "\(type(of: l))"
      moving(l, String((way + ">" + String(name.prefix(60))).suffix(160)), &found)
    }
  }

  private static let pages: [(String, String)] = [
    ("Polarlicht – Wikipedia", "https://de.wikipedia.org/wiki/Polarlicht"),
    ("Lissabon – Reiseführer auf Wikivoyage", "https://de.wikivoyage.org/wiki/Lissabon"),
    ("Kochbuch – Wikibooks", "https://de.wikibooks.org/wiki/Kochbuch"),
    ("OpenStreetMap", "https://www.openstreetmap.org/"),
    ("Project Gutenberg", "https://www.gutenberg.org/"),
    ("Internet Archive", "https://archive.org/"),
  ]

  // Tabs fuer das Video, alle ungeladen. Ausgewaehlt ist die leere Startseite.
  // In den anderen Spaces ist der erste Tab gewaehlt, sonst wuerde beim Wechsel der letzte laden.
  private static func film(_ store: Store) {
    let home = Space(id: Space.homeID, name: "Personal", icon: "home")
    let trip = Space(id: "travel", name: "Travel", icon: "travel", color: "clay")
    let media = Space(id: "media", name: "Media", icon: "music", color: "plum")
    let pages: [(String, String, String)] = [
      (home.id, "NASA Mars", "https://science.nasa.gov/mars/"),
      (home.id, "BBC News", "https://www.bbc.com/news"),
      (home.id, "National Geographic", "https://www.nationalgeographic.com/"),
      (home.id, "Google Maps", "https://www.google.com/maps/@38.7101,-9.1390,13z?hl=en"),
      (home.id, "Amazon", "https://www.amazon.com/"),
      (home.id, "GitHub", "https://github.com/lunera-browser/lunera-browser"),
      (trip.id, "National Geographic", "https://www.nationalgeographic.com/"),
      (trip.id, "Google Maps", "https://www.google.com/maps/@48.8584,2.2945,14z?hl=en"),
      (media.id, "Spotify", "https://open.spotify.com/"),
      (media.id, "YouTube", "https://www.youtube.com/@NASA/videos"),
      (media.id, "Netflix", "https://www.netflix.com/"),
      (media.id, "Reddit", "https://www.reddit.com/"),
    ]
    let start = TabRecord(id: UUID(), url: nil, title: "", space: home.id)
    let tabs = pages.map { TabRecord(id: UUID(), url: URL(string: $0.2), title: $0.1, space: $0.0) }
    var chosen: [String: UUID] = [home.id: start.id]
    for space in [trip.id, media.id] { chosen[space] = tabs.first { $0.space == space }?.id }
    // Kurze Namen, damit die Filmtests sie nicht mit den Tabs verwechseln.
    let tiles: [(String, String)] = [
      ("Mars", "https://science.nasa.gov/mars/"),
      ("Nat Geo", "https://www.nationalgeographic.com/"),
      ("Maps", "https://www.google.com/maps/@38.7101,-9.1390,13z?hl=en"),
      ("Spotify", "https://open.spotify.com/"),
      ("YouTube", "https://www.youtube.com/@NASA/videos"),
      ("GitHub", "https://github.com/lunera-browser/lunera-browser"),
    ]
    store.seed(history: [], bookmarks: tiles.compactMap { t in URL(string: t.1).map { Bookmark(url: $0, title: t.0) } })
    store.saveSession(Session(spaces: [home, trip, media], tabs: tabs + [start], current: home.id, selected: chosen))
    store.flush()
  }

  private static func seed(_ store: Store, _ count: Int, spaces: Int, links: Int) {
    var visits: [Visit] = []
    var marks: [Bookmark] = []
    let now = Date()
    for i in 0..<count {
      let p = pages[i % pages.count]
      let suffix = i < pages.count ? "" : "?seite=\(i)"
      var title = i < pages.count ? p.0 : "\(p.0), Seite \(i)"
      if i == 1 { title = long }
      if i == 2 { title = "" }
      guard let url = URL(string: p.1 + suffix) else { continue }
      visits.append(Visit(url: url, title: title, date: now.addingTimeInterval(Double(-i) * 1500)))
      marks.append(Bookmark(url: url, title: title))
    }
    store.seed(history: visits, bookmarks: marks, links: links)
    let space = Space(id: "arbeit", name: "Arbeit", icon: "work", color: "blue")
    let home = Space(id: Space.homeID, icon: "home")
    var list = count < 50 ? [home, space, Space(id: "reise", name: "Reise nach Lissabon", icon: "travel", color: "clay")] : [home, space]
    let icons = IconData.spaceOrder
    for i in list.count..<max(list.count, spaces) {
      let name = i == 3 ? String(long.prefix(60)) : "Space \(i + 1)"
      list.append(Space(id: "demo\(i)", name: name, icon: icons[i % icons.count], color: Space.colors[i % Space.colors.count].key))
    }
    let start = TabRecord(id: UUID(), url: nil, title: "", space: home.id)
    let tabs = marks.map { TabRecord(id: UUID(), url: $0.url, title: $0.title, space: home.id) } + [start]
    store.saveSession(Session(spaces: list, tabs: tabs, current: home.id, selected: [home.id: start.id]))
    store.flush()
  }
}

private let hangFrames = UnsafeMutablePointer<UnsafeMutableRawPointer?>.allocate(capacity: 96)
private var hangCount: Int32 = 0
#endif
