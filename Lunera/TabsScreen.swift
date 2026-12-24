import Combine
import SwiftUI
import UIKit

// Steht immer oben neben dem Schliessen. Schaltet Inkognito ein und aus, offene private Tabs warten solange.
struct PrivateButton: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.accessibilityReduceMotion) private var still
  let done: () -> Void

  private var label: String {
    if browser.isPrivate { return s.t("Private Tabs verlassen", "Leave private tabs") }
    return browser.hasPrivate ? s.t("Private Tabs zeigen", "Show private tabs") : s.t("Neuer privater Tab", "New private tab")
  }

  var body: some View {
    IconButton("mask", label) {
      if browser.isPrivate || browser.hasPrivate {
        withAnimation(Snap.motion(still)) { browser.togglePrivate() }
      } else {
        browser.newPrivateTab()
        done()
      }
    }
    .accessibilityAddTraits(browser.isPrivate ? .isSelected : [])
    .accessibilityIdentifier("neuer-privater-tab")
    .contextMenu {
      if browser.hasPrivate {
        Button(s.t("Private Tabs schließen", "Close private tabs"), role: .destructive) { browser.closePrivate() }
      }
    }
  }
}

struct TabsScreen: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.dismiss) private var dismiss
  @Environment(\.panelClose) private var panelClose
  @Environment(\.corner) private var corner
  @Environment(\.dynamicTypeSize) private var typeSize
  @Environment(\.barSize) private var size
  @Environment(\.glassy) private var glassy
  @State private var editing: Space?
  @State private var history = false
  @State private var picked = false
  var leave: (() -> Void)?

  private var title: String {
    let n = browser.spaceTabs.count
    if browser.isPrivate { return n == 1 ? s.t("1 privater Tab", "1 private tab") : s.t("\(n) private Tabs", "\(n) private tabs") }
    return n == 1 ? s.t("1 Tab", "1 tab") : s.t("\(n) Tabs", "\(n) tabs")
  }

  private func finish() {
    if let c = panelClose ?? leave { c() } else { dismiss() }
  }

  private func open(_ t: Tab) {
    browser.show(t)
    finish()
  }

  var body: some View {
    Group {
      if panelClose != nil {
        // In der Ecke ist die ganze Flaeche schon Glas.
        VStack(spacing: 0) {
          SheetHeader(title: title, leave: leave) { actions }
            .padding(corner == .left ? .trailing : .leading, 28)
            .padding(.top, 8)
          if glassy {
            tabs
            foot
          } else {
            tabs.safeAreaInset(edge: .bottom, spacing: 0) { foot }
          }
        }
      } else if GlassMode.on {
        // Kopf und Fuss schweben, die Tabs laufen darunter durch.
        tabs
          .safeAreaInset(edge: .top, spacing: 0) {
            SheetHeader(title: title, height: 48, round: false, leave: leave) { actions }
              .floating()
              .modifier(WindowCorner())
              .padding(.horizontal, 8).padding(.vertical, 4)
              .background { shade }
          }
          .safeAreaInset(edge: .bottom, spacing: 0) { foot }
          .environment(\.glassCover, .bar)
      } else {
        VStack(spacing: 0) {
          SheetHeader(title: title, round: false, leave: leave) { actions }.modifier(WindowCorner())
          tabs.safeAreaInset(edge: .bottom, spacing: 0) { foot }
        }
      }
    }
    .background { if panelClose == nil || !glassy { p.bg.ignoresSafeArea() } }
    .background {
      Color.clear.sheet(isPresented: $history, onDismiss: {
        if picked {
          picked = false
          finish()
        }
      }) {
        LibraryScreen(start: .history, opened: { picked = true })
          .data(browser).environment(\.palette, p).environment(\.panelClose, nil).tint(p.accent)
      }
    }
    .sheet(item: $editing) { sp in
      SpaceEditor(space: sp).data(browser).environment(\.palette, p).environment(\.panelClose, nil).tint(p.accent)
    }
  }

  @ViewBuilder
  private var actions: some View {
    IconButton("history", s.t("Verlauf zeigen", "Show history")) { history = true }
      .accessibilityIdentifier("verlauf")
    PrivateButton(done: finish)
  }

  // Grund hinter der Uhrzeit. Faengt auch Beruehrungen neben den Knoepfen ab, dahinter liegen Tabs.
  private var shade: some View {
    let stops: [Gradient.Stop] = [.init(color: p.bg, location: 0.5), .init(color: p.bg.opacity(0), location: 1)]
    return LinearGradient(stops: stops, startPoint: .top, endPoint: .bottom)
      .contentShape(Rectangle()).onTapGesture {}
      .accessibilityHidden(true)
      .ignoresSafeArea(edges: .top)
  }

  private var tabs: some View {
    ScrollViewReader { scroll in
      Group { if s.tabLook == .images { grid } else { list } }
        .onAppear { if let c = browser.current { scroll.scrollTo(c.id, anchor: .center) } }
        .id(browser.spaceID)
    }
  }

  private var foot: some View {
    VStack(spacing: 0) {
      if browser.closed != nil { ClosedNotice().padding(.horizontal, 16).padding(.bottom, 8) }
      TabsBar(edit: { editing = $0 }, done: finish)
    }
  }

  private var list: some View {
    List {
      ForEach(browser.spaceTabs) { t in
        TabRow(tab: t, selected: t === browser.current, open: { open(t) }, close: { browser.close(t) })
        .id(t.id)
        .listRowInsets(EdgeInsets(top: 1, leading: 8, bottom: 1, trailing: 8))
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
      }
    }
    .listStyle(.plain)
    .scrollContentBackground(.hidden)
    .scrollBounceBehavior(.basedOnSize)
    .environment(\.defaultMinListRowHeight, 44)
  }

  // iPad ueber das ganze Fenster: groessere Karten.
  private var large: Bool { Pad.on && panelClose == nil && size.width >= 600 }

  private var grid: some View {
    let ring: Color? = glassy && panelClose != nil ? GlassTint.accent(p) : nil
    return ScrollView {
      LazyVGrid(columns: [GridItem(.adaptive(minimum: typeSize.isAccessibilitySize ? 280 : large ? 220 : 150), spacing: large ? 16 : 12)], spacing: large ? 16 : 12) {
        ForEach(browser.spaceTabs) { t in
          TabTile(tab: t, selected: t === browser.current, ring: ring, ratio: large || panelClose != nil ? 1.25 : 1.03, open: { open(t) }, close: { browser.close(t) })
          .id(t.id)
        }
      }
      .padding(.horizontal, 16).padding(.top, 4).padding(.bottom, 12)
      .background { Rolling() }
    }
    // Passt alles hinein, steht die Uebersicht fest.
    .scrollBounceBehavior(.basedOnSize)
  }
}

