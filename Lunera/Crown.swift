import Combine
import UIKit
import WebKit

// Auf dem iPad haelt die Seite ganz oben Platz fuer das schwebende Feld frei.
// Diese Flaeche nimmt die Farbe an, mit der die Seite beginnt, sonst stuende dort ein leerer Streifen.
// Ebenso unter dem Ende der Seite, wo die Leiste liegt: Dort steht der Hintergrund der Seite.
@MainActor
final class Crown {
  private final class Sheet: UIView {
    var changed: () -> Void = {}

    override func traitCollectionDidChange(_ old: UITraitCollection?) {
      super.traitCollectionDidChange(old)
      if let old, old.userInterfaceStyle != traitCollection.userInterfaceStyle { changed() }
    }
  }

  private weak var web: WKWebView?
  private let sheet = Sheet(), foot = UIView()
  private var watchers: [AnyCancellable] = []
  private var round = 0
  private var looking: Task<Void, Never>?
  private var chasing: Task<Void, Never>?
  // Die Seite steht ganz oben, nur dort ist die Farbe oben zu messen.
  private var topped = false
  private var host: String?
  // Das Ende der Seite ist gerade zu sehen.
  private var ended = false
  private var waiting: Task<Void, Never>?
  // Das Dokument ist hoeher als sein Inhalt und malt darunter nur leeren Grund.
  private var bare = false
  // Zuletzt gemeldete Farbe, und ob ein Bild sie bestaetigt hat. Nur dann gilt die naechste Meldung sofort.
  private var said: UIColor?
  private var trusted = false
  // Von dieser Website gibt es schon ein Bild. Muss das erste noch warten, gilt bis dahin die gemeldete Farbe, sonst bliebe die alte stehen.
  private var measured = false
  // Zaehlt sofort gesetzte Farben. Ein vorher bestelltes Bild darf sie nicht zuruecksetzen.
  private var order = 0
  // Farbe am Rand vor der letzten Meldung, und wann die kam.
  private var former: (color: UIColor?, at: Date)?
  // Die Farbe stammt noch von der Website davor.
  private var borrowed = false
  // Der Grund unter der Seite hat eine andere Farbe bekommen.
  var painted: () -> Void = {}

  init(_ w: WKWebView) {
    web = w
    sheet.isUserInteractionEnabled = false
    // Hinter der Seite und hinter dem Zeichen fuer Neu laden.
    sheet.layer.zPosition = -1
    sheet.frame = CGRect(x: -2000, y: -2000, width: w.scrollView.bounds.width + 4000, height: 2000)
    sheet.autoresizingMask = .flexibleWidth
    w.scrollView.insertSubview(sheet, at: 0)
    sheet.changed = { [weak self] in self?.look() }
    foot.isUserInteractionEnabled = false
    foot.layer.zPosition = -1
    w.scrollView.insertSubview(foot, at: 0)
    watchers = [
      w.scrollView.publisher(for: \.contentSize).sink { [weak self] _ in
        self?.lay()
        self?.ended = false
        self?.reach()
      },
      w.scrollView.publisher(for: \.contentOffset).dropFirst().sink { [weak self] _ in
        self?.reach()
        self?.arrive()
        if self?.bare == true { self?.lay() }
      },
      w.publisher(for: \.underPageBackgroundColor).sink { [weak self] color in
        guard let self else { return }
        // Ist das Ende zu sehen, zaehlt die gemessene Farbe. Sonst flackert es.
        if self.end == nil { self.foot.backgroundColor = color }
        self.ended = false
        self.reach()
      },
    ]
    (w as? PageView)?.moved = { [weak self] in self?.lay() }
  }

  // Unterer Rand des freien Platzes, wenn darunter hinter der Leiste nichts von der Seite zu sehen ist.
  private var strip: CGFloat? {
    guard bare, #available(iOS 26.0, *), GlassMode.on, let w = web, w.obscuredContentInsets.bottom > 1 else { return nil }
    return w.bounds.height - w.obscuredContentInsets.bottom
  }

  // Sonst liegt der Grund unter dem Ende der Seite. Fuer den leeren Rest liegt er fest am Bildschirm und davor, also nie ueber dem freien Platz.
  func lay() {
    guard let scroll = web?.scrollView else { return }
    let size = scroll.contentSize
    var y = size.height, z: CGFloat = -1
    if let s = strip {
      y = max(scroll.contentOffset.y, -scroll.contentInset.top) + s
      z = 1
    }
    let place = CGRect(x: -2000, y: y, width: size.width + 4000, height: 2000)
    if foot.frame != place { foot.frame = place }
    if foot.layer.zPosition != z { foot.layer.zPosition = z }
  }

  // Eine andere Website beginnt ohne die Farbe der alten.
  func begin(_ url: URL?) {
    let shown = end != nil
    if bare {
      bare = false
      lay()
    }
    if url?.host != host {
      sheet.backgroundColor = nil
      // Ist das Ende zu sehen, bleibt die letzte Farbe bis zur ersten Messung. Der Grund neuer Seiten ist oft erst weiss.
      borrowed = shown
      if !borrowed { foot.backgroundColor = web?.underPageBackgroundColor }
    }
    said = nil
    trusted = false
    former = nil
    measured = false
    host = url?.host
    look()
  }

