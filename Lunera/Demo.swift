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
      if let l = env["LUNERA_PAD"] { defaults.set(l, forKey: "padLook") }
    }
    let count = Int(env["LUNERA_COUNT"] ?? "0") ?? 0
    return AppState(defaults: defaults, directory: dir, caches: dir.appendingPathComponent("symbole"), dataStore: .nonPersistent()) { _, store in
      guard !keep, count > 0 else { return }
      seed(store, count, spaces: Int(env["LUNERA_SPACES"] ?? "0") ?? 0)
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

  private static func seed(_ store: Store, _ count: Int, spaces: Int) {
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
    store.seed(history: visits, bookmarks: marks)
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
