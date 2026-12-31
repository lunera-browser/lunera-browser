import struct SwiftUI.Binding
import WebKit
import XCTest
@testable import Lunera

@MainActor
final class CoreTests: XCTestCase {
  private var dir: URL!

  override func setUp() async throws {
    dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
  }

  override func tearDown() async throws { try? FileManager.default.removeItem(at: dir) }

  func testAddress() {
    let cases: [(String, String?)] = [
      ("lunera.lu", "https://lunera.lu"),
      (" LUNERA.lu/download?x=1 ", "https://LUNERA.lu/download?x=1"),
      ("http://example.org/a", "http://example.org/a"),
      ("localhost:8080/artikel", "http://localhost:8080/artikel"),
      ("192.168.1.1", "http://192.168.1.1"),
      ("wetter lissabon", "https://duckduckgo.com/?q=wetter%20lissabon"),
      ("c++ & mehr", "https://duckduckgo.com/?q=c%2B%2B%20%26%20mehr"),
      ("3.14", "https://duckduckgo.com/?q=3.14"),
      ("1.2.3.999", "https://duckduckgo.com/?q=1.2.3.999"),
      ("jemand@example.org", "https://duckduckgo.com/?q=jemand@example.org"),
      ("z.b. brot", "https://duckduckgo.com/?q=z.b.%20brot"),
      ("javascript:alert(1)", "https://duckduckgo.com/?q=javascript:alert(1)"),
      ("file:///etc/hosts", "https://duckduckgo.com/?q=file:///etc/hosts"),
      ("wort", "https://duckduckgo.com/?q=wort"),
      ("   ", nil),
    ]
    for (i, o) in cases { XCTAssertEqual(Address.resolve(i)?.absoluteString, o, i) }
  }

  func testCrown() {
    func row(_ parts: [(Int, [UInt8])]) -> [UInt8] { parts.flatMap { p in (0..<p.0).flatMap { _ in p.1 } } }
    func parts(_ c: UIColor?) -> [CGFloat]? {
      var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
      guard let c, c.getRed(&r, green: &g, blue: &b, alpha: &a) else { return nil }
      return [r, g, b]
    }
    // Die haeufigste Farbe zaehlt, nicht das Zeichen in der Mitte.
    let blue: [UInt8] = [0, 0, 255, 255], white: [UInt8] = [255, 255, 255, 255], none: [UInt8] = [0, 0, 0, 0]
    XCTAssertEqual(parts(Crown.color(row([(40, blue), (24, white)]))), [0, 0, 1])
    XCTAssertNil(Crown.color(row([(64, none)])))
    XCTAssertNil(Crown.color(row([(20, blue), (44, none)])))
    XCTAssertNil(Crown.color([]))
    XCTAssertEqual(parts(Crown.parse("rgb(0, 0, 255)")), [0, 0, 1])
    XCTAssertTrue(Crown.near(Crown.parse("rgb(17, 17, 17)"), Crown.parse("rgb(18, 16, 17)")))
    XCTAssertFalse(Crown.near(Crown.parse("rgb(17, 17, 17)"), Crown.parse("rgb(255, 255, 255)")))
    XCTAssertFalse(Crown.near(nil, nil))
    for bad in ["rgba(0, 0, 0, 0)", "", "rgb(1, 2)", "rgb(1, 2, 999)", "color(srgb 0 0 0)"] { XCTAssertNil(Crown.parse(bad)) }
  }

  // Ein Bild von vor dem Farbwechsel setzt den Rand nicht zurueck, ein spaeteres schon.
  func testCrownStale() {
    let white = Crown.parse("rgb(255, 255, 255)"), dark = Crown.parse("rgb(17, 17, 17)"), sand = Crown.parse("rgb(242, 223, 184)")
    XCTAssertTrue(Crown.stale(white, former: white, said: dark, after: 0.05))
    XCTAssertTrue(Crown.stale(white, former: white, said: dark, after: 0.4))
    XCTAssertFalse(Crown.stale(white, former: white, said: dark, after: 1), "Falsche Meldung bleibt stehen")
    XCTAssertFalse(Crown.stale(dark, former: white, said: dark, after: 0.05))
    XCTAssertFalse(Crown.stale(sand, former: white, said: dark, after: 0.05), "Dritte Farbe kommt aus der Seite")
    XCTAssertFalse(Crown.stale(white, former: nil, said: dark, after: 0.05))
    XCTAssertFalse(Crown.stale(nil, former: white, said: dark, after: 0.05))
  }

  // Nach einem langsamen Bild bleibt der Hauptfaden laenger frei, hoechstens 5 s.
  func testShotsPause() {
    XCTAssertEqual(Shots.pause(after: 0.005), 0.02, accuracy: 0.001)
    XCTAssertEqual(Shots.pause(after: 0.5), 2, accuracy: 0.001)
    XCTAssertEqual(Shots.pause(after: 39), 5)
    XCTAssertEqual(Shots.pause(after: -1), 0)
  }

  // Ein leeres Bild macht den Rand einer dunklen Seite nicht weiss.
  func testCrownGround() {
    let white = Crown.parse("rgb(255, 255, 255)"), dark = Crown.parse("rgb(17, 17, 17)")
    XCTAssertTrue(Crown.near(Crown.ground(nil, said: dark, under: white), dark))
    XCTAssertTrue(Crown.near(Crown.ground(white, said: dark, under: dark), white), "Das Bild geht vor")
    XCTAssertTrue(Crown.near(Crown.ground(nil, said: nil, under: white), white))
    XCTAssertNil(Crown.ground(nil, said: nil, under: nil))
  }

  func testEngines() {
    defer { Address.engine = .duckduckgo }
    for e in Engine.allCases {
      Address.engine = e
      XCTAssertEqual(Address.resolve("rot & blau")?.absoluteString, e.base + "?q=rot%20%26%20blau")
      XCTAssertEqual(Address.resolve("lunera.lu")?.absoluteString, "https://lunera.lu")
    }
  }

  func testCopied() {
    XCTAssertEqual(Address.pick(from: "Schau mal: https://lunera.lu/download bis dann")?.absoluteString, "https://lunera.lu/download")
    XCTAssertEqual(Address.pick(from: " lunera.lu \n")?.absoluteString, "https://lunera.lu")
    XCTAssertNil(Address.pick(from: "nur ein Satz"))
    XCTAssertNil(Address.pick(from: "wort"))
    XCTAssertNil(Address.pick(from: ""))
  }

  func testPreviews() throws {
    let folder = dir.appendingPathComponent("Tabs"), p = Previews(directory: folder)
    func files() -> [String] { (try? FileManager.default.contentsOfDirectory(atPath: folder.path)) ?? [] }
    let picture = UIGraphicsImageRenderer(size: CGSize(width: 20, height: 40)).image { c in
      UIColor.red.setFill()
      c.fill(CGRect(x: 0, y: 0, width: 20, height: 40))
    }
    let open = UUID(), hidden = UUID()
    p.put(picture, for: hidden, secret: true)
    p.flush()
    XCTAssertNotNil(p.image(for: hidden))
    XCTAssertEqual(files(), [], "Privates Bild auf der Platte")
    p.put(picture, for: open, secret: false)
    p.flush()
    XCTAssertEqual(files(), [open.uuidString + ".jpg"])
    XCTAssertNotNil(Previews(directory: folder).image(for: open), "Bild fehlt nach Neustart")
    p.keep([hidden])
    p.flush()
    XCTAssertEqual(files(), [])
    XCTAssertNil(p.image(for: open))
    XCTAssertNotNil(p.image(for: hidden))
    p.clear()
    XCTAssertNil(p.image(for: hidden))
  }

  func testBarContrast() {
    for (t, p) in Tint.allCases.map({ ($0.rawValue, Palette.of($0)) }) + [("privat", Palette.privat)] {
      for dark in [false, true] {
        for g in BarTint.grounds(p, dark: dark) {
          XCTAssertGreaterThanOrEqual(p.textPair.value(dark: dark).contrast(g), 4.5, "Text \(t) dark=\(dark)")
          for c in Space.colors {
            XCTAssertGreaterThanOrEqual(SpaceMark.pair(c.hex, p).value(dark: dark).contrast(g), 3, "\(c.key) \(t) dark=\(dark)")
          }
        }
      }
    }
  }

  func testBar() {
    XCTAssertEqual(BarSize().inset(.curve), 84)
    XCTAssertEqual(BarSize(width: 375, home: false).inset(.curve), 76)
    XCTAssertEqual(BarSize(width: 874, home: true, flat: true).inset(.curve), 56)
    XCTAssertEqual(BarSize().inset(.buttons), 72)
    let name = "lunera-test-\(UUID().uuidString)", d = UserDefaults(suiteName: name)!
    defer { d.removePersistentDomain(forName: name) }
    XCTAssertEqual(Settings(store: d).barLook, .curve)
    Settings(store: d).barLook = .buttons
    XCTAssertEqual(Settings(store: d).barLook, Pad.on ? .curve : .buttons)
    XCTAssertEqual(BarLook.read("buttons", pad: false), .buttons)
    XCTAssertEqual(BarLook.read("buttons", pad: true), .curve)
    XCTAssertEqual(BarLook.read(nil, pad: false), .curve)
    // Das Feld bleibt in jeder Groesse mindestens 5 Punkte innerhalb der Kurve.
    for size in [BarSize(), BarSize(width: 375, home: false), BarSize(width: 874, flat: true)] {
      let k = Kurve(size), x = max(0, k.radius - (k.leading - k.line) - k.nest), y = max(0, k.radius - k.top - k.nest)
      XCTAssertGreaterThan(k.radius - k.nest - (x * x + y * y).squareRoot(), 4.9)
    }
  }

