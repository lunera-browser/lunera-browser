import SwiftUI

struct SettingsScreen: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @EnvironmentObject private var news: News
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  @Environment(\.dismiss) private var dismiss
  @Environment(\.accessibilityReduceTransparency) private var solid
  @Environment(\.accessibilityReduceMotion) private var still
  @State private var clearing = false
  @State private var cleared = false

  var body: some View {
    VStack(spacing: 0) {
      SheetHeader(title: s.t("Einstellungen", "Settings"))
      ScrollView {
        VStack(alignment: .leading, spacing: 32) {
          group(s.t("Design", "Design")) {
            label(s.t("Hell oder dunkel", "Light or dark"))
            Segments(options: [(.auto, s.t("Automatisch", "Automatic")), (.light, s.t("Hell", "Light")), (.dark, s.t("Dunkel", "Dark"))], value: $s.look)
            label(s.t("Farbton", "Color")).padding(.top, 8)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 90), spacing: 8)], spacing: 8) {
              ForEach(Tint.allCases, id: \.self) { swatch($0) }
            }
            if s.tint == .eigene { OwnColors() }
            label(s.t("Hintergrund der Startseite", "Start page background")).padding(.top, 8)
            Segments(options: backdrops, value: $s.backdrop)
            if GlassMode.on {
              if solid { GlassHint().padding(.top, 8) } else { GlassSlider().padding(.top, 8) }
            }
          }
          #if !targetEnvironment(macCatalyst)
          if Pad.on {
            group(s.t("Aufteilung", "Layout")) { PadChoice() }
          } else {
            group(s.t("Leiste unten", "Bottom bar")) {
              BarChoice()
              label(s.t("Adresse", "Address")).padding(.top, 8)
              Segments(options: [(false, s.t("Unten", "Bottom")), (true, s.t("Oben", "Top"))], value: $s.addressTop)
              SwitchRow(title: s.t("Leisten beim Lesen ausblenden", "Hide bars while reading"),
                        hint: s.t("Beim Zurückwischen sind sie wieder da", "They return when you scroll back"), on: $s.hideBars)
                .padding(.top, 8)
            }
          }
          group(s.t("Tab-Übersicht", "Tab overview")) {
            Segments(options: [(.images, s.t("Bilder", "Images")), (.list, s.t("Liste", "List"))],
                     value: Binding<TabLook>(get: { s.tabLook }, set: { v in
                       s.tabLook = v
                       if v == .list { browser.previews.clear() }
                     }))
          }
          #endif
          group(s.t("Sprache", "Language")) {
            ChoiceRow(title: s.t("Sprache", "Language"), options: langs, value: $s.lang)
              .accessibilityIdentifier("sprache")
          }
          group(s.t("Textgröße auf Webseiten", "Text size on web pages")) {
            Segments(options: [(.small, s.t("Klein", "Small")), (.normal, s.t("Normal", "Normal")), (.large, s.t("Groß", "Large")), (.larger, s.t("Größer", "Larger"))],
                     value: Binding<PageText>(get: { s.pageText }, set: { s.pageText = $0; browser.applyPageText() }))
          }
          group(s.t("Suche", "Search")) {
            ChoiceRow(title: s.t("Suchmaschine", "Search engine"), options: engines, value: $s.engine)
              .accessibilityIdentifier("suchmaschine")
            if s.engine.tips("") != nil {
              SwitchRow(title: s.t("Suchvorschläge", "Search suggestions"),
                        hint: s.t("Was du tippst, geht dafür an deine Suchmaschine. In privaten Tabs nie.", "What you type is sent to your search engine. Never in private tabs."),
                        on: $s.suggest)
            }
          }
          group(s.t("Werbeblocker", "Ad blocker")) {
            BlockerRows(blocker: browser.blocker)
          }
          group(s.t("Sicherheit", "Security")) {
            SwitchRow(title: s.t("Vor gefährlichen Seiten warnen", "Warn about dangerous sites"),
                      hint: s.t("Prüft Adressen nur auf dem Gerät. Die Liste wird höchstens einmal am Tag geladen.", "Checks addresses on this device only. The list is downloaded at most once a day."),
                      on: $s.warn)
          }
          group(s.t("Browserdaten", "Browsing data")) {
            Button { clearing = true } label: {
              Text(s.t("Browserdaten löschen", "Clear browsing data"))
                .typo(.body, .medium).foregroundStyle(glassy ? GlassTint.danger(p) : p.danger)
                .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading).contentShape(Rectangle())
            }
            .buttonStyle(Press())
            .accessibilityIdentifier("daten-loeschen")
            if cleared { label(s.t("Browserdaten gelöscht", "Browsing data cleared")) }
          }
          about
        }
        .padding(.horizontal, 16).padding(.top, 8).padding(.bottom, 32)
        // Die Zeile fuer die eigene Farbe schiebt alles darunter weich weiter.
        .animation(still ? nil : .easeOut(duration: 0.17), value: s.tint == .eigene ? s.ownColors.count : 0)
      }
    }
    .modifier(SheetSurface(cover: .sheet, tall: true))
    .sheet(isPresented: $clearing) {
      ClearSheet { cleared = true }.data(browser).environment(\.palette, p.over(home: false)).tint(p.accent)
    }
  }

  private var about: some View {
    let version: String = "Lunera " + News.own
    return VStack(alignment: .leading, spacing: 4) {
      HStack(spacing: 8) {
        Curve(size: 32)
        Text(version).typo(.body, .semibold).foregroundStyle(p.text)
      }
      .padding(.bottom, 4)
      .accessibilityElement(children: .combine)
      label(s.t("Technik: \("WebKit")", "Engine: \("WebKit")"))
      label(s.t("Werbeblocker: \(s.t("eigene Liste", "own list"))", "Ad blocker: \(s.t("eigene Liste", "own list"))"))
      label(s.t("Liste gefährlicher Seiten: \("HaGeZi, GPLv3")", "List of dangerous sites: \("HaGeZi, GPLv3")"))
      if let v = news.version {
        HStack(spacing: 8) {
          Text(s.t("Lunera \(v) ist verfügbar", "Lunera \(v) is available")).typo(.body).foregroundStyle(p.text)
          Spacer(minLength: 8)
          Button {
            browser.newTab(News.page)
            dismiss()
          } label: {
            Text(s.t("Ansehen", "View")).typo(.body, .semibold).foregroundStyle(p.text).padding(.horizontal, 12).frame(minHeight: 44).contentShape(Rectangle())
          }
          .buttonStyle(Press())
        }
        .accessibilityIdentifier("neue-fassung")
      }
      SwitchRow(title: s.t("Einmal am Tag nach einer neuen Version sehen", "Check for a new version once a day"), on: $s.news)
        .padding(.top, 4)
    }
  }

  private var langs: [(Lang, String)] {
    var all: [(Lang, String)] = []
    for l in Lang.allCases { all.append((l, l == .auto ? s.t("Automatisch", "Automatic") : l.name)) }
    return all
  }

  private var engines: [(Engine, String)] {
    var all: [(Engine, String)] = []
    for e in Engine.offered(s.engine) { all.append((e, e.name)) }
    return all
  }

  private var backdrops: [(Backdrop, String)] {
    [(.stripes, s.t("Streifen", "Stripes")), (.stars, s.t("Sterne", "Stars")), (.waves, s.t("Wellen", "Waves")), (.plain, s.t("Schlicht", "Plain"))]
  }

  private func group<C: View>(_ title: String, @ViewBuilder content: () -> C) -> some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(title).typo(.title, .semibold).foregroundStyle(p.text).accessibilityAddTraits(.isHeader)
      content()
    }
  }

  private func label(_ t: String) -> some View { Text(t).typo(.meta).foregroundStyle(p.text2) }

  private func swatch(_ t: Tint) -> some View {
    let q = Palette.of(t), on = s.tint == t, name = s.word(t.names.0, t.names.1)
    return Button { s.tint = t } label: {
      VStack(alignment: .leading, spacing: 4) {
        TintCard(palette: q)
        Text(name).typo(.meta).foregroundStyle(on ? p.onChosen : p.text2).lineLimit(1).minimumScaleFactor(0.8).padding(.horizontal, 4)
      }
      .padding(4).padding(.bottom, 2)
      .background(on ? p.chosen : p.calm, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(name)
    .accessibilityAddTraits(on ? .isSelected : [])
  }
}

// Links der Ton in Hell, rechts in Dunkel, schraeg geteilt. Gilt unabhaengig davon, welches Aussehen gerade an ist.
private struct TintCard: View {
  let palette: Palette

  var body: some View {
    Color.clear.aspectRatio(86 / 60, contentMode: .fit)
      .overlay {
        GeometryReader { g in
          half(false, g.size)
          half(true, g.size).clipShape(Slant())
        }
      }
      .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
  }

  private func half(_ dark: Bool, _ size: CGSize) -> LinearGradient {
    func color(_ x: Pair) -> Color { Color(uiColor: x.value(dark: dark).ui) }
    if let end = palette.fadePair {
      let way = Ground.line(size)
      return LinearGradient(stops: [.init(color: color(palette.bgPair), location: 0.08), .init(color: color(end), location: 1)], startPoint: way.from, endPoint: way.to)
    }
    let own = palette.grounds.count > 1 ? palette.grounds : [palette.bgPair, palette.bgPair]
    return LinearGradient(colors: own.map { color($0) }, startPoint: .topLeading, endPoint: .bottomTrailing)
  }
}

private struct Slant: Shape {
  func path(in r: CGRect) -> Path {
    Path { c in
      c.move(to: CGPoint(x: r.minX + r.width * 0.62, y: r.minY))
      c.addLine(to: CGPoint(x: r.maxX, y: r.minY))
      c.addLine(to: CGPoint(x: r.maxX, y: r.maxY))
      c.addLine(to: CGPoint(x: r.minX + r.width * 0.38, y: r.maxY))
      c.closeSubpath()
    }
  }
}

// Leisten werden bis ganz rechts klarer. Boegen, Menue und Tab-Uebersicht nur bis zur Vorgabe, sonst waere die Schrift nicht mehr sicher lesbar.
private struct GlassSlider: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy

  private var value: String { s.glass > 0 ? "\(Int((s.glass * 100).rounded())) %" : s.t("Aus", "Off") }

  // Beim Ziehen gilt die genaue Stelle des Fingers. Bekaeme der Regler die gerundete zurueck, bliebe er hinter ihm zurueck.
  @State private var hand: Double?
  @State private var held = false

  // Fuenferschritte. Mit step zeichnet iOS 26 Striche unter den Regler.
  private var place: Binding<Double> {
    Binding(get: { hand ?? s.glass }, set: { v in
      if held { hand = v }
      let next = (v * 20).rounded() / 20
      if next != s.glass { s.glass = next }
    })
  }

  var body: some View {
    VStack(spacing: 0) {
      HStack {
        Text("Liquid Glass")
        Spacer(minLength: 8)
        Text(value)
      }
      .typo(.meta).foregroundStyle(p.text2)
      .accessibilityHidden(true)
      Slider(value: place, in: 0...1, onEditingChanged: { on in
        held = on
        if !on { hand = nil }
      })
        .tint(glassy ? GlassTint.accent(p) : p.accent)
        .frame(minHeight: 44)
        .accessibilityLabel("Liquid Glass")
        .accessibilityValue(value)
        .accessibilityIdentifier("glas")
      HStack {
        Text(s.t("Milchig", "Frosted"))
        Spacer(minLength: 8)
        Text(s.t("Durchsichtig", "Transparent"))
      }
      .typo(.meta).foregroundStyle(p.text2)
      .accessibilityHidden(true)
    }
  }
}

