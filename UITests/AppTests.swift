import XCTest

@MainActor
final class AppTests: XCTestCase {
  private let base = "localhost:8080"
  private var app: XCUIApplication!
  private var times = ""

  override func setUp() async throws { continueAfterFailure = false }

  // MARK: Hilfen

  private func start(_ env: [String: String] = [:], size: String? = nil) {
    app = XCUIApplication()
    app.launchEnvironment = ["LUNERA_DEMO": "1", "LUNERA_LANG": "de", "LUNERA_LOOK": "light"].merging(env) { $1 }
    times = "/tmp/lunera-zeiten-\(UUID().uuidString).txt"
    app.launchEnvironment["LUNERA_ZEITEN"] = times
    if let size { app.launchArguments = ["-UIPreferredContentSizeCategoryName", size] }
    app.launch()
  }

  private func shot(_ name: String) {
    Thread.sleep(forTimeInterval: 0.7)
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
    need(e, line: line)
    for _ in 0..<8 where !e.isHittable { app.swipeUp(velocity: .slow) }
    return e
  }

  private func swipeAddress(_ x: CGFloat) {
    let from = need(app.buttons["adressfeld"]).coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
    from.press(forDuration: 0.05, thenDragTo: from.withOffset(CGVector(dx: x, dy: 0)))
  }

  private func openField() {
    let onStart = app.buttons["suchfeld"]
    if onStart.waitForExistence(timeout: 2) { onStart.tap() } else { need(app.buttons["adressfeld"]).tap() }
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
    need(button(item)).tap()
  }

  private func close() { need(app.buttons["schliessen"].firstMatch).tap() }
  private func waitGone(_ e: XCUIElement) { XCTAssertTrue(e.waitForNonExistence(timeout: 5)) }
  private func waitClosed() { XCTAssertTrue(app.buttons["schliessen"].firstMatch.waitForNonExistence(timeout: 5)) }

  // MARK: Rundgang mit Bildern