  // Der Tropfen beginnt und endet an den ruhenden Lagen, die Adresse liegt dabei immer auf Glas.
  func testTropfen() {
    let panel = CGRect(x: 8, y: 8, width: 276, height: 780), field = CGRect(x: 410, y: 6, width: 360, height: 38)
    for closing in [true, false] {
      for page in [true, false] {
        let f = page ? field : CGRect(x: 568, y: 6, width: 0, height: 38)
        for i in 0...130 {
          let d = Drop.at(Double(i) / 100, closing: closing, panel: panel, field: f)
          for b in [d.panel, d.field].compactMap({ $0 }) {
            XCTAssertGreaterThan(min(b.w, b.h), 20, "Bild \(i)")
            XCTAssertGreaterThanOrEqual(b.r, 0)
            XCTAssertLessThanOrEqual(b.r, min(b.w, b.h) / 2 + 0.01)
          }
          XCTAssertTrue((0...1).contains(d.side) && d.near >= 0)
          if page, let b = d.field {
            XCTAssertLessThan(b.x, f.minX + 5, "Adresse liegt immer auf Glas")
            XCTAssertGreaterThan(b.x + b.w, f.maxX - 5)
          }
        }
      }
    }
    let shut = Drop.at(2, closing: true, panel: panel, field: field), open = Drop.at(2, closing: false, panel: panel, field: field)
    XCTAssertNil(shut.panel)
    XCTAssertEqual(shut.field, Drop.Box(x: 366, y: 6, w: 492, h: 38, r: 14))
    XCTAssertEqual(open.panel, Drop.Box(x: 8, y: 8, w: 276, h: 780, r: 26))
    XCTAssertEqual(open.field, Drop.Box(x: 410, y: 6, w: 360, h: 38, r: 14))
    // Beginn und Ende passen ohne Sprung an die ruhenden Lagen.
    XCTAssertEqual(Drop.at(0, closing: true, panel: panel, field: field).panel, open.panel)
    XCTAssertEqual(Drop.at(0, closing: false, panel: panel, field: field).field, shut.field)
    XCTAssertEqual(Drop.at(1.199, closing: true, panel: panel, field: field).field?.w ?? 0, 492, accuracy: 1)
    XCTAssertEqual(Drop.at(1.199, closing: false, panel: panel, field: field).panel?.w ?? 0, 276, accuracy: 1)
    XCTAssertNil(Drop.at(2, closing: true, panel: nil, field: field).panel)
  }

  // Eine grosse Flaeche ist nie leer, und beim Umkehren springt nichts.
  func testTropfenInhalt() {
    let panel = CGRect(x: 8, y: 8, width: 276, height: 780), field = CGRect(x: 410, y: 6, width: 360, height: 38)
    for closing in [true, false] {
      for i in 0...130 {
        let z = Double(i) / 100, d = Drop.at(z, closing: closing, panel: panel, field: field)
        if let b = d.panel, b.w > 200 { XCTAssertGreaterThan(d.show, 0.9, "Bild \(i)") }
        XCTAssertTrue((0...1).contains(d.show) && (0...1).contains(d.grip))
        guard z < Drop.time else { continue }
        // Im Augenblick des Umkehrens sieht alles aus wie davor, danach gilt die neue Bewegung.
        let from = Drop.turn(z, closing: !closing), now = Date(timeIntervalSinceReferenceDate: 1000)
        let drip = Drip(start: now.addingTimeInterval(-from / Drop.pace), old: z, turned: now)
        let first = drip.drop(now, closing: !closing, panel: panel, field: field, knob: nil)
        XCTAssertEqual(first.field?.x ?? 0, d.field?.x ?? 0, accuracy: 0.01, "Bild \(i)")
        XCTAssertEqual(first.field?.w ?? 0, d.field?.w ?? 0, accuracy: 0.01, "Bild \(i)")
        XCTAssertEqual(first.grip, d.grip, accuracy: 0.001)
        XCTAssertEqual(first.show, d.show, accuracy: 0.001)
        if let b = d.panel { XCTAssertEqual(first.panel?.w ?? 0, b.w, accuracy: 0.01, "Bild \(i)") }
        let after = Drip.soft + 0.001, later = drip.drop(now.addingTimeInterval(after), closing: !closing, panel: panel, field: field, knob: nil)
        let plain = Drop.at(from + after * Drop.pace, closing: !closing, panel: panel, field: field)
        XCTAssertEqual(later.field?.x ?? 0, plain.field?.x ?? 1, accuracy: 0.1, "Bild \(i)")
        XCTAssertEqual(later.panel?.w ?? 0, plain.panel?.w ?? 0, accuracy: 0.1, "Bild \(i)")
      }
    }
    XCTAssertEqual(Drop.at(2, closing: false, panel: panel, field: field).show, 1)
    XCTAssertEqual(Drop.at(2, closing: true, panel: panel, field: field).grip, 1)
    let tap = Date(timeIntervalSinceReferenceDate: 1000)
    XCTAssertTrue(Drip(start: tap).again(tap.addingTimeInterval(0.2)))
    XCTAssertFalse(Drip(start: tap).again(tap.addingTimeInterval(0.4)))
    XCTAssertTrue(Drip(start: tap.addingTimeInterval(-0.5), old: 0.3, turned: tap).again(tap.addingTimeInterval(0.2)))
    XCTAssertFalse(Drip().again(tap))
    XCTAssertEqual(Drop.turn(1.19, closing: true), 0)
    XCTAssertEqual(Drop.turn(1.19, closing: false), 0)
  }

  // Ueber die ganze Breite bleibt die Leiste stehen, der Tropfen endet im Knopf links.
  func testTropfenBreit() {
    let panel = CGRect(x: 8, y: 50, width: 276, height: 738), size = BarSize(width: 1180), bar = Side.bar(size), knob = bar.minX + 24
    XCTAssertEqual(bar, CGRect(x: 8, y: 6, width: 1164, height: 38))
    for closing in [true, false] {
      for i in 0...130 {
        let d = Drop.at(Double(i) / 100, closing: closing, panel: panel, field: bar, knob: knob)
        XCTAssertEqual(d.field?.x, bar.minX)
        XCTAssertEqual(d.field?.w, bar.width)
        XCTAssertGreaterThan(d.field?.h ?? 0, 34)
        XCTAssertLessThan(d.field?.h ?? 99, 42)
        if let b = d.panel {
          XCTAssertGreaterThan(min(b.w, b.h), 20, "Bild \(i)")
          XCTAssertLessThanOrEqual(b.r, min(b.w, b.h) / 2 + 0.01)
        }
      }
    }
    let begin = Drop.at(0, closing: true, panel: panel, field: bar, knob: knob).panel
    XCTAssertEqual(begin, Drop.Box(x: 8, y: 50, w: 276, h: 738, r: 26))
    let last = Drop.at(0.4, closing: true, panel: panel, field: bar, knob: knob).panel
    XCTAssertEqual((last?.x ?? 0) + (last?.w ?? 0) / 2, knob, accuracy: 6)
    XCTAssertNil(Drop.at(2, closing: true, panel: panel, field: bar, knob: knob).panel)
    // Adresse mittig und frei von den Knoepfen, auch neben den Fensterknoepfen.
    for z in [size, BarSize(width: 820), BarSize(width: 600), BarSize(width: 600, corner: CGSize(width: 70, height: 20))] {
      let b = Side.bar(z), w = Side.address(z)
      XCTAssertGreaterThan(w, 120)
      XCTAssertGreaterThanOrEqual((z.width - w) / 2, b.minX + 134)
      XCTAssertLessThanOrEqual((z.width + w) / 2, b.maxX - 90)
    }
  }

  // Hin und zurueck liegen auseinander, damit die Leiste an der Grenze nicht flackert.
  func testDuskNext() {
    XCTAssertFalse(Dusk.next(false, gray: 80, level: 80))
    XCTAssertTrue(Dusk.next(false, gray: 79, level: 80))
    XCTAssertTrue(Dusk.next(true, gray: 105, level: 80))
    XCTAssertFalse(Dusk.next(true, gray: 106, level: 80))
    var on = false, turns = 0
    for v in [120.0, 78, 84, 76, 95, 81, 104, 79, 140, 90, 84] {
      let now = Dusk.next(on, gray: v, level: 80)
      if now != on { turns += 1 }
      on = now
    }
    XCTAssertEqual(turns, 2)
    for p in Tint.allCases.map({ Palette.of($0) }) + [Palette.privat] {
      for side in [false, true] {
        let v = BarTint.level(p, side: side)
        XCTAssertGreaterThanOrEqual(v, Dusk.least, "Dunkle Seiten bleiben hell")
        XCTAssertLessThan(v, 130, "Schaltet zu frueh um")
      }
    }
  }

  func testDuskDarkest() throws {
    // Zeichnet in Punkten, oben links ist null.
    func image(_ size: CGSize, _ draw: (CGContext) -> Void) throws -> CGImage {
      let f = UIGraphicsImageRendererFormat()
      f.scale = 1
      return try XCTUnwrap(UIGraphicsImageRenderer(size: size, format: f).image { draw($0.cgContext) }.cgImage)
    }
    func fill(_ c: CGContext, _ gray: CGFloat, _ r: CGRect) {
      c.setFillColor(UIColor(white: gray, alpha: 1).cgColor)
      c.fill(r)
    }
    let size = CGSize(width: 384, height: 120), all = CGRect(origin: .zero, size: size)
    func value(_ draw: (CGContext) -> Void) throws -> Double { Dusk.darkest(try image(size, draw), size: size) }
    XCTAssertGreaterThan(try value { _ in }, 250, "Ohne Hintergrund gilt Weiss")
    XCTAssertGreaterThan(try value { fill($0, 1, all) }, 250)
    XCTAssertLessThan(try value { fill($0, 0, all) }, 5)
    // Zeilen aus schwarzem Text decken etwa ein Viertel der Flaeche.
    XCTAssertGreaterThan(try value { c in
      fill(c, 1, all)
      for y in stride(from: 6, to: 120, by: 24) { for x in stride(from: 0, to: 384, by: 8) { fill(c, 0, CGRect(x: x, y: y, width: 5, height: 9)) } }
    }, 150, "Schwarzer Text schaltet um")
    XCTAssertLessThan(try value { c in
      fill(c, 1, all)
      fill(c, 0, CGRect(x: 0, y: 0, width: 192, height: 120))
    }, 5, "Halb schwarze Seite bleibt hell")
    // Ein dunkles Bild auf weisser Seite reicht.
    XCTAssertLessThan(try value { c in
      fill(c, 1, all)
      fill(c, 0, CGRect(x: 240, y: 0, width: 96, height: 120))
    }, 40, "Dunkles Bild wird uebersehen")
  }