struct SpaceMark: View {
  @Environment(\.palette) private var p
  @Environment(\.glassCover) private var cover
  let space: Space, name: String

  static func color(_ key: String, _ p: Palette, side: Bool = false, cover: GlassTint? = nil) -> Color {
    guard let hex = Space.colors.first(where: { $0.key == key })?.hex else { return p.text }
    let c = pair(hex, p, side: side)
    return (cover?.ink(c, p, least: 3.05) ?? c).color
  }

  // Der farbige Teil im Zeichen, ohne eigene Farbe grau. Erkennbar ist es an den Linien in Textfarbe, deshalb bleibt er kraeftig.
  static func tint(_ key: String, _ p: Palette) -> Color {
    guard let hex = Space.colors.first(where: { $0.key == key })?.hex else { return p.text2 }
    let raw = RGBA(hex: hex), flat = [p.bgPair, p.strongPair, p.surfacePair, p.fieldPair]
    return Pair(raw.readable(on: flat.map(\.light), towards: p.textPair.light, least: 3.05),
                raw.readable(on: flat.map(\.dark), towards: p.textPair.dark, least: 3.05)).color
  }

  // Lesbar auf allen Flaechen und auf dem Glas der Leiste.
  static func pair(_ hex: UInt32, _ p: Palette, side: Bool = false) -> Pair {
    let raw = RGBA(hex: hex)
    let light = [p.bgPair.light, p.strongPair.light] + BarTint.grounds(p, dark: false, side: side)
    let dark = [p.bgPair.dark, p.strongPair.dark] + BarTint.grounds(p, dark: true, side: side)
    return Pair(raw.readable(on: light, towards: p.textPair.light, least: 3.05),
                raw.readable(on: dark, towards: p.textPair.dark, least: 3.05))
  }

