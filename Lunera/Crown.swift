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
  // Hier endet der Inhalt, obwohl das Dokument hoeher ist. Der Grund liegt dann davor und deckt den leeren Rest zu.
  private var bare: CGFloat?
  private var typing = false
  // Zuletzt gemeldete Farbe, und ob ein Bild sie bestaetigt hat. Nur dann gilt die naechste Meldung sofort.
  private var said: UIColor?
  private var trusted = false
  // Zaehlt sofort gesetzte Farben. Ein vorher bestelltes Bild darf sie nicht zuruecksetzen.
  private var order = 0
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
      w.scrollView.publisher(for: \.contentSize).sink { [weak self] size in
        self?.lay(size)
        self?.ended = false
        self?.reach()
      },
      w.scrollView.publisher(for: \.contentOffset).dropFirst().sink { [weak self] _ in
        self?.reach()
        self?.arrive()
        if self?.bare != nil { self?.cover() }
      },
      w.publisher(for: \.underPageBackgroundColor).sink { [weak self] color in
        guard let self else { return }
        // Ist das Ende zu sehen, zaehlt die gemessene Farbe. Sonst flackert es.
        if self.end == nil { self.foot.backgroundColor = color }
        self.ended = false
        self.reach()
      },
      NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification).sink { [weak self] _ in self?.keyboard(true) },
      NotificationCenter.default.publisher(for: UIResponder.keyboardDidHideNotification).sink { [weak self] _ in self?.keyboard(false) },
    ]
  }

  private func lay(_ size: CGSize) {
    if let b = bare, b >= size.height { bare = nil }
    foot.frame = CGRect(x: -2000, y: bare ?? size.height, width: size.width + 4000, height: 2000)
    cover()
  }

  // Schiebt iOS die Seite fuer die Tastatur hoch, liegt ein festes Eingabefeld ueber dem leeren Rest. Dann deckt ihn nichts zu.
  private func cover() {
    guard let scroll = web?.scrollView else { return }
    let front = bare != nil && !(typing && scroll.contentOffset.y + scroll.contentInset.top > 1)
    let z: CGFloat = front ? 1 : -1
    if foot.layer.zPosition != z { foot.layer.zPosition = z }
    // In den leeren Rest laesst sich auch nicht scrollen.
    guard #available(iOS 26.0, *), GlassMode.on, !typing, let w = web else { return }
    let spare: CGFloat = bare.map { scroll.contentSize.height - $0 } ?? 0
    let low: CGFloat = ((w as? PageView)?.spare ?? w.obscuredContentInsets.bottom) - spare
    if abs(scroll.contentInset.bottom - low) > 0.5 { scroll.contentInset.bottom = low }
  }

  private func keyboard(_ on: Bool) {
    typing = on
    cover()
  }

  // Eine andere Website beginnt ohne die Farbe der alten.
  func begin(_ url: URL?) {
    if bare != nil, let w = web {
      bare = nil
      lay(w.scrollView.contentSize)
    }
    if url?.host != host {
      sheet.backgroundColor = nil
      // Ist das Ende zu sehen, bleibt die letzte Farbe bis zur ersten Messung. Der Grund neuer Seiten ist oft erst weiss.
      borrowed = end != nil
      if !borrowed { foot.backgroundColor = web?.underPageBackgroundColor }
    }
    said = nil
    trusted = false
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
        guard !Task.isCancelled, let self, self.round == mine else { return }
        self.sample()
        self.sampleFoot()
      }
    }
  }

  // Die Seite meldet, dass sich ihr Rand oben oder unten geaendert hat. Eine eindeutige Farbe gilt sofort, das Bild prueft sie nach.
  func follow(_ css: String?, end low: Double?) {
    if let w = web {
      let now: CGFloat? = low.flatMap { $0 > 0 ? CGFloat($0) * w.scrollView.zoomScale : nil }
      if now != bare {
        bare = now
        lay(w.scrollView.contentSize)
        ended = false
        reach()
      }
    }
    said = css.flatMap(Crown.parse)
    if trusted, let color = said, end != nil, !Crown.near(color, foot.backgroundColor) {
      order += 1
      foot.backgroundColor = color
      painted()
    }
    chasing?.cancel()
    chasing = Task { [weak self] in
      // Gezeichnet wird erst kurz nach der Meldung.
      for wait in [0.05, 0.1, 0.25, 0.6] {
        try? await Task.sleep(nanoseconds: UInt64(wait * 1_000_000_000))
        guard !Task.isCancelled, let self else { return }
        self.sample()
        self.sampleFoot()
      }
    }
  }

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
    let scroll = w.scrollView, y: CGFloat = (bare ?? scroll.contentSize.height) - scroll.contentOffset.y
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
      guard !Task.isCancelled, let self else { return }
      self.waiting = nil
      self.sampleFoot()
    }
  }

  // Unter dem Ende geht die Farbe der letzten Zeile weiter. Was die Seite selbst angibt, stimmt nicht immer.
  private func sampleFoot() {
    guard let w = web, let y = end else { return }
    let c = WKSnapshotConfiguration()
    c.rect = CGRect(x: 0, y: y - 3, width: w.bounds.width, height: 1)
    c.afterScreenUpdates = false
    let mine = round, turn = order
    w.takeSnapshot(with: c) { [weak self] image, _ in
      MainActor.assumeIsolated {
        guard let self, self.round == mine, self.order == turn, self.end != nil, let image = image?.cgImage else { return }
        let color: UIColor? = Crown.color(Crown.pixels(image)) ?? self.web?.underPageBackgroundColor
        self.trusted = self.said != nil && Crown.near(self.said, color)
        self.borrowed = false
        guard color != self.foot.backgroundColor else { return }
        self.foot.backgroundColor = color
        self.painted()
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