  func testDuskZones() {
    let page = CGSize(width: 402, height: 812), phone = BarSize()
    func zones(_ l: PadLayout, _ z: BarSize, look: BarLook = .curve, full: Bool = false, left: Bool = false, side: CGFloat? = nil, covered: Bool = false) -> [Dusk.Zone] {
      DuskWatch.zones(l, size: z, look: look, full: full, left: left, side: side, covered: covered)
    }
    XCTAssertEqual(zones(.phone, phone).map { $0.rect(in: page, safe: 34) }, [CGRect(x: 0, y: 694, width: 402, height: 118)])
    XCTAssertTrue(zones(.phone, phone, look: .buttons).isEmpty)
    let wide = BarSize(width: 1180), pad = CGSize(width: 1180, height: 796)
    XCTAssertEqual(zones(.corner, wide, covered: true), zones(.corner, wide), "Nach der Suche waere die Leiste kurz hell")
    XCTAssertEqual(zones(.corner, wide).map { $0.rect(in: pad, safe: 20).maxX }, [1180])
    XCTAssertEqual(zones(.corner, wide, left: true).map { $0.rect(in: pad, safe: 20).minX }, [0])
    // Eingeklappt mit den Knoepfen am Feld, offen dazu die Seitenleiste.
    XCTAssertEqual(zones(.side, wide).map { $0.rect(in: pad, safe: 20) }, [CGRect(x: 366, y: 6, width: 492, height: 38)])
    XCTAssertEqual(zones(.side, wide, side: 292).map { $0.rect(in: pad, safe: 20) },
                   [CGRect(x: 410, y: 6, width: 360, height: 38), CGRect(x: 8, y: 8, width: 276, height: 788)])
    XCTAssertEqual(zones(.side, wide, full: true).map { $0.rect(in: pad, safe: 20) }, [Side.bar(wide)])
    XCTAssertEqual(zones(.drawer, BarSize(width: 820)).count, 1)
    XCTAssertEqual(zones(.drawer, BarSize(width: 820), covered: true).count, 2)
  }

  // Schrift, Akzent und Spaces auf dem Glas ueber jeder Seite, bei der dieses Aussehen gilt.
  func testGlasKontrast() {
    for p in Tint.allCases.map({ Palette.of($0) }) + [Palette.privat] {
      for dark in [false, true] {
        let grounds = BarTint.grounds(p, dark: dark)
        for g in grounds { XCTAssertGreaterThanOrEqual(p.textPair.value(dark: dark).contrast(g), 4.5) }
        let a = p.accentPair.value(dark: dark).readable(on: grounds, towards: p.textPair.value(dark: dark), least: 3.05)
        for g in grounds { XCTAssertGreaterThanOrEqual(a.contrast(g), 3) }
        for g in BarTint.grounds(p, dark: dark, side: true) {
          XCTAssertGreaterThanOrEqual(p.textPair.value(dark: dark).contrast(g), 4.5)
          for c in Space.colors { XCTAssertGreaterThanOrEqual(SpaceMark.pair(c.hex, p, side: true).value(dark: dark).contrast(g), 3) }
        }
      }
    }
  }

  // Der Regler fuer das Glas: links deckend, rechts klar, in jeder Stellung lesbar.
  func testGlasRegler() {
    var p = Palette.of(.sturm)
    XCTAssertEqual(BarTint.tint(p, dark: false, side: true), 0.22, accuracy: 0.001)
    p.glass = 0
    XCTAssertEqual(BarTint.tint(p, dark: false, side: true), 1, accuracy: 0.001)
    p.glass = 1
    XCTAssertEqual(BarTint.tint(p, dark: false, side: true), 0, accuracy: 0.001)
    for base in Tint.allCases.map({ Palette.of($0) }) + [Palette.privat] {
      var q = base
      for step in 0...10 {
        q.glass = Double(step) / 10
        XCTAssertLessThan(BarTint.level(q, side: true), 160, "Schaltet zu frueh um")
        for dark in [false, true] {
          let text = q.textPair.value(dark: dark)
          for side in [false, true] {
            for g in BarTint.grounds(q, dark: dark, side: side) { XCTAssertGreaterThanOrEqual(text.contrast(g), 4.5) }
          }
          for g in GlassTint.bar.grounds(q, dark: dark) + GlassTint.sheet.grounds(q, dark: dark) { XCTAssertGreaterThanOrEqual(text.contrast(g), 4.5) }
        }
      }
    }
  }

  // Klares Glas: Ueber jeder Seite bekommt die Schrift genug eigene Farbe, ueber ruhigen Seiten bleibt es ganz durchsichtig.
  func testGlasKlar() {
    var p = Palette.of(.kobalt)
    XCTAssertEqual(p.clarity, 0, accuracy: 0.001, "Die Vorgabe bleibt milchig")
    p.glass = 1
    XCTAssertEqual(p.clarity, 1, accuracy: 0.001)
    XCTAssertEqual(BarTint.thin(p, veil: 0), 0, accuracy: 0.001)
    XCTAssertEqual(GlassTint.tile(p, clear: true), 0, accuracy: 0.001)
    let white = Veil.gray(255), black = Veil.gray(0)
    // Das Glas nimmt das Aussehen, das zur Seite passt, in beide Richtungen.
    for night in [false, true] {
      let v = Veil(p, night: night)
      for now in [false, true] {
        let day = v.choose(dark: now, [white]), dusk = v.choose(dark: now, [black])
        XCTAssertFalse(day.dark)
        XCTAssertTrue(dusk.dark)
        XCTAssertEqual(day.veil + dusk.veil, 0, accuracy: 0.001)
      }
    }
    let pages: [[RGBA]] = [[white], [black], [white, black], [Veil.gray(120)], [RGBA(hex: 0x0000FF)], [RGBA(hex: 0xFF0000), white],
                           [RGBA(hex: 0x00FF00), black], [RGBA(hex: 0x8A2BE2), RGBA(hex: 0xFFD400)]]
    for base in Tint.allCases.map({ Palette.of($0) }) + [Palette.privat] {
      var q = base
      q.glass = 1
      for night in [false, true] {
        let v = Veil(q, night: night)
        for page in pages {
          let got = v.choose(dark: night, page), look = got.dark ? v.dark : v.light
          for c in page { XCTAssertGreaterThanOrEqual(look.text.contrast(BarTint.mix(c, look.surface, got.veil)), 4.5) }
          XCTAssertLessThan(got.veil, 0.8, "Kaum noch Glas")
          // Vor einem Wechsel bleibt das bisherige Aussehen kurz stehen und muss auch lesbar sein.
          for dark in [false, true] {
            let same = dark ? v.dark : v.light, veil = v.need(dark: dark, page)
            for c in page { XCTAssertGreaterThanOrEqual(same.text.contrast(BarTint.mix(c, same.surface, veil)), 4.5) }
          }
        }
        for shade in [1.0, 0.7] {
          let f = Veil.rest(q, night: night, shade: shade), look = night ? v.dark : v.light
          for c in q.floors(dark: night) {
            let g = RGBA(c.r * shade, c.g * shade, c.b * shade)
            XCTAssertGreaterThanOrEqual(look.text.contrast(BarTint.mix(g, look.surface, f)), 4.5)
          }
        }
      }
    }
  }

  // Ein Video hinter der Leiste gilt als Bewegung, eine stehende Seite nicht.
  func testDuskBewegung() {
    let a = [Veil.gray(255), Veil.gray(0)]
    XCTAssertFalse(Dusk.differs(nil, a))
    XCTAssertFalse(Dusk.differs(a, a))
    XCTAssertFalse(Dusk.differs(a, [Veil.gray(250), Veil.gray(5)]))
    XCTAssertTrue(Dusk.differs(a, [Veil.gray(255), Veil.gray(60)]))
    XCTAssertTrue(Dusk.differs(a, [Veil.gray(255)]))
  }

  // Menue, Boegen und Tab-Uebersicht: lesbar ueber schwarzen, weissen und bunten Seiten, auch mit eigenen Farben.
  func testGlasBoegen() {
    let before = Palette.own
    defer {
      Palette.own = before
      Palette.more = []
    }
    var all = Tint.allCases.filter { $0 != .eigene }.map { Palette.of($0) } + [Palette.privat]
    for hex: UInt32 in [0xFF0000, 0xFFFF00, 0x00FF00, 0x00FFFF, 0x0000FF, 0xFF00FF, 0xFFFFFF, 0x000000] {
      Palette.own = RGBA(hex: hex)
      Palette.more = []
      all.append(Palette.of(.eigene))
      Palette.more = [RGBA(hex: ~hex & 0xFFFFFF), RGBA(hex: 0x3F6E8C), RGBA(hex: 0xFFFF00)]
      all.append(Palette.of(.eigene))
    }
    for p in all {
      for dark in [false, true] {
        let text = p.textPair.value(dark: dark), text2 = p.text2Pair.value(dark: dark), field = p.fieldPair.value(dark: dark)
        let red = GlassTint.sheet.ink(Palette.dangerPair, p).value(dark: dark)
        let accent = GlassTint.sheet.ink(p.accentPair, p, least: 3.05).value(dark: dark)
        for g in GlassTint.bar.grounds(p, dark: dark) {
          XCTAssertGreaterThanOrEqual(text.contrast(g), 4.5)
          XCTAssertGreaterThanOrEqual(text2.contrast(g), 3)
          XCTAssertGreaterThanOrEqual(text.contrast(BarTint.mix(g, field, GlassTint.well)), 4.5)
        }
        for g in GlassTint.sheet.grounds(p, dark: dark) {
          XCTAssertGreaterThanOrEqual(text2.contrast(g), 4.5)
          XCTAssertGreaterThanOrEqual(text2.contrast(BarTint.mix(g, field, GlassTint.well)), 4.5)
          XCTAssertGreaterThanOrEqual(red.contrast(g), 4.5)
          XCTAssertGreaterThanOrEqual(accent.contrast(g), 3)
        }
        // Es soll noch nach Glas aussehen.
        XCTAssertLessThanOrEqual(GlassTint.sheet.amount(p, dark: dark), dark ? 0.5 : 0.86)
        XCTAssertLessThanOrEqual(GlassTint.bar.amount(p, dark: dark), dark ? 0.5 : 0.66)
        // Ueber der Startseite genuegt weniger eigene Farbe.
        let home = p.over(home: true)
        XCTAssertLessThanOrEqual(GlassTint.sheet.amount(home, dark: dark), GlassTint.sheet.amount(p, dark: dark) + 0.021)
        for g in GlassTint.sheet.grounds(home, dark: dark) { XCTAssertGreaterThanOrEqual(text2.contrast(g), 4.5) }
      }
    }
  }