  var body: some View {
    Group {
      if IconData.space[space.icon] != nil {
        Icon(space: space.icon, tint: Self.tint(space.color, p)).foregroundStyle(p.text)
      } else {
        Text(name.prefix(1).uppercased()).typo(.title, .semibold).foregroundStyle(Self.color(space.color, p, side: Pad.on, cover: cover))
      }
    }
  }
}

// Merkt sich, ob gerade gewischt oder gescrollt wird, damit das Loslassen keinen Tab oeffnet.
final class Swipe {
  // Zuletzt mit dem Finger gescrollt, gilt fuer alle Karten. Ein sehr schneller Wisch kommt sonst als Tippen an.
  static var rolled = Date.distantPast
  var on = false, last = Date.distantPast
  var busy: Bool { on || Date().timeIntervalSince(max(last, Swipe.rolled)) < 0.3 }
}

// Liegt hinter den Karten und merkt, wenn der Finger sie scrollt. Rutschen sie von selbst nach, bleibt alles bedienbar.
struct Rolling: UIViewRepresentable {
  final class Probe: UIView {
    private var watch: AnyCancellable?

    override func didMoveToWindow() {
      super.didMoveToWindow()
      watch = nil
      guard window != nil else { return }
      var v = superview
      while let now = v, !(now is UIScrollView) { v = now.superview }
      guard let scroll = v as? UIScrollView else { return }
      watch = scroll.publisher(for: \.contentOffset).dropFirst().sink { [weak scroll] _ in
        if let scroll, scroll.isDragging { Swipe.rolled = Date() }
      }
    }
  }

  func makeUIView(context: Context) -> Probe {
    let v = Probe()
    v.isUserInteractionEnabled = false
    return v
  }

  func updateUIView(_ v: Probe, context: Context) {}
}

// Nach links wischen schliesst den Tab, ein kurzer Wisch reicht. Karte oder Zeile folgt dem Finger und fliegt hinaus.
struct SwipeAway: ViewModifier {
  @Environment(\.accessibilityReduceMotion) private var still
  @GestureState(resetTransaction: Transaction(animation: .spring(response: 0.28, dampingFraction: 0.86))) private var pull: CGFloat = 0
  @State private var thrown: CGFloat = 0
  let swipe: Swipe, close: () -> Void

  private static let enough: CGFloat = 44, flick: CGFloat = 110

  // Nur nach links und deutlich waagerecht, sonst wird gescrollt.
  private static func left(_ v: DragGesture.Value) -> Bool { v.translation.width < 0 && abs(v.translation.width) > abs(v.translation.height) * 1.5 }

  func body(content: Content) -> some View {
    let shift: CGFloat = pull + thrown
    content
      .opacity(max(0, 1 + Double(shift) / 260))
      .offset(x: still ? 0 : shift)
      .simultaneousGesture(away)
      .onChange(of: pull) { v in
        swipe.on = v != 0
        swipe.last = Date()
      }
      .onAppear { thrown = 0 }
      .zIndex(shift == 0 ? 0 : 1)
  }

