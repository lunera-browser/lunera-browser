import SwiftUI

struct SettingsScreen: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  @Environment(\.glassStop) private var glassStop
  @Environment(\.accessibilityReduceMotion) private var still
  @State private var asking = false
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
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 3), spacing: 8) {
              ForEach(Tint.allCases, id: \.self) { swatch($0) }
            }
            if s.tint == .eigene {
              ColorPicker(selection: own, supportsOpacity: false) {
                Text(s.t("Eigene Farbe", "Custom color")).typo(.body).foregroundStyle(p.text)
              }
              .frame(minHeight: 44)
            }
            label(s.t("Hintergrund der Startseite", "Start page background")).padding(.top, 8)
            Segments(options: backdrops, value: $s.backdrop)
            if GlassMode.on {
              if let glassStop { GlassHint(stop: glassStop).padding(.top, 8) } else { GlassSlider().padding(.top, 8) }
            }
          }
          #if !targetEnvironment(macCatalyst)
          if Pad.on {
            group(s.t("Aufteilung", "Layout")) { PadChoice() }
          } else {
            group(s.t("Leiste unten", "Bottom bar")) { BarChoice() }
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
            Segments(options: [(.auto, s.t("Automatisch", "Automatic")), (.de, "Deutsch"), (.en, "English")], value: $s.lang)
          }
          group(s.t("Textgröße auf Webseiten", "Text size on web pages")) {
            Segments(options: [(.small, s.t("Klein", "Small")), (.normal, "Normal"), (.large, s.t("Groß", "Large")), (.larger, s.t("Größer", "Larger"))],
                     value: Binding<PageText>(get: { s.pageText }, set: { s.pageText = $0; browser.applyPageText() }))
          }
          group(s.t("Suche", "Search")) {
            Menu {
              Picker(s.t("Suchmaschine", "Search engine"), selection: $s.engine) {
                ForEach(Engine.allCases, id: \.self) { Text($0.name).tag($0) }
              }
            } label: {
              HStack(spacing: 8) {
                Text(s.t("Suchmaschine", "Search engine")).foregroundStyle(p.text)
                Spacer(minLength: 8)
                Text(s.engine.name).foregroundStyle(p.text2)
                Icon("chevronRight", size: 16).foregroundStyle(p.text2)
              }
              .typo(.body).frame(minHeight: 44).contentShape(Rectangle())
            }
            .accessibilityIdentifier("suchmaschine")
          }
          group(s.t("Werbeblocker", "Ad blocker")) {
            BlockerRows(blocker: browser.blocker)
          }
          group(s.t("Browserdaten", "Browsing data")) {
            Button { asking = true } label: {
              Text(cleared ? s.t("Gelöscht", "Deleted") : s.t("Verlauf, Cookies und Cache löschen …", "Delete history, cookies and cache …"))
                .typo(.body, .medium).foregroundStyle(cleared ? p.text2 : glassy ? GlassTint.danger(p) : p.danger)
                .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading).contentShape(Rectangle())
            }
            .buttonStyle(Press()).disabled(cleared)
            .alert(s.t("Browserdaten löschen?", "Delete browsing data?"), isPresented: $asking) {
              Button(s.t("Abbrechen", "Cancel"), role: .cancel) {}
              Button(s.t("Löschen", "Delete"), role: .destructive) { browser.clearData { cleared = true } }
            } message: {
              Text(s.t("Du wirst auf Webseiten abgemeldet. Lesezeichen, Tabs und Spaces bleiben.", "You will be signed out of websites. Bookmarks, tabs and spaces stay."))
            }
          }
          HStack(spacing: 8) {
            Curve(size: 20)
            Text("Lunera " + (Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "")).typo(.meta).foregroundStyle(p.text2)
          }
        }
        .padding(.horizontal, 16).padding(.top, 8).padding(.bottom, 32)
        // Die Zeile fuer die eigene Farbe schiebt alles darunter weich weiter.
        .animation(still ? nil : .easeOut(duration: 0.17), value: s.tint == .eigene)
      }
    }
    .modifier(SheetSurface(cover: .sheet, tall: true))
  }

  private var backdrops: [(Backdrop, String)] {
    var all: [(Backdrop, String)] = [(.waves, s.t("Wellen", "Waves")), (.stars, s.t("Sterne", "Stars")), (.plain, s.t("Schlicht", "Plain"))]
    if !Pad.on { all.insert((.stripes, s.t("Streifen", "Stripes")), at: 0) }
    return all
  }

  private var own: Binding<Color> {
    Binding(get: { Color(uiColor: RGBA(hex: UInt32(clamping: s.ownColor)).ui) }, set: { v in
      var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
      guard UIColor(v).getRed(&r, green: &g, blue: &b, alpha: &a) else { return }
      func n(_ x: CGFloat) -> Int { Int((max(0, min(1, x)) * 255).rounded()) }
      s.ownColor = n(r) << 16 | n(g) << 8 | n(b)
    })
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
      VStack(spacing: 6) {
        HStack(spacing: 0) { q.bg; q.strong; q.accent }
          .frame(height: 40)
          .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
          .padding(4)
          .overlay { if on { RoundedRectangle(cornerRadius: 11, style: .continuous).stroke(p.text2, lineWidth: 2) } }
        Text(name).typo(.meta).foregroundStyle(p.text).lineLimit(1).minimumScaleFactor(0.8)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(name)
    .accessibilityAddTraits(on ? .isSelected : [])
  }
}

// Leisten werden bis ganz rechts klarer. Boegen, Menue und Tab-Uebersicht nur bis zur Vorgabe, sonst waere die Schrift nicht mehr sicher lesbar.
private struct GlassSlider: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy

  private var value: String { s.glass > 0 ? "\(Int((s.glass * 100).rounded())) %" : s.t("Aus", "Off") }

  // Fuenferschritte. Mit step zeichnet iOS 26 Striche unter den Regler.
  private var place: Binding<Double> {
    Binding(get: { s.glass }, set: { v in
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
      Slider(value: place, in: 0...1)
        .tint(glassy ? GlassTint.accent(p) : p.accent)
        .frame(minHeight: 44)
        .accessibilityLabel("Liquid Glass")
        .accessibilityValue(value)
        .accessibilityIdentifier("glas")
    }
  }
}

// Das Geraet zeigt mit diesen Schaltern in keiner App Glas. Ein Regler taete hier nichts.
private struct GlassHint: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  let stop: GlassMode.Stop

  private var cause: String {
    stop == .clear ? s.t("„Transparenz reduzieren“", "Reduce Transparency") : s.t("„Kontrast erhöhen“", "Increase Contrast")
  }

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
    Toggle(isOn: Binding(get: { value.wrappedValue }, set: { v in
      value.wrappedValue = v
      browser.refreshBlocker(reload: true)
    })) {
      Text(title).typo(.body).foregroundStyle(p.text)
    }
    .tint(glassy ? GlassTint.accent(p) : p.accent)
    .padding(.trailing, 2)
    .frame(minHeight: 44)
  }
}
