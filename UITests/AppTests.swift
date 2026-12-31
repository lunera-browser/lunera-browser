import UIKit
import XCTest

@MainActor
final class AppTests: XCTestCase {
  private let base = "localhost:8080"
  private var app: XCUIApplication!
  private var times = ""
  private var begun = Date()

  override func setUp() async throws {
    continueAfterFailure = false
    begun = Date()
  }

  // MARK: Hilfen

  private func start(_ env: [String: String] = [:], size: String? = nil) {
    app = XCUIApplication()
    app.launchEnvironment = ["LUNERA_DEMO": "1", "LUNERA_LANG": "de", "LUNERA_LOOK": "light"].merging(env) { $1 }
    times = "/tmp/lunera-zeiten-\(UUID().uuidString).txt"
    app.launchEnvironment["LUNERA_ZEITEN"] = times
    if env["LUNERA_TAKT"] != nil {
      let path = times
      addTeardownBlock {
        for l in ((try? String(contentsOfFile: path, encoding: .utf8)) ?? "keine Zeitmarken").split(separator: "\n") { print("Ladezeit: Takt \(l)") }
      }
    }
    if let size { app.launchArguments = ["-UIPreferredContentSizeCategoryName", size] }
    app.launch()
    mark("App gestartet")
  }

  // Zeigt im Protokoll, wo ein Test Zeit verliert oder haengt.
  private func mark(_ what: String) { print("Ladezeit: \(Int(Date().timeIntervalSince(begun))) s \(what)") }

  private func shot(_ name: String) {
    Thread.sleep(forTimeInterval: 0.7)
    mark(name)
    let s = XCUIScreen.main.screenshot()
    if let dir = ProcessInfo.processInfo.environment["SHOTS"] {
      try? FileManager.default.createDirectory(atPath: dir, withIntermediateDirectories: true)
      try? s.pngRepresentation.write(to: URL(fileURLWithPath: dir).appendingPathComponent(name + ".png"))
    }
    let a = XCTAttachment(screenshot: s)
    a.name = name
    a.lifetime = .keepAlways
    add(a)
  }

  @discardableResult
  private func need(_ e: XCUIElement, _ seconds: TimeInterval = 15, line: UInt = #line) -> XCUIElement {
    let there = e.waitForExistence(timeout: seconds)
    if !there { shot("fehler-zeile-\(line)") }
    XCTAssertTrue(there, "fehlt: \(e)", line: line)
    return e
  }

  private func firstPage(_ t: String, line: UInt = #line) {
    let begun = Date()
    let there = text(t).waitForExistence(timeout: 60)
    let marks = (try? String(contentsOfFile: times, encoding: .utf8)) ?? "keine Zeitmarken"
    try? FileManager.default.removeItem(atPath: times)
    print("Ladezeit: erste Seite nach \(Int(Date().timeIntervalSince(begun))) s | " + marks.split(separator: "\n").joined(separator: " | "))
    if !there { shot("fehler-zeile-\(line)") }
    XCTAssertTrue(there, "erste Seite fehlt: \(t)", line: line)
  }

  // Ein echter Fingertipp an der Stelle des Links; ob er wirkt, prueft der Aufrufer.
  private func tapAtPlace(_ e: XCUIElement) {
    print("Ladezeit: Link \(e.frame), isHittable \(e.isHittable)")
    app.coordinate(withNormalizedOffset: .zero)
      .withOffset(CGVector(dx: e.frame.midX, dy: e.frame.midY)).tap()
  }

  private func text(_ t: String) -> XCUIElement {
    app.staticTexts.matching(NSPredicate(format: "label CONTAINS %@", t)).firstMatch
  }

  private func button(_ t: String) -> XCUIElement {
    app.buttons.matching(NSPredicate(format: "label CONTAINS %@", t)).firstMatch
  }

  // Schiebt die Seite hoch, bis das Element frei liegt.
  private func reach(_ e: XCUIElement, line: UInt = #line) -> XCUIElement {
    // Was in einem Raster weiter unten liegt, gibt es erst, wenn es in die Naehe kommt.
    if !e.waitForExistence(timeout: 5) { for _ in 0..<8 where !e.exists { app.swipeUp(velocity: .slow) } }
    need(e, line: line)
    for _ in 0..<8 where !e.isHittable { app.swipeUp(velocity: .slow) }
    return e
  }

  private func swipeAddress(_ x: CGFloat) {
    let from = need(app.buttons["adressfeld"]).coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
    from.press(forDuration: 0.05, thenDragTo: from.withOffset(CGVector(dx: x, dy: 0)))
  }

  private func openField() {
    need(app.buttons["adressfeld"]).tap()
    need(app.textFields["adresse"])
  }

  private func type(_ s: String, go: Bool = true) {
    openField()
    let clear = app.buttons["leeren"]
    if clear.exists { clear.tap() }
    app.textFields["adresse"].typeText(s + (go ? "\n" : ""))
  }

  private func menu(_ item: String) {
    need(app.buttons["menue"]).tap()
    // Auf dem iPad tragen die unsichtbaren Tastenkuerzel dieselben Namen, sie haben keine Groesse.
    let all = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", item)), end = Date().addingTimeInterval(15)
    repeat {
      if let e = all.allElementsBoundByIndex.first(where: { $0.exists && $0.frame.width > 1 }) { return e.tap() }
      Thread.sleep(forTimeInterval: 0.3)
    } while Date() < end
    need(button(item)).tap()
  }

  // Der leere private Tab ist offen: Der Knopf fuer die Tabs nennt ihn.
  private func needPrivate(line: UInt = #line) {
    need(app.buttons.matching(NSPredicate(format: "identifier == 'tabs' AND value == 'Privat'")).firstMatch, line: line)
    need(app.buttons["neue-verknuepfung"], line: line)
  }

  private func close() { need(app.buttons["schliessen"].firstMatch).tap() }
  private func waitGone(_ e: XCUIElement) { XCTAssertTrue(e.waitForNonExistence(timeout: 5)) }
  private func waitClosed() { XCTAssertTrue(app.buttons["schliessen"].firstMatch.waitForNonExistence(timeout: 5)) }

  // MARK: Rundgang mit Bildern

  private func tour(_ lang: String, _ look: String, prefix: String = "", count: Int = 8) {
    let de = lang == "de", tag = "-\(look == "dark" ? "dunkel" : "hell")-\(lang)"
    start(["LUNERA_LANG": lang, "LUNERA_LOOK": look, "LUNERA_COUNT": "\(count)"])
    need(app.buttons["adressfeld"])
    shot(prefix + "start" + tag)
    type("wiki", go: false)
    need(app.buttons["suche-start"])
    shot(prefix + "suche" + tag)
    app.buttons["leeren"].tap()
    app.textFields["adresse"].typeText(base + "/artikel\n")
    firstPage("grünes Licht")
    Thread.sleep(forTimeInterval: 1)
    shot(prefix + "seite" + tag)
    need(app.buttons["menue"]).tap()
    need(app.buttons["m-verlauf"])
    shot(prefix + "menue" + tag)
    let opened = Date()
    app.buttons["m-verlauf"].tap()
    need(app.buttons["schliessen"])
    print("Ladezeit: Verlauf mit \(count) nach \(Int(Date().timeIntervalSince(opened))) s")
    shot(prefix + "verlauf" + tag)
    app.buttons[de ? "Lesezeichen" : "Bookmarks"].firstMatch.tap()
    shot(prefix + "lesezeichen" + tag)
    close(); waitClosed()
    need(app.buttons["tabs"]).tap()
    need(app.buttons["neuer-tab"])
    shot(prefix + "tabs" + tag)
    // Auf dem kleinen iPhone liegt das Plus der Spaces hinter dem Rand der Zeile.
    let plus = need(app.buttons["neuer-space"])
    if !plus.isHittable {
      let edge = app.buttons["neuer-tab"].frame
      let from = app.coordinate(withNormalizedOffset: .zero).withOffset(CGVector(dx: edge.minX - 24, dy: edge.midY))
      from.press(forDuration: 0.01, thenDragTo: from.withOffset(CGVector(dx: -100, dy: 0)))
    }
    plus.tap()
    need(app.textFields["space-name"])
    shot(prefix + "space" + tag)
    close()
    XCTAssertTrue(app.textFields["space-name"].waitForNonExistence(timeout: 5))
    app.buttons["Arbeit"].firstMatch.tap()
    shot(prefix + "tabs-arbeit" + tag)
    close(); waitClosed()
    need(app.buttons["menue"]).tap()
    need(app.buttons["m-einstellungen"]).tap()
    need(app.buttons["schliessen"])
    shot(prefix + "einstellungen" + tag)
    app.swipeUp(velocity: .fast)
    shot(prefix + "einstellungen-unten" + tag)
  }

  func testTourDeHell() { tour("de", "light") }
  func testTourDeDunkel() { tour("de", "dark", count: 500) }
  func testTourEnHell() { tour("en", "light") }
  func testTourEnDunkel() { tour("en", "dark") }
  func testKlein() { tour("de", "light", prefix: "klein-") }

  // MARK: Bedienung