  private var away: some Gesture {
    // Auf dem Bildschirm gemessen, denn beim Scrollen wandert die Karte mit dem Finger mit.
    DragGesture(minimumDistance: 12, coordinateSpace: .global)
      .updating($pull) { v, state, _ in if state != 0 || Self.left(v) { state = min(-0.1, v.translation.width) } }
      .onChanged { _ in swipe.last = Date() }
      .onEnded { v in
        swipe.last = Date()
        guard thrown == 0, Self.left(v), v.translation.width < -Self.enough || v.predictedEndTranslation.width < -Self.flick else { return }
        if still { return close() }
        withAnimation(.easeOut(duration: 0.14)) { thrown = -260 }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.12) { withAnimation(.easeOut(duration: 0.18)) { close() } }
      }
  }
}

struct TabRow: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  let selected: Bool
  let open: () -> Void, close: () -> Void
  @State private var swipe = Swipe()

  private var title: String { tab.url == nil ? s.t("Startseite", "Start page") : Address.title(tab.title, tab.url) }

  var body: some View {
    HStack(spacing: 0) {
      Button { if !swipe.busy { open() } } label: {
        HStack(spacing: 0) {
          SiteRow(url: tab.url, title: title, detail: Address.display(tab.url))
          if tab.sounding { SoundMark() }
        }
      }
      .buttonStyle(.plain)
      .accessibilityValue(tab.sounding ? s.t("Spielt Ton", "Playing sound") : "")
      .accessibilityAddTraits(selected ? .isSelected : [])
      Button { if !swipe.busy { close() } } label: {
        Icon("x", size: 18).foregroundStyle(p.text2).frame(width: 44, height: 44).contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityLabel(s.t("Tab schließen", "Close tab"))
    }
    .background(selected ? p.strong : .clear, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
    .modifier(TabActions(tab: tab))
    .modifier(SwipeAway(swipe: swipe, close: close))
  }
}

struct SoundMark: View {
  @Environment(\.palette) private var p

  var body: some View { Icon("sound", size: 18).foregroundStyle(p.text2).accessibilityHidden(true) }
}

struct TabTile: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @EnvironmentObject private var previews: Previews
  @Environment(\.palette) private var p
  @State private var swipe = Swipe()
  @ObservedObject var tab: Tab
  let selected: Bool
  var head: Color?, ring: Color?
  var ratio: CGFloat = 1.03
  let open: () -> Void, close: () -> Void

  private var title: String { tab.url == nil ? s.t("Startseite", "Start page") : Address.title(tab.title, tab.url) }

  private var image: UIImage? { tab.url == nil || tab.failure != nil ? nil : previews.image(for: tab.id) }

  var body: some View {
    Button { if !swipe.busy { open() } } label: {
      VStack(spacing: 0) {
        HStack(spacing: 8) {
          Text(title).typo(.body, .semibold).foregroundStyle(p.text).lineLimit(1)
          if tab.sounding { SoundMark() }
        }
        .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
        .padding(.leading, 14).padding(.trailing, 44)
        picture
      }
      .background(head ?? p.surface)
      .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel([title, Address.display(tab.url)].filter { !$0.isEmpty }.joined(separator: ", "))
    .accessibilityValue(tab.sounding ? s.t("Spielt Ton", "Playing sound") : "")
    .accessibilityAddTraits(selected ? .isSelected : [])
    .overlay(alignment: .topTrailing) {
      Button { if !swipe.busy { close() } } label: {
        Icon("x", size: 18).foregroundStyle(p.text2).frame(width: 44, height: 44).contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityLabel(s.t("Tab schließen", "Close tab"))
    }
    .overlay {
      if selected {
        RoundedRectangle(cornerRadius: 22, style: .continuous).stroke(ring ?? p.accent, lineWidth: 2.5)
          .padding(-1.5).allowsHitTesting(false)
      }
    }
    .modifier(TabActions(tab: tab))
    .modifier(SwipeAway(swipe: swipe, close: close))
  }

  private var picture: some View {
    Color.clear
      .aspectRatio(ratio, contentMode: .fit)
      .overlay(alignment: .top) {
        if let image { Image(uiImage: image).resizable().aspectRatio(contentMode: .fill).allowsHitTesting(false) }
      }
      .overlay { if image == nil { SiteIcon(url: tab.url, size: 32) } }
      .background(p.strong)
      .clipped()
  }
}

struct TabActions: ViewModifier {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @ObservedObject var tab: Tab
  // Nur wo nicht jede Zeile ein Kreuz zeigt.
  var close: (() -> Void)?

  func body(content: Content) -> some View {
    content
      .contextMenu {
        if let close { Button(s.t("Tab schließen", "Close tab"), action: close) }
        if browser.spaces.count > 1, !tab.isPrivate {
          Menu(s.t("In Space verschieben", "Move to space")) {
            ForEach(browser.spaces.filter { $0.id != tab.space }) { sp in
              Button(browser.name(sp)) { browser.move(tab, to: sp.id) }
            }
          }
        }
        if browser.spaceTabs.count > 1 {
          Button(s.t("Andere Tabs schließen", "Close other tabs"), role: .destructive) { browser.closeOthers(than: tab) }
        }
      }
  }
}

// Rueckfrage vor dem Loeschen, im Editor und nach langem Halten.
struct DeleteSpace: ViewModifier {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Binding var space: Space?
  var gone: () -> Void = {}

  func body(content: Content) -> some View {
    content.alert(s.t("Space löschen?", "Delete space?"), isPresented: Binding(get: { space != nil }, set: { if !$0 { space = nil } }), presenting: space) { sp in
      Button(s.t("Abbrechen", "Cancel"), role: .cancel) {}
      Button(s.t("Löschen", "Delete"), role: .destructive) {
        browser.delete(sp)
        gone()
      }
    } message: { sp in
      Text(note(sp))
    }
  }

  private func note(_ sp: Space) -> String {
    let from = browser.spaces.first { $0.id == sp.id }.map { browser.name($0) } ?? "", to = browser.neighbour(of: sp).map { browser.name($0) } ?? ""
    return s.t("Die Tabs aus „\(from)“ bleiben offen und wandern nach „\(to)“.", "The tabs in “\(from)” stay open and move to “\(to)”.")
      + (sp.profile == nil ? "" : s.t(" Anmeldungen und Cookies dieses Space werden gelöscht.", " Sign-ins and cookies of this space are deleted."))
  }
}

struct SpaceEditor: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.dismiss) private var dismiss
  @Environment(\.glassy) private var glassy
  @State var space: Space
  @State private var name = ""
  @State private var doomed: Space?
  // Beim Oeffnen gemerkt, sonst springt der Titel beim Sichern und Loeschen.
  @State private var exists = false

  init(space: Space) { _space = State(initialValue: space) }

  private var trimmed: String { String(name.trimmingCharacters(in: .whitespacesAndNewlines).prefix(60)) }
  private var isHome: Bool { space.id == Space.homeID }
  private var blocked: Bool { trimmed.isEmpty && !isHome }

  var body: some View {
    VStack(spacing: 0) {
      SheetHeader(title: exists ? s.t("Space bearbeiten", "Edit space") : s.t("Neuer Space", "New space"))
      ScrollView {
        VStack(alignment: .leading, spacing: 20) {
          TextField("", text: $name, prompt: Text(isHome ? s.t("Persönlich", "Personal") : s.t("Zum Beispiel Arbeit", "For example Work")).foregroundColor(glassy ? p.text2 : p.text3))
            .typo(.body).foregroundStyle(p.text)
            .padding(.horizontal, 12).frame(minHeight: 46)
            .pane(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .accessibilityLabel(s.t("Name", "Name")).accessibilityIdentifier("space-name")
          section(s.t("Symbol", "Icon")) {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 4) {
              choice(on: space.icon.isEmpty, s.t("Anfangsbuchstabe", "First letter")) { space.icon = "" } content: {
                Text((trimmed.isEmpty ? "S" : String(trimmed.prefix(1))).uppercased()).typo(.title, .semibold)
              }
              ForEach(IconData.spaceOrder, id: \.self) { k in
                let n = Space.iconNames[k] ?? (k, k)
                choice(on: space.icon == k, s.word(n.0, n.1)) { space.icon = k } content: { Icon(space: k, tint: SpaceMark.tint(space.color, p)) }
              }
            }
          }
          section(s.t("Farbe", "Color")) {
            HStack(spacing: 4) {
              dot("", s.t("Farbe des Designs", "Design color"))
              ForEach(Space.colors.indices, id: \.self) { i in
                let c = Space.colors[i]
                dot(c.key, s.word(c.de, c.en))
              }
            }
          }
          if !exists, Browser.canSplit {
            Toggle(isOn: Binding(get: { space.profile != nil }, set: { space.profile = $0 ? UUID() : nil })) {
              VStack(alignment: .leading, spacing: 2) {
                Text(s.t("Eigenes Profil", "Own profile")).typo(.body).foregroundStyle(p.text)
                Text(s.t("Eigene Cookies und Anmeldungen für diesen Space", "Separate cookies and sign-ins for this space")).typo(.meta).foregroundStyle(p.text2)
              }
            }
            .tint(glassy ? GlassTint.accent(p) : p.accent).padding(.trailing, 2).frame(minHeight: 44)
            .accessibilityIdentifier("eigenes-profil")
          }
          Button {
            space.name = trimmed
            browser.save(space)
            dismiss()
          } label: {
            MainLabel(text: exists ? s.t("Speichern", "Save") : s.t("Erstellen", "Create"), blocked: blocked)
          }
          .buttonStyle(Filled())
          .disabled(blocked)
          .accessibilityIdentifier("space-sichern")
          if exists, browser.spaces.count > 1 {
            Button { doomed = space } label: {
              Text(s.t("Space löschen …", "Delete space …")).typo(.body, .medium).foregroundStyle(glassy ? GlassTint.danger(p) : p.danger)
                .frame(maxWidth: .infinity, minHeight: 44).contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .modifier(DeleteSpace(space: $doomed, gone: { dismiss() }))
          }
        }
        .padding(.horizontal, 16).padding(.bottom, 24)
      }
    }
    .modifier(SheetSurface(cover: .sheet, tall: true))
    .onAppear {
      name = space.name
      exists = browser.spaces.contains { $0.id == space.id }
    }
  }

  private func section<C: View>(_ title: String, @ViewBuilder content: () -> C) -> some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(title).typo(.meta, .semibold).foregroundStyle(p.text2)
      content()
    }
  }

  private func choice<C: View>(on: Bool, _ label: String, action: @escaping () -> Void, @ViewBuilder content: () -> C) -> some View {
    Button(action: action) {
      content()
        .foregroundStyle(on ? p.text : p.text2)
        .frame(maxWidth: .infinity, minHeight: 44)
        .background(on ? p.accent.opacity(0.2) : .clear, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(label)
    .accessibilityAddTraits(on ? .isSelected : [])
  }

  private func dot(_ key: String, _ label: String) -> some View {
    let on = space.color == key
    return Button { space.color = key } label: {
      Circle().fill(key.isEmpty ? (glassy ? GlassTint.accent(p) : p.accent) : SpaceMark.color(key, p)).frame(width: 26, height: 26)
        .padding(4)
        .overlay { if on { Circle().stroke(p.text, lineWidth: 2) } }
        .frame(maxWidth: .infinity, minHeight: 44)
        .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(label)
    .accessibilityAddTraits(on ? .isSelected : [])
  }
}