  func testPadLayout() {
    func at(_ w: CGFloat, _ h: CGFloat, pad: Bool = true, compact: Bool = false, _ look: PadLook = .side) -> PadLayout {
      .of(CGSize(width: w, height: h), pad: pad, compact: compact, look: look)
    }
    XCTAssertEqual(at(1180, 820), .side)
    XCTAssertEqual(at(820, 1180), .drawer)
    XCTAssertEqual(at(1024, 1366), .drawer)
    XCTAssertEqual(at(899, 700), .drawer)
    XCTAssertEqual(at(599, 1180), .phone)
    XCTAssertEqual(at(700, 1180, compact: true), .phone)
    XCTAssertEqual(at(1180, 820, .corner), .corner)
    XCTAssertEqual(at(820, 1180, .corner), .corner)
    XCTAssertEqual(at(400, 800, .corner), .phone)
    XCTAssertEqual(at(874, 402, pad: false), .phone)
    XCTAssertEqual(at(0, 0), .phone)
    XCTAssertTrue(at(1180, 820).header && at(820, 1180).header)
    XCTAssertFalse(at(400, 800).header || at(1180, 820, .corner).header)
    // Suchleiste zwischen den Knoepfen, auch in schmalen Fenstern antippbar.
    XCTAssertEqual(Side.field(BarSize(width: 1180), beside: true), 360)
    XCTAssertEqual(Side.field(BarSize(width: 900), beside: true), 300)
    XCTAssertEqual(Side.field(BarSize(width: 820), beside: false), 360)
    XCTAssertEqual(Side.field(BarSize(width: 600, corner: CGSize(width: 70, height: 20)), beside: false), 356)
    // Die Adresse sitzt in der Fenstermitte, keine Leiste darf darunter ragen.
    for w in stride(from: CGFloat(900), through: 1400, by: 20) {
      let z = BarSize(width: w), left = (w - Side.field(z, beside: true)) / 2
      XCTAssertLessThan(Side.list, left, "Liste bei \(w)")
      if w >= 1000 {
        XCTAssertLessThan(Side.cards(z), left, "Karten bei \(w)")
        XCTAssertGreaterThan(Side.cards(z), Side.list, "Karten bei \(w)")
      }
    }
    let name = "lunera-test-\(UUID().uuidString)", d = UserDefaults(suiteName: name)!
    defer { d.removePersistentDomain(forName: name) }
    let s = Settings(store: d)
    XCTAssertEqual(s.padLook, .side)
    XCTAssertTrue(s.sideOpen)
    XCTAssertFalse(s.sideWide)
    XCTAssertFalse(s.cornerLeft)
    XCTAssertFalse(s.topWide)
    s.topWide = true
    XCTAssertTrue(Settings(store: d).topWide)
    s.padLook = .corner
    s.sideOpen = false
    XCTAssertEqual(Settings(store: d).padLook, .corner)
    XCTAssertFalse(Settings(store: d).sideOpen)
  }

  // Leere Startseite, ein Tab und viele: Weiterblaettern bleibt im Space.
  func testStep() {
    let d = UserDefaults(suiteName: "lunera-test-\(UUID().uuidString)")!
    let app = AppState(defaults: d, directory: dir, caches: dir.appendingPathComponent("s"), dataStore: .nonPersistent())
    let b = app.browser
    let begin = b.current
    b.step(1)
    XCTAssertTrue(b.current === begin)
    guard let first = begin, let u = URL(string: "about:blank") else { return XCTFail("kein Tab") }
    let two = b.insertTab(after: first, url: u), three = b.insertTab(after: two, url: u)
    b.step(1)
    XCTAssertTrue(b.current === two)
    b.pick(9)
    XCTAssertTrue(b.current === three)
    b.step(1)
    XCTAssertTrue(b.current === first)
    b.step(-1)
    XCTAssertTrue(b.current === three)
    b.pick(5)
    XCTAssertTrue(b.current === three)
    b.pick(1)
    XCTAssertTrue(b.current === first)
  }

  func testTabLook() {
    let name = "lunera-test-\(UUID().uuidString)", d = UserDefaults(suiteName: name)!
    defer { d.removePersistentDomain(forName: name) }
    let s = Settings(store: d)
    XCTAssertEqual(s.tabLook, .images)
    s.tabLook = .list
    XCTAssertEqual(Settings(store: d).tabLook, .list)
  }

  func testTitles() {
    XCTAssertEqual(Address.title("", URL(string: "https://www.example.org/x")), "example.org")
    XCTAssertEqual(Address.title(nil, URL(string: "http://localhost:8080/")), "localhost:8080")
  }

  // Ohne eigene Wahl gibt es Streifen, neu wie nach einem Update. Eine eigene Wahl bleibt.
  func testHintergrundWahl() {
    XCTAssertEqual(Backdrop.allCases, [.stripes, .stars, .waves, .plain])
    let name = "lunera-test-\(UUID().uuidString)", d = UserDefaults(suiteName: name)!
    defer { d.removePersistentDomain(forName: name) }
    XCTAssertEqual(Settings(store: d).backdrop, .stripes)
    XCTAssertEqual(Settings(store: d, fresh: true).backdrop, .stripes)
    XCTAssertNil(d.string(forKey: "backdrop"), "Die Vorgabe gilt sonst als eigene Wahl")
    for b in Backdrop.allCases {
      Settings(store: d).backdrop = b
      XCTAssertEqual(Settings(store: d).backdrop, b)
    }
  }

  // Der Bogen steht rechts ueber der Leiste, die Kacheln sind ganze Pixel, und Namen bleiben auf den kraeftigsten lesbar.
  func testMosaik() throws {
    XCTAssertEqual(PatternData.mosaic.count, 10)
    for level in PatternData.mosaic {
      let n = level.split(separator: " ").compactMap { Int($0) }
      XCTAssertTrue(!n.isEmpty && n.count % 3 == 0)
      for i in stride(from: 0, to: n.count - 2, by: 3) {
        XCTAssertTrue((Mosaic.first..<Mosaic.columns).contains(n[i]))
        XCTAssertTrue((0..<Mosaic.rows).contains(n[i + 1]))
        XCTAssertTrue((40...90).contains(n[i + 2]))
      }
    }
    let cases: [(w: CGFloat, h: CGFloat, bar: CGFloat?, scale: CGFloat)] = [
      (w: 402, h: 874, bar: 122, scale: 3), (w: 320, h: 568, bar: 100, scale: 2), (w: 874, h: 402, bar: 94, scale: 3),
      (w: 1180, h: 820, bar: nil, scale: 2), (w: 820, h: 1180, bar: nil, scale: 2),
    ]
    for one in cases {
      let size = CGSize(width: one.w, height: one.h), bar = one.bar, scale = one.scale
      let m = Mosaic(size: size, bar: bar, scale: scale), k: CGFloat = CGFloat(m.cell) / scale / 10
      XCTAssertGreaterThan(m.cell, 0)
      XCTAssertGreaterThan(m.origin.x, size.width * 0.15, "Bogen links abgeschnitten")
      XCTAssertLessThan(m.origin.x + 300 * k, size.width, "Bogen rechts abgeschnitten")
      if bar == nil { XCTAssertEqual(m.origin.y + 900 * k, size.height + 30 * k, accuracy: 1, "Bogen unten falsch") }
      if let bar { XCTAssertEqual(m.origin.y + Mosaic.foot * k, size.height - bar - 8, accuracy: 1, "Bogen liegt hinter der Leiste") }
    }
    XCTAssertEqual(Mosaic(size: .zero, bar: 122, scale: 3).cell, 0)
    let a = Mosaic.image(cell: 18, scale: 3)
    XCTAssertTrue(a === Mosaic.image(cell: 18, scale: 3), "Das Bild wird jedes Mal neu gezeichnet")
    XCTAssertEqual(a.cgImage?.width, 49 * 18)
    XCTAssertEqual(a.cgImage?.height, 80 * 18)
    for p in Tint.allCases.map({ Palette.of($0) }) + [Palette.privat] {
      for dark in [false, true] {
        let t = p.text2Pair.value(dark: dark)
        for g in Palette.steps([p.bgPair, p.fadePair ?? p.bgPair]) {
          XCTAssertGreaterThanOrEqual(t.contrast(Palette.mixed(g.value(dark: dark), p.accentPair.value(dark: dark), Mosaic.most)), 4.5)
        }
      }
    }
  }

  func testSterne() {
    for sky in [Stars.night, Stars.day] {
      XCTAssertEqual(sky.map(\.edge), [820, 1270])
      XCTAssertEqual(sky.map(\.dots.count), [330, 198])
      XCTAssertEqual(sky[1].dots.filter { $0.kind >= 8 }.count, 24)
      for l in sky {
        for d in l.dots {
          XCTAssertTrue(d.x >= 0 && d.x <= l.edge)
          XCTAssertTrue(d.y >= 0 && d.y <= l.edge)
          XCTAssertTrue(d.r > 0 && d.alpha > 0)
        }
      }
    }
  }

  // Wellen: Namen der Kacheln bleiben auch ueber allen vier Flaechen lesbar.
  func testStartRows() {
    XCTAssertEqual(StartScreen.rows(0, 4), [0..<1])
    XCTAssertEqual(StartScreen.rows(3, 4), [0..<4])
    XCTAssertEqual(StartScreen.rows(4, 4), [0..<4, 4..<5])
    XCTAssertEqual(StartScreen.rows(60, 4).count, 16)
    XCTAssertEqual(StartScreen.rows(60, 6).last, 60..<61)
  }

  func testWaves() {
    for size in [CGSize(width: 1180, height: 820), CGSize(width: 820, height: 1180), CGSize(width: 402, height: 874), CGSize(width: 874, height: 402)] {
      for i in 0..<Waves.count {
        let r = Waves.path(i, in: size).boundingRect
        XCTAssertGreaterThan(r.minY, size.height * 0.5, "Welle zu hoch")
        XCTAssertLessThanOrEqual(r.minX, 0)
        XCTAssertGreaterThanOrEqual(r.maxX, size.width)
        XCTAssertGreaterThanOrEqual(r.maxY, size.height)
      }
    }
    let own = Palette.own
    defer { Palette.own = own }
    let bold: [Palette] = ([0xFFFF00, 0x00FF00, 0x0000FF, 0xFF0000] as [UInt32]).map { (hex: UInt32) -> Palette in
      Palette.own = RGBA(hex: hex)
      return Palette.of(.eigene)
    }
    for q in Tint.allCases.map({ Palette.of($0) }) + [Palette.privat] + bold {
      for dark in [false, true] {
        let g = Palette.waved(q.bgPair.value(dark: dark), Palette.markPair.value(dark: dark))
        XCTAssertGreaterThanOrEqual(q.text2Pair.value(dark: dark).contrast(g), 4.5)
      }
    }
  }

