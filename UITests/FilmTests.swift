import XCTest

// Ruhige Ablaeufe fuer das gemeinsame Video von iPhone und iPad. Aufgezeichnet wird von aussen mit simctl recordVideo.
// BBC News liegt nur als nie geladener Tab in der Liste und wird nicht geoeffnet.
@MainActor
final class FilmTests: XCTestCase {
  private var app: XCUIApplication!
  private var begun = Date()

  override func setUp() async throws { continueAfterFailure = false }

  private func start(_ env: [String: String] = [:]) {
    app = XCUIApplication()
    app.launchEnvironment = ["LUNERA_DEMO": "1", "LUNERA_FILM": "1", "LUNERA_LANG": "en", "LUNERA_LOOK": "light"].merging(env) { $1 }
    app.launch()
    begun = Date()
  }

  private func mark(_ what: String) {
    let now = Date()
    print("Filmzeit: \(String(format: "%.1f", now.timeIntervalSince(begun))) s, Uhr \(String(format: "%.1f", now.timeIntervalSince1970)), \(what)")
  }
  private func rest(_ s: TimeInterval) { Thread.sleep(forTimeInterval: s) }

  @discardableResult
  private func need(_ e: XCUIElement, _ s: TimeInterval = 20, line: UInt = #line) -> XCUIElement {
    XCTAssertTrue(e.waitForExistence(timeout: s), "fehlt: \(e)", line: line)
    return e
  }

  private func tab(_ name: String) -> XCUIElement {
    app.buttons.matching(NSPredicate(format: "label CONTAINS %@", name)).firstMatch
  }

  private func drag(_ from: CGFloat, _ to: CGFloat, x: CGFloat = 0.5) {
    let w = app.windows.firstMatch
    w.coordinate(withNormalizedOffset: CGVector(dx: x, dy: from))
      .press(forDuration: 0.05, thenDragTo: w.coordinate(withNormalizedOffset: CGVector(dx: x, dy: to)), withVelocity: XCUIGestureVelocity(260), thenHoldForDuration: 0.2)
  }

  private func page(_ name: String) {
    need(tab(name)).tap()
    need(app.webViews.firstMatch, 40)
    rest(7)
    mark("\(name) offen")
  }

  // Hell und dunkel getrennt, damit ein Fehler im ersten Teil den zweiten nicht mitnimmt.
  func testFilmIPhone() { iPhone("light") }
  func testFilmIPhoneDunkel() { iPhone("dark") }

  private func iPhone(_ look: String) {
    start(["LUNERA_LOOK": look])
    need(app.buttons["suchfeld"])
    rest(2); mark("Startseite \(look)")
    need(app.buttons["tabs"]).tap(); rest(2); mark("Tabs")
    page("NASA")
    drag(0.7, 0.3); drag(0.7, 0.3); drag(0.3, 0.7); mark("NASA gerollt"); rest(1)
    need(app.buttons["tabs"]).tap(); rest(1.5)
    page("Google Maps")
    app.webViews.firstMatch.pinch(withScale: 2.2, velocity: 1.2); rest(2); mark("Karte herangezoomt")
    need(app.buttons["menue"]).tap()
    need(app.buttons["m-verlauf"]); rest(1.8); mark("Menue")
    app.windows.firstMatch.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.12)).tap(); rest(1.2)
    need(app.buttons["tabs"]).tap(); rest(1.2)
    need(app.buttons["Travel"].firstMatch).tap(); rest(1.8); mark("Space Travel")
    need(app.buttons["Personal"].firstMatch).tap(); rest(1.8); mark("Space Personal")
    app.terminate()
  }

  func testFilmIPad() throws { try iPad("light") }
  func testFilmIPadDunkel() throws { try iPad("dark") }

  private func iPad(_ look: String) throws {
    try XCTSkipUnless(UIDevice.current.userInterfaceIdiom == .pad, "Nur iPad")
    XCUIDevice.shared.orientation = .landscapeLeft
    addTeardownBlock { await MainActor.run { XCUIDevice.shared.orientation = .portrait } }
    start(["LUNERA_LOOK": look, "LUNERA_PAD": "side"])
    need(app.buttons["suchfeld"])
    rest(2); mark("Startseite \(look)")
    page("NASA")
    drag(0.7, 0.3, x: 0.65); drag(0.7, 0.3, x: 0.65); drag(0.3, 0.7, x: 0.65); mark("NASA gerollt"); rest(1)
    page("Google Maps")
    app.webViews.firstMatch.pinch(withScale: 2.2, velocity: 1.2); rest(2); mark("Karte herangezoomt")
    for _ in 0..<2 {
      need(app.buttons["seitenleiste"]).tap(); rest(2); mark("Leiste eingeklappt")
      need(app.buttons["tabs"]).tap(); rest(2); mark("Leiste offen")
    }
    need(app.buttons["alle-tabs"]).tap(); rest(2.2); mark("Alle Tabs")
    app.terminate()
  }
}