  // Mehrmals, weil Kopfzeilen oft erst nachgeladen werden und WebKit manche Seiten erst lange nach dem Laden zeichnet.
  // Gemessen wird nach 0,2, 0,9, 2,5, 6, 15 und 40 Sekunden.
  func look() {
    round += 1
    let mine = round
    looking?.cancel()
    looking = Task { [weak self] in
      for wait in [0.2, 0.7, 1.6, 3.5, 9, 25] {
        try? await Task.sleep(nanoseconds: UInt64(wait * 1_000_000_000))
        await Shots.shared.ready()
        guard !Task.isCancelled, let self, self.round == mine else { return }
        self.sample()
        self.sampleFoot()
      }
    }
  }

  // Die Seite meldet, dass sich ihr Rand oben oder unten geaendert hat. Eine eindeutige Farbe gilt sofort, das Bild prueft sie nach.
  func follow(_ css: String?, bare now: Bool) {
    if now != bare {
      bare = now
      lay()
      ended = false
      reach()
    }
    said = css.flatMap(Crown.parse)
    // Auch ohne bestaetigte Farbe zeigt das erste Bild nach einer Meldung oft noch die Seite davor.
    if let color = said, end != nil, !Crown.near(color, foot.backgroundColor) { former = (foot.backgroundColor, Date()) }
    if trusted || (!measured && Shots.shared.waits), let color = said, end != nil, !Crown.near(color, foot.backgroundColor) {
      order += 1
      foot.backgroundColor = color
      painted()
    }
    chasing?.cancel()
    chasing = Task { [weak self] in
      // Gezeichnet wird erst kurz nach der Meldung.
      for wait in [0.05, 0.1, 0.25, 0.6] {
        try? await Task.sleep(nanoseconds: UInt64(wait * 1_000_000_000))
        await Shots.shared.ready()
        guard !Task.isCancelled, let self else { return }
        self.sample()
        self.sampleFoot()
      }
    }
  }

  // Nach einer Meldung kann ein Bild noch die Seite davor zeigen. Es darf die neue Farbe nicht zuruecksetzen.
  // Erst das letzte Bild nach einer Sekunde entscheidet, falls die Meldung falsch war.
  nonisolated static func stale(_ seen: UIColor?, former: UIColor?, said: UIColor?, after: TimeInterval) -> Bool {
    after < 0.8 && near(seen, former) && !near(seen, said)
  }

  // Haengt eine Seite, kommt ein leeres Bild. Dann gilt, was sie zuletzt gemeldet hat, und erst danach ihr Grund, der oft weiss ist.
  nonisolated static func ground(_ seen: UIColor?, said: UIColor?, under: UIColor?) -> UIColor? { seen ?? said ?? under }

  nonisolated static func near(_ a: UIColor?, _ b: UIColor?) -> Bool {
    func parts(_ c: UIColor?) -> [CGFloat]? {
      var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
      guard let c, c.getRed(&r, green: &g, blue: &b, alpha: &a) else { return nil }
      return [r, g, b, a]
    }
    guard let x = parts(a), let y = parts(b) else { return false }
    return zip(x, y).allSatisfy { abs($0 - $1) < 0.03 }
  }

  // Nur deckende Farben: rgb(17, 17, 17).
  nonisolated static func parse(_ css: String) -> UIColor? {
    guard css.hasPrefix("rgb("), css.hasSuffix(")") else { return nil }
    let parts = css.dropFirst(4).dropLast().split(separator: ",").compactMap { Double($0.trimmingCharacters(in: .whitespaces)) }
    guard parts.count == 3, parts.allSatisfy({ (0...255).contains($0) }) else { return nil }
    return UIColor(red: parts[0] / 255, green: parts[1] / 255, blue: parts[2] / 255, alpha: 1)
  }

  // War die Seite beim Laden schon weitergescrollt, fehlt die Farbe oben noch.
  private func arrive() {
    let now = top != nil
    guard now != topped else { return }
    topped = now
    if now { look() }
  }

  // Nach einer Beruehrung kann eine kurze Seite ganz anders aussehen, ohne dass sich ihr Mass aendert.
  func touched() { if end != nil { look() } }

  // Abstand vom oberen Rand bis zum Ende der Seite, solange es zu sehen ist.
  private var end: CGFloat? {
    guard let w = web, w.window != nil, !w.isHidden, w.bounds.width > 0 else { return nil }
    if let s = strip { return s }
    let scroll = w.scrollView, y: CGFloat = scroll.contentSize.height - scroll.contentOffset.y
    return y > scroll.contentInset.top + 4 && y < w.bounds.height - 1 ? y : nil
  }