  func testContrast() {
    for (t, p) in Tint.allCases.map({ ($0.rawValue, Palette.of($0)) }) + [("privat", Palette.privat)] {
      for dark in [false, true] {
        let grounds = [p.bgPair, p.surfacePair, p.strongPair, p.fieldPair].map { $0.value(dark: dark) }
        for (n, c) in [("text", p.textPair), ("text2", p.text2Pair)] {
          for g in grounds { XCTAssertGreaterThanOrEqual(c.value(dark: dark).contrast(g), 4.5, "\(t) \(n) dark=\(dark)") }
        }
        XCTAssertGreaterThanOrEqual(p.textPair.value(dark: dark).contrast(p.raisedPair.value(dark: dark)), 4.5, "\(t) raised dark=\(dark)")
        XCTAssertGreaterThanOrEqual(p.onChosenPair.value(dark: dark).contrast(p.chosenPair.value(dark: dark)), 4.5, "\(t) gewaehlt dark=\(dark)")
        XCTAssertGreaterThanOrEqual(p.text2Pair.value(dark: dark).contrast(p.calmPair.value(dark: dark)), 4.5, "\(t) nicht gewaehlt dark=\(dark)")
        XCTAssertGreaterThanOrEqual(p.chosenPair.value(dark: dark).contrast(p.calmPair.value(dark: dark)), 3, "\(t) Auswahl hebt sich nicht ab dark=\(dark)")
        XCTAssertGreaterThanOrEqual(p.text3Pair.value(dark: dark).contrast(p.fieldPair.value(dark: dark)), 4.5, "\(t) text3 dark=\(dark)")
        XCTAssertGreaterThanOrEqual(Palette.dangerPair.value(dark: dark).contrast(p.bgPair.value(dark: dark)), 4.5, "\(t) danger dark=\(dark)")
      }
    }
  }

  func testOwnColor() {
    defer { Palette.own = RGBA(hex: 0x3F6E8C) }
    for h in stride(from: 0.0, to: 360, by: 15) {
      for s in [0.0, 40, 100] {
        Palette.own = RGBA(h: h, s: s, l: 50)
        let p = Palette.of(.eigene)
        for dark in [false, true] {
          for g in [p.bgPair, p.surfacePair, p.strongPair, p.fieldPair] {
            for c in [p.textPair, p.text2Pair, p.text3Pair] {
              XCTAssertGreaterThanOrEqual(c.value(dark: dark).contrast(g.value(dark: dark)), 4.5, "h=\(h) s=\(s) dark=\(dark)")
            }
          }
          XCTAssertGreaterThanOrEqual(p.onChosenPair.value(dark: dark).contrast(p.chosenPair.value(dark: dark)), 4.5, "h=\(h) s=\(s) gewaehlt dark=\(dark)")
          XCTAssertGreaterThanOrEqual(p.text2Pair.value(dark: dark).contrast(p.calmPair.value(dark: dark)), 4.5, "h=\(h) s=\(s) nicht gewaehlt dark=\(dark)")
          XCTAssertGreaterThanOrEqual(p.chosenPair.value(dark: dark).contrast(p.calmPair.value(dark: dark)), 3, "h=\(h) s=\(s) Auswahl hebt sich nicht ab dark=\(dark)")
          XCTAssertGreaterThanOrEqual(p.textPair.value(dark: dark).contrast(p.raisedPair.value(dark: dark)), 4.5, "raised h=\(h) s=\(s)")
          XCTAssertGreaterThanOrEqual(Palette.dangerPair.value(dark: dark).contrast(p.bgPair.value(dark: dark)), 4.5, "danger h=\(h) s=\(s)")
        }
      }
    }
  }

  // Zwei bis vier eigene Farben: Schrift ist auf dem ganzen Verlauf und auf den Wellen darueber lesbar.
  func testOwnColors() {
    defer { Palette.take([Settings.ownStart]) }
    let colors = [0xFF0000, 0xFFFF00, 0x00FF00, 0x00FFFF, 0x0000FF, 0xFF00FF, 0xFFFFFF, 0x000000, 0x3F6E8C]
    for a in colors {
      for b in colors {
        Palette.take([a, b, 0x808080, a])
        let p = Palette.of(.eigene)
        XCTAssertEqual(p.grounds.count, 4)
        for dark in [false, true] {
          for g in Palette.steps(p.grounds) {
            let ground = g.value(dark: dark), wave = Palette.waved(ground, Palette.markPair.value(dark: dark))
            for c in [p.textPair, p.text2Pair] {
              XCTAssertGreaterThanOrEqual(c.value(dark: dark).contrast(ground), 4.5, "\(a) \(b) dark=\(dark)")
              XCTAssertGreaterThanOrEqual(c.value(dark: dark).contrast(wave), 4.5, "\(a) \(b) dark=\(dark)")
            }
          }
          for c in [p.textPair, p.text2Pair, p.text3Pair] {
            XCTAssertGreaterThanOrEqual(c.value(dark: dark).contrast(p.fieldPair.value(dark: dark)), 4.5, "\(a) \(b) dark=\(dark)")
          }
        }
      }
    }
    Palette.take([0x3F6E8C])
    XCTAssertTrue(Palette.of(.eigene).grounds.isEmpty, "Eine Farbe ist kein Verlauf")
  }

  // Wer frueher eine eigene Farbe hatte, behaelt sie. Neue Schalter sind ab Werk an.
  func testNeueVorgaben() {
    let name = "lunera-test-\(UUID().uuidString)", d = UserDefaults(suiteName: name)!
    defer {
      d.removePersistentDomain(forName: name)
      Palette.take([Settings.ownStart])
      Address.engine = .duckduckgo
    }
    d.set(0xAA3355, forKey: "ownColor")
    d.set("mojeek", forKey: "engine")
    let s = Settings(store: d)
    XCTAssertEqual(s.ownColors, [0xAA3355])
    XCTAssertEqual(s.engine, .mojeek)
    XCTAssertFalse(s.addressTop)
    XCTAssertTrue(s.hideBars && s.suggest && s.warn && s.news)
    s.ownColors = [1, 2, 3, 4]
    XCTAssertEqual(Settings(store: d).ownColors, [1, 2, 3, 4])
    d.set([1, 2, 3, 4, 5, 6], forKey: "ownColors")
    XCTAssertEqual(Settings(store: d).ownColors.count, 4)
    d.set([Int](), forKey: "ownColors")
    XCTAssertEqual(Settings(store: d).ownColors, [0xAA3355])
    XCTAssertEqual(Engine.offered(.duckduckgo).map(\.name), ["DuckDuckGo", "Startpage", "Ecosia", "Qwant", "Brave Search", "Google", "Bing", "Kagi"])
    XCTAssertEqual(Engine.offered(.mojeek).last, .mojeek)
  }

  // Kobalt bekommt nur, wer Lunera neu hat. Alle anderen behalten Sturm oder ihre Wahl.
  func testNeuerFarbton() {
    let name = "lunera-test-\(UUID().uuidString)", d = UserDefaults(suiteName: name)!
    defer { d.removePersistentDomain(forName: name) }
    XCTAssertEqual(Settings(store: d).tint, .sturm)
    XCTAssertEqual(Settings(store: d, fresh: true).tint, .sturm, "Ein schon gemerkter Ton aendert sich")
    d.removePersistentDomain(forName: name)
    XCTAssertEqual(Settings(store: d, fresh: true).tint, .kobalt)
    XCTAssertEqual(Settings(store: d).tint, .kobalt, "Der neue Ton haelt nur bis zum naechsten Start")
    for old in ["ruhe", "schiefer", "unbekannt"] {
      d.set(old, forKey: "tint")
      XCTAssertEqual(Settings(store: d, fresh: true).tint, .sturm, old)
      XCTAssertEqual(d.string(forKey: "tint"), "sturm", old)
    }
    for t in Tint.allCases { XCTAssertEqual(Tint.read(t.rawValue, fresh: true), t) }
    d.removePersistentDomain(forName: name)
    let new = dir.appendingPathComponent("neu", isDirectory: true)
    func open() -> Tint { AppState(defaults: d, directory: new, caches: dir.appendingPathComponent("i"), dataStore: .nonPersistent()).settings.tint }
    XCTAssertEqual(open(), .kobalt)
    XCTAssertEqual(open(), .kobalt)
    d.removePersistentDomain(forName: name)
    XCTAssertEqual(open(), .sturm, "Aelteres Lunera ohne gemerkten Ton")
  }

  // Verlauf hinter den Sternen und feine Linie bei jedem Ton: Schrift ist bis zum Ende lesbar, und die Richtung stimmt in jedem Fenster.
  func testVerlauf() throws {
    XCTAssertEqual(Tint.allCases.map(\.rawValue), ["kobalt", "ozean", "wald", "salbei", "sand", "terrakotta", "rubin", "pflaume", "violett", "nacht", "sturm", "grau", "eigene"])
    XCTAssertNil(Palette.of(.eigene).fadePair)
    XCTAssertNil(Palette.privat.fadePair)
    for t in Tint.allCases where t != .eigene {
      let p = Palette.of(t), end = try XCTUnwrap(p.fadePair, t.rawValue)
      for dark in [false, true] {
        for g in Palette.steps([p.bgPair, end]) {
          for c in [p.textPair, p.text2Pair, p.text3Pair] { XCTAssertGreaterThanOrEqual(c.value(dark: dark).contrast(g.value(dark: dark)), 4.5, "\(t) dark=\(dark)") }
        }
        let face = p.surfacePair.value(dark: dark)
        XCTAssertGreaterThan(p.textPair.value(dark: dark).contrast(face), p.text2Pair.value(dark: dark).contrast(face) + 1, "Nebentext tritt nicht zurueck, \(t) dark=\(dark)")
        XCTAssertGreaterThanOrEqual(p.text2Pair.value(dark: dark).contrast(p.raisedPair.value(dark: dark)), 4.5, "\(t) aktiv dark=\(dark)")
        XCTAssertGreaterThanOrEqual(p.seamPair.value(dark: dark).contrast(end.value(dark: dark)), 1.3, "Linie \(t) dark=\(dark)")
      }
      XCTAssertGreaterThanOrEqual(p.raisedPair.dark.contrast(p.fieldPair.dark), 1.45, "Auswahl \(t)")
    }
    let s = Palette.of(.kobalt).seamPair.light, want = RGBA(hex: 0x87A0D4)
    for (a, b) in [(s.r, want.r), (s.g, want.g), (s.b, want.b)] { XCTAssertEqual(a, b, accuracy: 0.003) }
    for size in [CGSize(width: 393, height: 852), CGSize(width: 1180, height: 820)] {
      let way = Ground.line(size)
      let x: Double = Double((way.to.x - way.from.x) * size.width)
      let y: Double = Double((way.to.y - way.from.y) * size.height)
      let angle: Double = atan2(x, -y) * 180 / Double.pi
      let long: Double = Double(size.width) * 0.258819 + Double(size.height) * 0.965926
      let got: Double = hypot(x, y)
      XCTAssertEqual(angle, 165, accuracy: 0.01)
      XCTAssertEqual(got, long, accuracy: 0.1)
    }
  }

