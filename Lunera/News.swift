import Combine
import Foundation

// Sieht einmal am Tag nach, ob es eine neuere Fassung gibt. Installieren muss man sie selbst.
@MainActor
final class News: ObservableObject {
  nonisolated static let source = URL(string: "https://update.lunera.lu/lumen/update/ios/version.json")!
  nonisolated static let page = URL(string: "https://lunera.lu/#download")!

  @Published private(set) var version: String?
  // Der Hinweis unten kommt je Fassung nur einmal, danach steht sie in den Einstellungen.
  @Published private(set) var notice = false
  // So viele Sekunden steht er da.
  static var stay = 12.0
  private let defaults: UserDefaults
  private var tried = Date.distantPast

  init(defaults: UserDefaults) {
    self.defaults = defaults
    if let v = defaults.string(forKey: "newsVersion"), News.newer(v, than: News.own) { version = v }
  }

  static var own: String { Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "" }

  func refresh() async {
    let now = Date(), last = defaults.object(forKey: "newsTime") as? Date ?? .distantPast
    guard last > now || now.timeIntervalSince(last) >= 86400, now.timeIntervalSince(tried) >= 3600 else { return }
    tried = now
    guard let found = await News.fetch() else { return }
    defaults.set(now, forKey: "newsTime")
    take(found)
  }

  func take(_ found: String) {
    guard News.newer(found, than: News.own) else {
      version = nil
      return defaults.removeObject(forKey: "newsVersion")
    }
    version = found
    defaults.set(found, forKey: "newsVersion")
    guard defaults.string(forKey: "newsSeen") != found else { return }
    defaults.set(found, forKey: "newsSeen")
    notice = true
    Task { [weak self] in
      try? await Task.sleep(nanoseconds: UInt64(News.stay * 1_000_000_000))
      self?.hide()
    }
  }

  func hide() { if notice { notice = false } }

  private final class Stay: NSObject, URLSessionTaskDelegate {
    func urlSession(_ session: URLSession, task: URLSessionTask, willPerformHTTPRedirection response: HTTPURLResponse,
                    newRequest request: URLRequest, completionHandler: @escaping (URLRequest?) -> Void) { completionHandler(nil) }
  }

  private nonisolated static func fetch() async -> String? {
    let c = URLSessionConfiguration.ephemeral
    c.httpCookieStorage = nil
    c.httpShouldSetCookies = false
    c.urlCache = nil
    c.timeoutIntervalForRequest = 15
    let session = URLSession(configuration: c)
    defer { session.finishTasksAndInvalidate() }
    guard let (data, answer) = try? await session.data(for: URLRequest(url: source), delegate: Stay()),
          (answer as? HTTPURLResponse)?.statusCode == 200, data.count < 10_000 else { return nil }
    return read(data)
  }

  nonisolated static func read(_ data: Data) -> String? {
    guard let all = try? JSONSerialization.jsonObject(with: data) as? [String: Any], let v = all["version"] as? String,
          v.range(of: #"^\d{1,4}(\.\d{1,4}){1,3}$"#, options: .regularExpression) != nil else { return nil }
    return v
  }

  nonisolated static func newer(_ a: String, than b: String) -> Bool { a.compare(b, options: .numeric) == .orderedDescending && !same(a, b) }

  // 1.0 und 1.0.0 sind dieselbe Fassung.
  private nonisolated static func same(_ a: String, _ b: String) -> Bool {
    func parts(_ s: String) -> [Int] {
      var p = s.split(separator: ".").map { Int($0) ?? 0 }
      while p.last == 0 { p.removeLast() }
      return p
    }
    return parts(a) == parts(b)
  }
}