  private func reach() {
    let now = end != nil
    if borrowed, !now {
      borrowed = false
      foot.backgroundColor = web?.underPageBackgroundColor
    }
    guard now != ended else { return }
    ended = now
    guard now, waiting == nil else { return }
    waiting = Task { [weak self] in
      try? await Task.sleep(nanoseconds: 150_000_000)
      await Shots.shared.ready()
      guard !Task.isCancelled, let self else { return }
      self.waiting = nil
      self.sampleFoot()
    }
  }

  // Unter dem Ende geht die Farbe der letzten Zeile weiter. Was die Seite selbst angibt, stimmt nicht immer.
  private func sampleFoot() {
    // Verschoben steht ueber der Leiste der leere Rest, nicht die letzte Zeile. Dann bleibt die Farbe.
    if strip != nil, let s = web?.scrollView, s.contentOffset.y + s.contentInset.top > 1 { return }
    guard let w = web, let y = end else { return }
    let c = WKSnapshotConfiguration()
    c.rect = CGRect(x: 0, y: y - 3, width: w.bounds.width, height: 1)
    c.afterScreenUpdates = false
    let mine = round, turn = order, now = Date()
    Shots.shared.time {
      w.takeSnapshot(with: c) { [weak self] image, _ in
        MainActor.assumeIsolated {
          guard let self, self.round == mine, self.order == turn, self.end != nil, let image = image?.cgImage else { return }
          let seen: UIColor? = Crown.color(Crown.pixels(image))
          let color = Crown.ground(seen, said: self.said, under: self.web?.underPageBackgroundColor)
          if let f = self.former, Crown.stale(color, former: f.color, said: self.said, after: now.timeIntervalSince(f.at)) {
            #if DEBUG
            Demo.note("Rand, altes Bild verworfen nach \(Int(now.timeIntervalSince(f.at) * 1000)) ms")
            #endif
            return
          }
          self.trusted = self.said != nil && Crown.near(self.said, seen)
          self.borrowed = false
          self.measured = true
          guard color != self.foot.backgroundColor else { return }
          #if DEBUG
          if ProcessInfo.processInfo.environment["LUNERA_TAKT"] != nil {
            var white: CGFloat = 0
            color?.getWhite(&white, alpha: nil)
            Marks.add("Rand aus \(seen == nil ? "leerem Bild" : "Bild"), Helligkeit \(Int(white * 100))")
          }
          #endif
          self.foot.backgroundColor = color
          self.painted()
        }
      }
    }
  }

  private var top: CGFloat? {
    guard let w = web, w.window != nil, !w.isHidden, w.bounds.width > 0 else { return nil }
    let inset = w.scrollView.contentInset.top
    return inset > 0 && abs(w.scrollView.contentOffset.y + inset) <= 1 ? inset : nil
  }

  private func sample() {
    guard let w = web, let y = top else { return }
    let c = WKSnapshotConfiguration()
    c.rect = CGRect(x: 0, y: y, width: w.bounds.width, height: 1)
    c.afterScreenUpdates = false
    let mine = round
    Shots.shared.time {
      w.takeSnapshot(with: c) { [weak self] image, _ in
        MainActor.assumeIsolated {
          guard let self, self.round == mine, self.top != nil, let image = image?.cgImage else { return }
          let color: UIColor? = Crown.color(Crown.pixels(image))
          guard color != self.sheet.backgroundColor else { return }
          self.sheet.backgroundColor = color
          self.painted()
        }
      }
    }
  }

  nonisolated static func pixels(_ image: CGImage) -> [UInt8] {
    let count = 64
    var data = [UInt8](repeating: 0, count: count * 4)
    data.withUnsafeMutableBytes { raw in
      guard let space = CGColorSpace(name: CGColorSpace.sRGB),
            let x = CGContext(data: raw.baseAddress, width: count, height: 1, bitsPerComponent: 8, bytesPerRow: count * 4,
                              space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { return }
      x.draw(image, in: CGRect(x: 0, y: 0, width: count, height: 1))
    }
    return data
  }

  // Haeufigste Farbe. Leer, wenn die Seite dort keinen eigenen Hintergrund hat.
  nonisolated static func color(_ data: [UInt8]) -> UIColor? {
    var groups: [Int: [Int]] = [:]
    var clear = 0
    for i in stride(from: 0, to: data.count - 3, by: 4) {
      if data[i + 3] < 250 { clear += 1; continue }
      let r = Int(data[i] >> 4), g = Int(data[i + 1] >> 4), b = Int(data[i + 2] >> 4)
      let key: Int = r * 256 + g * 16 + b
      groups[key, default: []].append(i)
    }
    var most: [Int] = [], best = -1
    for (key, list) in groups where list.count > most.count || (list.count == most.count && key > best) {
      most = list
      best = key
    }
    guard !most.isEmpty, most.count >= clear else { return nil }
    func mean(_ part: Int) -> CGFloat {
      var sum = 0
      for i in most { sum += Int(data[i + part]) }
      return CGFloat(sum) / CGFloat(most.count) / 255
    }
    return UIColor(red: mean(0), green: mean(1), blue: mean(2), alpha: 1)
  }
}