  private func tour(_ lang: String, _ look: String, prefix: String = "", count: Int = 8) {
    let de = lang == "de", tag = "-\(look == "dark" ? "dunkel" : "hell")-\(lang)"
    start(["LUNERA_LANG": lang, "LUNERA_LOOK": look, "LUNERA_COUNT": "\(count)"])
    need(app.buttons["suchfeld"])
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
    need(text("Kein Verlauf."))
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
    need(app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS 'Demo' OR value CONTAINS 'Demo'")).firstMatch)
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

  func testPrivat() {
    for look in ["light", "dark"] {
      start(["LUNERA_LOOK": look, "LUNERA_COUNT": "8"])
      let tag = look == "dark" ? "-dunkel" : "-hell"
      menu("Neuer privater Tab")
      need(text("beim Schließen verworfen"))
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

  func testNeueEinstellungen() {
    for look in ["light", "dark"] {
      start(["LUNERA_LOOK": look, "LUNERA_COUNT": "3"])
      let tag = look == "dark" ? "-dunkel" : "-hell"
      menu("Einstellungen")
      need(app.buttons["Eigene"]).tap()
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
      need(app.buttons["suchfeld"])
      app.terminate()
    }
  }

  func testTabUebersicht() {
    for look in ["light", "dark"] {
      start(["LUNERA_LOOK": look])
      let tag = look == "dark" ? "-dunkel" : "-hell"
      for (path, sign) in [("/artikel", "grünes Licht"), ("/bunt", "Streifen 1"), ("/lang", "Diese Seite hat"), ("/ohne", "Seite ohne Titel")] {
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
  }

  private var small: String { app.windows.firstMatch.frame.width < 380 ? "klein-" : "" }

  func testLeiste() {
    for look in ["light", "dark"] {
      start(["LUNERA_LOOK": look, "LUNERA_COUNT": "4"])
      need(app.buttons["suchfeld"])
      for kind in ["kurve", "knoepfe"] {
        let tag = "-\(kind)-\(look == "dark" ? "dunkel" : "hell")"
        if kind == "knoepfe" {
          menu("Einstellungen")
          reach(app.buttons["Einzelne Knöpfe"]).tap()
          shot(small + "leiste-einstellung" + tag)
          close(); waitClosed()
          need(app.buttons["plus"]).tap()
        }
        need(app.buttons["suchfeld"])
        shot(small + "leiste-start" + tag)
        type("http://ein-wirklich-sehr-langer-name-fuer-eine-unterdomain.donaudampfschifffahrt.invalid/")
        need(text("Seite nicht gefunden"), 40)
        shot(small + "leiste-lange-adresse" + tag)
        type(base + "/bunt")
        let foot = need(app.buttons["Fuss der Seite"], 60)
        for id in ["tabs", "menue", "plus"] {
          let f = need(app.buttons[id]).frame
          XCTAssertGreaterThanOrEqual(f.width, 43.5, id)
          XCTAssertGreaterThanOrEqual(f.height, 43.5, id)
        }
        XCTAssertGreaterThan(app.buttons["adressfeld"].frame.width, 110)
        XCTAssertLessThan(foot.frame.maxY, app.buttons["menue"].frame.minY, "Fester Fuss unter der Leiste")
        shot(small + "leiste-bunt" + tag)
        for (path, sign) in [("/schwarz", "Dunkler Grund"), ("/weiss", "Heller Grund")] {
          type(base + path)
          need(text(sign), 60)
          shot(small + "leiste-" + path.dropFirst() + tag)
        }
        type(base + "/artikel")
        need(text("grünes Licht"), 60)
        shot(small + "leiste-seite" + tag)
        swipeAddress(90)
        need(text("Heller Grund"))
        if kind == "kurve" {
          menu("Einstellungen")
          reach(app.buttons["Ohne Feld"]).tap()
          shot(small + "leiste-einstellung" + tag)
          close(); waitClosed()
          shot(small + "leiste-ohne-feld" + tag)
          menu("Einstellungen")
          reach(app.buttons["Adresse mit Feld"]).tap()
          close(); waitClosed()
        }
        need(app.buttons["tabs"]).tap()
        need(app.buttons["neuer-tab"])
        shot(small + "leiste-tabs" + tag)
        close(); waitClosed()
      }
      app.terminate()
    }
  }

  func testVieleSpaces() {
    for look in ["light", "dark"] {
      start(["LUNERA_LOOK": look, "LUNERA_COUNT": "4", "LUNERA_SPACES": "12"])
      let tag = look == "dark" ? "-dunkel" : "-hell"
      need(app.buttons["tabs"]).tap()
      let home = need(app.buttons["Persönlich"])
      XCTAssertTrue(home.isSelected)
      shot(small + "spaces-viele" + tag)
      let grip = home.coordinate(withNormalizedOffset: CGVector(dx: 0.2, dy: 0.5))
      grip.press(forDuration: 0.05, thenDragTo: grip.withOffset(CGVector(dx: 100, dy: 0)))
      XCTAssertTrue(need(app.buttons["Reise nach Lissabon"]).isSelected, "Markierung laesst sich nicht ziehen")
      shot(small + "spaces-gezogen" + tag)
      let area = app.windows.firstMatch
      area.coordinate(withNormalizedOffset: CGVector(dx: 0.85, dy: 0.6))
        .press(forDuration: 0.05, thenDragTo: area.coordinate(withNormalizedOffset: CGVector(dx: 0.15, dy: 0.6)))
      let long = need(button("Donaudampf"))
      XCTAssertTrue(long.isSelected, "Wischen wechselt den Space nicht")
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
      app.buttons["neuer-tab"].press(forDuration: 1.2)
      need(app.collectionViews.buttons["Neuer privater Tab"]).tap()
      need(text("beim Schließen verworfen"))
      shot(small + "leiste-privat" + tag)
      app.terminate()
    }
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

  func testGlas() {
    for look in ["light", "dark"] {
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
    need(text("grünes Licht"))
    menu("Lesezeichen hinzufügen")
    type(base + "/ohne")
    need(text("Seite ohne Titel"))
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
    need(text("Keine Lesezeichen."))
    app.buttons["Verlauf"].firstMatch.tap()
    need(app.buttons["Verlauf löschen"]).tap()
    need(app.buttons["Alles"]).tap()
    need(text("Kein Verlauf."))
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
    reach(app.buttons["English"]).tap()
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
    need(text("Kein Verlauf."))
    shot("leer-verlauf")
    app.buttons["Lesezeichen"].firstMatch.tap()
    need(text("Keine Lesezeichen."))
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

  func testQuer() {
    start(["LUNERA_COUNT": "8"])
    need(app.buttons["suchfeld"])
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

  func testPadLeiste() throws {
    for look in ["light", "dark"] {
      try onPad(.landscapeLeft)
      start(["LUNERA_LOOK": look, "LUNERA_COUNT": "8"])
      let tag = look == "dark" ? "-dunkel" : "-hell"
      need(app.buttons["suchfeld"])
      need(app.buttons["seitenleiste"])
      XCTAssertFalse(app.buttons["tabs"].exists, "Zweiter Knopf fuer die Tabs")
      XCTAssertFalse(app.buttons["adressfeld"].exists, "Zweites Suchfeld auf der Startseite")
      shot("pad-quer-start" + tag)
      type(base + "/bunt")
      need(app.buttons["Fuss der Seite"], 60)
      Thread.sleep(forTimeInterval: 1)
      shot("pad-quer-glas" + tag)
      XCTAssertGreaterThan(need(app.buttons["Fuss der Seite"]).frame.minX, 292, "Seite unter der Seitenleiste")
      let fixed = need(app.buttons["adressfeld"]).frame
      func still(_ why: String) {
        let now = need(app.buttons["adressfeld"]).frame
        XCTAssertEqual(now.midX, app.windows.firstMatch.frame.midX, accuracy: 25, why)
        XCTAssertEqual(now.minX, fixed.minX, accuracy: 1, why)
        XCTAssertEqual(now.width, fixed.width, accuracy: 1, why)
        XCTAssertEqual(now.minY, fixed.minY, accuracy: 1, why)
      }
      app.webViews.firstMatch.swipeUp()
      Thread.sleep(forTimeInterval: 1)
      still("Suchleiste bewegt sich beim Scrollen")
      shot("pad-quer-glas-gescrollt" + tag)
      app.webViews.firstMatch.swipeDown()
      type(base + "/artikel")
      firstPage("grünes Licht")
      let field = need(app.buttons["adressfeld"]).frame, line = text("grünes Licht").frame
      XCTAssertGreaterThan(line.minX, 292, "Seite unter der Seitenleiste")
      XCTAssertGreaterThan(line.minY, field.maxY, "Seite unter dem Feld")
      XCTAssertLessThan(field.width, 400, "Feld zu breit")
      XCTAssertGreaterThan(field.minX, 292)
      XCTAssertLessThan(need(app.buttons["menue"]).frame.maxX, 292, "Menue liegt nicht in der Seitenleiste")
      app.buttons["adressfeld"].tap()
      need(app.textFields["adresse"])
      app.textFields["adresse"].typeText("wiki")
      need(app.buttons["suche-start"])
      shot("pad-quer-suche" + tag)
      app.coordinate(withNormalizedOffset: CGVector(dx: 0.95, dy: 0.45)).tap()
      waitGone(app.textFields["adresse"])
      need(app.buttons["Nachfrage"]).tap()
      need(app.alerts.buttons["OK"]).tap()
      need(text("Antwort ja"))
      Thread.sleep(forTimeInterval: 1)
      shot("pad-quer-seite" + tag)
      need(app.buttons["menue"]).tap()
      need(app.buttons["m-verlauf"])
      shot("pad-quer-menue" + tag)
      app.buttons["m-verlauf"].tap()
      need(app.buttons["schliessen"])
      shot("pad-quer-verlauf" + tag)
      close(); waitClosed()
      need(app.buttons["seitenleiste"]).press(forDuration: 1.2)
      need(app.buttons["Tabs als Karten"]).tap()
      need(button("Polarlicht"))
      still("Suchleiste bewegt sich bei Karten")
      XCTAssertLessThan(need(app.buttons["menue"]).frame.maxX, fixed.minX, "Karten liegen unter der Suchleiste")
      shot("pad-quer-karten" + tag)
      need(app.buttons["alle-tabs"]).tap()
      need(app.buttons["schliessen"])
      shot("pad-quer-alle-tabs" + tag)
      close(); waitClosed()
      app.buttons["seitenleiste"].tap()
      need(app.buttons["tabs"])
      waitGone(app.buttons["seitenleiste"])
      Thread.sleep(forTimeInterval: 1.5)
      still("Suchleiste bewegt sich beim Einklappen")
      shot("pad-quer-ohne-leiste" + tag)
      app.buttons["tabs"].tap()
      need(app.buttons["seitenleiste"])

      XCUIDevice.shared.orientation = .portrait
      need(app.buttons["tabs"])
      need(text("Antwort ja"))
      XCTAssertLessThan(need(app.buttons["adressfeld"]).frame.maxY, 110, "Suchleiste springt beim Drehen")
      shot("pad-hoch-seite" + tag)
      app.buttons["tabs"].tap()
      need(app.buttons["seitenleiste"])
      shot("pad-hoch-leiste" + tag)
      app.buttons["seitenleiste"].tap()
      need(app.buttons["tabs"])
      XCUIDevice.shared.orientation = .landscapeLeft
      need(app.buttons["seitenleiste"])
      need(text("Antwort ja"))
      app.terminate()
    }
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

  func testPadEcke() throws {
    for look in ["light", "dark"] {
      try onPad(.landscapeLeft)
      start(["LUNERA_LOOK": look, "LUNERA_COUNT": "8", "LUNERA_PAD": "corner"])
      let tag = look == "dark" ? "-dunkel" : "-hell"
      need(app.buttons["suchfeld"])
      XCTAssertFalse(app.buttons["seitenleiste"].exists)
      shot("pad-ecke-start" + tag)
      type(base + "/bunt")
      let foot = need(app.buttons["Fuss der Seite"], 60)
      XCTAssertTrue(foot.isHittable)
      type(base + "/artikel")
      firstPage("grünes Licht")
      Thread.sleep(forTimeInterval: 1)
      XCTAssertGreaterThan(need(app.buttons["adressfeld"]).frame.minX, app.windows.firstMatch.frame.midX, "Leiste liegt nicht rechts")
      shot("pad-ecke-seite" + tag)
      app.buttons["tabs"].tap()
      need(app.buttons["neuer-tab"])
      shot("pad-ecke-tabs" + tag)
      close(); waitClosed()
      XCUIDevice.shared.orientation = .portrait
      need(app.buttons["tabs"])
      shot("pad-ecke-hoch" + tag)
      app.buttons["tabs"].tap()
      need(app.buttons["neuer-tab"])
      shot("pad-ecke-hoch-tabs" + tag)
      close(); waitClosed()
      menu("Einstellungen")
      reach(app.buttons["Links"]).tap()
      shot("pad-ecke-einstellung" + tag)
      close(); waitClosed()
      XCTAssertLessThan(need(app.buttons["menue"]).frame.maxX, 480, "Leiste liegt nicht links")
      shot("pad-ecke-links" + tag)
      menu("Seite teilen")
      Thread.sleep(forTimeInterval: 2)
      XCTAssertEqual(app.state, .runningForeground, "Teilen beendet die App")
      shot("pad-ecke-teilen" + tag)
      app.terminate()
    }
  }

  func testPadTastatur() throws {
    try onPad(.landscapeLeft)
    start(["LUNERA_COUNT": "3"])
    need(app.buttons["suchfeld"])
    app.typeKey("l", modifierFlags: .command)
    need(app.textFields["adresse"])
    shot("pad-suche")
    app.typeKey("\u{1B}", modifierFlags: [])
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
    app.typeKey("\u{1B}", modifierFlags: [])
    need(text("beim Schließen verworfen"))
    shot("pad-privat")
    app.typeKey("w", modifierFlags: .command)
    need(text("Seite zwei"))
    menu("Seite teilen")
    Thread.sleep(forTimeInterval: 2)
    XCTAssertEqual(app.state, .runningForeground, "Teilen beendet die App")
    shot("pad-teilen")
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