// Das Geraet zeigt mit diesem Schalter in keiner App Glas. Ein Regler taete hier nichts.
private struct GlassHint: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p

  private var cause: String { s.t("„Transparenz reduzieren“", "Reduce Transparency") }

  private var path: String {
    #if targetEnvironment(macCatalyst)
    return s.t("Systemeinstellungen › Bedienungshilfen › Anzeige", "System Settings › Accessibility › Display")
    #else
    return s.t("Einstellungen › Bedienungshilfen › Anzeige & Textgröße", "Settings › Accessibility › Display & Text Size")
    #endif
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 4) {
      HStack {
        Text("Liquid Glass")
        Spacer(minLength: 8)
        Text(s.t("Aus", "Off"))
      }
      .typo(.meta).foregroundStyle(p.text2)
      Text(s.t("\(cause) ist auf diesem Gerät an. Ausschalten unter \(path).", "\(cause) is on for this device. Turn it off in \(path)."))
        .typo(.body).foregroundStyle(p.text).fixedSize(horizontal: false, vertical: true)
    }
    .accessibilityElement(children: .combine)
    .accessibilityIdentifier("glas-hinweis")
  }
}

private struct BlockerRows: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  @ObservedObject var blocker: Blocker

  var body: some View {
    toggle(s.t("Werbung blockieren", "Block ads"), $s.blockAds)
    toggle(s.t("Tracker blockieren", "Block trackers"), $s.blockTrackers)
    if blocker.failed {
      Text(s.t("Der Werbeblocker konnte nicht geladen werden.", "The ad blocker could not be loaded.")).typo(.body).foregroundStyle(glassy ? GlassTint.danger(p) : p.danger)
    }
    if !s.allowedHosts.isEmpty {
      Text(s.t("Ausgeschaltet auf", "Turned off on")).typo(.meta).foregroundStyle(p.text2).padding(.top, 8)
      ForEach(s.allowedHosts, id: \.self) { h in
        HStack {
          Text(h).typo(.body).foregroundStyle(p.text).lineLimit(1).truncationMode(.head)
          Spacer(minLength: 8)
          IconButton("x", s.t("Ausnahme entfernen", "Remove exception")) {
            s.allowedHosts.removeAll { $0 == h }
            browser.refreshBlocker(reload: true)
          }
        }
      }
    }
  }

  private func toggle(_ title: String, _ value: Binding<Bool>) -> some View {
    SwitchRow(title: title, on: Binding(get: { value.wrappedValue }, set: { v in
      value.wrappedValue = v
      browser.refreshBlocker(reload: true)
    }))
  }
}

