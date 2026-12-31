import XCTest

// Kurzer Pflichttest fuer iPhone und iPad, siehe tools/kurztest.sh. Alle ausser Drei sind Pflicht, Drei misst nur.
@MainActor
final class KurzTest: XCTestCase {
  private struct Missing: Error {}
  private let base = "localhost:8080"
  private var app: XCUIApplication!
  private var begun = Date()
  private var way = ""

  override func setUp() async throws {
    continueAfterFailure = true
    begun = Date()
  }

  private func mark(_ what: String) { print("Ladezeit: \(Int(Date().timeIntervalSince(begun))) s \(what)") }

  private func start(_ env: [String: String]) {
    app = XCUIApplication()
    app.launchEnvironment = ["LUNERA_DEMO": "1", "LUNERA_LANG": "de"].merging(env) { $1 }
    way = "/tmp/lunera-lift-\(UUID().uuidString).txt"
    app.launchEnvironment["LUNERA_LIFT"] = way
    app.launch()
    mark("App gestartet")
  }

  private func shot(_ name: String) {
    Thread.sleep(forTimeInterval: 0.7)
    mark("Bild " + name)
    guard let dir = ProcessInfo.processInfo.environment["SHOTS"] else { return }
    try? FileManager.default.createDirectory(atPath: dir, withIntermediateDirectories: true)
    try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: dir).appendingPathComponent(name + ".png"))
  }

  @discardableResult
  private func need(_ e: XCUIElement, _ seconds: TimeInterval = 20, line: UInt = #line) throws -> XCUIElement {
    if e.waitForExistence(timeout: seconds) { return e }
    // Zeigt, ob der Finger in der App ankam.
    for l in notes().suffix(8) { mark("Zeile \(line), \(l)") }
    shot("fehler-zeile-\(line)")
    XCTFail("fehlt: \(e)", line: line)
    throw Missing()
  }

  private func text(_ t: String) -> XCUIElement {
    app.staticTexts.matching(NSPredicate(format: "label CONTAINS %@", t)).firstMatch
  }

  private func button(_ t: String) -> XCUIElement {
    app.buttons.matching(NSPredicate(format: "label CONTAINS %@", t)).firstMatch
  }

  // Auf dem iPhone steht die Zahl der Tabs im Namen des Knopfs, auf dem iPad in seinem Wert.
  private func tabs(_ n: Int) -> XCUIElement {
    app.buttons.matching(NSPredicate(format: "identifier == 'tabs' AND (label CONTAINS %@ OR value CONTAINS %@)", "\(n) offen", "\(n) offen")).firstMatch
  }

  private func load(_ path: String, _ expected: String) throws {
    let bar = try need(app.buttons["adressfeld"]), field = app.textFields["adresse"]
    bar.tap()
    if !field.waitForExistence(timeout: 20) {
      // Bleibt ein Fehler, der Rest wird trotzdem geprueft. Die Notizen zeigen, ob der Finger ankam und ob die Suche kurz offen war.
      for l in notes().suffix(8) { mark("Suche fehlt, \(l)") }
      shot("fehler-suche" + path.replacingOccurrences(of: "/", with: "-"))
      XCTFail("Suche geht beim ersten Antippen nicht auf")
      bar.tap()
      try need(field)
      mark("Suche beim zweiten Antippen offen")
    }
    let clear = app.buttons["leeren"]
    if clear.exists { clear.tap() }
    field.typeText(base + path + "\n")
    try need(text(expected), 120)
    mark("Seite \(path) geladen")
  }

  // Der Rahmen steht erst fest, wenn die Seite ihre Hoehe gefunden hat. Vorher liegt das Feld kurz hinter der Leiste.
  private func settle(_ e: XCUIElement) throws {
    let bar = try need(app.buttons["adressfeld"]).frame, half = app.windows.firstMatch.frame.midY
    var old = CGRect.zero, same = 0
    for _ in 0..<24 where same < 4 {
      Thread.sleep(forTimeInterval: 0.5)
      let now = e.frame
      // Auf dem iPad steht die Adresse oben und verdeckt unten nichts.
      let clear = bar.midY < half || now.maxY <= bar.minY
      same = now == old && clear ? same + 1 : 0
      old = now
    }
    mark("Feld steht bei \(old)")
  }

  private func notes() -> [String] {
    ((try? String(contentsOfFile: way, encoding: .utf8)) ?? "").split(separator: "\n").map(String.init)
  }

  // Oberkante der ganzen Tastatur samt Vorschlagszeile, wie iOS sie der App meldet.
  private func edge() -> CGFloat? {
    guard let line = notes().last(where: { $0.contains("Kante ") }), let part = line.components(separatedBy: "Kante ").last, let y = Double(part) else { return nil }
    return CGFloat(y)
  }

  // Tippt in das Feld am unteren Rand der Seite. Es muss frei ueber der Tastatur stehen.
  // Ohne strict wird nur gemessen und fotografiert.
  private func keyboard(_ name: String, area: Bool = false, strict: Bool = true) throws {
    let all = area ? app.webViews.textViews : app.webViews.textFields
    let input = try need(all.firstMatch)
    try settle(input)
    let head = text(area ? "Chatfeld" : "Eingabeprobe"), rest: CGFloat = head.frame.minY
    input.tap()
    let keys = app.keyboards.firstMatch
    if !keys.waitForExistence(timeout: 8) {
      shot(name + "-ohne-tastatur")
      for line in notes().suffix(8) { print("Ladezeit: \(name), ohne Tastatur, \(line)") }
      // Auf langsamen Macs startet die Tastatur von iOS manchmal nicht rechtzeitig.
      print("Ladezeit: \(name), ERST BEIM ZWEITEN ANTIPPEN")
      input.tap()
      if !keys.waitForExistence(timeout: 20) {
        XCTFail("Antippen oeffnet keine Tastatur, Feld \(input.frame)")
        throw Missing()
      }
    }
    input.typeText("Hallo")
    var way: [String] = []
    for _ in 0..<8 {
      way.append("\(Int(input.frame.maxY))")
      Thread.sleep(forTimeInterval: 0.5)
    }
    let field = input.frame, limit = min(edge() ?? keys.frame.minY, keys.frame.minY)
    print("Ladezeit: \(name), Feld \(field), Tasten ab \(keys.frame.minY), Tastatur ab \(limit), Verlauf \(way.joined(separator: " "))")
    let lines = notes()
    if lines.isEmpty { print("Ladezeit: \(name), App hat nichts gemessen") }
    for line in lines.prefix(4) + lines.dropFirst(4).suffix(8) { print("Ladezeit: \(name), \(line)") }
    shot(name)
    let free = field.maxY <= limit + 1 && field.minY >= 0
    print("Ladezeit: \(name), \(free ? "FREI" : "VERDECKT")")
    guard strict else { return }
    XCTAssertTrue(free, "Tastatur verdeckt das Feld")
    XCTAssertTrue(input.isHittable, "Auf dem Feld liegt etwas")
    if area {
      let send = try need(app.webViews.buttons["Senden"]).frame
      print("Ladezeit: \(name), Senden \(send)")
      XCTAssertLessThanOrEqual(send.maxY, limit + 1, "Tastatur verdeckt den Knopf zum Senden")
    }
    XCTAssertTrue(text("Text Hallo").exists, "Eingabe kommt nicht an")
    // In einem mehrzeiligen Feld macht die Eingabetaste nur eine neue Zeile.
    if area { return }
    input.typeText("\n")
    XCTAssertTrue(keys.waitForNonExistence(timeout: 8), "Tastatur bleibt offen")
    let begin = Date()
    while abs(head.frame.minY - rest) > 3, Date().timeIntervalSince(begin) < 5 { Thread.sleep(forTimeInterval: 0.5) }
    print("Ladezeit: \(name), Tastatur zu, Ueberschrift bei \(head.frame.minY), vorher \(rest)")
    XCTAssertEqual(head.frame.minY, rest, accuracy: 3, "Seite bleibt nach der Tastatur verschoben")
  }

  func testEinsHell() throws {
    start(["LUNERA_LOOK": "light"])
    try need(app.buttons["adressfeld"])
    shot("hell-start")
    try load("/eingabe", "Eingabeprobe")
    try keyboard("hell-tastatur")

    try need(app.buttons["tabs"]).tap()
    try need(app.buttons["neuer-tab"]).tap()
    try load("/zweite", "Seite zwei")
    try need(tabs(2))
    shot("hell-seite")

    XCUIDevice.shared.press(.home)
    Thread.sleep(forTimeInterval: 2)
    app.terminate()
    start(["LUNERA_KEEP": "1"])
    try need(text("Seite zwei"), 60)
    try need(tabs(2)).tap()
    let first = try need(app.buttons.matching(NSPredicate(format: "label CONTAINS 'Eingabe' AND NOT label CONTAINS 'löschen'")).firstMatch), second = try need(button("Zweite Seite"))
    shot("hell-tabs-nach-neustart")
    // Auf dem iPad heisst auch der unsichtbare Knopf fuer das Tastenkuerzel so.
    let all = app.buttons.matching(NSPredicate(format: "label == 'Tab schließen'")).allElementsBoundByIndex
    guard let cross = all.first(where: { $0.frame.width > 20 && $0.isHittable }) else {
      shot("fehler-kein-schliessen")
      return XCTFail("Kein sichtbarer Knopf zum Schliessen, gefunden: \(all.map { $0.frame })")
    }
    cross.tap()
    let until = Date().addingTimeInterval(8)
    while first.exists, second.exists, Date() < until { Thread.sleep(forTimeInterval: 0.3) }
    shot("hell-tab-geschlossen")
    XCTAssertTrue(first.exists != second.exists, "Nach dem Schliessen ist nicht genau ein Tab uebrig")
    XCTAssertEqual(app.state, .runningForeground, "App laeuft nicht mehr")
  }

  func testZweiDunkel() throws {
    start(["LUNERA_LOOK": "dark"])
    try need(app.buttons["adressfeld"])
    shot("dunkel-start")
    try load("/cover-ohne", "Eingabeprobe")
    try keyboard("dunkel-tastatur")
    shot("dunkel-seite")
    XCTAssertEqual(app.state, .runningForeground, "App laeuft nicht mehr")
  }

  // Zugabe, entscheidet nicht: springen statt gleiten.
  func testDreiSprung() throws {
    start(["LUNERA_LOOK": "light", "LUNERA_GLIDE": "0"])
    try load("/eingabe", "Eingabeprobe")
    try keyboard("sprung-tastatur", strict: false)
  }

  // Pflicht: eine Chatseite, die ihr Feld selbst ueber die Tastatur setzt.
  func testVierChat() throws {
    start(["LUNERA_LOOK": "dark"])
    try load("/chatfeld", "Noch nichts")
    try keyboard("chat-tastatur", area: true)
  }

  // Pflicht: Adressanzeige beim Laden.
  func testFuenfAdresse() throws {
    for (knob, sign, good) in [("Fenster eins", "Inhalt eins", "about:blank"), ("Fenster zwei", "Inhalt zwei", "about:blank"), ("Weiter", "Inhalt drei", "localhost:8080")] {
      start(["LUNERA_LOOK": "light"])
      try load("/aufrufe", "Adressprobe")
      try need(app.webViews.buttons[knob]).tap()
      // WebKit zeigt den Inhalt eines Fensters, das noch laedt, nicht immer. Die Adresse muss in jedem Fall stimmen.
      let window = knob.hasPrefix("Fenster")
      if !window { try need(text(sign)) }
      let seen = text(sign).waitForExistence(timeout: 8)
      let shown = try need(app.buttons["adressfeld"]).value as? String ?? ""
      mark("Adresse, \(knob): \(shown), Inhalt \(seen ? "sichtbar" : "fehlt")")
      shot("adresse-" + knob.lowercased().replacingOccurrences(of: " ", with: "-"))
      // Mit document.write bekommt ein Fenster die Adresse der Seite, die es fuellt.
      let filled = knob == "Fenster zwei" && shown.contains("localhost:8080")
      XCTAssertTrue(shown.contains(good) || filled, "Adresse, \(knob): \(shown)")
      XCTAssertFalse(shown.contains("127.0.0.1"), "Fremde Adresse, \(knob): \(shown)")
      if window, !seen {
        // Der Titel der ersten Seite sagt, ob sie das Fenster fuellen konnte.
        if app.buttons["tabs"].exists { app.buttons["tabs"].tap() }
        shot("adresse-tabs-" + knob.lowercased().replacingOccurrences(of: " ", with: "-"))
        // Bleibt das Fenster leer, muss wenigstens feststehen, dass die Seite es gefuellt hat.
        let done = app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS 'Gefuellt'")).firstMatch
        XCTAssertTrue(done.waitForExistence(timeout: 10), "\(knob) leer und nicht gefuellt")
      }
      app.terminate()
    }
    start(["LUNERA_LOOK": "light"])
    try load("/aufrufe", "Adressprobe")
    try need(app.webViews.buttons["Dialog"], 60).tap()
    let asking = try need(app.alerts.firstMatch, 30)
    shot("adresse-dialog")
    XCTAssertTrue(asking.label.contains("localhost:8080"), "Titel des Dialogs: \(asking.label)")
    app.terminate()
    // Gegenprobe, nur gemessen: ein Fenster ohne Adresse, das die Seite selbst fuellt, wie beim Drucken.
    start(["LUNERA_LOOK": "light"])
    try load("/aufrufe", "Adressprobe")
    try need(app.webViews.buttons["Druckfenster"]).tap()
    mark("Druckfenster, Inhalt \(text("Inhalt vier").waitForExistence(timeout: 10) ? "sichtbar" : "fehlt")")
    shot("adresse-druckfenster")
  }

  // Wie ein echter Finger: auf die Mitte des Knopfs, gleich was iOS fuer die Bedienungshilfen darueber meldet.
  private func finger(_ e: XCUIElement) {
    mark("Finger auf \(e.identifier)")
    e.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
  }

  // Hochkant gibt es den Knopf zweimal: in der Liste und verdeckt darunter in der Leiste oben. Ein Finger auf den
  // verdeckten trifft den Verlauf in der Liste.
  private func inList(_ id: String, _ seconds: TimeInterval = 20) throws -> XCUIElement {
    let end = Date().addingTimeInterval(seconds)
    repeat {
      let all = app.buttons.matching(identifier: id).allElementsBoundByIndex.filter { $0.exists }
      if let e = all.first(where: { $0.frame.midX < 100 && $0.isHittable }) {
        mark("\(id): " + all.map { "\($0.frame)" }.joined(separator: " "))
        return e
      }
      Thread.sleep(forTimeInterval: 0.5)
    } while Date() < end
    for e in app.buttons.matching(identifier: id).allElementsBoundByIndex where e.exists { mark("\(id) nur bei \(e.frame)") }
    shot("fehler-liste-" + id)
    XCTFail("\(id) fehlt in der Liste")
    throw Missing()
  }

  // Pflicht: Auswahl in den Einstellungen, hell und dunkel. Ob die Farben stimmen, misst testAuswahl in AppTests.
  func testSechsAuswahl() throws {
    let pad = UIDevice.current.userInterfaceIdiom == .pad
    let on = pad ? "Seitenleiste" : "Kurve"
    var missed: [String] = []
    for (look, tag) in [("light", "hell"), ("dark", "dunkel")] {
      start(["LUNERA_LOOK": look, "LUNERA_TINT": "kobalt", "LUNERA_BAR": "curve", "LUNERA_PAD": "side", "LUNERA_COUNT": "3"])
      try need(app.buttons["tabs"]).tap()
      // Hochkant liegt die Liste auf dem iPad ueber der Seite, der Knopf darin schiebt sie wieder weg.
      let shut = try pad ? inList("seitenleiste") : need(app.buttons["schliessen"].firstMatch)
      shot("auswahl-tabs-" + tag)
      finger(shut)
      if pad {
        try need(app.buttons["tabs"])
        shot("auswahl-zu-" + tag)
      }
      finger(try need(app.buttons["menue"].firstMatch))
      if !button("Einstellungen").waitForExistence(timeout: 12) {
        let knob = app.buttons["menue"].firstMatch
        for line in notes().suffix(8) { mark("Menue fehlt, \(line)") }
        mark("Menue fehlt, Knopf \(knob.frame), bedienbar \(knob.isHittable)")
        shot("fehler-menue-" + tag)
        knob.tap()
        let late = button("Einstellungen").waitForExistence(timeout: 12)
        mark("Menue nach dem zweiten Antippen \(late ? "offen" : "zu"), \(notes().last ?? "")")
        missed.append(tag)
      }
      for line in notes() where line.hasPrefix("Finger") || line.hasPrefix("Menue") { mark("Auswahl, \(line)") }
      try need(button("Einstellungen")).tap()
      try need(app.buttons["Automatisch"].firstMatch)
      shot("auswahl-oben-" + tag)
      let tile = app.buttons[on]
      for _ in 0..<8 where !(tile.exists && tile.isHittable) { app.swipeUp(velocity: .slow) }
      try need(tile)
      shot("auswahl-leiste-" + tag)
      XCTAssertTrue(tile.isSelected, "\(on) ist nicht als gewaehlt gemeldet")
      app.terminate()
    }
    XCTAssertTrue(missed.isEmpty, "Menue ging nicht beim ersten Antippen auf: \(missed)")
  }

  // Unsichtbare Tastenkuerzel auf dem iPad haben keine Groesse.
  private func visible(_ part: String) -> [XCUIElement] {
    app.buttons.matching(NSPredicate(format: "label CONTAINS %@", part)).allElementsBoundByIndex.filter { $0.exists && $0.frame.width > 1 }
  }

  private func openMenu() throws {
    finger(try need(app.buttons["menue"].firstMatch))
    try need(app.buttons["m-lesezeichen"])
  }

  // Im Menue merkt nur ein Eintrag die Seite. Auf die Startseite kommt sie in der Liste der Lesezeichen.
  private func remember(_ look: String, _ tag: String, count: Int, path: String, sign: String, title: String) throws {
    let add = "Zur Startseite hinzufügen", drop = "Von der Startseite entfernen"
    start(["LUNERA_LOOK": look, "LUNERA_COUNT": "\(count)"])
    try load(path, sign)
    try openMenu()
    shot("merken-menue-" + tag)
    XCTAssertEqual(visible("hinzufügen").map(\.label), ["Lesezeichen hinzufügen"])
    try need(button("Lesezeichen hinzufügen")).tap()
    XCTAssertTrue(app.buttons["m-lesezeichen"].waitForNonExistence(timeout: 8), "Menue bleibt offen")
    try openMenu()
    shot("merken-schon-" + tag)
    XCTAssertEqual(visible("hinzufügen").map(\.label), [])
    XCTAssertEqual(visible("Lesezeichen entfernen").count, 1)
    try need(app.buttons["m-lesezeichen"]).tap()
    let row = try need(app.buttons.matching(NSPredicate(format: "label CONTAINS %@ AND label CONTAINS 'localhost:8080'", title)).firstMatch)
    shot("merken-liste-" + tag)
    for (now, then) in [(add, drop), (drop, add), (add, drop)] {
      row.press(forDuration: 1.2)
      let item = try need(app.buttons[now])
      XCTAssertFalse(app.buttons[then].exists)
      if now == add { shot("merken-halten-" + tag) }
      item.tap()
      XCTAssertTrue(item.waitForNonExistence(timeout: 8), "Auswahl bleibt offen")
    }
    try need(app.buttons["schliessen"].firstMatch).tap()
    try need(app.buttons["tabs"]).tap()
    try need(app.buttons["neuer-tab"]).tap()
    try need(app.buttons["neue-verknuepfung"])
    let tiles = app.buttons.matching(identifier: "verknuepfung")
    let same = tiles.matching(NSPredicate(format: "label CONTAINS %@", title))
    try need(same.firstMatch)
    shot("merken-start-" + tag)
    XCTAssertEqual(same.count, 1, "Kachel fehlt oder ist doppelt")
    XCTAssertEqual(tiles.count, min(count, 8) + 1)
  }

  func testSiebenMerkenLeer() throws {
    try remember("light", "hell", count: 0, path: "/artikel", sign: "grünes Licht", title: "Polarlicht über Tromsø")
    try load("/artikel", "grünes Licht")
    try openMenu()
    try need(button("Seite teilen")).tap()
    // Den Inhalt des Blatts laedt iOS nach.
    _ = app.descendants(matching: .any).matching(NSPredicate(format: "label IN {'Kopieren', 'Copy'}")).firstMatch.waitForExistence(timeout: 60)
    Thread.sleep(forTimeInterval: 3)
    shot("merken-teilen")
  }

  func testAchtMerkenVoll() throws {
    try remember("dark", "dunkel", count: 500, path: "/lang", sign: "sehr langen Titel", title: "Wie zusammengesetzte Hauptwörter entstehen")
  }

  // Nur Bilder: Startseite in jeder Farbe.
  func testNeunFarben() throws {
    let all = ["kobalt", "ozean", "wald", "salbei", "sand", "terrakotta", "rubin", "pflaume", "violett", "nacht", "sturm", "grau"]
    for (look, tint) in all.map({ ("light", $0) }) + [("dark", "kobalt")] {
      start(["LUNERA_LOOK": look, "LUNERA_TINT": tint, "LUNERA_COUNT": "8"])
      try need(app.buttons["neue-verknuepfung"])
      shot("farbe-\(tint)-\(look == "dark" ? "dunkel" : "hell")")
      app.terminate()
    }
  }
}
