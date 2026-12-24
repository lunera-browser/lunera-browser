import Foundation

enum Engine: String, CaseIterable {
  case duckduckgo, startpage, ecosia, qwant, brave, google, bing, kagi, mojeek

  // Mojeek gibt es nur noch fuer alle, die es schon eingestellt haben.
  static func offered(_ now: Engine) -> [Engine] { allCases.filter { $0 != .mojeek || now == .mojeek } }

  var name: String {
    switch self {
    case .duckduckgo: return "DuckDuckGo"
    case .startpage: return "Startpage"
    case .ecosia: return "Ecosia"
    case .qwant: return "Qwant"
    case .brave: return "Brave Search"
    case .google: return "Google"
    case .bing: return "Bing"
    case .kagi: return "Kagi"
    case .mojeek: return "Mojeek"
    }
  }

  var base: String {
    switch self {
    case .duckduckgo: return "https://duckduckgo.com/"
    case .startpage: return "https://www.startpage.com/do/search"
    case .ecosia: return "https://www.ecosia.org/search"
    case .qwant: return "https://www.qwant.com/"
    case .brave: return "https://search.brave.com/search"
    case .google: return "https://www.google.com/search"
    case .bing: return "https://www.bing.com/search"
    case .kagi: return "https://kagi.com/search"
    case .mojeek: return "https://www.mojeek.com/search"
    }
  }

  // Hier fragt die Suche nach Vorschlaegen.
  func tips(_ q: String) -> URL? {
    let base: String
    switch self {
    case .duckduckgo: base = "https://duckduckgo.com/ac/?type=list&q="
    case .startpage: base = "https://www.startpage.com/osuggestions?q="
    case .ecosia: base = "https://ac.ecosia.org/autocomplete?type=list&q="
    case .qwant: base = "https://api.qwant.com/api/suggest/?client=opensearch&q="
    case .brave: base = "https://search.brave.com/api/suggest?q="
    case .google: base = "https://www.google.com/complete/search?client=firefox&ie=utf-8&oe=utf-8&q="
    case .bing: base = "https://www.bing.com/osjson.aspx?query="
    case .kagi: base = "https://kagi.com/api/autosuggest?q="
    case .mojeek: return nil
    }
    let plain = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789-._~")
    return q.addingPercentEncoding(withAllowedCharacters: plain).flatMap { URL(string: base + $0) }
  }
}

enum Address {
  // Wird von den Einstellungen gesetzt.
  static var engine = Engine.duckduckgo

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
    guard var c = URLComponents(string: engine.base) else { return nil }
    c.queryItems = [URLQueryItem(name: "q", value: q)]
    let query = c.percentEncodedQuery?.replacingOccurrences(of: "+", with: "%2B")
    c.percentEncodedQuery = query
    return c.url
  }

  // Erste Webadresse aus einem kopierten Text.
  static func pick(from text: String) -> URL? {
    let s = String(text.prefix(5000)).trimmingCharacters(in: .whitespacesAndNewlines)
    if !s.contains(where: \.isWhitespace), let u = resolve(s), !isSearch(u, for: s) { return u }
    let find = try? NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue)
    let hits = find?.matches(in: s, range: NSRange(s.startIndex..., in: s)) ?? []
    return hits.lazy.compactMap(\.url).first { ["http", "https"].contains($0.scheme?.lowercased() ?? "") }
  }

  private static func isSearch(_ u: URL, for s: String) -> Bool { u == search(s) }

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