struct SwitchRow: View {
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  let title: String
  var hint: String?
  @Binding var on: Bool

  var body: some View {
    Toggle(isOn: $on) {
      VStack(alignment: .leading, spacing: 2) {
        Text(title).typo(.body).foregroundStyle(p.text)
        if let hint { Text(hint).typo(.meta).foregroundStyle(p.text2).fixedSize(horizontal: false, vertical: true) }
      }
    }
    .tint(glassy ? GlassTint.accent(p) : p.accent)
    .padding(.trailing, 2)
    .frame(minHeight: 44)
  }
}

// Zeile mit der Wahl rechts, fuer mehr Werte, als nebeneinander passen.
private struct ChoiceRow<T: Hashable>: View {
  @Environment(\.palette) private var p
  let title: String, options: [(T, String)]
  @Binding var value: T

  var body: some View {
    Menu {
      Picker(title, selection: $value) {
        ForEach(options, id: \.0) { Text($0.1).tag($0.0) }
      }
    } label: {
      HStack(spacing: 8) {
        Text(title).foregroundStyle(p.text)
        Spacer(minLength: 8)
        Text(options.first { $0.0 == value }?.1 ?? "").foregroundStyle(p.text2)
        Icon("chevronRight", size: 16).foregroundStyle(p.text2)
      }
      .typo(.body).frame(minHeight: 44).contentShape(Rectangle())
    }
  }
}

