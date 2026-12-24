import Foundation

// Warnt vor gemeldeten Betrugs- und Schadseiten, mit derselben Liste wie am Computer.
// Die Liste liegt als sortierte Pruefzahlen auf dem Geraet. Verglichen wird nur hier, keine Adresse geht hinaus.
@MainActor
final class Safety {
  nonisolated static let source = URL(string: "https://cdn.jsdelivr.net/gh/hagezi/dns-blocklists@latest/wildcard/tif.medium-onlydomains.txt")!
  nonisolated static let least = 50_000, most = 40_000_000

  private let file: URL, defaults: UserDefaults
  private var list: Data
  // Trotzdem geoeffnet, gilt bis Lunera beendet wird und wird nicht gespeichert.
  private var allowed: Set<String> = []
  private var tried = Date.distantPast
  private var busy = false

  init(directory: URL, defaults: UserDefaults) {
    file = directory.appendingPathComponent("warnliste.bin")
    self.defaults = defaults
    list = (try? Data(contentsOf: file, options: .mappedIfSafe)) ?? Data()
  }

  func warns(_ url: URL?) -> Bool {
    guard !list.isEmpty, let host = Safety.host(url), !allowed.contains(host), !SiteIcons.near(url), !Safety.safe(host) else { return false }
    return Safety.parents(host).contains { Safety.has($0, in: list) }
  }

  func allow(_ url: URL) { if let h = Safety.host(url) { allowed.insert(h) } }

  // Hoechstens einmal am Tag, nach einem Fehler fruehestens nach einer Stunde wieder.
  func refresh() async {
    let now = Date(), last = defaults.object(forKey: "safetyTime") as? Date ?? .distantPast
    let fresh = !list.isEmpty && last <= now && now.timeIntervalSince(last) < 86400
    guard !busy, !fresh, now.timeIntervalSince(tried) >= 3600 else { return }
    busy = true
    tried = now
    defer { busy = false }
    let tag = list.isEmpty ? nil : defaults.string(forKey: "safetyTag")
    guard let found = await Safety.fetch(tag, first: list.isEmpty) else { return }
    if let new = found.list {
      guard (try? new.write(to: file, options: .atomic)) != nil else { return }
      list = (try? Data(contentsOf: file, options: .mappedIfSafe)) ?? new
      defaults.set(found.tag, forKey: "safetyTag")
    }
    defaults.set(now, forKey: "safetyTime")
  }

  #if DEBUG
  func seed(_ hosts: [String]) { list = Safety.pack(hosts.map { Safety.mark($0) }) }
  #endif

  // MARK: Laden

  // list ist leer, wenn sich nichts geaendert hat.
  private nonisolated static func fetch(_ tag: String?, first: Bool) async -> (list: Data?, tag: String?)? {
    let c = URLSessionConfiguration.ephemeral
    c.httpCookieStorage = nil
    c.httpShouldSetCookies = false
    c.urlCache = nil
    c.timeoutIntervalForRequest = 30
    c.timeoutIntervalForResource = 300
    // Neue Fassungen kommen nicht ueber teure Verbindungen, nur die erste.
    c.allowsExpensiveNetworkAccess = first
    c.allowsConstrainedNetworkAccess = false
    let session = URLSession(configuration: c)
    defer { session.finishTasksAndInvalidate() }
    var request = URLRequest(url: source)
    if let tag { request.setValue(tag, forHTTPHeaderField: "If-None-Match") }
    guard let (temp, answer) = try? await session.download(for: request), let http = answer as? HTTPURLResponse else { return nil }
    defer { try? FileManager.default.removeItem(at: temp) }
    if http.statusCode == 304, tag != nil { return (nil, tag) }
    let size = (try? FileManager.default.attributesOfItem(atPath: temp.path)[.size] as? NSNumber)?.intValue ?? 0
    guard http.statusCode == 200, size > 0, size <= most, let text = try? Data(contentsOf: temp, options: .mappedIfSafe),
          let marks = read(text), marks.count >= least else { return nil }
    return (pack(marks), http.value(forHTTPHeaderField: "ETag"))
  }

  // Leer, wenn zu viele Zeilen keine Namen sind. Dann ist es nicht die Liste.
  nonisolated static func read(_ text: Data) -> [UInt64]? {
    var out: [UInt64] = [], bad = 0
    for line in text.split(separator: 10) {
      let name = line.last == 13 ? line.dropLast() : line
      guard let begin = name.first, begin != 35 else { continue }
      if valid(name) { out.append(mark(name)) } else { bad += 1 }
    }
    return bad > out.count / 20 ? nil : out
  }

  private nonisolated static func valid(_ name: Data) -> Bool {
    var dots = 0, last: UInt8 = 46
    for c in name {
      switch c {
      case 46:
        if last == 46 { return false }
        dots += 1
      case 45, 48...57, 95, 97...122: break
      default: return false
      }
      last = c
    }
    return dots > 0 && last != 46
  }

  // MARK: Suchen

  nonisolated static func mark(_ host: String) -> UInt64 { mark(host.utf8) }

  // Dieselbe Pruefzahl mit 53 Bit wie am Computer.
  nonisolated static func mark<S: Sequence>(_ bytes: S) -> UInt64 where S.Element == UInt8 {
    var a: UInt32 = 0xDEADBEEF, b: UInt32 = 0x41C6CE57
    for c in bytes {
      a = (a ^ UInt32(c)) &* 2654435761
      b = (b ^ UInt32(c)) &* 1597334677
    }
    func blend(_ x: UInt32, _ y: UInt32) -> UInt32 {
      let u: UInt32 = x ^ (x >> 16)
      let v: UInt32 = y ^ (y >> 13)
      return (u &* 2246822507) ^ (v &* 3266489909)
    }
    a = blend(a, b)
    b = blend(b, a)
    let high: UInt64 = UInt64(b & 2097151) << 32
    return high | UInt64(a)
  }

  nonisolated static func pack(_ marks: [UInt64]) -> Data { marks.sorted().withUnsafeBytes { Data($0) } }

  nonisolated static func has(_ host: String, in list: Data) -> Bool {
    let wanted = mark(host)
    return list.withUnsafeBytes { raw -> Bool in
      var low = 0, high = raw.count / 8
      while low < high {
        let mid = (low + high) / 2, v = raw.loadUnaligned(fromByteOffset: mid * 8, as: UInt64.self)
        if v == wanted { return true }
        if v < wanted { low = mid + 1 } else { high = mid }
      }
      return false
    }
  }

  nonisolated static func host(_ url: URL?) -> String? {
    guard var h = url?.host?.lowercased() else { return nil }
    while h.hasSuffix(".") { h.removeLast() }
    return h.isEmpty ? nil : h
  }

  // Der Name selbst und alles darueber, was noch einen Punkt hat.
  nonisolated static func parents(_ host: String) -> [String] {
    var out: [String] = [], rest = Substring(host)
    while let dot = rest.firstIndex(of: ".") {
      out.append(String(rest))
      rest = rest[rest.index(after: dot)...]
    }
    return out
  }

  nonisolated static func safe(_ host: String) -> Bool {
    host == "lunera.lu" || host.hasSuffix(".lunera.lu") || host == "fritz.box" || host.hasSuffix(".fritz.box") || host.hasSuffix(".home")
  }
}
