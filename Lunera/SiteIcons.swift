import CryptoKit
import SwiftUI
import UIKit
import WebKit

@MainActor
final class SiteIcons: ObservableObject {
  @Published private var version = 0
  private var memory: [String: UIImage] = [:]
  private var missing = Set<String>()
  private var loading = Set<String>()
  private var asked: [String: Date] = [:]
  private var waiting: [(url: URL, key: String)] = []
  private var busy = 0
  private let directory: URL
  private let session: URLSession = {
    let c = URLSessionConfiguration.ephemeral
    c.httpCookieStorage = nil
    c.httpShouldSetCookies = false
    c.timeoutIntervalForRequest = 15
    c.timeoutIntervalForResource = 20
    return URLSession(configuration: c)
  }()

  init(directory: URL) {
    self.directory = directory
    try? FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
  }

  static func key(_ url: URL?) -> String? {
    guard let url, var h = url.host?.lowercased() else { return nil }
    // Lesezeichen und Tabs nennen dieselbe Website mal mit, mal ohne diesen Anfang.
    for start in ["www.", "m."] where h.hasPrefix(start) && h.dropFirst(start.count).contains(".") { h = String(h.dropFirst(start.count)) }
    return url.port.map { "\(h):\($0)" } ?? h
  }

  private func file(_ key: String) -> URL {
    let name = SHA256.hash(data: Data(key.utf8)).prefix(16).map { String(format: "%02x", $0) }.joined()
    return directory.appendingPathComponent(name + ".png")
  }

  func image(for url: URL?) -> UIImage? {
    guard let key = Self.key(url), !missing.contains(key) else { return nil }
    if let i = memory[key] { return i }
    if let i = UIImage(contentsOfFile: file(key).path) {
      memory[key] = i
      return i
    }
    missing.insert(key)
    return nil
  }

  private static let script = """
  JSON.stringify([...document.querySelectorAll('link[rel~="icon"],link[rel~="apple-touch-icon"],link[rel~="apple-touch-icon-precomposed"]')]
  .map(e => ({ h: e.href, a: e.rel.includes('apple') ? 1 : 0, s: parseInt(e.sizes && e.sizes.value) || 0 })))
  """

  struct Link: Decodable { let h: String, a: Int, s: Int }

  // Grosse Symbole zuerst. Manche Seiten nennen Bilder, die es nicht mehr gibt, deshalb steht /favicon.ico immer am Ende.
  static func candidates(_ links: [Link], page: URL) -> [URL] {
    var urls: [URL] = []
    let sorted = links.filter { !$0.h.lowercased().contains(".svg") && !$0.h.hasPrefix("data:image/svg") }
      .sorted { ($0.a, min($0.s, 192)) > ($1.a, min($1.s, 192)) }
    for l in sorted where urls.count < 5 {
      if let u = URL(string: l.h), !urls.contains(u) { urls.append(u) }
    }
    if let last = URL(string: "/favicon.ico", relativeTo: page)?.absoluteURL, !urls.contains(last) { urls.append(last) }
    return urls
  }

  func fetch(from view: WKWebView) {
    guard let page = view.url, let key = Self.key(page), memory[key] == nil, !loading.contains(key) else { return }
    loading.insert(key)
    view.evaluateJavaScript(Self.script) { [weak self] result, _ in
      let links = (result as? String).flatMap { try? JSONDecoder().decode([Link].self, from: Data($0.utf8)) } ?? []
      Task { @MainActor [weak self] in
        await self?.load(Self.candidates(links, page: page), key: key, near: Self.near(page))
        self?.loading.remove(key)
      }
    }
  }