  func testSurfen() {
    start()
    let opened = Date()
    menu("Verlauf")
    need(text("Kein Verlauf"))
    print("Ladezeit: leerer Verlauf nach \(Int(Date().timeIntervalSince(opened))) s")
    shot("leer-verlauf")
    close(); waitClosed()
    type(base + "/artikel")
    firstPage("grünes Licht")
    need(app.links["Zweite Seite"]).tap()
    need(text("Seite zwei"))
    XCTAssertFalse(app.buttons["Zurück"].exists, "Pfeil steht noch in der Leiste")
    menu("Zurück")
    need(text("grünes Licht"))
    need(app.buttons["Neu laden"])
    swipeAddress(-90)
    need(text("Seite zwei"))
    swipeAddress(90)
    need(text("grünes Licht"))
    menu("Vorwärts")
    need(text("Seite zwei"))
    swipeAddress(90)
    need(text("grünes Licht"))
    need(app.buttons["Nachfrage"]).tap()
    need(app.alerts.buttons["OK"]).tap()
    need(text("Antwort ja"))
    app.buttons["Nachfrage"].tap()
    need(app.alerts.buttons["Abbrechen"]).tap()
    need(text("Antwort nein"))
    app.links["Neues Fenster"].tap()
    need(text("sehr langen Titel"))
    need(app.buttons["tabs"])
    XCTAssertEqual(app.buttons["tabs"].label, "Tabs, 2 offen")
    app.buttons["tabs"].tap()
    need(button("Donaudampf"))
    shot("tabs-langer-titel")
    button("Polarlicht").tap()
    need(text("grünes Licht"))
    waitGone(app.buttons["neuer-tab"])
    tapAtPlace(need(app.links["Datei laden"]))
    need(app.alerts.buttons["Herunterladen"])
    shot("download-frage")
    app.alerts.buttons["Herunterladen"].tap()
    need(text("Gespeichert in Dateien: Reiseplan"))
    shot("download")
    menu("Downloads")
    need(button("Reiseplan"))
    shot("download-liste")
    button("Reiseplan").tap()
    need(app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS 'Demo' OR value CONTAINS 'Demo'")).firstMatch, 60)
    shot("download-vorschau")
  }

  func testGeschlossen() {
    start()
    type(base + "/artikel")
    need(text("grünes Licht"))
    need(app.buttons["tabs"]).tap()
    need(app.buttons["Tab schließen"].firstMatch).tap()
    need(app.buttons["Rückgängig"]).tap()
    need(button("Polarlicht"))
    app.buttons["Tab schließen"].firstMatch.tap()
    need(button("Startseite"))
    shot("tab-geschlossen")
    app.terminate()
    start()
    type(base + "/artikel")
    need(text("grünes Licht"))
  }

  // Das Zeichen neben dem Schliessen schaltet Inkognito aus und wieder ein, bei den Spaces steht es nicht.
  func testPrivatSchalter() {
    start(["LUNERA_COUNT": "8"])
    need(app.buttons["tabs"]).tap()
    need(app.buttons["neuer-privater-tab"]).tap()
    needPrivate()
    need(app.buttons["tabs"]).tap()
    need(app.staticTexts["1 privater Tab"])
    let home = need(app.buttons["Persönlich"]), mask = need(app.buttons["neuer-privater-tab"])
    XCTAssertFalse(home.isSelected)
    XCTAssertTrue(mask.isSelected)
    XCTAssertFalse(app.buttons["Private Tabs"].exists, "Inkognito steht noch bei den Spaces")
    shot(small + "privat-an")
    mask.tap()
    need(app.staticTexts["9 Tabs"])
    XCTAssertTrue(home.isSelected)
    shot(small + "privat-aus")
    mask.tap()
    need(app.staticTexts["1 privater Tab"])
  }

  func testPrivat() { privat("light") }
  func testPrivatDunkel() { privat("dark") }

  private func privat(_ look: String) {
    start(["LUNERA_LOOK": look, "LUNERA_COUNT": "8"])
    let tag = look == "dark" ? "-dunkel" : "-hell"
    menu("Neuer privater Tab")
    needPrivate()
    need(text("beim Schließen gelöscht"))
    shot("privat-start" + tag)
    type(base + "/zweite")
    need(text("Seite zwei"))
    shot("privat-seite" + tag)
    menu("Verlauf")
    need(button("OpenStreetMap"))
    XCTAssertFalse(button("Zweite Seite").exists, "Privates steht im Verlauf")
    close(); waitClosed()
    app.buttons["tabs"].tap()
    need(app.staticTexts["1 privater Tab"])
    shot("privat-tabs" + tag)
    app.buttons["Tab schließen"].firstMatch.tap()
    need(app.staticTexts["9 Tabs"])
    XCTAssertTrue(app.buttons["Persönlich"].isSelected)
    XCTAssertFalse(app.buttons["Rückgängig"].exists)
    app.terminate()
  }

  func testHeimnetz() {
    start()
    type("https://localhost:8443/artikel")
    need(text("Keine sichere Verbindung"), 40)
    need(app.buttons["Erweitert"]).tap()
    need(app.buttons["Trotzdem öffnen"])
    shot("zertifikat")
    app.buttons["Trotzdem öffnen"].tap()
    need(text("grünes Licht"), 40)
    XCTAssertTrue("\(need(app.buttons["adressfeld"]).value ?? "")".contains("nicht sicher"))
    shot("zertifikat-offen")
    type(base + "/anmeldung")
    let name = need(app.alerts.textFields.firstMatch, 40)
    shot("anmeldung")
    name.tap()
    name.typeText("demo")
    app.alerts.secureTextFields.firstMatch.tap()
    app.alerts.secureTextFields.firstMatch.typeText("demo")
    app.alerts.buttons["Anmelden"].tap()
    need(text("Angemeldet am Router"), 40)
  }

  func testNeueEinstellungen() { neueEinstellungen("light") }
  func testNeueEinstellungenDunkel() { neueEinstellungen("dark") }

  private func neueEinstellungen(_ look: String) {
    start(["LUNERA_LOOK": look, "LUNERA_COUNT": "3"])
    let tag = look == "dark" ? "-dunkel" : "-hell"
    menu("Einstellungen")
    reach(app.buttons["Eigene"]).tap()
    shot("eigene-farbe" + tag)
    reach(app.buttons["Sterne"]).tap()
    reach(app.buttons["Größer"]).tap()
    reach(app.buttons["suchmaschine"]).tap()
    need(app.buttons["Ecosia"]).tap()
    shot("einstellungen-suche" + tag)
    close(); waitClosed()
    shot("sterne" + tag)
    type("wiki", go: false)
    need(button("Mit Ecosia suchen"))
    app.buttons["leeren"].tap()
    app.textFields["adresse"].typeText(base + "/artikel\n")
    need(text("grünes Licht"), 40)
    shot("text-groesser" + tag)
    need(app.buttons["tabs"]).press(forDuration: 1.2)
    need(app.buttons["Arbeit"])
    shot("space-wechsel" + tag)
    app.buttons["Arbeit"].tap()
    need(app.buttons["adressfeld"])
    app.terminate()
  }

  func testTabUebersicht() { tabUebersicht("light") }
  func testTabUebersichtDunkel() { tabUebersicht("dark") }

  private func tabUebersicht(_ look: String) {
    start(["LUNERA_LOOK": look])
    let tag = look == "dark" ? "-dunkel" : "-hell"
    for (path, sign) in [("/artikel", "grünes Licht"), ("/bunt", "Streifen 1"), ("/ohne", "Seite ohne Titel")] {
      type(base + path)
      need(text(sign), 60)
      Thread.sleep(forTimeInterval: 1.2)
      need(app.buttons["tabs"]).tap()
      need(app.buttons["neuer-tab"]).tap()
    }
    need(app.buttons["tabs"]).tap()
    need(button("Polarlicht"))
    shot("tabs-bilder" + tag)
    close(); waitClosed()
    menu("Einstellungen")
    reach(app.buttons["Liste"]).tap()
    shot("einstellung-tabs" + tag)
    close(); waitClosed()
    need(app.buttons["tabs"]).tap()
    need(button("Polarlicht"))
    shot("tabs-liste" + tag)
    app.terminate()
  }

  private var small: String { app.windows.firstMatch.frame.width < 380 ? "klein-" : "" }

  func testLeiste() { leiste("light") }
  func testLeisteDunkel() { leiste("dark") }
  func testKnoepfe() { leiste("light", bar: "buttons") }
  func testKnoepfeDunkel() { leiste("dark", bar: "buttons") }

  // Startseite, bunte Seite und Tabs mit einer der beiden Leisten.
  private func leiste(_ look: String, bar: String = "curve") {
    start(["LUNERA_LOOK": look, "LUNERA_BAR": bar, "LUNERA_COUNT": "4"])
    let tag = "-\(bar == "curve" ? "kurve" : "knoepfe")-\(look == "dark" ? "dunkel" : "hell")"
    let begin = need(app.buttons["adressfeld"]).frame
    XCTAssertFalse(app.buttons["plus"].exists, "Zweites Plus auf der Startseite")
    shot(small + "leiste-start" + tag)
    type(base + "/bunt")
    let foot = need(app.buttons["Fuss der Seite"], 60)
    let now = app.buttons["adressfeld"].frame
    XCTAssertEqual(now.minX, begin.minX, accuracy: 1, "Suchfeld steht auf der Startseite woanders")
    XCTAssertEqual(now.midY, begin.midY, accuracy: 1, "Suchfeld steht auf der Startseite woanders")
    for id in ["tabs", "menue", "plus"] {
      let f = need(app.buttons[id]).frame
      XCTAssertGreaterThanOrEqual(f.width, 43.5, id)
      XCTAssertGreaterThanOrEqual(f.height, 43.5, id)
    }
    XCTAssertGreaterThan(app.buttons["adressfeld"].frame.width, 110)
    XCTAssertLessThan(foot.frame.maxY, app.buttons["menue"].frame.minY, "Fester Fuss unter der Leiste")
    shot(small + "leiste-bunt" + tag)
    need(app.buttons["tabs"]).tap()
    need(app.buttons["neuer-tab"])
    shot(small + "leiste-tabs" + tag)
    close(); waitClosed()
  }

  // Lange Adresse, gleich breite Felder im Umschalter, danach die Wahl der Leiste.
  func testLeisteWahl() {
    start()
    type("http://ein-wirklich-sehr-langer-name-fuer-eine-unterdomain.donaudampfschifffahrt.invalid/")
    need(text("Seite nicht gefunden"), 40)
    shot(small + "leiste-lange-adresse")
    menu("Einstellungen")
    XCTAssertTrue(reach(app.buttons["Streifen"]).isSelected, "Streifen sind nicht die Vorgabe")
    XCTAssertEqual(app.buttons["Sterne"].frame.width, app.buttons["Streifen"].frame.width, accuracy: 3, "Felder im Umschalter sind verschieden breit")
    reach(app.buttons["Einzelne Knöpfe"]).tap()
    XCTAssertFalse(app.buttons["Ohne Feld"].exists)
    shot(small + "leiste-einstellung-knoepfe")
    close(); waitClosed()
    need(app.buttons["plus"])
    shot(small + "leiste-lange-adresse-knoepfe")
  }

  func testVieleSpaces() { vieleSpaces("light") }
  func testVieleSpacesDunkel() { vieleSpaces("dark") }

  private func vieleSpaces(_ look: String) {
    start(["LUNERA_LOOK": look, "LUNERA_COUNT": "4", "LUNERA_SPACES": "12"])
    let tag = look == "dark" ? "-dunkel" : "-hell"
    need(app.buttons["tabs"]).tap()
    let home = need(app.buttons["Persönlich"])
    XCTAssertTrue(home.isSelected)
    shot(small + "spaces-viele" + tag)
    let grip = home.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.5))
    grip.press(forDuration: 0.05, thenDragTo: grip.withOffset(CGVector(dx: 100, dy: 0)))
    let trip = need(app.buttons["Reise nach Lissabon"])
    XCTAssertTrue(trip.isSelected, "Markierung laesst sich nicht ziehen")
    shot(small + "spaces-gezogen" + tag)
    let next = trip.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.5))
    next.press(forDuration: 0.05, thenDragTo: next.withOffset(CGVector(dx: 50, dy: 0)))
    let long = need(button("Donaudampf"))
    XCTAssertTrue(long.isSelected, "Markierung laesst sich nicht zum naechsten Space ziehen")
    shot(small + "spaces-langer-name" + tag)
    let last = need(app.buttons["Space 12"]), row = need(app.buttons["neuer-tab"]).frame
    for _ in 0..<10 where !last.isHittable || last.frame.maxX > row.minX {
      let from = app.coordinate(withNormalizedOffset: .zero).withOffset(CGVector(dx: row.minX - 24, dy: row.midY))
      from.press(forDuration: 0.01, thenDragTo: from.withOffset(CGVector(dx: -100, dy: 0)))
    }
    last.tap()
    XCTAssertTrue(app.buttons["Space 12"].isSelected)
    XCTAssertTrue(app.buttons["neuer-tab"].isHittable)
    shot(small + "spaces-letzter" + tag)
    let secret = need(app.buttons["neuer-privater-tab"]), shut = app.buttons["schliessen"].firstMatch.frame
    XCTAssertEqual(secret.frame.maxX, shut.minX, accuracy: 2, "Privater Tab steht nicht neben dem Schliessen")
    secret.tap()
    needPrivate()
    shot(small + "leiste-privat" + tag)
    app.terminate()
  }

  // In der Uebersicht schliesst Wischen nach links den Tab. Kurz oder nach rechts gewischt bleibt er offen.
  func testTabWischen() {
    // Auf langsamen Rechnern kommt der Simulator erst nach sieben Sekunden zur Ruhe.
    start(["LUNERA_COUNT": "4", "LUNERA_UNDO": "60"])
    need(app.buttons["tabs"]).tap()
    need(text("5 Tabs"))
    let tile = need(button("OpenStreetMap"))
    func drag(_ x: CGFloat) {
      let from = tile.coordinate(withNormalizedOffset: CGVector(dx: 0.7, dy: 0.6))
      from.press(forDuration: 0.05, thenDragTo: from.withOffset(CGVector(dx: x, dy: 0)), withVelocity: XCUIGestureVelocity(200), thenHoldForDuration: 0.2)
    }
    for x: CGFloat in [-25, 40] {
      drag(x)
      need(text("5 Tabs"))
      XCTAssertTrue(tile.isHittable, "Kurzes Wischen schliesst oder oeffnet den Tab")
    }
    drag(-70)
    need(text("4 Tabs"))
    need(app.buttons["Rückgängig"]).tap()
    need(text("5 Tabs"))
    need(button("OpenStreetMap"))
    shot("tabs-gewischt-zurueck")
  }

  // Verlauf aus der Tab-Uebersicht: Eine gewaehlte Seite schliesst beides, Schliessen fuehrt zu den Tabs zurueck.
  func testTabVerlauf() {
    start()
    type(base + "/artikel")
    firstPage("grünes Licht")
    type(base + "/ohne")
    need(text("Seite ohne Titel"))
    need(app.buttons["tabs"]).tap()
    need(app.buttons["verlauf"]).tap()
    need(app.buttons["Verlauf löschen"])
    shot("tabs-verlauf")
    app.buttons["schliessen"].firstMatch.tap()
    waitGone(app.buttons["Verlauf löschen"])
    need(app.buttons["verlauf"]).tap()
    need(app.buttons["Verlauf löschen"])
    need(button("Polarlicht")).tap()
    waitClosed()
    need(text("grünes Licht"))
  }

  func testVieleBilder() {
    start(["LUNERA_COUNT": "500"])
    need(app.buttons["tabs"]).tap()
    need(button("Startseite"))
    shot("viele-tabs-bilder")
    for _ in 0..<3 { app.swipeDown(velocity: .fast) }
    shot("viele-tabs-bilder-oben")
    app.terminate()
    start(["LUNERA_COUNT": "8"], size: "UICTContentSizeCategoryAccessibilityXL")
    need(app.buttons["tabs"]).tap()
    need(button("Startseite"))
    shot("gross-tabs-bilder")
  }

  // Eine Seite leert ihr Fenster und fuellt es selbst: Oben darf nicht mehr die alte Adresse stehen.
  func testFenster() {
    start()
    type(base + "/fenster")
    need(app.buttons["Fenster oeffnen"], 60).tap()
    need(text("Selbst gefuellt"), 30)
    let shown = need(app.buttons["adressfeld"]).value as? String ?? ""
    shot("fenster-leer")
    // Mit document.write bekommt ein Fenster die Adresse der Seite, die es fuellt.
    XCTAssertFalse(shown.contains("127.0.0.1"), "Fremde Adresse ueber selbst gefuelltem Fenster: \(shown)")
    XCTAssertTrue(shown.contains("about:blank") || shown.contains("localhost:8080"), "Adresse ueber selbst gefuelltem Fenster: \(shown)")
  }

  // Auswahl in den Einstellungen: Gewaehltes traegt den Farbton, alles andere ist hell und ruhig. Laeuft auf iPhone und iPad.
  func testAuswahl() { auswahl("kobalt") }
  func testAuswahlGrau() { auswahl("grau") }

  private func auswahl(_ tint: String) {
    let pad = UIDevice.current.userInterfaceIdiom == .pad
    let on = pad ? "Seitenleiste" : "Kurve", off = pad ? "Kurve in der Ecke" : "Einzelne Knöpfe"
    func light(_ c: [CGFloat]) -> CGFloat {
      let v: [CGFloat] = c.map { $0 <= 0.03928 ? $0 / 12.92 : pow(($0 + 0.055) / 1.055, 2.4) }
      return 0.2126 * v[0] + 0.7152 * v[1] + 0.0722 * v[2]
    }
    func contrast(_ a: [CGFloat], _ b: [CGFloat]) -> CGFloat {
      let x = light(a), y = light(b)
      return (max(x, y) + 0.05) / (min(x, y) + 0.05)
    }
    for (look, name) in [("light", "Hell"), ("dark", "Dunkel")] {
      start(["LUNERA_LOOK": look, "LUNERA_TINT": tint, "LUNERA_BAR": "curve", "LUNERA_PAD": "side", "LUNERA_LINKS": "8"])
      let tag = "\(tint == "grau" ? "-grau" : "")-\(look == "dark" ? "dunkel" : "hell")"
      menu("Einstellungen")
      let part = need(app.buttons[name].firstMatch), rest = need(app.buttons["Automatisch"].firstMatch)
      Thread.sleep(forTimeInterval: 1)
      shot("auswahl-oben" + tag)
      // Links neben der Schrift, innerhalb der Rundung.
      func side(_ e: XCUIElement) -> CGPoint { CGPoint(x: e.frame.minX + 9, y: e.frame.midY) }
      func judge(_ what: String, _ a: CGPoint, _ b: CGPoint, light bright: Bool) {
        let night: [CGFloat] = tint == "grau" ? [0.122, 0.122, 0.122] : [0.059, 0.102, 0.184]
        let ink: [CGFloat] = bright ? [1, 1, 1] : night
        let c = colours([a, b])
        print("Ladezeit: Auswahl \(what)\(tag), gewaehlt \(c[0]), sonst \(c[1]), Schrift \(contrast(c[0], ink)), Abstand \(contrast(c[0], c[1]))")
        XCTAssertGreaterThanOrEqual(contrast(c[0], ink), 4.5, "Schrift auf der Auswahl, \(what)\(tag)")
        XCTAssertGreaterThanOrEqual(contrast(c[0], c[1]), 2.5, "Auswahl hebt sich nicht ab, \(what)\(tag)")
        if bright { XCTAssertGreaterThan(light(c[1]), light(c[0]), "Nicht gewaehltes ist dunkler, \(what)\(tag)") }
      }
      judge("Feld", side(part), side(rest), light: look == "light")
      if look == "light" {
        // Umschalten, waehrend die Einstellungen offen sind.
        let other = need(app.buttons["Dunkel"].firstMatch)
        other.tap()
        Thread.sleep(forTimeInterval: 1.5)
        shot("auswahl-umgeschaltet" + tag)
        judge("umgeschaltet", side(other), side(rest), light: false)
        part.tap()
        Thread.sleep(forTimeInterval: 3)
        let dark = clock()
        print("Ladezeit: Uhrzeit\(tag), dunkelster Punkt \(dark)")
        XCTAssertLessThan(dark, 0.2, "Uhrzeit bleibt nach dem Umstellen weiss\(tag)")
      }
      let a = reach(app.buttons[on]), b = need(app.buttons[off])
      Thread.sleep(forTimeInterval: 1)
      shot("auswahl-leiste" + tag)
      // Zwischen Rand und Vorschau.
      judge("Kachel", CGPoint(x: a.frame.midX, y: a.frame.minY + 4), CGPoint(x: b.frame.midX, y: b.frame.minY + 4), light: look == "light")
      app.terminate()
    }
  }

  // Adressanzeige beim Laden.
  func testAufrufe() {
    for (knob, sign, good) in [("Fenster eins", "Inhalt eins", "about:blank"), ("Fenster zwei", "Inhalt zwei", "about:blank"), ("Weiter", "Inhalt drei", "localhost:8080")] {
      start()
      type(base + "/aufrufe")
      need(app.buttons[knob], 60).tap()
      // WebKit zeigt den Inhalt eines Fensters, das noch laedt, nicht immer. Die Adresse muss in jedem Fall stimmen.
      if knob == "Weiter" { need(text(sign), 30) } else { _ = text(sign).waitForExistence(timeout: 8) }
      let shown = need(app.buttons["adressfeld"]).value as? String ?? ""
      shot("aufrufe-" + knob.lowercased().replacingOccurrences(of: " ", with: "-"))
      // Mit document.write bekommt ein Fenster die Adresse der Seite, die es fuellt.
      let filled = knob == "Fenster zwei" && shown.contains("localhost:8080")
      XCTAssertTrue(shown.contains(good) || filled, "Adresse, \(knob): \(shown)")
      XCTAssertFalse(shown.contains("127.0.0.1"), "Fremde Adresse, \(knob): \(shown)")
      app.terminate()
    }
    start()
    type(base + "/aufrufe")
    need(app.webViews.buttons["Dialog"], 60).tap()
    let asking = need(app.alerts.firstMatch, 30)
    shot("aufrufe-dialog")
    XCTAssertTrue(asking.label.contains("localhost:8080"), "Titel des Dialogs: \(asking.label)")
  }

  // Ruhiger Ablauf fuer das Video: bunte Seite unter der Leiste, Menue, Space-Regler.
  func testGlasFilm() {
    for look in ["light", "dark"] {
      start(["LUNERA_LOOK": look, "LUNERA_COUNT": "8"])
      type(base + "/bunt")
      need(app.buttons["Fuss der Seite"], 60)
      let area = app.windows.firstMatch
      let low = area.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.7))
      let high = area.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.3))
      for _ in 0..<2 { low.press(forDuration: 0.05, thenDragTo: high, withVelocity: XCUIGestureVelocity(180), thenHoldForDuration: 0.2) }
      high.press(forDuration: 0.05, thenDragTo: low, withVelocity: XCUIGestureVelocity(180), thenHoldForDuration: 0.2)
      need(app.buttons["menue"]).tap()
      need(app.buttons["m-verlauf"])
      Thread.sleep(forTimeInterval: 1)
      high.withOffset(CGVector(dx: 0, dy: -150)).tap()
      waitGone(app.buttons["m-verlauf"])
      need(app.buttons["tabs"]).tap()
      let grip = need(app.buttons["Persönlich"]).coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.5))
      grip.press(forDuration: 0.05, thenDragTo: grip.withOffset(CGVector(dx: 100, dy: 0)), withVelocity: XCUIGestureVelocity(120), thenHoldForDuration: 0.3)
      Thread.sleep(forTimeInterval: 1)
      app.terminate()
    }
  }

  // Regler "Liquid Glass": ganz klar ueber einer bunten Seite, danach aus.
  func testGlasRegler() { glasRegler() }
  // Im dunklen Modus gibt es denselben Regler.
  func testGlasReglerDunkel() { glasRegler("dark") }

  private func glasRegler(_ look: String = "light", pad: Bool = false) {
    start(["LUNERA_COUNT": "8", "LUNERA_LINKS": "8", "LUNERA_GLASS": "1", "LUNERA_LOOK": look, "LUNERA_BACKDROP": "stars"])
    let pre = (pad ? "pad-" : "") + "regler-" + (look == "dark" ? "dunkel-" : "")
    need(app.buttons["neue-verknuepfung"])
    shot(pre + "klar-sterne")
    type(base + "/bunt")
    firstPage("Streifen 1")
    shot(pre + "klar")
    // Ueber Weiss und Schwarz darf das klare Glas fast nichts Eigenes zeigen.
    for (path, sign) in [("/weiss", "Heller Grund"), ("/schwarz", "Dunkler Grund")] {
      type(base + path)
      need(text(sign))
      Thread.sleep(forTimeInterval: 2)
      shot(pre + "klar" + path.replacingOccurrences(of: "/", with: "-"))
    }
    menu("Einstellungen")
    let slider = app.sliders["glas"]
    need(slider)
    for _ in 0..<4 where !slider.isHittable { app.swipeUp(velocity: .slow) }
    XCTAssertEqual(slider.value as? String, "100 %")
    let end = slider.coordinate(withNormalizedOffset: CGVector(dx: 0.96, dy: 0.5))
    end.press(forDuration: 0.2, thenDragTo: slider.coordinate(withNormalizedOffset: CGVector(dx: -0.15, dy: 0.5)), withVelocity: .default, thenHoldForDuration: 0.6)
    print("Ladezeit: Glasregler nach dem Ziehen: \(slider.value as? String ?? "")")
    XCTAssertEqual(slider.value as? String, "Aus")
    shot(pre + "einstellungen-aus")
    close(); waitClosed()
    shot(pre + "aus")
    need(app.buttons[pad ? "alle-tabs" : "tabs"]).tap()
    need(app.buttons["schliessen"].firstMatch)
    shot(pre + "tabs-aus")
  }

  // Alles aus Glas: Startseite, Menue, Verlauf, Einstellungen, Tab-Uebersicht mit 60 Tabs und Space-Editor.
  func testGlasUeberall() { glasUeberall("light") }
  func testGlasUeberallDunkel() { glasUeberall("dark") }

  private func glasUeberall(_ look: String, pad: Bool = false) {
    start(["LUNERA_LOOK": look, "LUNERA_COUNT": "60"])
    let dark = look == "dark", tag = dark ? "-dunkel" : "-hell", pre = (pad ? "pad-" : "") + "ueberall-"
    // Eine leere Stelle neben der Zeile. Ueber der schwarzen Seite muss sie hell genug fuer dunkle Schrift sein.
    func check(_ e: XCUIElement, _ least: CGFloat, _ why: String) {
      let f = e.frame, v = light(CGPoint(x: f.maxX - 20, y: f.midY))
      if dark { XCTAssertLessThan(v, 0.35, why) } else { XCTAssertGreaterThan(v, least, why) }
    }
    let add = need(app.buttons["neue-verknuepfung"]).frame
    shot(pre + "start" + tag)
    if pad { XCTAssertGreaterThan(add.midX, app.windows.firstMatch.frame.midX, "Angebrochene Reihe steht nicht mittig") }
    type(base + "/schwarz")
    firstPage("Dunkler Grund")
    need(app.buttons["menue"]).tap()
    let row = need(app.buttons["m-verlauf"])
    shot(pre + "menue" + tag)
    check(row, 0.45, "Menue ist ueber der dunklen Seite nicht lesbar")
    row.tap()
    need(app.buttons["schliessen"].firstMatch)
    shot(pre + "verlauf" + tag)
    close(); waitClosed()
    menu("Einstellungen")
    need(app.buttons["suchmaschine"])
    shot(pre + "einstellungen" + tag)
    close(); waitClosed()
    need(app.buttons[pad ? "alle-tabs" : "tabs"]).tap()
    let shut = need(app.buttons["schliessen"].firstMatch)
    for _ in 0..<2 { app.swipeDown(velocity: .fast) }
    shot(pre + "tabs" + tag)
    XCTAssertTrue(shut.isHittable, "Kopf der Uebersicht liegt unter den Tabs")
    need(app.buttons["neuer-space"].firstMatch).tap()
    need(app.textFields["space-name"])
    shot(pre + "space" + tag)
    app.terminate()
  }

  func testGlas() { glas("light") }
  func testGlasDunkel() { glas("dark") }

  private func glas(_ look: String) {
    start(["LUNERA_LOOK": look])
    let tag = look == "dark" ? "-dunkel" : "-hell"
    type(base + "/schwarz")
    firstPage("Dunkler Grund")
    shot("glas-schwarz" + tag)
    for _ in 0..<4 { app.swipeUp(velocity: .fast) }
    let last = need(text("Letzte Zeile"))
    XCTAssertLessThan(last.frame.maxY, app.buttons["menue"].frame.minY, "Seitenende unter der Leiste")
    type(base + "/weiss")
    need(text("Heller Grund"))
    shot("glas-weiss" + tag)
    // Die Seite ist kurz. Neben der Kurve steht trotzdem ihr Hintergrund und nicht die Farbe des Browsers.
    let ground = colour(CGPoint(x: 6, y: app.buttons["menue"].frame.minY - 18))
    XCTAssertGreaterThan(ground.min() ?? 0, 0.85, "Streifen unter dem Ende der Seite")
    type(base + "/bunt")
    let foot = need(app.buttons["Fuss der Seite"])
    shot("glas-bunt" + tag)
    XCTAssertLessThan(foot.frame.maxY, app.buttons["menue"].frame.minY + 1, "Fester Fuss unter der Leiste")
    foot.tap()
    need(app.buttons["Fuss getroffen"])
    need(app.buttons["menue"]).tap()
    need(app.buttons["m-verlauf"])
    shot("glas-menue" + tag)
    app.terminate()
  }

  // Helles Geraet: Ueber einer dunklen Seite wird die Kurve dunkel, ueber einer hellen wieder hell.
  func testLeisteWechsel() {
    start()
    type(base + "/schwarz")
    firstPage("Dunkler Grund")
    settle("wechsel-schwarz", dark: true)
    type(base + "/weiss")
    need(text("Heller Grund"))
    settle("wechsel-weiss", dark: false)
    type(base + "/bunt")
    need(app.buttons["Fuss der Seite"])
    settle("wechsel-bunt", dark: nil)
  }

  // Dunkles Aussehen erzwungen: So sieht die Leiste ueber jeder Seite aus, wenn nur sie dunkel ist.
  func testLeisteErzwungen() {
    start(["LUNERA_DUSK": "1"])
    type(base + "/weiss")
    firstPage("Heller Grund")
    settle("erzwungen-weiss", dark: true)
    type(base + "/bunt")
    need(app.buttons["Fuss der Seite"])
    settle("erzwungen-bunt", dark: true)
  }

  private func light(_ at: CGPoint) -> CGFloat {
    let c = colour(at)
    return 0.2126 * c[0] + 0.7152 * c[1] + 0.0722 * c[2]
  }

  // Freie Stelle der Leiste unter dem Menueknopf. Ohne Vorgabe darf sie nur nicht dazwischen haengen.
  private func settle(_ name: String, dark: Bool?, line: UInt = #line) {
    Thread.sleep(forTimeInterval: 3.5)
    let b = need(app.buttons["menue"]).frame
    shot(name)
    let v = light(CGPoint(x: b.midX, y: b.maxY + 6))
    print("Helligkeit \(name): \(v)")
    if let dark {
      XCTAssertTrue(dark ? v < 0.35 : v > 0.75, "\(name): \(v)", line: line)
    } else {
      XCTAssertTrue(v < 0.35 || v > 0.45, "\(name): \(v)", line: line)
    }
  }

  func testSuche() {
    start()
    type("polarlicht tromsø")
    let f = need(app.buttons["adressfeld"])
    expectation(for: NSPredicate(format: "value CONTAINS 'duckduckgo.com'"), evaluatedWith: f)
    waitForExpectations(timeout: 20)
    Thread.sleep(forTimeInterval: 6)
    shot("duckduckgo")
  }

  func testLesezeichenUndVerlauf() {
    start()
    type(base + "/artikel")
    firstPage("grünes Licht")
    menu("Lesezeichen hinzufügen")
    type(base + "/ohne")
    need(text("Seite ohne Titel"), 60)
    menu("Verlauf")
    need(button("Polarlicht"))
    need(button("localhost:8080"))
    shot("verlauf-ohne-titel")
    app.buttons["Lesezeichen"].firstMatch.tap()
    let mark = need(button("Polarlicht"))
    XCTAssertFalse(button("Seite ohne").exists)
    mark.press(forDuration: 1.2)
    need(app.buttons["Bearbeiten …"]).tap()
    let title = need(app.textFields["Titel"])
    title.tap()
    title.typeText(" Notiz")
    app.buttons["Speichern"].tap()
    let changed = need(button("Notiz"))
    changed.swipeLeft()
    need(app.buttons["Löschen"].firstMatch).tap()
    need(text("Keine Lesezeichen"))
    app.buttons["Verlauf"].firstMatch.tap()
    need(app.buttons["Verlauf löschen"]).tap()
    need(app.buttons["Alles"]).tap()
    need(text("Kein Verlauf"))
  }

  func testWerbeblocker() {
    start()
    type(base + "/werbung")
    need(text("Werbung blockiert"), 30)
    need(text("Tracker blockiert"), 30)
    need(text("Eigenes geladen"))
    XCTAssertFalse(text("Anzeigenplatz").exists)
    shot("werbeblocker-an")
    menu("Werbeblocker hier ausschalten")
    need(text("Werbung geladen"), 30)
    need(text("Tracker geladen"), 30)
    need(text("Anzeigenplatz"))
    shot("werbeblocker-aus")
    menu("Einstellungen")
    _ = reach(app.buttons["Ausnahme entfernen"])
    shot("werbeblocker-ausnahme")
    app.buttons["Ausnahme entfernen"].tap()
    close(); waitClosed()
    need(text("Werbung blockiert"), 30)
  }

  // Eine private Ausnahme wirkt sofort, steht nicht in den Einstellungen und gilt danach nirgends mehr.
  func testWerbeblockerPrivat() {
    start()
    menu("Neuer privater Tab")
    needPrivate()
    type(base + "/werbung")
    need(text("Werbung blockiert"), 30)
    menu("Werbeblocker hier ausschalten")
    need(text("Werbung geladen"), 30)
    need(text("Tracker geladen"), 30)
    shot("werbeblocker-privat-aus")
    menu("Einstellungen")
    _ = reach(app.buttons["daten-loeschen"])
    XCTAssertFalse(app.buttons["Ausnahme entfernen"].exists, "Private Ausnahme steht in den Einstellungen")
    close(); waitClosed()
    need(app.buttons["tabs"]).tap()
    need(app.staticTexts["1 privater Tab"])
    app.buttons["Tab schließen"].firstMatch.tap()
    need(app.staticTexts["1 Tab"])
    close(); waitClosed()
    type(base + "/werbung")
    need(text("Werbung blockiert"), 30)
    need(text("Tracker blockiert"), 30)
  }

  // Eine private Ausnahme im neuen Fenster darf auf der Seite, die es geoeffnet hat, nichts freigeben.
  func testWerbeblockerFenster() {
    start()
    menu("Neuer privater Tab")
    needPrivate()
    type(base + "/nebenan")
    need(app.links["Anderer Name"], 30).tap()
    need(text("Werbung blockiert"), 30)
    menu("Werbeblocker hier ausschalten")
    need(text("Werbung geladen"), 30)
    need(app.buttons["tabs"]).tap()
    need(app.staticTexts["2 private Tabs"])
    need(button("Nebenan")).tap()
    waitClosed()
    need(app.buttons["Nachladen"], 30).tap()
    need(text("Nachtrag blockiert"), 30)
    shot("werbeblocker-fenster")
  }

  // Neu in 0.9.4

  // Das Schloss nennt Verbindung und Zahl der aufgehaltenen Anfragen. Fehlt die Zahl, meldet WebKit nichts mehr.
  func testWebsiteInfos() { websiteInfos("light") }
  func testWebsiteInfosDunkel() { websiteInfos("dark") }

  private func websiteInfos(_ look: String) {
    start(["LUNERA_LOOK": look])
    type(base + "/werbung")
    need(text("Werbung blockiert"), 30)
    need(app.buttons["website-infos"]).tap()
    need(text("nicht verschlüsselt"))
    shot(small + "website-infos" + (look == "dark" ? "-dunkel" : ""))
    let count = app.descendants(matching: .any)["blockiert"].firstMatch
    XCTAssertTrue(count.exists, "WebKit meldet keine blockierten Anfragen")
    print("Ladezeit: blockiert \(count.label)")
    let toggle = need(app.switches["blocker-hier"].firstMatch)
    toggle.coordinate(withNormalizedOffset: CGVector(dx: 0.93, dy: 0.5)).tap()
    need(text("Werbung geladen"), 30)
    app.terminate()
  }

  func testWarnung() {
    start(["LUNERA_DANGER": "betrug.example"])
    type(base + "/zweite")
    need(text("Seite zwei"))
    type("https://www.betrug.example/anmelden")
    need(text("Gefährliche Seite"))
    need(text("www.betrug.example ist als Betrugs"))
    XCTAssertFalse(app.buttons["website-infos"].exists, "Infos zu einer Seite, die nie geladen wurde")
    shot(small + "warnung")
    need(app.buttons["Trotzdem öffnen"])
    need(app.buttons["fehler-weiter"]).tap()
    need(text("Seite zwei"))
    type("https://www.betrug.example/anmelden")
    need(app.buttons["Trotzdem öffnen"]).tap()
    need(text("Seite nicht gefunden"), 40)
  }

  func testAdresseOben() { adresseOben("curve", "light") }
  func testAdresseObenKnoepfe() { adresseOben("buttons", "dark") }

  // Feld oben, Knoepfe unten. Oben auf der Seite liegt nichts darunter, die Vorschlaege klappen nach unten auf.
  private func adresseOben(_ bar: String, _ look: String) {
    start(["LUNERA_ADDRESS": "top", "LUNERA_BAR": bar, "LUNERA_LOOK": look, "LUNERA_COUNT": "4", "LUNERA_TIPS": "wiki deutsch|wiki commons"])
    let all = app.windows.firstMatch.frame, field = need(app.buttons["adressfeld"]).frame
    XCTAssertLessThan(field.maxY, all.height * 0.25, "Adresse steht nicht oben")
    XCTAssertGreaterThan(need(app.buttons["menue"]).frame.minY, all.height * 0.75)
    shot(small + "oben-start-\(bar)")
    type("wiki", go: false)
    XCTAssertGreaterThan(need(app.buttons["suche-start"]).frame.minY, app.textFields["adresse"].frame.minY, "Vorschlaege stehen nicht darunter")
    shot(small + "oben-suche-\(bar)")
    app.buttons["leeren"].tap()
    app.textFields["adresse"].typeText(base + "/artikel\n")
    let head = need(app.staticTexts["Polarlicht über Tromsø"], 60)
    XCTAssertGreaterThan(head.frame.minY, app.buttons["adressfeld"].frame.maxY - 1, "Anfang der Seite liegt unter der Adresse")
    shot(small + "oben-seite-\(bar)")
    type(base + "/bunt")
    need(text("Streifen 1"), 60)
    shot(small + "oben-bunt-\(bar)")
    app.terminate()
  }

  // Beim Lesen verschwinden die Leisten, beim Zurueckwischen sind sie wieder da.
  func testLesen() {
    for place in ["bottom", "top"] {
      start(["LUNERA_HIDE": "1", "LUNERA_ADDRESS": place])
      type(base + "/bunt")
      need(text("Streifen 1"), 60)
      let menu = need(app.buttons["menue"])
      XCTAssertTrue(menu.isHittable)
      app.swipeUp(velocity: .slow)
      Thread.sleep(forTimeInterval: 1)
      shot(small + "lesen-weg-\(place)")
      XCTAssertFalse(menu.exists && menu.isHittable, "Leiste ist beim Lesen noch da")
      XCTAssertGreaterThan(need(app.buttons["Fuss der Seite"]).frame.maxY, app.windows.firstMatch.frame.height - 60, "Fester Fuss bleibt in der Luft stehen")
      app.swipeDown(velocity: .slow)
      Thread.sleep(forTimeInterval: 1)
      shot(small + "lesen-da-\(place)")
      XCTAssertTrue(menu.isHittable, "Leiste kommt nicht zurueck")
      app.terminate()
    }
  }

  // Ein Link in einen neuen Tab, waehrend die Leisten weg sind: Auch dort liegt der Anfang unter der Adresse.
  func testLesenNeuerTab() {
    start(["LUNERA_HIDE": "1", "LUNERA_ADDRESS": "top"])
    type(base + "/lesen")
    need(text("Zeile 1"), 60)
    app.swipeUp(velocity: .slow)
    Thread.sleep(forTimeInterval: 1)
    XCTAssertFalse(app.buttons["menue"].isHittable, "Leiste ist beim Lesen noch da")
    tapAtPlace(need(app.links["Neuer Tab"]))
    let head = need(text("Seite zwei"), 60)
    Thread.sleep(forTimeInterval: 1)
    shot(small + "lesen-neuer-tab")
    XCTAssertTrue(app.buttons["menue"].isHittable, "Leiste fehlt im neuen Tab")
    XCTAssertGreaterThan(head.frame.minY, app.buttons["adressfeld"].frame.maxY - 1, "Anfang der Seite liegt unter der Adresse")
  }

  func testVorschlaege() {
    let tips = ["LUNERA_TIPS": "wetter morgen|wetter lissabon"]
    start(tips)
    type("wetter", go: false)
    need(app.buttons["vorschlag"].firstMatch)
    XCTAssertEqual(app.buttons.matching(identifier: "vorschlag").count, 2)
    shot(small + "vorschlaege")
    app.buttons["leeren"].tap()
    need(app.buttons["abbrechen"]).tap()
    waitGone(app.textFields["adresse"])
    menu("Neuer privater Tab")
    needPrivate()
    type("wetter", go: false)
    need(app.buttons["suche-start"])
    XCTAssertFalse(app.buttons["vorschlag"].exists, "Vorschlaege in einem privaten Tab")
  }

  func testDatenLoeschen() {
    start(["LUNERA_COUNT": "8", "LUNERA_NEWS": "99.0"])
    need(text("Lunera 99.0 ist verfügbar"))
    shot(small + "neue-fassung")
    menu("Einstellungen")
    reach(app.buttons["daten-loeschen"]).tap()
    need(app.buttons["daten-los"])
    shot(small + "daten-loeschen")
    app.buttons["daten-los"].tap()
    // Auf ueberlasteten Rechnern braucht das Loeschen lange. Die Dauer zeigt, ob es nur langsam ist oder haengt.
    let begun = Date()
    need(text("Browserdaten gelöscht"), 120)
    print("Ladezeit: Loeschen fertig nach \(Int(Date().timeIntervalSince(begun))) s")
    app.swipeUp()
    shot(small + "einstellungen-ueber")
    close(); waitClosed()
    menu("Verlauf")
    need(text("Kein Verlauf"))
  }

  func testEigeneFarben() {
    for look in ["light", "dark"] {
      start(["LUNERA_LOOK": look, "LUNERA_COUNT": "8", "LUNERA_COLORS": "FF3B30,FFCC00,007AFF"])
      menu("Einstellungen")
      reach(app.buttons["Eigene"]).tap()
      reach(app.buttons["farbe-dazu"]).tap()
      waitGone(app.buttons["farbe-dazu"])
      need(app.buttons["Farbe 4 entfernen"]).tap()
      need(app.buttons["farbe-dazu"])
      shot(small + "farben-\(look)")
      close(); waitClosed()
      shot(small + "farben-start-\(look)")
      app.terminate()
    }
  }

  // Startseite, Menue und Einstellungen in den neuen Sprachen. Nur Bilder, damit nichts abgeschnitten ist.
  func testSprachen() {
    for lang in ["nl", "fr", "es", "ja", "pl", "zh", "cs"] {
      start(["LUNERA_LANG": lang, "LUNERA_COUNT": "4"])
      need(app.buttons["menue"]).tap()
      need(app.buttons["m-einstellungen"])
      shot(small + "sprache-\(lang)-menue")
      app.buttons["m-einstellungen"].tap()
      need(app.buttons["schliessen"])
      app.swipeUp()
      shot(small + "sprache-\(lang)-einstellungen")
      app.terminate()
    }
  }

  func testSpacesUndNeustart() {
    start()
    type(base + "/artikel")
    need(text("grünes Licht"))
    menu("Lesezeichen hinzufügen")
    app.buttons["tabs"].tap()
    need(app.buttons["neuer-space"])
    XCTAssertFalse(app.buttons["Persönlich"].exists, "Space ab Werk sichtbar")
    shot("tabs-ohne-spaces")
    app.buttons["neuer-space"].tap()
    let name = need(app.textFields["space-name"])
    name.tap()
    name.typeText("Reise")
    app.buttons["Reisen"].tap()
    app.buttons["Petrol"].tap()
    shot("space-neu")
    app.buttons["space-sichern"].tap()
    XCTAssertTrue(need(app.buttons["Reise"]).isSelected)
    need(button("Startseite")).tap()
    type(base + "/zweite")
    need(text("Seite zwei"))
    menu("Einstellungen")
    need(app.buttons["Ozean"]).tap()
    app.buttons["Dunkel"].tap()
    shot("ozean-dunkel")
    app.buttons["Hell"].tap()
    reach(app.buttons["sprache"]).tap()
    need(app.buttons["English"]).tap()
    need(app.staticTexts["Settings"])
    close(); waitClosed()

    XCUIDevice.shared.press(.home)
    Thread.sleep(forTimeInterval: 2)
    app.terminate()
    start(["LUNERA_KEEP": "1"])
    need(text("Seite zwei"))
    app.buttons["tabs"].tap()
    XCTAssertTrue(need(app.buttons["Reise"]).isSelected)
    app.buttons["Personal"].firstMatch.tap()
    need(button("Polarlicht"))
    app.buttons["Reise"].firstMatch.tap()
    app.buttons["Reise"].firstMatch.press(forDuration: 1.2)
    need(app.buttons["Edit …"])
    shot("space-optionen")
    app.buttons["Delete …"].tap()
    need(app.alerts.buttons["Delete"]).tap()
    waitGone(app.buttons["Personal"])
    need(button("Zweite Seite"))
    need(button("Polarlicht"))
  }

  func testLeer() {
    start()
    shot("leer-start")
    menu("Verlauf")
    need(text("Kein Verlauf"))
    shot("leer-verlauf")
    app.buttons["Lesezeichen"].firstMatch.tap()
    need(text("Keine Lesezeichen"))
    shot("leer-lesezeichen")
    close(); waitClosed()
    app.buttons["tabs"].tap()
    need(button("Startseite"))
    shot("leer-tabs")
  }

  func testViele() {
    start(["LUNERA_COUNT": "500", "LUNERA_LOOK": "dark"])
    shot("viele-start")
    menu("Verlauf")
    let t = Date()
    need(button("Donaudampf"))
    XCTAssertLessThan(Date().timeIntervalSince(t), 5)
    for _ in 0..<6 { app.swipeUp(velocity: .fast) }
    shot("viele-verlauf")
    app.buttons["Lesezeichen"].firstMatch.tap()
    let f = need(app.textFields.firstMatch)
    f.tap()
    f.typeText("Seite 499")
    need(button("Seite 499"))
    shot("viele-suche")
    close(); waitClosed()
    app.buttons["tabs"].tap()
    need(app.buttons["neuer-tab"])
    shot("viele-tabs")
    app.buttons["Arbeit"].firstMatch.tap()
    need(button("Startseite"))
  }

  func testFehlerseite() {
    start()
    type("gibt-es-nicht.invalid")
    need(text("Seite nicht gefunden"), 40)
    shot("fehler-nicht-gefunden")
    type("localhost:9")
    need(text("Seite lädt nicht"), 40)
    type(base + "/artikel")
    need(text("grünes Licht"))
  }

  func testGrosseSchrift() {
    start(["LUNERA_COUNT": "8"], size: "UICTContentSizeCategoryAccessibilityXL")
    shot("gross-start")
    menu("Einstellungen")
    need(app.buttons["schliessen"])
    shot("gross-einstellungen")
    close(); waitClosed()
    app.buttons["tabs"].tap()
    shot("gross-tabs")
  }

  // Verknuepfungen in der Mitte: keine, fuenf mit angebrochener Reihe, sechzig zum Scrollen.
  func testStartKacheln() {
    for count in [0, 5, 60] {
      start(["LUNERA_COUNT": "\(count)", "LUNERA_LINKS": "\(count)", "LUNERA_BACKDROP": count == 5 ? "stars" : "stripes"])
      let add = need(app.buttons["neue-verknuepfung"]), field = need(app.buttons["adressfeld"]).frame
      let all = app.windows.firstMatch.frame
      XCTAssertGreaterThan(field.minY, all.height * 0.75, "Suchfeld steht nicht unten")
      shot(small + "start-kacheln-\(count)")
      if count == 0 {
        XCTAssertEqual(add.frame.midX, all.midX, accuracy: 2, "Plus steht nicht mittig")
        XCTAssertEqual(add.frame.midY, all.midY, accuracy: all.height * 0.12, "Plus steht nicht in der Mitte")
      } else if count == 5 {
        XCTAssertLessThan(add.frame.minX, all.midX + 8, "Angebrochene Reihe steht nicht mittig")
        XCTAssertGreaterThan(add.frame.midX, all.midX, "Angebrochene Reihe steht nicht mittig")
      } else {
        for _ in 0..<4 { app.swipeUp(velocity: .fast) }
        XCTAssertLessThan(add.frame.maxY, field.minY, "Letzte Kachel liegt hinter der Leiste")
        shot(small + "start-kacheln-ende")
      }
      app.terminate()
    }
  }

  // Das Suchfeld steht direkt ueber der Tastatur. Danach steht die Startseite genau wie vorher.
  func testSucheTastatur() { sucheTastatur("light") }
  func testSucheTastaturDunkel() { sucheTastatur("dark") }

  private func sucheTastatur(_ look: String) {
    let tag = look == "dark" ? "-dunkel" : ""
    for bar in ["curve", "buttons"] {
      start(["LUNERA_BAR": bar, "LUNERA_LOOK": look])
      let add = need(app.buttons["neue-verknuepfung"]).frame
      need(app.buttons["adressfeld"]).tap()
      let field = need(app.textFields["adresse"]), keys = app.keyboards.firstMatch
      Thread.sleep(forTimeInterval: 1.5)
      shot(small + "suche-tastatur-\(bar)" + tag)
      if keys.exists, keys.frame.height > 200 {
        XCTAssertLessThan(field.frame.maxY, keys.frame.minY + 1, "Suchfeld unter der Tastatur")
        XCTAssertLessThan(keys.frame.minY - field.frame.maxY, 90, "Suchfeld nicht direkt ueber der Tastatur")
      }
      field.typeText("wiki")
      XCTAssertLessThan(need(app.buttons["suche-start"]).frame.minY, field.frame.minY, "Vorschlaege stehen nicht darueber")
      shot(small + "suche-tastatur-vorschlaege-\(bar)" + tag)
      app.buttons["leeren"].tap()
      need(app.buttons["abbrechen"]).tap()
      waitGone(app.textFields["adresse"])
      XCTAssertEqual(need(app.buttons["neue-verknuepfung"]).frame, add, "Startseite steht nach dem Tippen woanders")
      app.terminate()
    }
  }

  // Der Bogen fuer eine neue Verknuepfung.
  func testNeueVerknuepfung() { neueVerknuepfung("light") }
  func testNeueVerknuepfungDunkel() { neueVerknuepfung("dark") }

  private func neueVerknuepfung(_ look: String) {
    let tag = look == "dark" ? "-dunkel" : ""
    start(["LUNERA_LOOK": look])
    need(app.buttons["neue-verknuepfung"]).tap()
    need(app.buttons["Speichern"])
    shot(small + "verknuepfung-neu" + tag)
    app.textFields["Name"].tap()
    app.textFields["Name"].typeText("Beispiel")
    shot(small + "verknuepfung-neu-tastatur" + tag)
  }

  func testQuer() {
    start(["LUNERA_COUNT": "8"])
    need(app.buttons["adressfeld"])
    XCUIDevice.shared.orientation = .landscapeLeft
    shot("quer-start")
    type(base + "/artikel")
    need(text("Polarlicht"))
    shot("quer-seite")
    XCUIDevice.shared.orientation = .portrait
  }

  // MARK: iPad

  private func onPad(_ way: UIDeviceOrientation) throws {
    try XCTSkipUnless(UIDevice.current.userInterfaceIdiom == .pad, "Nur iPad")
    XCUIDevice.shared.orientation = way
    addTeardownBlock { await MainActor.run { XCUIDevice.shared.orientation = .portrait } }
  }

  func testPadLeiste() throws { try padLeiste("light") }
  func testPadLeisteDunkel() throws { try padLeiste("dark") }

  private func fixedField(_ fixed: CGRect, _ why: String) {
    let now = need(app.buttons["adressfeld"]).frame
    // Das Feld reicht von Zurueck bis Neu laden. Die Adresse allein liegt darin nicht mittig.
    let first = need(app.buttons["zurueck"]).frame, last = need(app.buttons["neu-laden"]).frame
    // Jeder Knopf hat seine eigene Flaeche, auch fuer VoiceOver.
    print("Ladezeit: Rahmen vorher \(fixed), jetzt \(now), Neu laden \(last)")
    XCTAssertLessThan(last.width, 60, "Neu laden meldet die Flaeche des ganzen Felds")
    XCTAssertLessThanOrEqual(now.maxX, last.minX + 1, "Adresse liegt unter Neu laden")
    XCTAssertEqual((first.minX + last.maxX) / 2, app.windows.firstMatch.frame.midX, accuracy: 2, why + ", Adresse \(now), vorher \(fixed)")
    XCTAssertEqual(now.minX, fixed.minX, accuracy: 1, why)
    XCTAssertEqual(now.width, fixed.width, accuracy: 1, why)
    XCTAssertEqual(now.minY, fixed.minY, accuracy: 1, why)
  }

  // Farbe eines Punkts auf dem Bildschirm, Werte von 0 bis 1.
  private func colour(_ at: CGPoint) -> [CGFloat] {
    let image = app.windows.firstMatch.screenshot().image
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1
    let dot = UIGraphicsImageRenderer(size: CGSize(width: 1, height: 1), format: format).image { _ in image.draw(at: CGPoint(x: -at.x, y: -at.y)) }
    var data = [UInt8](repeating: 0, count: 4)
    data.withUnsafeMutableBytes { raw in
      let x = CGContext(data: raw.baseAddress, width: 1, height: 1, bitsPerComponent: 8, bytesPerRow: 4, space: CGColorSpaceCreateDeviceRGB(),
                        bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
      if let c = dot.cgImage { x?.draw(c, in: CGRect(x: 0, y: 0, width: 1, height: 1)) }
    }
    return data.prefix(3).map { CGFloat($0) / 255 }
  }

  // Der Simulator zeichnet Seiten manchmal erst lange nach dem Laden. Wartet, bis der Punkt passt, und gibt die letzte Farbe zurueck.
  private func colour(_ at: CGPoint, within limit: TimeInterval, _ fits: ([CGFloat]) -> Bool) -> [CGFloat] {
    let begin = Date()
    var c = colour(at)
    while !fits(c), Date().timeIntervalSince(begin) < limit {
      Thread.sleep(forTimeInterval: 2)
      c = colour(at)
    }
    print("Ladezeit: Farbe \(c) nach \(Int(Date().timeIntervalSince(begun))) s")
    return c
  }

  // Dunkelster Punkt dort, wo oben links die Uhrzeit steht, von 0 bis 1.
  private func clock() -> CGFloat {
    let image = XCUIScreen.main.screenshot().image, wide = 120, high = 44
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1
    let part = UIGraphicsImageRenderer(size: CGSize(width: wide, height: high), format: format).image { _ in image.draw(at: .zero) }
    var data = [UInt8](repeating: 255, count: wide * high)
    data.withUnsafeMutableBytes { raw in
      let x = CGContext(data: raw.baseAddress, width: wide, height: high, bitsPerComponent: 8, bytesPerRow: wide, space: CGColorSpaceCreateDeviceGray(),
                        bitmapInfo: CGImageAlphaInfo.none.rawValue)
      if let c = part.cgImage { x?.draw(c, in: CGRect(x: 0, y: 0, width: wide, height: high)) }
    }
    return CGFloat(data.min() ?? 255) / 255
  }

  // Farben mehrerer Punkte aus demselben Bild, Werte von 0 bis 1.
  private func colours(_ at: [CGPoint]) -> [[CGFloat]] {
    let image = app.windows.firstMatch.screenshot().image
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1
    return at.map { p in
      let dot = UIGraphicsImageRenderer(size: CGSize(width: 1, height: 1), format: format).image { _ in image.draw(at: CGPoint(x: -p.x, y: -p.y)) }
      var data = [UInt8](repeating: 0, count: 4)
      data.withUnsafeMutableBytes { raw in
        let x = CGContext(data: raw.baseAddress, width: 1, height: 1, bitsPerComponent: 8, bytesPerRow: 4, space: CGColorSpaceCreateDeviceRGB(),
                          bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
        if let c = dot.cgImage { x?.draw(c, in: CGRect(x: 0, y: 0, width: 1, height: 1)) }
      }
      return data.prefix(3).map { CGFloat($0) / 255 }
    }
  }

  // Letzte Zeile der Seite und die Ecke neben der Kurve. Beide muessen immer gleich aussehen.
  private func rim() -> [CGPoint] {
    waitGone(app.textFields["adresse"])
    _ = app.keyboards.firstMatch.waitForNonExistence(timeout: 5)
    let field = need(app.buttons["adressfeld"]).frame, all = app.windows.firstMatch.frame
    // Auf dem iPad steht die Kurve in der Ecke, links davon reicht die Seite frei bis zum Rand.
    let pad = UIDevice.current.userInterfaceIdiom == .pad
    let x: CGFloat = pad ? 10 : need(app.webViews.firstMatch, 60).frame.minX + 3
    let low: CGFloat = pad ? all.maxY - 30 : field.minY - 18
    return [CGPoint(x: x, y: field.minY - 60), CGPoint(x: x, y: low)]
  }

  private func apart(_ c: [[CGFloat]]) -> CGFloat { zip(c[0], c[1]).map { abs($0 - $1) }.max() ?? 1 }

  // Seiten, die genau in den freien Platz passen: Neben und hinter der Leiste geht ihre Farbe weiter, auch waehrend sie sich aendert.
  private func chat(_ look: String, pad: Bool) {
    for path in ["/chat", "/chat-vh"] {
      let way = "/tmp/lunera-rand-\(UUID().uuidString).txt"
      start(["LUNERA_COUNT": "2", "LUNERA_PAD": "corner", "LUNERA_LOOK": look, "LUNERA_LIFT": way])
      type(base + path)
      let points = rim()
      let bar = need(app.buttons["adressfeld"]).frame.minY - 18
      var off: [String] = [], tints = Set<Int>(), seen = 0, last = -9, stuck = false, white = false
      let begin = Date()
      // Vom ersten Bild an, auch solange die Seite noch leer ist.
      while seen < 24, Date().timeIntervalSince(begin) < 60 {
        let c = colours(points)
        let sum: CGFloat = c[0].reduce(0, +)
        tints.insert(sum < 0.6 ? 0 : sum > 2.9 ? 2 : 1)
        seen += 1
        if apart(c) > 0.06 {
          off.append("Bild \(seen): Seite \(c[0]), Rand \(c[1])")
          if last == seen - 1 { stuck = true }
          if (c[1].min() ?? 0) > 0.97 { white = true }
          last = seen
        }
      }
      print("Ladezeit: Chat \(path) \(look), \(seen) Bilder, Farben \(tints.sorted()), verschieden \(off.count)")
      for o in off { print("Ladezeit: " + o) }
      let old = ((try? String(contentsOfFile: way, encoding: .utf8)) ?? "").split(separator: "\n").filter { $0.hasPrefix("Rand") }
      print("Ladezeit: Rand, \(old.count) alte Bilder verworfen")
      for l in old.prefix(12) { print("Ladezeit: " + l) }
      shot("\(pad ? "pad-" : "")\(path.dropFirst())-\(look)")
      // vh meint in WebKit die ganze Flaeche samt Leiste, wie in jedem Browser mit schwebender Leiste.
      if path == "/chat" { XCTAssertLessThanOrEqual(need(text("Fuss des Chats")).frame.maxY, bar, "Fuss der Seite liegt hinter der Leiste, \(path)") }
      XCTAssertTrue(tints.isSuperset(of: [0, 1]), "Seite hat ihre Farbe nicht gewechselt, \(path)")
      XCTAssertFalse(white, "Weiss neben der Leiste, \(path): \(off)")
      // Ein einzelnes Bild kann genau zwischen Seite und Rand fallen, zwei nacheinander nicht.
      XCTAssertFalse(stuck || off.count > 4, "Rand hat eine andere Farbe als die Seite, \(path): \(off)")
      app.terminate()
    }
  }

  func testChatseite() { chat("light", pad: false) }
  func testChatseiteDunkel() { chat("dark", pad: false) }
  func testPadChatseite() throws {
    try onPad(.landscapeLeft)
    chat("light", pad: true)
  }
  func testPadChatseiteDunkel() throws {
    try onPad(.landscapeLeft)
    chat("dark", pad: true)
  }

  // Auf langsamen Macs kennt eine Seite den Abstand zur Leiste erst nach Sekunden.
  private func above(_ e: XCUIElement) {
    let begin = Date()
    while need(e).frame.maxY > need(app.buttons["adressfeld"]).frame.minY - 5, Date().timeIntervalSince(begin) < 12 { Thread.sleep(forTimeInterval: 0.5) }
  }

  // Festes Eingabefeld unten: ganz ueber der Leiste, bedienbar, ohne Kante darunter. Tastatur auf und zu, hoch und quer.
  private func eingabe(_ look: String, pad: Bool, path: String = "/eingabe", full: Bool = false) {
    let tag = "\(pad ? "pad-" : "")\(path.dropFirst())-\(look)"
    let ways: [(String, UIDeviceOrientation)] = [("hoch", .portrait), ("quer", .landscapeLeft)]
    addTeardownBlock { await MainActor.run { XCUIDevice.shared.orientation = .portrait } }
    let way = "/tmp/lunera-lift-\(UUID().uuidString).txt"
    start(["LUNERA_COUNT": "2", "LUNERA_PAD": "corner", "LUNERA_LOOK": look, "LUNERA_LIFT": way, "LUNERA_TAKT": "1"])
    type(base + path)
    need(text("Eingabeprobe"), 60)
    let input = app.webViews.textFields.firstMatch
    var typed = ""
    func smooth(_ what: String) {
      if path.hasPrefix("/cover") { above(input) }
      let points = rim()
      var c = colours(points)
      let begin = Date()
      while apart(c) > 0.06, Date().timeIntervalSince(begin) < 3 { c = colours(points) }
      let state = path.hasPrefix("/cover") ? need(text("Zone ")).label : ""
      print("Ladezeit: Eingabe \(look), \(what): Seite \(c[0]), Rand \(c[1]), \(state)")
      // Millisekunden seit die Seite die Leiste kennt, ihre Hoehe, die erwartete Hoehe, Stand.
      for line in ((try? String(contentsOfFile: way, encoding: .utf8)) ?? "").split(separator: "\n") where line.contains("Volle") { print("Ladezeit: \(what), \(line)") }
      if apart(c) > 0.06 { shot("\(tag)-kante") }
      XCTAssertLessThanOrEqual(apart(c), 0.06, "Kante unter der Seite, \(what), \(state)")
      // Im Querformat hat die Leiste keine Linie und weniger Rand ueber der Adresse.
      let gap: CGFloat = app.windows.firstMatch.frame.height < 500 ? 5 : 18
      XCTAssertLessThanOrEqual(need(input).frame.maxY, need(app.buttons["adressfeld"]).frame.minY - gap, "Eingabefeld liegt hinter der Leiste, \(what)")
      XCTAssertTrue(input.isHittable, "Eingabefeld nicht bedienbar, \(what)")
      guard path.hasPrefix("/cover") else { return }
      // Volle Hoehe: Die Seite kennt die Leiste als sichere Zone, und ihr roter Streifen liegt ganz unten.
      let zone = Int(need(text("Zone ")).label.dropFirst(5)) ?? -1
      let all = app.windows.firstMatch.frame
      let foot = colours([CGPoint(x: pad ? 60 : all.midX, y: all.maxY - 6)])[0]
      print("Ladezeit: \(path) \(what), Zone \(zone), ganz unten \(foot)")
      if full { XCTAssertGreaterThan(zone, 50, "Seite kennt die Leiste nicht, \(what)") }
      if full, pad { XCTAssertGreaterThan(foot[0] - foot[1], 0.5, "Seite reicht nicht bis zum Rand, \(what)") }
    }
    for (name, way) in ways {
      XCUIDevice.shared.orientation = way
      Thread.sleep(forTimeInterval: path == "/cover-ohne" ? 4 : 2)
      smooth(name)
      shot(tag + "-" + name)
      input.tap()
      typed += "a"
      input.typeText("a")
      need(text("Text " + typed))
      Thread.sleep(forTimeInterval: 2)
      shot(tag + "-" + name + "-tastatur")
      XCTAssertTrue(input.isHittable, "Bei offener Tastatur liegt etwas auf dem Feld, \(name)")
      free(input.frame, name)
      // Absenden schliesst die Tastatur. Erst danach ist der Knopf oben sicher zu sehen.
      input.typeText("\n")
      _ = app.keyboards.firstMatch.waitForNonExistence(timeout: 5)
      // Schon vor dem Farbwechsel, der den Rand neu setzt.
      smooth(name + ", Tastatur zu")
      need(app.webViews.buttons["Farbe wechseln"]).tap()
      smooth(name + ", Tastatur zu, Farbe gewechselt")
      shot(tag + "-" + name + "-danach")
    }
  }

  // Ueber der Tastatur schwebt keine Leiste von iOS, und das Feld wird von ihr nicht angeschnitten.
  private func free(_ frame: CGRect, _ what: String, line: UInt = #line) {
    XCTAssertFalse(app.toolbars.buttons.firstMatch.exists, "Leiste von iOS ueber der Tastatur, \(what)", line: line)
    let keys = app.keyboards.firstMatch
    guard keys.exists else { return XCTFail("Keine Tastatur, \(what)", line: line) }
    print("Ladezeit: Tastatur \(what), Feld \(frame), Tasten \(keys.frame)")
    XCTAssertLessThanOrEqual(frame.maxY, keys.frame.minY + 1, "Tastatur verdeckt das Feld, \(what)", line: line)
  }

  // Chatfeld mit Knoepfen darunter: Beim Tippen ist alles frei, der Knopf geht, und die Tastatur laesst sich schliessen.
  func testChatfeld() {
    let pad = UIDevice.current.userInterfaceIdiom == .pad
    start(["LUNERA_COUNT": "2", "LUNERA_PAD": "corner", "LUNERA_LOOK": "dark"])
    type(base + "/chatfeld")
    need(text("Noch nichts"), 60)
    let input = need(app.webViews.textViews.firstMatch), send = need(app.webViews.buttons["Senden"])
    XCTAssertLessThanOrEqual(send.frame.maxY, need(app.buttons["adressfeld"]).frame.minY - 18, "Knopf liegt hinter der Leiste")
    input.tap()
    input.typeText("Hallo")
    need(text("Text Hallo"))
    Thread.sleep(forTimeInterval: 1.5)
    shot(pad ? "pad-chatfeld-tastatur" : "chatfeld-tastatur")
    XCTAssertTrue(input.isHittable, "Auf dem Feld liegt etwas")
    free(send.frame, "Chatfeld")
    send.tap()
    need(text("Gesendet"))
    app.webViews.staticTexts["Chatfeld"].firstMatch.tap()
    XCTAssertTrue(app.keyboards.firstMatch.waitForNonExistence(timeout: 5), "Tastatur bleibt offen")
    shot(pad ? "pad-chatfeld" : "chatfeld")
  }

  // Was eine Seite selbst verdeckt, bleibt durch Schieben erreichbar.
  func testFuss() {
    start(["LUNERA_COUNT": "2", "LUNERA_PAD": "corner"])
    type(base + "/fuss")
    need(text("Fussprobe"), 60)
    Thread.sleep(forTimeInterval: 2)
    let bar = need(app.webViews.buttons["Feste Leiste"]).frame
    XCTAssertLessThanOrEqual(bar.maxY, need(app.buttons["adressfeld"]).frame.minY - 18, "Feste Leiste der Seite liegt hinter der Leiste")
    app.webViews.firstMatch.swipeUp()
    Thread.sleep(forTimeInterval: 2)
    let line = need(text("Letzte Zeile")).frame, now = need(app.webViews.buttons["Feste Leiste"]).frame
    print("Ladezeit: Fuss, letzte Zeile \(line), feste Leiste vorher \(bar), jetzt \(now)")
    shot(UIDevice.current.userInterfaceIdiom == .pad ? "pad-fuss" : "fuss")
    XCTAssertLessThanOrEqual(line.maxY, now.minY + 1, "Letzte Zeile bleibt hinter der festen Leiste")
    XCTAssertTrue(app.webViews.buttons["Feste Leiste"].isHittable)
  }

  func testEingabe() { eingabe("light", pad: false) }
  func testEingabeDunkel() { eingabe("dark", pad: false) }
  // Felder ohne eigenen Abstand landen auch dann ueber der Leiste, wenn sie den Fokus schon haben oder die Seite sich ein Stueck schieben laesst.
  func testCoverFeld() {
    for path in ["/cover-fokus", "/cover-absolut"] {
      // Jedes Mal neu, denn der Tab merkt sich die Website nach dem ersten Fund.
      start(["LUNERA_COUNT": "2", "LUNERA_PAD": "corner"])
      type(base + path)
      need(text("Eingabeprobe"), 60)
      Thread.sleep(forTimeInterval: 4)
      above(app.webViews.textFields.firstMatch)
      let input = need(app.webViews.textFields.firstMatch).frame, bar = need(app.buttons["adressfeld"]).frame
      print("Ladezeit: \(path), Feld \(input), Leiste \(bar)")
      shot("\(UIDevice.current.userInterfaceIdiom == .pad ? "pad-" : "")\(path.dropFirst())")
      XCTAssertLessThanOrEqual(input.maxY, bar.minY - 18, "Eingabefeld liegt hinter der Leiste, \(path)")
    }
  }

  // Die volle Hoehe bleibt beim Weiterklicken und nach einer Abdunklung, ohne zwischendurch zu springen.
  func testCoverBleibt() {
    start(["LUNERA_COUNT": "2", "LUNERA_PAD": "corner"])
    type(base + "/cover-eins")
    need(text("Erste Seite"), 60)
    func stays(_ what: String) {
      Thread.sleep(forTimeInterval: 2)
      let words = need(text("Zone ")).label.split(separator: " ")
      let zone = words.count > 3 ? Int(words[1]) ?? -1 : -1, low = words.count > 3 ? Int(words[3]) ?? -1 : -1
      print("Ladezeit: Cover bleibt, \(what), Zone \(zone), tief \(low)")
      XCTAssertGreaterThan(zone, 50, "Volle Hoehe ist weg, \(what)")
      XCTAssertGreaterThan(low, 50, "Hoehe ist gesprungen, \(what)")
    }
    stays("erste Seite")
    need(app.webViews.links["Andere Seite"]).tap()
    need(text("Zweite Seite"), 30)
    stays("zweite Seite")
    need(app.webViews.links["Andere Seite"]).tap()
    need(text("Erste Seite"), 30)
    stays("wieder erste Seite")
    need(app.webViews.buttons["Abdunkeln"]).tap()
    need(text("offen 1"), 15)
    stays("nach Abdunklung")
    shot(UIDevice.current.userInterfaceIdiom == .pad ? "pad-cover-bleibt" : "cover-bleibt")
  }

  // Lange Seite mit eigener sicherer Zone: Am Ende bleibt ihre feste Leiste stehen, und die letzte Zeile liegt darueber.
  func testCoverLang() {
    start(["LUNERA_COUNT": "2", "LUNERA_PAD": "corner"])
    type(base + "/cover-lang")
    need(text("Langprobe"), 60)
    Thread.sleep(forTimeInterval: 2)
    let foot = app.webViews.buttons.matching(NSPredicate(format: "label BEGINSWITH 'Zone '")).firstMatch
    let old = need(foot).frame
    for _ in 0..<5 { app.webViews.firstMatch.swipeUp(velocity: .fast) }
    Thread.sleep(forTimeInterval: 2)
    let now = need(foot).frame, line = need(text("Letzte Zeile")).frame, zone = Int(foot.label.dropFirst(5)) ?? -1
    print("Ladezeit: Cover lang, Zone \(zone), Leiste vorher \(old), am Ende \(now), letzte Zeile \(line)")
    shot(UIDevice.current.userInterfaceIdiom == .pad ? "pad-cover-lang" : "cover-lang")
    XCTAssertGreaterThan(zone, 50, "Seite hat die volle Hoehe verloren")
    XCTAssertEqual(now.maxY, old.maxY, accuracy: 1.5, "Feste Leiste hebt sich am Ende ab")
    XCTAssertLessThanOrEqual(line.maxY, now.minY + 1, "Letzte Zeile liegt hinter der festen Leiste")
  }

  func testCover() { eingabe("light", pad: false, path: "/cover", full: true) }
  func testCoverDunkel() { eingabe("dark", pad: false, path: "/cover", full: true) }
  func testCoverOhne() { eingabe("light", pad: false, path: "/cover-ohne") }
  func testPadCover() throws {
    try onPad(.portrait)
    eingabe("light", pad: true, path: "/cover", full: true)
  }
  func testPadCoverOhne() throws {
    try onPad(.portrait)
    eingabe("dark", pad: true, path: "/cover-ohne")
  }
  func testPadEingabe() throws {
    try onPad(.portrait)
    eingabe("light", pad: true)
  }
  func testPadEingabeDunkel() throws {
    try onPad(.portrait)
    eingabe("dark", pad: true)
  }

  // Echte Seite aus dem Netz, deshalb nur auf Wunsch und nicht in den Listen.
  func testDuck() {
    let pad = UIDevice.current.userInterfaceIdiom == .pad
    if pad { XCUIDevice.shared.orientation = .landscapeLeft }
    start(["LUNERA_LOOK": "dark", "LUNERA_PAD": "corner", "LUNERA_TAKT": "1"])
    type("https://duck.ai")
    let points = rim()
    var off = 0
    for i in 1...20 {
      let c = colours(points)
      if apart(c) > 0.06 { off += 1 }
      if i % 5 == 0 || apart(c) > 0.06 { print("Ladezeit: duck.ai Bild \(i): Seite \(c[0]), Rand \(c[1])") }
      Thread.sleep(forTimeInterval: 1)
    }
    shot(pad ? "pad-duck" : "duck")
    let last = colours(points)
    XCTAssertLessThanOrEqual(apart(last), 0.06, "Rand hat eine andere Farbe als die Seite")
    XCTAssertLessThanOrEqual(off, 1, "Rand war beim Laden zu sehen")
    // Nur tippen, nichts abschicken.
    let input = app.webViews.textViews.firstMatch
    guard input.waitForExistence(timeout: 10), input.isHittable else { return print("Ladezeit: duck.ai ohne Eingabefeld") }
    input.tap()
    input.typeText("Hallo")
    Thread.sleep(forTimeInterval: 2)
    shot(pad ? "pad-duck-tastatur" : "duck-tastatur")
    free(input.frame, "duck.ai")
  }

  // Startseite, Glas ueber der bunten Seite, Einklappen.
  private func padLeiste(_ look: String) throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_LOOK": look, "LUNERA_COUNT": "8"])
    let tag = look == "dark" ? "-dunkel" : "-hell"
    let begin = need(app.buttons["adressfeld"]).frame
    need(app.buttons["seitenleiste"])
    XCTAssertFalse(app.buttons["tabs"].exists, "Zweiter Knopf fuer die Tabs")
    XCTAssertEqual(app.buttons.matching(identifier: "adressfeld").count, 1, "Zweites Suchfeld auf der Startseite")
    shot("pad-quer-start" + tag)
    type(base + "/bunt")
    need(app.buttons["Fuss der Seite"], 60)
    let page = app.webViews.firstMatch.frame
    XCTAssertEqual(page.width, app.windows.firstMatch.frame.width, accuracy: 1, "Seite laeuft nicht unter der Leiste durch")
    XCTAssertEqual(app.buttons["adressfeld"].frame.minX, begin.minX, accuracy: 1, "Suchleiste steht im leeren Tab woanders")
    XCTAssertEqual(app.buttons["adressfeld"].frame.minY, begin.minY, accuracy: 1, "Suchleiste steht im leeren Tab woanders")
    let fixed = need(app.buttons["adressfeld"]).frame
    XCTAssertLessThan(fixed.width, 400, "Feld zu breit")
    XCTAssertGreaterThan(fixed.minX, 292)
    XCTAssertLessThan(need(app.buttons["menue"]).frame.maxX, 292, "Menue liegt nicht in der Seitenleiste")
    // Neben dem Feld beginnt die Seite direkt unter der Uhrzeit, ohne Streifen in der Farbe des Browsers.
    let strip = colour(CGPoint(x: page.width - 60, y: fixed.midY), within: 45) { $0[0] > 0.7 && max($0[1], $0[2]) < 0.4 }
    shot("pad-quer-glas" + tag)
    app.buttons["seitenleiste"].tap()
    need(app.buttons["tabs"])
    waitGone(app.buttons["seitenleiste"])
    Thread.sleep(forTimeInterval: 1.5)
    shot("pad-quer-ohne-leiste" + tag)
    fixedField(fixed, "Suchleiste bewegt sich beim Einklappen")
    XCTAssertEqual(app.webViews.firstMatch.frame, page, "Seite verschiebt sich beim Einklappen")
    // Die Streifen gehen ueber die ganze Breite, rechts muss dieselbe Farbe stehen wie in der Mitte.
    let half = colour(CGPoint(x: page.midX, y: page.midY))
    let right = colour(CGPoint(x: page.maxX - 60, y: page.midY), within: 30) { c in zip(c, half).allSatisfy { abs($0 - $1) < 0.05 } }
    XCTAssertLessThan(half.min() ?? 1, 0.4, "Seite in der Mitte nicht gezeichnet")
    for (a, b) in zip(right, half) { XCTAssertEqual(a, b, accuracy: 0.05, "Seite rechts nicht gezeichnet") }
    // Erst hier, damit das Einklappen auch gemessen ist, wenn die Seite nicht gezeichnet wurde.
    XCTAssertGreaterThan(strip[0], 0.7, "Leerer Streifen ueber der Seite")
    XCTAssertLessThan(max(strip[1], strip[2]), 0.4, "Leerer Streifen ueber der Seite")
  }

  // Tabs als Karten, alle Tabs gross, Menue.
  func testPadKarten() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "8"])
    type(base + "/artikel")
    firstPage("grünes Licht")
    let fixed = need(app.buttons["adressfeld"]).frame
    need(app.buttons["seitenleiste"]).press(forDuration: 1.2)
    need(app.buttons["Tabs als Karten"]).tap()
    need(button("Polarlicht"))
    fixedField(fixed, "Suchleiste bewegt sich bei Karten")
    XCTAssertLessThan(need(app.buttons["menue"]).frame.maxX, need(app.buttons["zurueck"]).frame.minX, "Karten liegen unter der Suchleiste")
    shot("pad-quer-karten")
    need(app.buttons["alle-tabs"]).tap()
    need(app.buttons["schliessen"])
    shot("pad-quer-alle-tabs")
    close(); waitClosed()
    need(app.buttons["menue"]).tap()
    need(app.buttons["m-verlauf"])
    shot("pad-quer-menue")
    app.buttons["m-verlauf"].tap()
    need(app.buttons["schliessen"])
    shot("pad-quer-verlauf")
  }

  // Leiste ueber die ganze Breite: Der Knopf der Seitenleiste bleibt an seinem Platz.
  func testPadBreit() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "8", "LUNERA_TOP": "wide"])
    let open = need(app.buttons["seitenleiste"]).frame
    shot("pad-breit-start")
    type(base + "/bunt")
    need(app.buttons["Fuss der Seite"], 60)
    let field = need(app.buttons["adressfeld"]).frame
    shot("pad-breit-offen")
    app.buttons["seitenleiste"].tap()
    let shut = need(app.buttons["tabs"]).frame
    XCTAssertEqual(open.minX, shut.minX, accuracy: 1, "Knopf wandert")
    XCTAssertEqual(open.minY, shut.minY, accuracy: 1, "Knopf wandert")
    Thread.sleep(forTimeInterval: 1.5)
    XCTAssertEqual(app.buttons["adressfeld"].frame.minX, field.minX, accuracy: 1, "Adresse wandert")
    shot("pad-breit-zu")
    XCUIDevice.shared.orientation = .portrait
    let high = need(app.buttons["tabs"]).frame
    app.buttons["tabs"].tap()
    XCTAssertEqual(need(app.buttons["seitenleiste"]).frame.minX, high.minX, accuracy: 1, "Knopf wandert im Hochformat")
    shot("pad-breit-hoch")
    app.buttons["seitenleiste"].tap()
    need(app.buttons["tabs"])
  }

  // Der Verlauf steht auch in der Seitenleiste, bei der breiten Leiste oben ebenso.
  func testPadVerlauf() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "8", "LUNERA_TOP": "wide"])
    need(app.buttons["neuer-tab"])
    need(app.buttons["verlauf"]).tap()
    need(app.buttons["Verlauf löschen"])
    shot("pad-verlauf-seitenleiste")
    close(); waitClosed()
    need(app.buttons["alle-tabs"]).tap()
    need(app.buttons["schliessen"])
    shot("pad-tabs-verlauf-knopf")
  }

  // In der Seitenleiste reicht ein kurzer Wisch nach links.
  func testPadWischen() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "4"])
    let row = need(button("OpenStreetMap"))
    let from = row.coordinate(withNormalizedOffset: CGVector(dx: 0.7, dy: 0.5))
    from.press(forDuration: 0.05, thenDragTo: from.withOffset(CGVector(dx: -70, dy: 0)), withVelocity: XCUIGestureVelocity(200), thenHoldForDuration: 0.2)
    need(app.buttons["Rückgängig"]).tap()
    need(button("OpenStreetMap"))
    shot("pad-gewischt-zurueck")
  }

  func testPadRegler() throws {
    try onPad(.landscapeLeft)
    glasRegler(pad: true)
  }

  func testPadUeberall() throws {
    try onPad(.landscapeLeft)
    glasUeberall("light", pad: true)
  }

  func testPadUeberallDunkel() throws {
    try onPad(.landscapeLeft)
    glasUeberall("dark", pad: true)
  }

  // Mehrere leere Tabs, Verknuepfung anlegen.
  func testPadStart() throws {
    try onPad(.landscapeLeft)
    start()
    need(app.buttons["neue-verknuepfung"])
    shot("pad-start-leer")
    for _ in 0..<2 { need(app.buttons["neuer-tab"]).tap() }
    let rows = app.buttons.matching(NSPredicate(format: "label == 'Startseite'"))
    XCTAssertEqual(rows.count, 3, "Neuer Tab oeffnet keinen weiteren")
    app.buttons["neue-verknuepfung"].tap()
    let name = need(app.textFields["Name"])
    name.tap()
    name.typeText("Polarlicht")
    app.textFields["Adresse"].tap()
    app.textFields["Adresse"].typeText(base + "/artikel")
    app.buttons["Speichern"].tap()
    need(button("Polarlicht"))
    shot("pad-start-verknuepfung")
    button("Polarlicht").tap()
    need(text("grünes Licht"), 60)
  }

  // Die Bildschirmtastatur hebt das Suchfeld direkt ueber sich.
  func testPadSuchfeld() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "8"])
    need(app.buttons["adressfeld"]).tap()
    let field = need(app.textFields["adresse"])
    Thread.sleep(forTimeInterval: 1.5)
    shot("pad-tastatur")
    let keys = app.keyboards.firstMatch
    guard keys.exists, keys.frame.height > 200 else { throw XCTSkip("Keine Bildschirmtastatur im Simulator") }
    XCTAssertLessThan(field.frame.maxY, keys.frame.minY + 1, "Suchfeld unter der Tastatur")
    XCTAssertLessThan(keys.frame.minY - field.frame.maxY, 90, "Suchfeld nicht direkt ueber der Tastatur")
    field.typeText("wiki")
    XCTAssertLessThan(need(app.buttons["suche-start"]).frame.minY, field.frame.minY, "Vorschlaege stehen nicht darueber")
    shot("pad-tastatur-vorschlaege")
  }

  // Seite unter der Leiste, Scrollen, Suche.
  func testPadSeite() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "8"])
    type(base + "/artikel")
    firstPage("grünes Licht")
    need(app.buttons["seitenleiste"]).tap()
    need(app.buttons["tabs"])
    let field = need(app.buttons["adressfeld"]).frame, line = text("grünes Licht").frame
    XCTAssertGreaterThan(line.minY, field.maxY, "Seite unter dem Feld")
    app.buttons["adressfeld"].tap()
    need(app.textFields["adresse"])
    app.textFields["adresse"].typeText("wiki")
    need(app.buttons["suche-start"])
    shot("pad-quer-suche")
    app.coordinate(withNormalizedOffset: CGVector(dx: 0.95, dy: 0.2)).tap()
    waitGone(app.textFields["adresse"])
    need(app.buttons["Nachfrage"]).tap()
    need(app.alerts.buttons["OK"]).tap()
    need(text("Antwort ja"))
    Thread.sleep(forTimeInterval: 1)
    shot("pad-quer-seite")
    type(base + "/bunt")
    need(app.buttons["Fuss der Seite"], 60)
    app.webViews.firstMatch.swipeUp()
    Thread.sleep(forTimeInterval: 1)
    fixedField(field, "Suchleiste bewegt sich beim Scrollen")
    shot("pad-quer-glas-gescrollt")
  }

  // Die Seite bleibt beim Drehen geladen.
  func testPadPfeile() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "8"])
    type(base + "/artikel")
    firstPage("grünes Licht")
    XCTAssertFalse(need(app.buttons["vorwaerts"]).isEnabled, "Vor geht ohne naechste Seite")
    type(base + "/bunt")
    need(app.buttons["Fuss der Seite"], 60)
    shot("pad-quer-pfeile")
    need(app.buttons["zurueck"]).tap()
    need(text("grünes Licht"))
    need(app.buttons["vorwaerts"]).tap()
    need(app.buttons["Fuss der Seite"])
  }

  // Dunkles Aussehen erzwungen: Das Menue aus der Leiste erbt es nicht.
  func testPadErzwungen() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "8", "LUNERA_DUSK": "1"])
    type(base + "/weiss")
    firstPage("Heller Grund")
    Thread.sleep(forTimeInterval: 1.5)
    let b = need(app.buttons["seitenleiste"]).frame
    shot("pad-erzwungen-weiss")
    XCTAssertLessThan(light(CGPoint(x: b.maxX + 12, y: b.midY)), 0.35, "Seitenleiste bleibt hell")
    need(app.buttons["menue"]).tap()
    let row = need(app.buttons["m-verlauf"]).frame
    shot("pad-erzwungen-menue")
    XCTAssertGreaterThan(light(CGPoint(x: row.maxX - 20, y: row.midY)), 0.6, "Menue ist mit dunkel geworden")
  }

  // Helles iPad: Seitenleiste und Feld werden ueber einer dunklen Seite dunkel und danach wieder hell.
  func testPadWechsel() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "8"])
    type(base + "/schwarz")
    firstPage("Dunkler Grund")
    Thread.sleep(forTimeInterval: 3.5)
    let b = need(app.buttons["seitenleiste"]).frame, spot = CGPoint(x: b.maxX + 12, y: b.midY)
    shot("pad-wechsel-schwarz")
    XCTAssertLessThan(light(spot), 0.35, "Seitenleiste bleibt hell")
    type(base + "/weiss")
    need(text("Heller Grund"))
    Thread.sleep(forTimeInterval: 3.5)
    shot("pad-wechsel-weiss")
    XCTAssertGreaterThan(light(spot), 0.75, "Seitenleiste bleibt dunkel")
  }

  func testPadDrehen() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "8"])
    type(base + "/artikel")
    firstPage("grünes Licht")
    need(app.buttons["seitenleiste"]).tap()
    need(app.buttons["tabs"])
    need(app.buttons["Nachfrage"]).tap()
    need(app.alerts.buttons["OK"]).tap()
    need(text("Antwort ja"))
    XCUIDevice.shared.orientation = .portrait
    need(app.buttons["tabs"])
    need(text("Antwort ja"))
    XCTAssertLessThan(need(app.buttons["adressfeld"]).frame.maxY, 110, "Suchleiste springt beim Drehen")
    shot("pad-hoch-seite")
    app.buttons["tabs"].tap()
    need(app.buttons["seitenleiste"])
    shot("pad-hoch-leiste")
    app.buttons["seitenleiste"].tap()
    need(app.buttons["tabs"])
    XCUIDevice.shared.orientation = .landscapeLeft
    need(app.buttons["tabs"])
    need(text("Antwort ja"))
  }

  // Fuer das Video: Seitenleiste und Ecke ueber bunter Seite, dann das Menue.
  func testPadGlasFilm() throws {
    for (look, pad) in [("light", "side"), ("dark", "side"), ("light", "corner")] {
      try onPad(.landscapeLeft)
      start(["LUNERA_LOOK": look, "LUNERA_PAD": pad, "LUNERA_COUNT": "8"])
      type(base + "/bunt")
      need(app.buttons["Fuss der Seite"], 60)
      let area = app.windows.firstMatch
      let low = area.coordinate(withNormalizedOffset: CGVector(dx: 0.45, dy: 0.7))
      let high = area.coordinate(withNormalizedOffset: CGVector(dx: 0.45, dy: 0.3))
      for _ in 0..<2 { low.press(forDuration: 0.05, thenDragTo: high, withVelocity: XCUIGestureVelocity(180), thenHoldForDuration: 0.2) }
      high.press(forDuration: 0.05, thenDragTo: low, withVelocity: XCUIGestureVelocity(180), thenHoldForDuration: 0.2)
      if pad == "side" {
        for _ in 0..<2 {
          need(app.buttons["seitenleiste"]).tap()
          Thread.sleep(forTimeInterval: 1.6)
          need(app.buttons["tabs"]).tap()
          Thread.sleep(forTimeInterval: 1.6)
        }
      }
      need(app.buttons["menue"]).tap()
      need(app.buttons["m-verlauf"])
      Thread.sleep(forTimeInterval: 1)
      app.terminate()
    }
  }

  // Seite so hoch wie das Fenster, dunkel auf weissem Grund. Unten bleibt in keiner Aufteilung ein weisser Streifen.
  func testPadBisUnten() throws {
    try onPad(.landscapeLeft)
    for look in ["side", "corner"] {
      start(["LUNERA_COUNT": "2", "LUNERA_PAD": look, "LUNERA_LOOK": "light"])
      type(base + "/voll")
      need(text("Dunkle Fläche"))
      let all = app.windows.firstMatch.frame
      // Oben zuerst: Dort muss die Seite selbst gezeichnet sein, erst dann zaehlt der Rand.
      let page = colour(CGPoint(x: all.midX - 80, y: all.maxY - 60), within: 30) { ($0.max() ?? 1) < 0.2 }
      let edge = colour(CGPoint(x: all.midX - 80, y: all.maxY - 3), within: 30) { ($0.max() ?? 1) < 0.2 }
      shot("pad-bis-unten-" + look)
      XCTAssertLessThan(page.max() ?? 1, 0.2, "Seite nicht gezeichnet, \(look)")
      XCTAssertLessThan(edge.max() ?? 1, 0.2, "Weisser Streifen unten, \(look)")
      app.terminate()
    }
  }

  func testPadEcke() throws { try padEcke("light") }
  func testPadEckeDunkel() throws { try padEcke("dark") }

  private func padEcke(_ look: String) throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_LOOK": look, "LUNERA_COUNT": "8", "LUNERA_PAD": "corner"])
    let tag = look == "dark" ? "-dunkel" : "-hell"
    need(app.buttons["adressfeld"])
    XCTAssertFalse(app.buttons["seitenleiste"].exists)
    shot("pad-ecke-start" + tag)
    type(base + "/bunt")
    XCTAssertTrue(need(app.buttons["Fuss der Seite"], 60).isHittable)
    XCTAssertGreaterThan(need(app.buttons["adressfeld"]).frame.minX, app.windows.firstMatch.frame.midX, "Leiste liegt nicht rechts")
    Thread.sleep(forTimeInterval: 1)
    shot("pad-ecke-seite" + tag)
    app.buttons["tabs"].tap()
    need(app.buttons["neuer-tab"])
    shot("pad-ecke-tabs" + tag)
  }

  // Hochformat, andere Ecke, Teilen.
  func testPadEckeHoch() throws {
    try onPad(.portrait)
    start(["LUNERA_COUNT": "8", "LUNERA_PAD": "corner"])
    type(base + "/artikel")
    firstPage("grünes Licht")
    shot("pad-ecke-hoch")
    need(app.buttons["tabs"]).tap()
    need(app.buttons["neuer-tab"])
    shot("pad-ecke-hoch-tabs")
    close(); waitClosed()
    menu("Einstellungen")
    reach(app.buttons["Links"]).tap()
    shot("pad-ecke-einstellung")
    close(); waitClosed()
    XCTAssertLessThan(need(app.buttons["menue"]).frame.maxX, 480, "Leiste liegt nicht links")
    shot("pad-ecke-links")
    menu("Seite teilen")
    Thread.sleep(forTimeInterval: 2)
    XCTAssertEqual(app.state, .runningForeground, "Teilen beendet die App")
    shot("pad-ecke-teilen")
  }

  func testPadTastatur() throws {
    try onPad(.landscapeLeft)
    let trace = "/tmp/lunera-ruhe.txt"
    start(["LUNERA_COUNT": "3", "LUNERA_TRACE": trace])
    need(app.buttons["adressfeld"])
    app.typeKey("l", modifierFlags: .command)
    need(app.textFields["adresse"])
    shot("pad-suche")
    // Gegenprobe: Beim Suchen ist die Seitenleiste fuer VoiceOver ausgeblendet, zu sehen ist sie weiter.
    // Zaehlt XCUITest ihre Knoepfe trotzdem, sagt es nichts ueber VoiceOver aus. Sonst sind die Kuerzel wirklich zu finden.
    func count(_ label: String) -> Int { app.buttons.matching(NSPredicate(format: "label == %@", label)).count }
    let hidden = count("Verlauf zeigen"), keys = count("Tab 1")
    print("Ladezeit: Knoepfe Verlauf ausgeblendet \(hidden), Kuerzel Tab 1 \(keys)")
    // Laufende Bewegungen ins Protokoll, falls die App nicht zur Ruhe kommt.
    func calm(_ when: String) {
      let lines = (try? String(contentsOfFile: trace, encoding: .utf8))?.split(separator: "\n").suffix(4) ?? []
      for l in lines { print("Ladezeit: Ruhe \(when), \(l)") }
    }
    need(app.buttons["abbrechen"]).tap()
    waitGone(app.textFields["adresse"])
    type(base + "/artikel")
    need(text("grünes Licht"), 60)
    type(base + "/zweite")
    need(text("Seite zwei"), 60)
    app.typeKey("[", modifierFlags: .command)
    need(text("grünes Licht"))
    app.typeKey("]", modifierFlags: .command)
    need(text("Seite zwei"))
    app.typeKey("s", modifierFlags: [.command, .shift])
    waitGone(app.buttons["seitenleiste"])
    app.typeKey("s", modifierFlags: [.command, .shift])
    need(app.buttons["seitenleiste"])
    app.typeKey("n", modifierFlags: [.command, .shift])
    need(app.textFields["adresse"])
    need(app.buttons["abbrechen"]).tap()
    waitGone(app.textFields["adresse"])
    need(app.buttons["neue-verknuepfung"])
    shot("pad-privat")
    calm("im privaten Tab")
    app.typeKey("w", modifierFlags: .command)
    need(text("Seite zwei"))
    calm("nach dem Schliessen")
    menu("Seite teilen")
    Thread.sleep(forTimeInterval: 2)
    XCTAssertEqual(app.state, .runningForeground, "Teilen beendet die App")
    shot("pad-teilen")
    if hidden == 0 { XCTAssertEqual(keys, 0, "Unsichtbare Tastenkuerzel sind fuer VoiceOver zu finden") }
  }

  // Im Simulator kam Esc bisher nicht an, Buchstaben und Cmd+Punkt schon. Beide sollen die Suche schliessen.
  // Deshalb muss hier Cmd+Punkt schliessen, Esc steht nur im Protokoll und gehoert am Geraet geprueft.
  func testPadEsc() throws {
    try onPad(.landscapeLeft)
    let trace = "/tmp/lunera-ruhe-esc.txt"
    start(["LUNERA_COUNT": "3", "LUNERA_TRACE": trace])
    need(app.buttons["adressfeld"])
    app.typeKey("l", modifierFlags: .command)
    need(app.textFields["adresse"])
    app.typeKey("\u{1B}", modifierFlags: [])
    let gone = app.textFields["adresse"].waitForNonExistence(timeout: 5)
    print("Ladezeit: Esc schliesst die Suche \(gone)")
    if gone {
      app.typeKey("l", modifierFlags: .command)
      need(app.textFields["adresse"])
    }
    app.typeKey(".", modifierFlags: .command)
    waitGone(app.textFields["adresse"])
    // Danach muss die App zur Ruhe kommen, sonst zeichnet sie dauernd weiter.
    Thread.sleep(forTimeInterval: 20)
    let lines = (try? String(contentsOfFile: trace, encoding: .utf8))?.split(separator: "\n").suffix(4) ?? []
    for l in lines { print("Ladezeit: Ruhe nach Cmd+Punkt, \(l)") }
    XCTAssertTrue(lines.last?.hasSuffix("ruhig") ?? false, "App kommt nach der Suche nicht zur Ruhe")
  }

  func testPadVoll() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "500", "LUNERA_SPACES": "12", "LUNERA_LOOK": "dark"])
    need(app.buttons["seitenleiste"])
    need(button("Startseite"))
    shot("pad-viele")
    for _ in 0..<3 { app.collectionViews.firstMatch.swipeDown(velocity: .fast) }
    shot("pad-viele-oben")
    app.terminate()
    start()
    need(app.buttons["seitenleiste"])
    shot("pad-leer")
    app.terminate()
    start(["LUNERA_COUNT": "8"], size: "UICTContentSizeCategoryAccessibilityXL")
    need(app.buttons["seitenleiste"])
    shot("pad-gross")
    XCUIDevice.shared.orientation = .portrait
    need(app.buttons["tabs"]).tap()
    need(app.buttons["seitenleiste"])
    shot("pad-gross-hoch")
  }
}
