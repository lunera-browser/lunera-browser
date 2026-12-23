#if DEBUG
import Foundation
import WebKit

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
    }
    let count = Int(env["LUNERA_COUNT"] ?? "0") ?? 0
    return AppState(defaults: defaults, directory: dir, caches: dir.appendingPathComponent("symbole"), dataStore: .nonPersistent()) { _, store in
      if !keep, env["LUNERA_FILM"] == "1" { return film(store) }
      guard !keep, count > 0 else { return }
      seed(store, count, spaces: Int(env["LUNERA_SPACES"] ?? "0") ?? 0, links: Int(env["LUNERA_LINKS"] ?? "8") ?? 8)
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
#endif