  // Verknuepfungen, die noch nie geoeffnet wurden: Das Symbol kommt direkt von der Website, ohne Cookies und ohne fremden Dienst.
  func want(_ urls: [URL]) {
    #if DEBUG
    // Bilder aus den Tests sollen nicht vom Netz abhaengen, nur das Startbild zeigt echte Symbole.
    let env = ProcessInfo.processInfo.environment
    if env["LUNERA_DEMO"] != nil, env["LUNERA_ICONS"] != "1" { return }
    #endif
    for url in urls where (url.scheme == "https" || url.scheme == "http") && !Self.near(url) {
      guard let key = Self.key(url), image(for: url) == nil, !loading.contains(key),
            Date().timeIntervalSince(asked[key] ?? .distantPast) > 600 else { continue }
      asked[key] = Date()
      waiting.append((url, key))
    }
    next()
  }

  // Hoechstens drei Seiten zugleich.
  private func next() {
    while busy < 3, !waiting.isEmpty {
      let one = waiting.removeFirst()
      busy += 1
      Task {
        await find(one.url, key: one.key)
        busy -= 1
        next()
      }
    }
  }

  // Ist die Seite inzwischen offen, hat ihr eigenes Symbol Vorrang.
  private func find(_ url: URL, key: String) async {
    var request = URLRequest(url: url)
    // Manche Seiten antworten nur einem Browser.
    request.setValue(Browser.desktopAgent, forHTTPHeaderField: "User-Agent")
    let found = await Self.read(request, session)
    guard memory[key] == nil, !loading.contains(key) else { return }
    await load(Self.candidates(found.links, page: found.page ?? url), key: key, near: false)
  }

  // Liest nur den Anfang und nur Webseiten.
  private nonisolated static func read(_ request: URLRequest, _ session: URLSession) async -> (page: URL?, links: [Link]) {
    guard let (data, answer) = await pull(request, session, limit: 400_000, page: true, near: false) else { return (nil, []) }
    guard let page = answer.url else { return (nil, []) }
    return (page, links(in: String(decoding: data, as: UTF8.self), page: page))
  }

  // Laedt abseits der Oberflaeche. page: nur Webseiten, bei limit ist Schluss. Sonst zaehlt nur, was ganz hineinpasst.
  private nonisolated static func pull(_ request: URLRequest, _ session: URLSession, limit: Int, page: Bool, near ok: Bool) async -> (Data, URLResponse)? {
    guard ok || !near(request.url), let (bytes, answer) = try? await session.bytes(for: request, delegate: ok ? nil : Outside()) else { return nil }
    defer { bytes.task.cancel() }
    if page, answer.mimeType?.lowercased().contains("html") != true { return (Data(), answer) }
    if !page, answer.expectedContentLength > Int64(limit) { return nil }
    var data = Data()
    do {
      for try await b in bytes {
        if data.count == limit {
          if page { break }
          return nil
        }
        data.append(b)
      }
    } catch { if !page { return nil } }
    return (data, answer)
  }

  private nonisolated static func picture(_ u: URL, _ session: URLSession, near ok: Bool) async -> Data? {
    if u.scheme == "data" { return try? Data(contentsOf: u) }
    return await pull(URLRequest(url: u), session, limit: 1_000_000, page: false, near: ok)?.0
  }

  // Folgt keiner Weiterleitung ins eigene Netz.
  private final class Outside: NSObject, URLSessionTaskDelegate {
    func urlSession(_ session: URLSession, task: URLSessionTask, willPerformHTTPRedirection response: HTTPURLResponse,
                    newRequest request: URLRequest, completionHandler: @escaping (URLRequest?) -> Void) {
      completionHandler(SiteIcons.near(request.url) ? nil : request)
    }
  }

