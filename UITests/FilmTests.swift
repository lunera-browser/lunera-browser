import XCTest

// Ruhige Ablaeufe fuer das gemeinsame Video von iPhone und iPad. Aufgezeichnet wird von aussen mit simctl recordVideo.
// BBC News liegt nur als nie geladener Tab in der Liste und wird nicht geoeffnet.
// Jede Szene hat eine eigene Zeitgrenze. Klappt sie nicht, geht es mit der naechsten weiter.
@MainActor
final class FilmTests: XCTestCase {
  private struct Late: Error { let what: String }

  private var app: XCUIApplication!
  private var begun = Date()
  private var until = Date.distantFuture
  private var spots: [String: CGVector] = [:]
  private var missed: [String] = []

  override func setUp() async throws { continueAfterFailure = true }

  // MARK: Hilfen

  private func start(_ env: [String: String]) {
    app = XCUIApplication()
    app.launchEnvironment = ["LUNERA_DEMO": "1", "LUNERA_FILM": "1", "LUNERA_LANG": "en"].merging(env) { $1 }
    app.launch()
    begun = Date()
    spots = [:]
  }

  private func mark(_ what: String) {
    let now = Date()
    print("Filmzeit: \(String(format: "%.1f", now.timeIntervalSince(begun))) s, Uhr \(String(format: "%.1f", now.timeIntervalSince1970)), \(what)")
  }

  private func scene(_ name: String, _ limit: TimeInterval, _ steps: () throws -> Void) {
    until = Date().addingTimeInterval(limit)
    mark("Szene \(name)")
    do {
      try steps()
      mark("Szene \(name) fertig")
    } catch {
      missed.append(name)
      mark("Szene \(name) abgebrochen: \((error as? Late)?.what ?? "Fehler")")
    }
  }

  private func rest(_ s: TimeInterval) throws {
    guard Date().addingTimeInterval(s) < until else { throw Late(what: "Zeit um") }
    Thread.sleep(forTimeInterval: s)
  }

  private func need(_ e: XCUIElement, _ what: String) throws -> XCUIElement {
    let left = min(12, until.timeIntervalSinceNow)
    guard left > 0, e.waitForExistence(timeout: left) else { throw Late(what: "fehlt: \(what)") }
    return e
  }

  private func tab(_ name: String) throws {
    try need(app.buttons.matching(NSPredicate(format: "label CONTAINS %@", name)).firstMatch, name).tap()
  }

  private func at(_ x: CGFloat, _ y: CGFloat) -> XCUICoordinate {
    app.windows.firstMatch.coordinate(withNormalizedOffset: CGVector(dx: x, dy: y))
  }

  // Bei geladener Seite dauert jede Suche nach einem Knopf lange. Deshalb wird sein Platz nur einmal gesucht.
  private func press(_ id: String) throws {
    if spots[id] == nil {
      let f = try need(app.buttons[id].firstMatch, id).frame
      spots[id] = CGVector(dx: f.midX, dy: f.midY)
    }
    guard let v = spots[id], until > Date() else { throw Late(what: "Zeit um") }
    at(0, 0).withOffset(v).tap()
  }

  private func drag(_ from: CGFloat, _ to: CGFloat, x: CGFloat) throws {
    guard until > Date() else { throw Late(what: "Zeit um") }
    at(x, from).press(forDuration: 0.05, thenDragTo: at(x, to), withVelocity: XCUIGestureVelocity(260), thenHoldForDuration: 0.1)
  }

  private func zoom() throws {
    try need(app.webViews.firstMatch, "Karte").pinch(withScale: 2.2, velocity: 1.2)
    try rest(1.5)
    mark("Karte herangezoomt")
  }

  // MARK: iPhone

  func testFilmIPhone() { iPhone("light") }
  func testFilmIPhoneDunkel() { iPhone("dark") }

  private func iPhone(_ look: String) {
    start(["LUNERA_LOOK": look])
    scene("NASA", 60) {
      let tabs = try need(app.buttons["tabs"].firstMatch, "tabs")
      try rest(1.5)
      tabs.tap()
      try rest(1.5)
      mark("Tabs")
      try tab("NASA")
      try rest(6)
      mark("NASA offen")
      try drag(0.7, 0.3, x: 0.5)
      try drag(0.7, 0.3, x: 0.5)
      try drag(0.3, 0.7, x: 0.5)
    }
    scene("Karte", 45) {
      try press("tabs")
      try rest(1.2)
      try tab("Google Maps")
      try rest(6)
      mark("Karte offen")
      try zoom()
    }
    scene("Menue", 25) {
      try press("menue")
      try rest(2)
      mark("Menue offen")
      at(0.5, 0.12).tap()
      try rest(1)
    }
    scene("Spaces", 35) {
      try press("tabs")
      try rest(1.2)
      try need(app.buttons["Travel"].firstMatch, "Travel").tap()
      try rest(1.5)
      mark("Space Travel")
      try need(app.buttons["Personal"].firstMatch, "Personal").tap()
      try rest(1.5)
      mark("Space Personal")
    }
    finish()
  }

  // MARK: iPad

  func testFilmIPad() throws { try iPad("light") }
  func testFilmIPadDunkel() throws { try iPad("dark") }

  private func iPad(_ look: String) throws {
    try XCTSkipUnless(UIDevice.current.userInterfaceIdiom == .pad, "Nur iPad")
    XCUIDevice.shared.orientation = .landscapeLeft
    start(["LUNERA_LOOK": look, "LUNERA_PAD": "side"])
    scene("NASA", 60) {
      _ = try need(app.buttons["seitenleiste"].firstMatch, "seitenleiste")
      try rest(1.5)
      try tab("NASA")
      try rest(6)
      mark("NASA offen")
      try drag(0.7, 0.3, x: 0.65)
      try drag(0.7, 0.3, x: 0.65)
      try drag(0.3, 0.7, x: 0.65)
    }
    scene("Leiste", 40) {
      for _ in 0..<2 {
        try press("seitenleiste")
        try rest(1.8)
        mark("Leiste eingeklappt")
        try press("tabs")
        try rest(1.8)
        mark("Leiste offen")
      }
    }
    scene("Karte", 45) {
      try tab("Google Maps")
      try rest(6)
      mark("Karte offen")
      try zoom()
    }
    scene("Alle Tabs", 25) {
      try press("alle-tabs")
      try rest(2)
      mark("Alle Tabs")
    }
    finish()
  }

  private func finish() {
    app.terminate()
    XCTAssertTrue(missed.isEmpty, "Szenen fehlen: \(missed.joined(separator: ", "))")
  }
}