private struct OwnColors: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p

  private func color(_ i: Int) -> Binding<Color> {
    Binding(get: {
      let hex: Int = s.ownColors.indices.contains(i) ? s.ownColors[i] : Settings.ownStart
      return RGBA(hex: UInt32(clamping: hex)).color
    }, set: { v in
      var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
      guard s.ownColors.indices.contains(i), UIColor(v).getRed(&r, green: &g, blue: &b, alpha: &a) else { return }
      func n(_ x: CGFloat) -> Int { Int((max(0, min(1, x)) * 255).rounded()) }
      s.ownColors[i] = n(r) << 16 | n(g) << 8 | n(b)
    })
  }

  var body: some View {
    let many = s.ownColors.count > 1
    VStack(alignment: .leading, spacing: 0) {
      Text(s.t("Eigene Farben", "Your colors")).typo(.meta).foregroundStyle(p.text2).padding(.top, 8)
      ForEach(s.ownColors.indices, id: \.self) { i in
        HStack(spacing: 4) {
          ColorPicker(selection: color(i), supportsOpacity: false) {
            Text(s.t("Farbe \(i + 1)", "Color \(i + 1)")).typo(.body).foregroundStyle(p.text)
          }
          .frame(minHeight: 44)
          if many {
            IconButton("x", s.t("Farbe \(i + 1) entfernen", "Remove color \(i + 1)")) {
              if s.ownColors.count > 1, s.ownColors.indices.contains(i) { s.ownColors.remove(at: i) }
            }
          }
        }
      }
      if s.ownColors.count < Settings.ownLimit {
        Button { s.ownColors.append(s.ownColors.last ?? Settings.ownStart) } label: {
          HStack(spacing: 8) {
            Icon("plus", size: 18)
            Text(s.t("Farbe hinzufügen", "Add color")).typo(.body, .medium)
          }
          .foregroundStyle(p.text).frame(maxWidth: .infinity, minHeight: 44, alignment: .leading).contentShape(Rectangle())
        }
        .buttonStyle(Press())
        .accessibilityIdentifier("farbe-dazu")
      }
      Text(s.t("Ab zwei Farben entsteht ein Verlauf. Lunera dämpft die Farben, damit Text lesbar bleibt.",
               "Two or more colors form a gradient. Lunera mutes the colors so text stays readable."))
        .typo(.meta).foregroundStyle(p.text2).fixedSize(horizontal: false, vertical: true)
    }
  }
}

