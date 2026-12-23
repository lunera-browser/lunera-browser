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
  private let directory: URL
  private let session: URLSession = {
    let c = URLSessionConfiguration.ephemeral
    c.httpCookieStorage = nil
    c.httpShouldSetCookies = false
    c.timeoutIntervalForRequest = 15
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
      Task { @MainActor [weak self] in await self?.load(Self.candidates(links, page: page), key: key) }
    }
  }

  private func load(_ urls: [URL], key: String) async {
    defer { loading.remove(key) }
    for u in urls {
      guard let scheme = u.scheme, ["https", "http", "data"].contains(scheme),
            let (data, _) = try? await session.data(from: u), data.count < 1_000_000,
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
    .foregroundStyle(p.text2)
    .frame(width: size, height: size)
    .accessibilityHidden(true)
  }
}