  // Die Pruefzahlen stimmen mit denen am Computer ueberein.
  func testWarnliste() throws {
    XCTAssertEqual(Safety.mark("example.org"), 518513656182950)
    XCTAssertEqual(Safety.mark("boese-seite.example"), 3799524207476454)
    XCTAssertEqual(Safety.mark("xn--bcher-kva.example"), 4938613027119440)
    XCTAssertEqual(Safety.parents("a.b.example.org"), ["a.b.example.org", "b.example.org", "example.org"])
    XCTAssertTrue(Safety.parents("localhost").isEmpty)
    let good = Data("# Kopf\nbetrug.example\r\n\nxn--bcher-kva.example\nboese-seite.example\n".utf8)
    let marks = try XCTUnwrap(Safety.read(good))
    XCTAssertEqual(marks.count, 3)
    XCTAssertNil(Safety.read(Data("<!doctype html>\n<p>Fehler</p>\nbetrug.example\n".utf8)), "Eine Fehlerseite ist keine Liste")
    for bad in ["ohnepunkt", ".vorn.example", "hinten.example.", "zwei..punkte", "GROSS.example", "mit leer.example"] {
      XCTAssertNil(Safety.read(Data(bad.utf8)), bad)
    }
    let list = Safety.pack(marks)
    XCTAssertEqual(list.count, 24)
    for h in ["betrug.example", "xn--bcher-kva.example", "boese-seite.example"] { XCTAssertTrue(Safety.has(h, in: list), h) }
    XCTAssertFalse(Safety.has("gut.example", in: list))
    XCTAssertFalse(Safety.has("gut.example", in: Data()))
    let name = "lunera-test-\(UUID().uuidString)", d = UserDefaults(suiteName: name)!
    defer { d.removePersistentDomain(forName: name) }
    let s = Safety(directory: dir, defaults: d)
    func u(_ t: String) throws -> URL { try XCTUnwrap(URL(string: t)) }
    XCTAssertFalse(s.warns(try u("https://betrug.example/")), "Ohne Liste gibt es keine Warnung")
    s.seed(["betrug.example", "lunera.lu", "192.168.1.1", "fritz.box"])
    for t in ["https://betrug.example/", "http://www.BETRUG.example:8080/a?b", "https://betrug.example./"] { XCTAssertTrue(s.warns(try u(t)), t) }
    for t in ["https://nichtbetrug.example/", "https://betrug.example.org/", "https://lunera.lu/", "http://192.168.1.1/", "http://fritz.box/", "about:blank"] { XCTAssertFalse(s.warns(try u(t)), t) }
    s.allow(try u("https://betrug.example/a"))
    XCTAssertFalse(s.warns(try u("https://betrug.example/b")))
    XCTAssertTrue(s.warns(try u("https://www.betrug.example/")), "Die Ausnahme gilt nur fuer diesen Namen")
  }

