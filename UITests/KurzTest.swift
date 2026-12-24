import XCTest

// Kurzer Pflichttest fuer iPhone und iPad, siehe tools/kurztest.sh. XCTest sortiert nach Namen: erst Eins, dann Zwei.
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
    try need(app.buttons["adressfeld"]).tap()
    let field = try need(app.textFields["adresse"])
    let clear = app.buttons["leeren"]
    if clear.exists { clear.tap() }
    field.typeText(base + path + "\n")
    try need(text(expected), 60)
    mark("Seite \(path) geladen")
  }

  // Tippt in das Feld am unteren Rand der Seite. Es muss frei ueber der Tastatur stehen.
  private func keyboard(_ name: String) throws {
    let input = try need(app.webViews.textFields.firstMatch)
    input.tap()
    input.typeText("Hallo")
    let keys = try need(app.keyboards.firstMatch)
    var field = input.frame, top = keys.frame.minY
    let until = Date().addingTimeInterval(5)
    while field.maxY > top + 1, Date() < until {
      Thread.sleep(forTimeInterval: 0.5)
      field = input.frame
      top = keys.frame.minY
    }
    print("Ladezeit: \(name), Feld \(field), Tastatur ab \(top)")
    // Was die App selbst gemessen hat.
    let notes = (try? String(contentsOfFile: way, encoding: .utf8)) ?? "App hat nichts gemessen"
    for line in notes.split(separator: "\n").suffix(8) { print("Ladezeit: \(name), \(line)") }
    shot(name)
    XCTAssertLessThanOrEqual(field.maxY, top + 1, "Tastatur verdeckt das Feld")
    XCTAssertGreaterThanOrEqual(field.minY, 0, "Feld liegt ueber dem Bildschirm")
    XCTAssertTrue(input.isHittable, "Auf dem Feld liegt etwas")
    XCTAssertTrue(text("Text Hallo").exists, "Eingabe kommt nicht an")
    input.typeText("\n")
    XCTAssertTrue(keys.waitForNonExistence(timeout: 8), "Tastatur bleibt offen")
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
}
