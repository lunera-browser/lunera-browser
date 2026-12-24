import Combine
import Foundation

// Suchvorschlaege der gewaehlten Suchmaschine. Nie in privaten Tabs, nie fuer Adressen.
@MainActor
final class Tips: ObservableObject {
  @Published private(set) var words: [String] = []
  private var task: Task<Void, Never>?

  private static let session: URLSession = {
    let c = URLSessionConfiguration.ephemeral
    c.httpCookieStorage = nil
    c.httpShouldSetCookies = false
    c.urlCache = nil
    c.timeoutIntervalForRequest = 5
    c.httpAdditionalHeaders = ["User-Agent": Browser.desktopAgent]
    return URLSession(configuration: c)
  }()

  static func asks(_ text: String) -> Bool {
    let q = text.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !q.isEmpty, q.count <= 120, !q.contains("://"), !q.contains("@") else { return false }
    return Address.resolve(q) == Address.search(q)
  }

  // Fragt erst nach einer kurzen Pause beim Tippen. Was noch zum Text passt, bleibt solange stehen.
  func ask(_ text: String, on: Bool) {
    task?.cancel()
    let q = text.trimmingCharacters(in: .whitespacesAndNewlines)
    let kept = on && !q.isEmpty ? words.filter { Tips.fits($0, q) } : []
    if kept != words { words = kept }
    guard on, Tips.asks(q) else {
      if !words.isEmpty { words = [] }
      return
    }
    #if DEBUG
    // Tests haengen nicht vom Netz ab.
    let env = ProcessInfo.processInfo.environment
    if env["LUNERA_DEMO"] != nil {
      words = (env["LUNERA_TIPS"] ?? "").split(separator: "|").map(String.init).filter { Tips.fits($0, q) }
      return
    }
    #endif
    guard let url = Address.engine.tips(q) else { return }
    task = Task { [weak self] in
      try? await Task.sleep(nanoseconds: 180_000_000)
      guard !Task.isCancelled, let (data, answer) = try? await Tips.session.data(from: url), !Task.isCancelled,
            (answer as? HTTPURLResponse)?.statusCode == 200, data.count < 200_000 else { return }
      self?.words = Tips.read(data, for: q)
    }
  }

  private static func fits(_ word: String, _ q: String) -> Bool {
    let w = word.lowercased(), s = q.lowercased()
    return w != s && w.hasPrefix(s)
  }

  // Alle antworten im selben Format: ["Eingabe", ["Vorschlag", ...], ...]
  static func read(_ data: Data, for q: String) -> [String] {
    let text = String(data: data, encoding: .utf8) ?? String(data: data, encoding: .isoLatin1) ?? ""
    guard let all = try? JSONSerialization.jsonObject(with: Data(text.utf8)) as? [Any], all.count > 1, let list = all[1] as? [Any] else { return [] }
    var out: [String] = []
    for case let raw as String in list {
      let w = raw.trimmingCharacters(in: .whitespacesAndNewlines)
      if w.count <= 200, fits(w, q), !out.contains(w) { out.append(w) }
      if out.count == 4 { break }
    }
    return out
  }
}
