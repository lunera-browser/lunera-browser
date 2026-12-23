import XCTest

// Ruhige Ablaeufe fuer das gemeinsame Video von iPhone und iPad. Aufgezeichnet wird von aussen mit simctl recordVideo.
// BBC News, Netflix, Amazon und Reddit liegen nur als nie geladene Tabs in der Liste und werden nicht geoeffnet.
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
      let shut = app.buttons["schliessen"].firstMatch
      if shut.exists { shut.tap() }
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

  // Eine Abfrage zu Cookies wird abgelehnt. Geht das nicht mit einem Tipp, faellt die Szene weg.
  private func decline() throws {
    func button(_ names: [String]) -> XCUIElement {
      app.webViews.buttons.matching(NSPredicate(format: "label IN %@", names)).firstMatch
    }
    let no = button(["Reject all", "Reject All", "Decline all", "Decline All", "Decline"])
    if no.exists {
      no.tap()
      try rest(2)
    } else if button(["Accept all", "Accept All", "I accept"]).exists {
      throw Late(what: "Abfrage ohne Ablehnen")
    }
  }

  private func down() throws { try drag(0.7, 0.3, x: middle) }
  private func up() throws { try drag(0.3, 0.7, x: middle) }
  // Auf dem iPad steht links die Seitenleiste.
  private var middle: CGFloat { pad ? 0.65 : 0.5 }
  private var pad: Bool { UIDevice.current.userInterfaceIdiom == .pad }

  private func site(_ name: String) throws {
    if pad {
      if !missed.isEmpty, !app.buttons["seitenleiste"].firstMatch.exists { try press("tabs") }
    } else {
      try press("tabs")
      try rest(1.2)
    }
    try tab(name)
    try rest(6)
    mark("\(name) offen")
  }

  // MARK: Szenen nach Nummern der Szenenliste

  private func nasa() {
    scene("3 NASA", 35) {
      if pad || !missed.isEmpty { try site("NASA") } else {
        // Die Uebersicht ist noch offen.
        try tab("NASA")
        try rest(6)
        mark("NASA offen")
      }
      try down()
      try down()
      try up()
      try rest(1)
    }
  }

  private func sites() {
    scene("5 National Geographic", 35) {
      try site("National Geographic")
      try decline()
      try down()
      try rest(1.2)
    }
    scene("6 Karte", 40) {
      try site("Google Maps")
      try decline()
      try need(app.webViews.firstMatch, "Karte").pinch(withScale: 2.2, velocity: 1.0)
      try rest(1.5)
      mark("Karte herangezoomt")
    }
  }

  private func spaces() {
    scene("8 Spaces", 45) {
      if !pad {
        try press("tabs")
        try rest(1.2)
      }
      for name in ["Travel", "Media", "Personal"] {
        try need(app.buttons[name].firstMatch, name).tap()
        try rest(1.5)
        mark("Space \(name)")
      }
    }
  }

  // MARK: iPhone

  func testFilmIPhone() { iPhone("light", all: true) }
  func testFilmIPhoneDunkel() { iPhone("dark", all: false) }

  private func iPhone(_ look: String, all: Bool) {
    start(["LUNERA_LOOK": look])
    scene("1 Startseite, 2 Tabs", 35) {
      let tabs = try need(app.buttons["tabs"].firstMatch, "tabs")
      try rest(2.5)
      tabs.tap()
      try rest(2.5)
      mark("Tabs")
    }
    nasa()
    if all {
      sites()
      scene("7 Menue", 25) {
        try press("menue")
        try rest(2)
        mark("Menue offen")
        at(0.5, 0.12).tap()
        try rest(1.2)
      }
      spaces()
    }
    finish()
  }

  // MARK: iPad

  func testFilmIPad() throws { try iPad("light", all: true) }
  func testFilmIPadDunkel() throws { try iPad("dark", all: false) }

  private func iPad(_ look: String, all: Bool) throws {
    try XCTSkipUnless(pad, "Nur iPad")
    XCUIDevice.shared.orientation = .landscapeLeft
    start(["LUNERA_LOOK": look, "LUNERA_PAD": "side"])
    scene("1 Startseite, 2 Alle Tabs", 35) {
      let every = try need(app.buttons["alle-tabs"].firstMatch, "alle-tabs")
      try rest(2.5)
      every.tap()
      try rest(2.5)
      mark("Alle Tabs")
      try need(app.buttons["schliessen"].firstMatch, "schliessen").tap()
      try rest(1.2)
    }
    nasa()
    scene("4 Leiste", 45) {
      for _ in 0..<2 {
        try press("seitenleiste")
        try rest(1.8)
        mark("Leiste eingeklappt")
        try press("tabs")
        try rest(1.8)
        mark("Leiste offen")
      }
    }
    if all {
      sites()
      spaces()
    }
    finish()
  }

  private func finish() {
    app.terminate()
    XCTAssertTrue(missed.isEmpty, "Szenen fehlen: \(missed.joined(separator: ", "))")
  }
}
