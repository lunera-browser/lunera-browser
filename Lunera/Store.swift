import Foundation
import SwiftUI

struct Visit: Codable, Identifiable, Equatable {
  var id = UUID()
  var url: URL
  var title: String
  var date: Date
}

struct Bookmark: Codable, Identifiable, Equatable {
  var id = UUID()
  var url: URL
  var title: String
}

struct DownloadRecord: Codable, Identifiable, Equatable {
  var id = UUID()
  var name: String
  var size: Int64
  var date: Date
}

struct Space: Codable, Identifiable, Equatable {
  static let homeID = "privat"
  var id = UUID().uuidString
  var name = ""
  var icon = ""
  var color = ""
  // Eigene Anmeldungen, wenn gesetzt.
  var profile: UUID?

  static let colors: [(key: String, hex: UInt32, de: String, en: String)] = [
    ("blue", 0x6A88B0, "Blau", "Blue"),
    ("teal", 0x599197, "Petrol", "Teal"),
    ("sage", 0x6C9173, "Salbei", "Sage"),
    ("sand", 0x9C8255, "Sand", "Sand"),
    ("clay", 0xAE7764, "Ton", "Clay"),
    ("plum", 0x9D7899, "Pflaume", "Plum"),
  ]
  static let iconNames: [String: (String, String)] = [
    "home": ("Zuhause", "Home"), "work": ("Arbeit", "Work"), "code": ("Entwicklung", "Development"),
    "book": ("Lernen", "Learning"), "news": ("Nachrichten", "News"), "cart": ("Einkaufen", "Shopping"),
    "travel": ("Reisen", "Travel"), "game": ("Spiele", "Games"), "music": ("Musik", "Music"),
    "art": ("Gestalten", "Design"), "nature": ("Natur", "Nature"), "heart": ("Gesundheit", "Health"),
    "idea": ("Ideen", "Ideas"),
  ]
}

struct TabRecord: Codable, Equatable {
  var id: UUID
  var url: URL?
  var title: String
  var space: String
}

struct Session: Codable {
  var spaces: [Space]
  var tabs: [TabRecord]
  var current: String
  var selected: [String: UUID]
}

final class JSONFile<T: Codable> {
  private let url: URL
  private let queue: DispatchQueue

  init(_ name: String, in dir: URL, queue: DispatchQueue) {
    url = dir.appendingPathComponent(name + ".json")
    self.queue = queue
  }

  func load() -> T? {
    guard let data = try? Data(contentsOf: url) else { return nil }
    if let v = try? JSONDecoder().decode(T.self, from: data) { return v }
    let aside = url.deletingPathExtension().appendingPathExtension("defekt.json")
    try? FileManager.default.removeItem(at: aside)
    try? FileManager.default.moveItem(at: url, to: aside)
    return nil
  }

  func save(_ value: T) {
    let url = url
    queue.async {
      guard let data = try? JSONEncoder().encode(value) else { return }
      try? data.write(to: url, options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
    }
  }
}

@MainActor
final class Store: ObservableObject {
  static let historyLimit = 5000

  @Published private(set) var history: [Visit]
  @Published private(set) var bookmarks: [Bookmark]
  // Kacheln der Startseite.
  @Published private(set) var shortcuts: [Bookmark]
  // Zuletzt entfernte Kachel, solange sie sich zurueckholen laesst.
  @Published private(set) var dropped: Dropped?
  struct Dropped {
    let id = UUID()
    let mark: Bookmark
    let at: Int
  }

  let directory: URL
  private let queue: DispatchQueue
  private let historyFile: JSONFile<[Visit]>
  private let bookmarkFile: JSONFile<[Bookmark]>
  private let shortcutFile: JSONFile<[Bookmark]>
  private let sessionFile: JSONFile<Session>
  private let downloadFile: JSONFile<[DownloadRecord]>

  init(directory: URL) {
    let queue = DispatchQueue(label: "lu.lunera.store", qos: .utility)
    self.queue = queue
    self.directory = directory
    try? FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    let visits = JSONFile<[Visit]>("verlauf", in: directory, queue: queue)
    let marks = JSONFile<[Bookmark]>("lesezeichen", in: directory, queue: queue)
    let tiles = JSONFile<[Bookmark]>("verknuepfungen", in: directory, queue: queue)
    historyFile = visits
    bookmarkFile = marks
    shortcutFile = tiles
    sessionFile = JSONFile("sitzung", in: directory, queue: queue)
    downloadFile = JSONFile("downloads", in: directory, queue: queue)
    history = visits.load() ?? []
    let saved = marks.load() ?? []
    bookmarks = saved
    // Frueher zeigte die Startseite die ersten Lesezeichen, sie bleiben als Verknuepfungen stehen.
    let known = tiles.load()
    shortcuts = known ?? Array(saved.prefix(8))
    if known == nil { tiles.save(Array(saved.prefix(8))) }
  }