  func testNeueFassung() {
    let pairs: [(String, String, Bool)] = [("0.9.5", "0.9.4", true), ("0.10.0", "0.9.9", true), ("1.0", "0.9.9", true), ("0.9.4", "0.9.4", false), ("0.9.3", "0.9.4", false), ("1.0.0", "1.0", false), ("1.0", "1.0.0", false)]
    for (a, b, new) in pairs {
      XCTAssertEqual(News.newer(a, than: b), new, "\(a) \(b)")
    }
    XCTAssertEqual(News.read(Data(#"{"version":"0.9.5"}"#.utf8)), "0.9.5")
    for bad in [#"{"version":"0.9.5 <b>"}"#, #"{"version":"5"}"#, #"{"version":95}"#, "[]", "", "<html>"] { XCTAssertNil(News.read(Data(bad.utf8)), bad) }
    let name = "lunera-test-\(UUID().uuidString)", d = UserDefaults(suiteName: name)!
    defer { d.removePersistentDomain(forName: name) }
    let n = News(defaults: d)
    n.take("99.0")
    XCTAssertTrue(n.notice)
    n.hide()
    n.take("99.0")
    XCTAssertFalse(n.notice, "Der Hinweis kommt je Fassung nur einmal")
    XCTAssertEqual(News(defaults: d).version, "99.0")
    n.take("0.0.1")
    XCTAssertNil(News(defaults: d).version)
  }

  func testVorschlaege() {
    let answer = Data(#"["Wetter",["wetter","wetter morgen","Wetter Lissabon","wetter morgen","regen","wetter a","wetter b","wetter c"],[],{}]"#.utf8)
    XCTAssertEqual(Tips.read(answer, for: "wetter"), ["wetter morgen", "Wetter Lissabon", "wetter a", "wetter b"])
    for bad in ["", "{}", "[]", #"["a"]"#, #"["a","b"]"#, #"["a",[1,2]]"#] { XCTAssertTrue(Tips.read(Data(bad.utf8), for: "a").isEmpty, bad) }
    for t in ["wetter", "c++ lernen", "3.14"] { XCTAssertTrue(Tips.asks(t), t) }
    for t in ["", "  ", "lunera.lu", "https://a.example/x", "jemand@example.org", "192.168.1.1", String(repeating: "a", count: 121)] { XCTAssertFalse(Tips.asks(t), t) }
    for e in Engine.allCases where e != .mojeek { XCTAssertTrue(e.tips("a&b c")?.absoluteString.hasSuffix("=a%26b%20c") == true, e.name) }
    XCTAssertNil(Engine.mojeek.tips("a"))
  }

  // Die Leisten gehen beim Lesen weg und kommen beim Zurueckwischen, oben und unten wieder.
  func testLeistenBeimLesen() {
    var g = Glide(), hidden = false
    func go(_ y: CGFloat, hand: Bool = true, end: CGFloat = 3000) { hidden = g.step(y, top: 0, end: end, hand: hand, hidden: hidden) }
    go(0); go(10); go(20)
    XCTAssertFalse(hidden, "Kleine Bewegung")
    go(40)
    XCTAssertTrue(hidden)
    go(500); go(490)
    XCTAssertTrue(hidden)
    go(480)
    XCTAssertFalse(hidden, "Zurueckwischen holt sie nicht wieder")
    go(700)
    XCTAssertTrue(hidden)
    go(0)
    XCTAssertFalse(hidden, "Oben fehlen sie")
    go(400); go(500)
    XCTAssertTrue(hidden)
    go(3000)
    XCTAssertFalse(hidden, "Am Ende fehlen sie")
    g = Glide(); hidden = false
    go(100, hand: false); go(900, hand: false)
    XCTAssertFalse(hidden, "Ein Sprung der Seite blendet sie aus")
    g = Glide(); hidden = false
    go(5, end: 200); go(60, end: 200)
    XCTAssertFalse(hidden, "Kurze Seite")
  }

  // Hoechstens 20 Spaces, vorhandene bleiben alle.
  func testSpaceGrenze() {
    let suite = UserDefaults(suiteName: "lunera-test")!
    suite.removePersistentDomain(forName: "lunera-test")
    let app = AppState(defaults: suite, directory: dir, caches: dir.appendingPathComponent("i"), dataStore: .nonPersistent())
    let b = app.browser
    for i in 1..<30 { b.save(Space(name: "Space \(i)")) }
    XCTAssertEqual(b.spaces.count, 20)
    XCTAssertFalse(b.roomForSpace)
    var one = b.spaces[3]
    one.name = "Neuer Name"
    b.save(one)
    XCTAssertEqual(b.spaces[3].name, "Neuer Name", "Bearbeiten geht nicht mehr")
    b.delete(b.spaces[5])
    XCTAssertTrue(b.roomForSpace)
  }

  func testWorte() {
    XCTAssertGreaterThan(Words.table.count, 200)
    func marks(_ t: String) -> [String] { (0..<4).map { "{\($0)}" }.filter { t.contains($0) } }
    for (key, row) in Words.table {
      XCTAssertEqual(row.count, Words.order.count, key)
      for t in row {
        XCTAssertFalse(t.isEmpty, key)
        XCTAssertEqual(marks(t), marks(key), t)
      }
    }
    XCTAssertEqual(Words.text(.fr, "Einstellungen", "Settings"), Words.table["Settings"]?[1])
    XCTAssertEqual(Words.text(.cs, "gibt es nicht", "not there"), "not there")
  }

  func testLanguage() {
    XCTAssertEqual(Lang.system(["de-LU", "en-US"]), .de)
    XCTAssertEqual(Lang.system(["lb-LU", "de-LU"]), .de)
    XCTAssertEqual(Lang.system(["en-US", "de-DE"]), .en)
    XCTAssertEqual(Lang.system(["pt-PT"]), .en)
    XCTAssertEqual(Lang.system(["zh-Hans-CN"]), .zh)
    // csb ist Kaschubisch, nicht Tschechisch.
    XCTAssertEqual(Lang.system(["csb-PL", "pl-PL"]), .pl)
    XCTAssertEqual(Lang.system(["auto", "fr"]), .fr)
    XCTAssertEqual(Lang.system([]), .en)
    let n = 3, name = "{1} {0}"
    XCTAssertEqual(Words.text(.de, "\(n) Tabs, \(name)", "\(n) tabs, \(name)"), "3 Tabs, {1} {0}")
    XCTAssertEqual(Words.text(.en, "\(n) Tabs, \(name)", "\(n) tabs, \(name)"), "3 tabs, {1} {0}")
    XCTAssertEqual(Phrase.fill("{1} von {0} {2} {", ["a", "b"]), "b von a {2} {")
  }

  func testHistory() {
    let s = Store(directory: dir)
    let a = URL(string: "https://a.example/")!, b = URL(string: "https://b.example/")!
    s.visited(a, title: "")
    s.visited(a, title: "A")
    XCTAssertEqual(s.history.map(\.title), ["A"])
    s.visited(b, title: "Zürich")
    XCTAssertEqual(s.suggestions("zurich").map(\.url), [b])
    XCTAssertTrue(s.suggestions(" ").isEmpty)
    for i in 0..<20 { s.visited(URL(string: "https://a.example/\(i)")!, title: "Seite \(i)") }
    XCTAssertEqual(s.suggestions("seite").count, 8)
    s.flush()
    XCTAssertEqual(Store(directory: dir).history, s.history)
    s.clearHistory(since: Date().addingTimeInterval(-3600))
    XCTAssertTrue(s.history.isEmpty)
  }

  func testBrokenFile() throws {
    try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    try Data("kaputt".utf8).write(to: dir.appendingPathComponent("lesezeichen.json"))
    XCTAssertTrue(Store(directory: dir).bookmarks.isEmpty)
    XCTAssertTrue(FileManager.default.fileExists(atPath: dir.appendingPathComponent("lesezeichen.defekt.json").path))
  }

  func testSpaces() {
    let suite = UserDefaults(suiteName: "lunera-test")!
    suite.removePersistentDomain(forName: "lunera-test")
    let app = AppState(defaults: suite, directory: dir, caches: dir.appendingPathComponent("i"), dataStore: .nonPersistent())
    let b = app.browser
    XCTAssertEqual(b.tabs.count, 1)
    b.insertTab(after: b.current!, url: URL(string: "https://a.example/")!)
    XCTAssertTrue(b.bare)
    let work = Space(name: "Arbeit", icon: "work")
    b.save(work)
    XCTAssertFalse(b.bare)
    XCTAssertEqual(b.spaceID, work.id)
    XCTAssertEqual(b.spaceTabs.count, 1)
    b.move(b.tabs[1], to: work.id)
    XCTAssertEqual(b.spaceTabs.count, 2)
    b.delete(work)
    XCTAssertEqual(b.spaces.count, 1)
    XCTAssertEqual(b.spaceTabs.count, 3)
    XCTAssertTrue(b.bare)
    b.delete(b.space)
    XCTAssertEqual(b.spaces.count, 1)
    while b.spaceTabs.count > 1 { b.close(b.spaceTabs[0]) }
    b.close(b.current!)
    XCTAssertEqual(b.spaceTabs.count, 1)
    XCTAssertNil(b.current?.url)
    let own = Space(name: "Reise"), before = b.tabs.count
    b.save(own)
    b.delete(b.spaces[0])
    XCTAssertEqual(b.spaces, [own])
    XCTAssertFalse(b.bare)
    XCTAssertEqual(b.spaceID, own.id)
    XCTAssertGreaterThanOrEqual(b.tabs.count, before)
    XCTAssertTrue(b.tabs.allSatisfy { $0.space == own.id })
  }

  func testProfiles() throws {
    let suite = UserDefaults(suiteName: "lunera-test")!
    suite.removePersistentDomain(forName: "lunera-test")
    let app = AppState(defaults: suite, directory: dir, caches: dir.appendingPathComponent("i"), dataStore: .nonPersistent())
    let b = app.browser, home = b.spaceID
    let plain = Space(name: "Reise"), own = Space(name: "Arbeit", profile: UUID())
    b.save(plain)
    b.save(own)
    func jar(_ id: String) -> WKWebsiteDataStore { b.makeConfiguration(for: id).websiteDataStore }
    XCTAssertTrue(jar(home) === jar(plain.id))
    XCTAssertFalse(jar(home) === jar(own.id))
    XCTAssertTrue(jar(own.id) === jar(own.id))
    b.delete(own)
    XCTAssertEqual(b.spaces.count, 2)
    let old = Data(#"{"id":"x","name":"Alt","icon":"","color":""}"#.utf8)
    XCTAssertNil(try JSONDecoder().decode(Space.self, from: old).profile, "Alte Spaces muessen weiter lesbar sein")
  }

  func testPrivate() {
    let suite = UserDefaults(suiteName: "lunera-test")!
    suite.removePersistentDomain(forName: "lunera-test")
    let app = AppState(defaults: suite, directory: dir, caches: dir.appendingPathComponent("i"), dataStore: .default())
    let b = app.browser, home = b.spaceID
    XCTAssertTrue(b.makeConfiguration(for: home).websiteDataStore.isPersistent)
    b.newPrivateTab()
    XCTAssertTrue(b.isPrivate)
    XCTAssertEqual(b.stops, [home], "Private Tabs stehen bei den Spaces")
    b.togglePrivate()
    XCTAssertEqual(b.spaceID, home)
    XCTAssertTrue(b.hasPrivate, "Private Tabs gehen beim Ausschalten verloren")
    b.togglePrivate()
    XCTAssertTrue(b.isPrivate)
    let jar = b.makeConfiguration(for: Browser.privateID).websiteDataStore
    XCTAssertFalse(jar.isPersistent)
    XCTAssertTrue(jar === b.makeConfiguration(for: Browser.privateID).websiteDataStore)
    b.insertTab(after: b.current!, url: URL(string: "https://geheim.example/")!)
    XCTAssertEqual(b.spaceTabs.count, 2)
    app.store.flush()
    let saved = app.store.loadSession()
    XCTAssertEqual(saved?.current, home)
    XCTAssertEqual(saved?.tabs.count, 1)
    XCTAssertNil(saved?.selected[Browser.privateID])
    b.close(b.spaceTabs[1])
    XCTAssertNil(b.closed, "Private Tabs kommen nicht zurueck")
    b.newNormalTab()
    XCTAssertEqual(b.spaceID, home)
    b.select(space: Browser.privateID)
    b.close(b.current!)
    XCTAssertEqual(b.spaceID, home)
    b.newPrivateTab()
    XCTAssertFalse(jar === b.makeConfiguration(for: Browser.privateID).websiteDataStore, "Anmeldungen muessen weg sein")
    b.closePrivate()
    XCTAssertEqual(b.tabs.count, Pad.on ? 2 : 1)
  }

  // Eine Ausnahme vom Werbeblocker aus einem privaten Tab steht nirgends auf dem Geraet und endet mit dem letzten privaten Tab.
  func testPrivateAusnahme() throws {
    let suite = UserDefaults(suiteName: "lunera-test")!
    suite.removePersistentDomain(forName: "lunera-test")
    let app = AppState(defaults: suite, directory: dir, caches: dir.appendingPathComponent("i"), dataStore: .nonPersistent())
    let b = app.browser, normal = b.current!
    let page = URL(string: "https://www.geheim.example/a")!, sub = URL(string: "https://m.geheim.example/")!, other = URL(string: "https://ungeheim.example/")!
    b.newPrivateTab()
    let first = b.current!
    let second = b.insertTab(after: first)
    b.setAllowed(true, for: page, in: first)
    for t in [first, second] {
      XCTAssertTrue(b.isAllowed(page, in: t))
      XCTAssertTrue(b.isSpared(page, in: t))
      XCTAssertTrue(b.isSpared(sub, in: t))
      XCTAssertFalse(b.isSpared(other, in: t))
      XCTAssertFalse(b.isSpared(nil, in: t))
    }
    XCTAssertFalse(b.isAllowed(page, in: normal), "Private Ausnahme gilt in normalen Tabs")
    XCTAssertFalse(b.isSpared(page, in: normal))
    XCTAssertEqual(b.settings.allowedHosts, [])
    b.persist()
    app.store.flush()
    XCTAssertFalse("\(suite.persistentDomain(forName: "lunera-test") ?? [:])".contains("geheim"), "Private Ausnahme in den Einstellungen")
    for case let f as URL in FileManager.default.enumerator(at: dir, includingPropertiesForKeys: nil) ?? .init() {
      let text = (try? Data(contentsOf: f)).map { String(decoding: $0, as: UTF8.self) } ?? ""
      XCTAssertFalse(text.contains("geheim"), "Private Ausnahme in \(f.lastPathComponent)")
    }
    b.setAllowed(false, for: page, in: second)
    XCTAssertFalse(b.isAllowed(page, in: first))
    b.setAllowed(true, for: page, in: first)
    b.close(first)
    XCTAssertTrue(b.isAllowed(page, in: second), "Ausnahme endet vor dem letzten privaten Tab")
    b.close(second)
    XCTAssertTrue(b.privateHosts.isEmpty)
    b.newPrivateTab()
    XCTAssertFalse(b.isAllowed(page, in: b.current!), "Ausnahme ueberlebt den letzten privaten Tab")
    b.setAllowed(true, for: page, in: b.current!)
    b.closePrivate()
    XCTAssertTrue(b.privateHosts.isEmpty)
    // Normale Ausnahmen bleiben gespeichert und gelten auch privat.
    b.setAllowed(true, for: page, in: normal)
    XCTAssertEqual(b.settings.allowedHosts, ["geheim.example"])
    b.newPrivateTab()
    XCTAssertTrue(b.isAllowed(page, in: b.current!))
    b.setAllowed(false, for: page, in: b.current!)
    XCTAssertEqual(b.settings.allowedHosts, [])
  }

  // iPad: Jeder Druck auf Plus oeffnet einen weiteren Tab. iPhone: Ein leerer Tab wird wieder benutzt.
  func testNeueTabs() {
    let suite = UserDefaults(suiteName: "lunera-test")!
    suite.removePersistentDomain(forName: "lunera-test")
    let app = AppState(defaults: suite, directory: dir, caches: dir.appendingPathComponent("i"), dataStore: .nonPersistent())
    let b = app.browser
    for _ in 0..<3 { b.addTab() }
    XCTAssertEqual(b.spaceTabs.count, Pad.on ? 4 : 1)
    XCTAssertTrue(b.current === b.spaceTabs.last)
    let page = b.insertTab(after: b.current!, url: URL(string: "https://a.example/")!), empty = b.spaceTabs[0]
    if !Pad.on {
      b.select(page)
      b.addTab()
      XCTAssertTrue(b.current === empty, "Der leere Tab wird nicht wieder benutzt")
    }
    let other = URL(string: "https://b.example/")!
    b.newTab(other)
    XCTAssertEqual(b.current?.url, other)
    b.newPrivateTab()
    b.addTab()
    XCTAssertTrue(b.isPrivate)
    XCTAssertEqual(b.spaceTabs.count, Pad.on ? 2 : 1)
    app.store.flush()
    XCTAssertEqual(app.store.loadSession()?.tabs.count, Pad.on ? 6 : 3)
  }

  // Beim ersten Start werden die ersten Lesezeichen uebernommen, danach sind beide Listen getrennt.
  func testShortcuts() {
    let old = Store(directory: dir)
    for i in 0..<10 { old.toggleBookmark(URL(string: "https://a.example/\(i)")!, title: "Seite \(i)") }
    XCTAssertTrue(old.shortcuts.isEmpty)
    old.flush()
    try? FileManager.default.removeItem(at: dir.appendingPathComponent("verknuepfungen.json"))
    let s = Store(directory: dir)
    XCTAssertEqual(s.shortcuts, Array(s.bookmarks.prefix(8)))
    s.removeShortcut(s.shortcuts[0].id)
    XCTAssertEqual(s.bookmarks.count, 10)
    s.restoreShortcut()
    XCTAssertEqual(s.shortcuts, Array(s.bookmarks.prefix(8)))
    XCTAssertNil(s.dropped)
    s.removeShortcut(s.shortcuts[0].id)
    var one = s.shortcuts[0]
    one.title = String(repeating: "lang ", count: 40)
    s.saveShortcut(one)
    s.saveShortcut(Bookmark(url: URL(string: "https://b.example/")!, title: ""))
    XCTAssertEqual(s.shortcuts.count, 8)
    XCTAssertEqual(s.shortcuts[0].title, one.title)
    s.flush()
    XCTAssertEqual(Store(directory: dir).shortcuts, s.shortcuts)
    s.shortcuts.forEach { s.removeShortcut($0.id) }
    s.flush()
    XCTAssertTrue(Store(directory: dir).shortcuts.isEmpty, "Geloeschte Verknuepfungen kommen zurueck")
  }

  func testSameSite() {
    let u: (String) -> URL = { URL(string: $0)! }
    XCTAssertTrue(Tab.sameSite(u("https://a.example/x"), u("https://A.example/y?z#1")))
    XCTAssertFalse(Tab.sameSite(u("https://a.example/"), u("http://a.example/")))
    XCTAssertFalse(Tab.sameSite(u("https://a.example/"), u("https://a.example:81/")))
    XCTAssertFalse(Tab.sameSite(u("https://a.example/"), u("https://b.example/")))
    XCTAssertFalse(Tab.sameSite(Tab.blank, Tab.blank))
    XCTAssertFalse(Tab.sameSite(u("https://a.example/"), nil))
  }

  func testPopupBack() {
    let suite = UserDefaults(suiteName: "lunera-test")!
    suite.removePersistentDomain(forName: "lunera-test")
    let app = AppState(defaults: suite, directory: dir, caches: dir.appendingPathComponent("i"), dataStore: .nonPersistent())
    let b = app.browser
    let u = URL(string: "https://a.example/")!
    let first = b.insertTab(after: b.current!, url: u), second = b.insertTab(after: first, url: u), pop = b.insertTab(after: first, url: u)
    pop.opener = first
    b.select(pop)
    b.close(pop, undo: false)
    XCTAssertTrue(b.current === first, "Nach dem Fenster steht nicht die Seite davor")
    b.close(first, undo: false)
    XCTAssertTrue(b.current === second)
  }

  func testUndoClose() {
    let suite = UserDefaults(suiteName: "lunera-test")!
    suite.removePersistentDomain(forName: "lunera-test")
    let app = AppState(defaults: suite, directory: dir, caches: dir.appendingPathComponent("i"), dataStore: .nonPersistent())
    let b = app.browser
    b.close(b.current!)
    XCTAssertNil(b.closed, "Leere Startseite braucht kein Rueckgaengig")
    let first = b.current!
    let all = (0..<3).map { b.insertTab(after: b.tabs.last!, url: URL(string: "https://a.example/\($0)")!) }
    b.close(all[1])
    XCTAssertEqual(b.tabs.map(\.id), [first.id, all[0].id, all[2].id])
    b.undoClose()
    XCTAssertEqual(b.tabs.map(\.id), [first.id] + all.map(\.id))
    XCTAssertNil(b.closed)
    b.select(all[0])
    b.closeOthers(than: all[2])
    XCTAssertEqual(b.closed?.items.count, 3)
    b.undoClose()
    XCTAssertEqual(b.tabs.map(\.id), [first.id] + all.map(\.id))
    XCTAssertEqual(b.current?.id, all[0].id)
    for t in [first, all[0], all[1], all[2]] { b.close(t) }
    XCTAssertEqual(b.tabs.count, 1)
    XCTAssertNil(b.current?.url)
    b.undoClose()
    XCTAssertEqual(b.tabs.map(\.id), [all[2].id])
  }

  // Der Wechsel steht sofort, die schlafende Seite wacht kurz danach auf.
  func testShowWakesLater() async throws {
    let suite = UserDefaults(suiteName: "lunera-test")!
    suite.removePersistentDomain(forName: "lunera-test")
    let app = AppState(defaults: suite, directory: dir, caches: dir.appendingPathComponent("i"), dataStore: .nonPersistent())
    let b = app.browser
    let page = b.insertTab(after: b.current!, url: URL(string: "https://a.example/")!)
    b.show(page)
    XCTAssertTrue(b.current === page)
    XCTAssertNil(page.view)
    try await Task.sleep(nanoseconds: 500_000_000)
    XCTAssertNotNil(page.view)
  }

  func testRulesCompile() async throws {
    for (ads, trackers) in [(true, true), (true, false), (false, true)] {
      let json = try XCTUnwrap(BlockRules.json(ads: ads, trackers: trackers, allowed: ["example.org", "bücher.example", "localhost"]))
      let list = try await WKContentRuleListStore.default().compileContentRuleList(forIdentifier: "test", encodedContentRuleList: json)
      XCTAssertNotNil(list)
    }
    XCTAssertNil(BlockRules.json(ads: false, trackers: false, allowed: []))
    XCTAssertNil(BlockRules.cleanHost("bücher.example"))
  }

  // Symbole aus dem Quelltext einer Seite, die noch nie offen war.
  func testIconLinks() throws {
    let html = """
    <LINK rel="stylesheet" href="a.css"><link href='/klein.png' rel='shortcut icon' sizes="32x32">
    <link rel=icon href=bild.ico><link rel="apple-touch-icon" sizes="180x180" href="//cdn.example/gross.png?a=1&amp;b=2">
    <link rel="icon" type="image/svg+xml" href="/zeichen.svg"><link rel="icon">
    """
    let page = try XCTUnwrap(URL(string: "https://www.a.example/start/"))
    let links = SiteIcons.links(in: html, page: page)
    XCTAssertEqual(links.map(\.h), ["https://www.a.example/klein.png", "https://www.a.example/start/bild.ico", "https://cdn.example/gross.png?a=1&b=2", "https://www.a.example/zeichen.svg"])
    XCTAssertEqual(SiteIcons.candidates(links, page: page).map(\.absoluteString),
                   ["https://cdn.example/gross.png?a=1&b=2", "https://www.a.example/klein.png", "https://www.a.example/start/bild.ico", "https://www.a.example/favicon.ico"])
    XCTAssertTrue(SiteIcons.links(in: "", page: page).isEmpty)
  }

  // Symbole der Verknuepfungen fragen nichts im eigenen Netz ab.
  func testIconsStayOutside() throws {
    for h in ["localhost", "a.localhost", "router", "nas.local", "NAS.Local.", "x.internal", "a.home.arpa", "a.lan", "0.0.0.0", "10.1.2.3", "100.64.0.1", "100.127.9.9",
              "127.0.0.1", "127.1", "169.254.1.1", "172.16.0.1", "172.31.255.1", "192.168.178.1", "[::1]", "[::]", "[fc00::1]", "[fd12::1]", "[fe80::1]", "[::ffff:192.168.0.1]"] {
      let u = try XCTUnwrap(URL(string: "https://\(h)/a"), h)
      XCTAssertTrue(SiteIcons.near(u), h)
    }
    for h in ["example.org", "local.example", "lan.example.org", "9.9.9.9", "100.63.0.1", "100.128.0.1", "172.15.0.1", "172.32.0.1", "192.169.0.1", "[2001:db8::1]", "[::ffff:9.9.9.9]"] {
      let u = try XCTUnwrap(URL(string: "https://\(h)/a"), h)
      XCTAssertFalse(SiteIcons.near(u), h)
    }
    XCTAssertTrue(SiteIcons.near(nil))
  }

  func testIcons() {
    for d in [IconData.ui, IconData.space] {
      for (k, v) in d {
        for part in v.split(separator: "|") {
          let r = IconShape(ops: String(part.dropFirst(2))).path(in: CGRect(x: 0, y: 0, width: 24, height: 24)).boundingRect
          XCTAssertTrue(CGRect(x: 0, y: 0, width: 24, height: 24).contains(r), k)
        }
      }
    }
  }

  // Tippen, bevor die alte Adresse markiert ist, ersetzt sie trotzdem ganz. Danach und mitten im Text nicht mehr.
  func testAddressReplaced() {
    var seen = ""
    let input = AddressInput(text: Binding(get: { seen }, set: { seen = $0 }), prompt: "", palette: .privat, cancel: {}, submit: {})
    let c = AddressInput.Coordinator(input), f = AddressInput.Field()
    f.addTarget(c, action: #selector(AddressInput.Coordinator.changed(_:)), for: .editingChanged)
    for (range, typed, asked, left) in [
      (NSRange(location: 9, length: 0), "w", false, "w"), (NSRange(location: 8, length: 1), "", false, ""),
      (NSRange(location: 3, length: 0), "w", true, "lunera.lu"),
    ] {
      f.text = "lunera.lu"
      seen = "lunera.lu"
      f.fresh = true
      XCTAssertEqual(c.textField(f, shouldChangeCharactersIn: range, replacementString: typed), asked)
      XCTAssertEqual(f.text, left)
      XCTAssertEqual(seen, left)
      XCTAssertFalse(f.fresh)
    }
    XCTAssertTrue(c.textField(f, shouldChangeCharactersIn: NSRange(location: 9, length: 0), replacementString: "w"))
  }

  func testDownloadNames() throws {
    try FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
    XCTAssertEqual(Downloads.target("../../x/y.pdf", in: dir).deletingLastPathComponent().path, dir.path)
    XCTAssertEqual(Downloads.target("", in: dir).lastPathComponent, "Download")
    try Data().write(to: dir.appendingPathComponent("a.pdf"))
    XCTAssertEqual(Downloads.target("a.pdf", in: dir).lastPathComponent, "a 2.pdf")
    XCTAssertLessThan(Downloads.target(String(repeating: "ü", count: 400) + ".pdf", in: dir).lastPathComponent.utf8.count, 255)
  }
}
