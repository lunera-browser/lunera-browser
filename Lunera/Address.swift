import Foundation

enum Address {
  static func resolve(_ input: String) -> URL? {
    let s = input.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !s.isEmpty else { return nil }
    let low = s.lowercased()
    if low.hasPrefix("http://") || low.hasPrefix("https://") {
      if !s.contains(where: \.isWhitespace), let u = URL(string: s), let h = u.host, !h.isEmpty { return u }
      return search(s)
    }
    if !s.contains(where: \.isWhitespace), let host = hostPart(s), let secure = kind(host),
       let u = URL(string: (secure ? "https://" : "http://") + s), u.host != nil {
      return u
    }
    return search(s)
  }

  static func search(_ q: String) -> URL? {
    guard var c = URLComponents(string: "https://duckduckgo.com/") else { return nil }
    c.queryItems = [URLQueryItem(name: "q", value: q)]
    let query = c.percentEncodedQuery?.replacingOccurrences(of: "+", with: "%2B")
    c.percentEncodedQuery = query
    return c.url
  }

  private static func hostPart(_ s: String) -> String? {
    let end = s.firstIndex { "/?#".contains($0) } ?? s.endIndex
    var host = String(s[..<end])
    if host.contains("@") { return nil }
    if let c = host.lastIndex(of: ":") {
      guard let port = Int(host[host.index(after: c)...]), (1...65535).contains(port) else { return nil }
      host = String(host[..<c])
    }
    return host.lowercased()
  }

  // nil: keine Adresse, true: https, false: Rechner im eigenen Netz
  private static func kind(_ host: String) -> Bool? {
    if host == "localhost" { return false }
    let parts = host.split(separator: ".", omittingEmptySubsequences: false)
    guard parts.count > 1, parts.allSatisfy({ !$0.isEmpty }) else { return nil }
    if parts.allSatisfy({ $0.allSatisfy(\.isNumber) }) {
      return parts.count == 4 && parts.allSatisfy { (Int($0) ?? 999) < 256 } ? false : nil
    }
    let ok = host.allSatisfy { $0.isLetter || $0.isNumber || $0 == "-" || $0 == "." || $0 == "_" }
    guard ok, let tld = parts.last, tld.count > 1, tld.hasPrefix("xn--") || tld.allSatisfy(\.isLetter) else { return nil }
    return tld == "local" ? false : true
  }

  static func display(_ url: URL?) -> String {
    guard let url else { return "" }
    guard let h = url.host, !h.isEmpty else { return url.absoluteString }
    let host = h.hasPrefix("www.") ? String(h.dropFirst(4)) : h
    return url.port.map { "\(host):\($0)" } ?? host
  }

  static func title(_ title: String?, _ url: URL?) -> String {
    let t = (title ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
    return t.isEmpty ? display(url) : t
  }
}