  func loadSession() -> Session? { sessionFile.load() }
  func saveSession(_ s: Session) { sessionFile.save(s) }
  func loadDownloads() -> [DownloadRecord] { downloadFile.load() ?? [] }
  func saveDownloads(_ d: [DownloadRecord]) { downloadFile.save(d) }
  func flush() { queue.sync {} }

  // MARK: Verlauf (neueste zuerst)

  func visited(_ url: URL, title: String, at date: Date = Date()) {
    guard url.scheme == "http" || url.scheme == "https" else { return }
    if let first = history.first, first.url == url {
      history[0].date = date
      if !title.isEmpty { history[0].title = title }
    } else {
      history.insert(Visit(url: url, title: title, date: date), at: 0)
      if history.count > Store.historyLimit { history.removeLast(history.count - Store.historyLimit) }
    }
    historyFile.save(history)
  }

  func retitle(_ url: URL, _ title: String) {
    guard !title.isEmpty, let i = history.prefix(20).firstIndex(where: { $0.url == url }), history[i].title != title else { return }
    history[i].title = title
    historyFile.save(history)
  }

  func removeVisit(_ id: UUID) {
    history.removeAll { $0.id == id }
    historyFile.save(history)
  }

  func clearHistory(since: Date?) {
    if let since { history.removeAll { $0.date >= since } } else { history = [] }
    historyFile.save(history)
  }

  // MARK: Lesezeichen

  func bookmark(for url: URL?) -> Bookmark? {
    guard let url else { return nil }
    return bookmarks.first { $0.url == url }
  }

  func toggleBookmark(_ url: URL, title: String) {
    if let b = bookmark(for: url) { removeBookmark(b.id) } else {
      bookmarks.insert(Bookmark(url: url, title: title), at: 0)
      bookmarkFile.save(bookmarks)
    }
  }

  func updateBookmark(_ b: Bookmark) {
    guard let i = bookmarks.firstIndex(where: { $0.id == b.id }) else { return }
    bookmarks[i] = b
    bookmarkFile.save(bookmarks)
  }

  func removeBookmark(_ id: UUID) {
    bookmarks.removeAll { $0.id == id }
    bookmarkFile.save(bookmarks)
  }

  func moveBookmarks(_ from: IndexSet, _ to: Int) {
    bookmarks.move(fromOffsets: from, toOffset: to)
    bookmarkFile.save(bookmarks)
  }

  // MARK: Verknuepfungen

  func shortcut(for url: URL?) -> Bookmark? {
    guard let url else { return nil }
    return shortcuts.first { $0.url == url }
  }

  func saveShortcut(_ b: Bookmark) {
    if let i = shortcuts.firstIndex(where: { $0.id == b.id }) { shortcuts[i] = b } else { shortcuts.append(b) }
    shortcutFile.save(shortcuts)
  }

  func removeShortcut(_ id: UUID) {
    guard let i = shortcuts.firstIndex(where: { $0.id == id }) else { return }
    let d = Dropped(mark: shortcuts.remove(at: i), at: i)
    shortcutFile.save(shortcuts)
    dropped = d
    Task { [weak self] in
      try? await Task.sleep(nanoseconds: 7_000_000_000)
      if self?.dropped?.id == d.id { self?.dropped = nil }
    }
  }

  func restoreShortcut() {
    guard let d = dropped else { return }
    dropped = nil
    shortcuts.insert(d.mark, at: min(d.at, shortcuts.count))
    shortcutFile.save(shortcuts)
  }

  #if DEBUG
  func seed(history h: [Visit], bookmarks b: [Bookmark], links: Int = 8) {
    history = h
    bookmarks = b
    historyFile.save(h)
    bookmarkFile.save(b)
    shortcuts = Array(b.prefix(links))
    shortcutFile.save(shortcuts)
  }
  #endif

  // MARK: Suche

  nonisolated static func matches(_ q: String, _ title: String, _ url: URL) -> Bool {
    q.split(separator: " ").allSatisfy {
      title.range(of: $0, options: [.caseInsensitive, .diacriticInsensitive]) != nil
        || url.absoluteString.range(of: $0, options: .caseInsensitive) != nil
    }
  }

  struct Hit: Identifiable, Equatable {
    let url: URL, title: String, bookmark: Bool
    var id: URL { url }
  }

  func suggestions(_ query: String, limit: Int = 8) -> [Hit] {
    let q = query.trimmingCharacters(in: .whitespaces)
    guard !q.isEmpty else { return [] }
    var seen = Set<URL>(), out: [Hit] = []
    for b in bookmarks where Store.matches(q, b.title, b.url) && seen.insert(b.url).inserted {
      out.append(Hit(url: b.url, title: b.title, bookmark: true))
      if out.count == limit / 2 { break }
    }
    for v in history {
      if out.count == limit { break }
      if Store.matches(q, v.title, v.url), seen.insert(v.url).inserted {
        out.append(Hit(url: v.url, title: v.title, bookmark: false))
      }
    }
    return out
  }
}