  // Dieses Geraet oder das eigene Netz. Ohne Namen gilt es auch als nah.
  nonisolated static func near(_ url: URL?) -> Bool {
    guard var h = url?.host?.lowercased() else { return true }
    h = h.trimmingCharacters(in: CharacterSet(charactersIn: "[]"))
    if let zone = h.firstIndex(of: "%") { h = String(h[..<zone]) }
    while h.hasSuffix(".") { h.removeLast() }
    var six = in6_addr(), four = in_addr()
    if inet_pton(AF_INET6, h, &six) == 1 {
      let b = withUnsafeBytes(of: &six) { Array($0) }
      if b[..<10].allSatisfy({ $0 == 0 }) {
        // Leer, dieses Geraet oder eine IPv4-Adresse in IPv6.
        return b[10] == 0xFF && b[11] == 0xFF ? near(Array(b[12...])) : true
      }
      return b[0] & 0xFE == 0xFC || (b[0] == 0xFE && b[1] & 0xC0 == 0x80)
    }
    // Versteht auch Kurzformen wie 127.1.
    if inet_aton(h, &four) != 0 { return near(withUnsafeBytes(of: &four) { Array($0) }) }
    if !h.contains(".") { return true }
    return [".localhost", ".local", ".internal", ".home.arpa", ".lan"].contains { h.hasSuffix($0) }
  }

  private nonisolated static func near(_ v: [UInt8]) -> Bool {
    switch (v[0], v[1]) {
    case (0, _), (10, _), (127, _), (169, 254), (192, 168), (172, 16...31), (100, 64...127): return true
    default: return false
    }
  }

  // Dasselbe wie das Skript oben, aber aus dem Quelltext gelesen.
  nonisolated static func links(in html: String, page: URL) -> [Link] {
    func all(_ pattern: String, _ text: String) -> [[String]] {
      guard let r = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) else { return [] }
      let t = text as NSString
      return r.matches(in: text, range: NSRange(location: 0, length: t.length)).map { m in
        (0..<m.numberOfRanges).map { m.range(at: $0).location == NSNotFound ? "" : t.substring(with: m.range(at: $0)) }
      }
    }
    return all("<link\\b[^>]*>", html).compactMap { tag in
      var found: [String: String] = [:]
      for a in all("([a-z-]+)\\s*=\\s*(?:\"([^\"]*)\"|'([^']*)'|([^\\s\"'>]+))", tag[0]) { found[a[1].lowercased()] = a[2] + a[3] + a[4] }
      let rel = (found["rel"] ?? "").lowercased().split(separator: " ")
      let touch = rel.contains { $0.hasPrefix("apple-touch-icon") }
      guard touch || rel.contains("icon"), let h = found["href"]?.replacingOccurrences(of: "&amp;", with: "&"),
            let u = URL(string: h, relativeTo: page)?.absoluteURL else { return nil }
      return Link(h: u.absoluteString, a: touch ? 1 : 0, s: Int((found["sizes"] ?? "").prefix { $0.isNumber }) ?? 0)
    }
  }

  // near: Die Seite selbst liegt im eigenen Netz, dann darf es ihr Symbol auch.
  private func load(_ urls: [URL], key: String, near: Bool) async {
    for u in urls {
      guard let scheme = u.scheme, ["https", "http", "data"].contains(scheme),
            let data = await Self.picture(u, session, near: near),
            let img = UIImage(data: data), img.size.width > 0, img.size.height > 0,
            let small = await img.byPreparingThumbnail(ofSize: CGSize(width: 96, height: 96 * img.size.height / img.size.width)),
            let png = small.pngData() else { continue }
      memory[key] = small
      missing.remove(key)
      try? png.write(to: file(key), options: .atomic)
      version += 1
      return
    }
  }

  func clear() {
    memory = [:]
    missing = []
    asked = [:]
    waiting = []
    try? FileManager.default.removeItem(at: directory)
    try? FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    version += 1
  }
}

struct SiteIcon: View {
  @EnvironmentObject private var icons: SiteIcons
  @Environment(\.palette) private var p
  let url: URL?
  var size: CGFloat = 22
  var chosen = false

  var body: some View {
    Group {
      if url == nil {
        Icon("home", size: size)
      } else if let i = icons.image(for: url) {
        Image(uiImage: i).resizable().interpolation(.high).scaledToFit()
          .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
      } else {
        Icon("globe", size: size)
      }
    }
    .foregroundStyle(chosen ? p.onChosen : p.text2)
    .frame(width: size, height: size)
    .accessibilityHidden(true)
  }
}