private struct ClearSheet: View {
  private enum Span: Hashable { case hour, today, week, all }

  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.dismiss) private var dismiss
  let done: () -> Void
  @State private var history = true
  @State private var cookies = true
  @State private var cache = true
  @State private var downloads = false
  @State private var span = Span.all
  @State private var busy = false

  private var what: Browser.Trash {
    var t: Browser.Trash = []
    if history { t.insert(.history) }
    if cookies { t.insert(.cookies) }
    if cache { t.insert(.cache) }
    if downloads { t.insert(.downloads) }
    return t
  }

  private var since: Date? {
    switch span {
    case .hour: return Date().addingTimeInterval(-3600)
    case .today: return Calendar.current.startOfDay(for: Date())
    case .week: return Date().addingTimeInterval(-7 * 86400)
    case .all: return nil
    }
  }

  var body: some View {
    let off = what.isEmpty || busy
    VStack(spacing: 0) {
      SheetHeader(title: s.t("Browserdaten löschen", "Clear browsing data"))
        .padding(.horizontal, 8).padding(.top, 16)
      ScrollView {
        VStack(alignment: .leading, spacing: 4) {
          Segments(options: [(.hour, s.t("1 Stunde", "1 hour")), (.today, s.t("Heute", "Today")), (.week, s.t("7 Tage", "7 days")), (.all, s.t("Alles", "All"))], value: $span)
            .padding(.bottom, 8)
          SwitchRow(title: s.t("Verlauf", "History"), on: $history)
          SwitchRow(title: s.t("Cookies und Websitedaten", "Cookies and site data"), on: $cookies)
          SwitchRow(title: s.t("Zwischenspeicher", "Cache"), on: $cache)
          SwitchRow(title: s.t("Liste der Downloads", "List of downloads"), on: $downloads)
          Text(s.t("Bei Cookies wirst du auf Websites abgemeldet. Dateien und Lesezeichen bleiben.", "Clearing cookies signs you out of websites. Files and bookmarks stay."))
            .typo(.meta).foregroundStyle(p.text2).fixedSize(horizontal: false, vertical: true)
          Button {
            busy = true
            browser.clear(what, since: since) {
              done()
              dismiss()
            }
          } label: {
            MainLabel(text: s.t("Löschen", "Delete"), blocked: off)
          }
          .buttonStyle(Filled()).disabled(off).padding(.top, 12)
          .accessibilityIdentifier("daten-los")
        }
        .padding(.horizontal, 24).padding(.top, 12).padding(.bottom, 24)
      }
    }
    .presentationDetents([.height(446), .top(GlassMode.on)])
    .modifier(SheetSurface(cover: .sheet))
  }
}
