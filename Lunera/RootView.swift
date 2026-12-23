import SwiftUI
import UIKit
import WebKit

enum Panel: String, Identifiable {
  case menu, history, bookmarks, downloads, settings
  var id: String { rawValue }
}

struct RootView: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @EnvironmentObject private var downloads: Downloads
  @State private var panel: Panel?
  @State private var next: Panel?
  @State private var showTabs = false
  @State private var searching = false

  var body: some View {
    let p = browser.palette
    ZStack {
      p.bg.ignoresSafeArea()
      if let tab = browser.current {
        TabScreen(tab: tab, search: { searching = true }, tabs: { browser.previews.capture(tab); showTabs = true }, menu: { panel = .menu })
          .accessibilityHidden(searching)
      }
      if searching, let tab = browser.current {
        SearchScreen(tab: tab, close: { searching = false }).transition(.opacity)
      }
    }
    .overlay(alignment: .bottom) { if !searching { notice } }
    .modifier(PrivateCover())
    .animation(.easeOut(duration: 0.15), value: searching)
    .environment(\.palette, p)
    .tint(p.accent)
    .fullScreenCover(isPresented: $showTabs) {
      TabsScreen().modifier(PrivateCover()).environment(\.palette, p).tint(p.accent)
    }
    .sheet(item: $panel, onDismiss: {
      if let n = next {
        next = nil
        panel = n
      }
    }) { which in
      Group {
        switch which {
        case .menu: MenuSheet(go: { next = $0; panel = nil })
        case .history: LibraryScreen(start: .history)
        case .bookmarks: LibraryScreen(start: .bookmarks)
        case .downloads: LibraryScreen(start: .downloads)
        case .settings: SettingsScreen()
        }
      }
      .environment(\.palette, p)
      .tint(p.accent)
    }
  }

  @ViewBuilder
  private var notice: some View {
    Group {
      if browser.closed != nil {
        ClosedNotice()
      } else if let n = downloads.notice {
        switch n {
        case .started(let name):
          NoticeBar(text: s.t("\(name) wird geladen", "Downloading \(name)"), action: s.t("Anzeigen", "Show")) {
            downloads.hideNotice()
            panel = .downloads
          }
        case .saved(let name):
          NoticeBar(text: s.t("Gespeichert in Dateien: \(name)", "Saved to Files: \(name)"), action: s.t("Öffnen", "Open")) { downloads.open(name) }
        case .failed: NoticeBar(text: s.t("Der Download ist fehlgeschlagen.", "The download failed."))
        }
      }
    }
    .padding(.horizontal, 16).padding(.bottom, 68)
  }
}

// Verdeckt private Tabs, bevor iOS das Bild fuer den App-Umschalter aufnimmt.
struct PrivateCover: ViewModifier {
  @EnvironmentObject private var browser: Browser
  @Environment(\.scenePhase) private var phase

  func body(content: Content) -> some View {
    content.overlay { if browser.isPrivate, phase != .active { browser.palette.bg.ignoresSafeArea() } }
  }
}

struct TabScreen: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  let search: () -> Void, tabs: () -> Void, menu: () -> Void

  var body: some View {
    Group {
      if GlassMode.on {
        ZStack(alignment: .bottom) {
          page(inset: 60).ignoresSafeArea(.container, edges: .bottom)
          glassBar
        }
      } else {
        VStack(spacing: 0) {
          page(inset: 0)
          bar
        }
      }
    }
    .ignoresSafeArea(.keyboard)
  }

  private func page(inset: CGFloat) -> some View {
    ZStack {
      WebHost(view: tab.url == nil ? nil : tab.view, inset: inset)
      if tab.url == nil {
        StartScreen(search: search)
      } else if let f = tab.failure {
        FailureScreen(tab: tab, failure: f).id(f.url)
      }
    }
  }

  private var glassBar: some View {
    GlassGroup {
      HStack(spacing: 8) {
        if tab.url == nil {
          Spacer(minLength: 0)
        } else {
          HStack(spacing: 0) { arrows }.glass(Capsule())
          address.glass(Capsule())
        }
        HStack(spacing: 0) { tools }.glass(Capsule())
      }
    }
    .padding(.horizontal, 12)
    .padding(.bottom, 8)
  }

  @ViewBuilder
  private var arrows: some View {
    IconButton("back", s.t("Zurück", "Back")) { tab.goBack() }.disabled(!tab.canGoBack)
    if tab.canGoForward {
      IconButton("forward", s.t("Vorwärts", "Forward")) { tab.goForward() }
    }
  }

  @ViewBuilder
  private var tools: some View {
    Button(action: tabs) {
      TabsMark(count: browser.spaceTabs.count, color: browser.isPrivate ? p.accent : SpaceMark.color(browser.space.color, p))
        .frame(width: 44, height: 44).contentShape(Rectangle())
    }
    .buttonStyle(Press())
    .accessibilityLabel(s.t("Tabs, \(browser.spaceTabs.count) offen", "Tabs, \(browser.spaceTabs.count) open"))
    .accessibilityValue(browser.spaceName)
    .accessibilityIdentifier("tabs")
    .contextMenu {
      Section("Spaces") {
        ForEach(browser.spaces) { sp in
          Button { browser.select(space: sp.id) } label: {
            if sp.id == browser.spaceID { Label(browser.name(sp), systemImage: "checkmark") } else { Text(browser.name(sp)) }
          }
        }
        if !browser.tabs(in: Browser.privateID).isEmpty {
          Button { browser.select(space: Browser.privateID) } label: {
            if browser.isPrivate { Label(s.t("Privat", "Private"), systemImage: "checkmark") } else { Text(s.t("Privat", "Private")) }
          }
        }
      }
      Button(s.t("Neuer Tab", "New tab")) { browser.newNormalTab() }
      Button(s.t("Tab schließen", "Close tab")) { browser.close(tab) }
    }
    IconButton("dots", s.t("Menü", "Menu"), action: menu).accessibilityIdentifier("menue")
  }

  @ViewBuilder
  private var progress: some View {
    if tab.loading {
      GeometryReader { g in
        p.accent.frame(width: g.size.width * max(0.05, tab.progress), height: 2)
          .animation(.linear(duration: 0.2), value: tab.progress)
      }
      .frame(height: 2)
      .accessibilityHidden(true)
    }
  }

  private var bar: some View {
    HStack(spacing: 0) {
      if tab.url == nil {
        Spacer()
      } else {
        arrows
        address
          .background(p.field, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
          .padding(.horizontal, 4)
      }
      tools
    }
    .padding(.horizontal, 6)
    .frame(minHeight: 52)
    .background(alignment: .top) { Hairline() }
    .overlay(alignment: .top) { progress }
    .background(p.bg)
  }

  private var secure: Bool { browser.isSecure(tab.url) }

  private var address: some View {
    HStack(spacing: 0) {
      Button(action: search) {
        HStack(spacing: 6) {
          Icon(secure ? "lock" : "warn", size: 16).foregroundStyle(p.text2)
          Text(Address.display(tab.url)).typo(.body).foregroundStyle(p.text).lineLimit(1).truncationMode(.head)
          Spacer(minLength: 0)
        }
        .padding(.leading, 10)
        .frame(maxHeight: .infinity)
        .contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityElement(children: .ignore)
      .accessibilityAddTraits(.isButton)
      .accessibilityLabel(s.t("Adresse", "Address"))
      .accessibilityValue(Address.display(tab.url) + (secure ? "" : s.t(", nicht sicher", ", not secure")))
      .accessibilityIdentifier("adressfeld")
      Button { tab.loading ? tab.stop() : tab.reload() } label: {
        Icon(tab.loading ? "x" : "reload", size: 18).foregroundStyle(p.text2)
          .frame(width: 40, height: 40).contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityLabel(tab.loading ? s.t("Anhalten", "Stop") : s.t("Neu laden", "Reload"))
    }
    .frame(height: GlassMode.on ? 44 : 40)
    .overlay(alignment: .bottom) { if GlassMode.on { progress.clipShape(Capsule()).padding(.horizontal, 18).padding(.bottom, 4) } }
  }
}

// Die Farbe zeigt den Space, die Zahl die offenen Tabs.
struct TabsMark: View {
  @Environment(\.palette) private var p
  let count: Int, color: Color

  var body: some View {
    Icon("tabs", size: 26).foregroundStyle(color)
      .overlay {
        Text(count > 99 ? "∞" : "\(count)").font(.system(size: 12, weight: .semibold).monospacedDigit())
          .foregroundStyle(p.text).fixedSize().offset(y: 2)
      }
      .accessibilityHidden(true)
  }
}

// Alle wachen Seiten bleiben in einer Flaeche, sichtbar ist nur die gewaehlte.
struct WebHost: UIViewRepresentable {
  let view: WKWebView?
  let inset: CGFloat
  var top: CGFloat = 0

  // Verdeckt sind die Leiste und darunter der sichere Bereich des Bildschirms.
  final class Container: UIView {
    weak var web: WKWebView?
    var top: CGFloat = 0, bar: CGFloat = 0

    override func didMoveToWindow() {
      super.didMoveToWindow()
      fit()
    }

    override func safeAreaInsetsDidChange() {
      super.safeAreaInsetsDidChange()
      fit()
    }

    override func layoutSubviews() {
      super.layoutSubviews()
      fit()
    }

    func fit() {
      guard #available(iOS 26.0, *), GlassMode.on, let web, let window else { return }
      let edges = UIEdgeInsets(top: top, left: 0, bottom: bar > 0 ? bar + window.safeAreaInsets.bottom : 0, right: 0)
      guard web.obscuredContentInsets != edges else { return }
      web.scrollView.contentInsetAdjustmentBehavior = .never
      web.scrollView.contentInset = edges
      web.scrollView.verticalScrollIndicatorInsets = edges
      web.obscuredContentInsets = edges
    }
  }

  func makeUIView(context: Context) -> Container {
    let c = Container()
    c.clipsToBounds = true
    return c
  }

  func updateUIView(_ c: Container, context: Context) {
    c.top = top
    c.bar = inset
    c.web = view
    if let view, view.superview !== c {
      view.frame = c.bounds
      view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
      c.addSubview(view)
    }
    for v in c.subviews where v.isHidden != (v !== view) { v.isHidden = v !== view }
    c.fit()
  }
}

struct FailureScreen: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  let tab: Tab, failure: LoadFailure
  @State private var more = false

  private func plain(_ title: String, _ run: @escaping () -> Void) -> some View {
    Button(action: run) {
      Text(title).typo(.body, .medium).foregroundStyle(p.text).frame(minHeight: 44).contentShape(Rectangle())
    }
    .buttonStyle(Press())
  }

  private var words: (String, String) {
    switch failure.kind {
    case .offline: return (s.t("Keine Internetverbindung", "No internet connection"), "")
    case .notFound: return (s.t("Seite nicht gefunden", "Page not found"),
                            s.t("Zu dieser Adresse gibt es keinen Server.", "There is no server at this address."))
    case .insecure: return (s.t("Keine sichere Verbindung", "No secure connection"),
                            s.t("Das Zertifikat dieser Seite ist ungültig. Lunera hat sie nicht geladen.",
                                "This page’s certificate is not valid. Lunera did not load it."))
    case .other: return (s.t("Seite lädt nicht", "Page does not load"),
                         s.t("Der Server antwortet nicht.", "The server does not respond."))
    }
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(words.0).typo(.title, .semibold).foregroundStyle(p.text)
      Text(Address.display(failure.url)).typo(.body).foregroundStyle(p.text2).lineLimit(2)
      if !words.1.isEmpty { Text(words.1).typo(.body).foregroundStyle(p.text2) }
      Button { tab.reload() } label: {
        Text(s.t("Erneut versuchen", "Try again")).typo(.body, .semibold).foregroundStyle(p.bg)
          .padding(.horizontal, 16).frame(minHeight: 44)
          .background(p.text, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
      }
      .buttonStyle(.plain)
      .padding(.top, 12)
      if failure.kind == .insecure, tab.canTrust(failure.url) {
        if more {
          Text(s.t("Öffne die Seite nur, wenn das Gerät dir gehört, etwa ein Router oder Server zu Hause. Sonst kann jemand mitlesen, was du eingibst.",
                   "Only open this page if the device is yours, such as a router or server at home. Otherwise someone may read what you enter."))
            .typo(.body).foregroundStyle(p.danger).fixedSize(horizontal: false, vertical: true).padding(.top, 8)
          plain(s.t("Trotzdem öffnen", "Open anyway")) { tab.openAnyway(failure.url) }
        } else {
          plain(s.t("Erweitert", "Advanced")) { more = true }
        }
      }
    }
    .padding(24)
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    .background(p.bg)
  }
}

struct StartScreen: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var store: Store
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  let search: () -> Void

  var body: some View {
    GeometryReader { g in
      ZStack {
        if s.backdrop == .stars { Stars() }
        ScrollView {
          VStack(spacing: 24) {
            Button(action: search) {
              HStack(spacing: 12) {
                Icon("search", size: 20)
                Text(s.t("Suchen oder Adresse eingeben", "Search or enter address")).typo(.title).lineLimit(1).minimumScaleFactor(0.75)
                Spacer(minLength: 0)
              }
              .foregroundStyle(GlassMode.on ? p.text2 : p.text3)
              .padding(.horizontal, 16)
              .frame(minHeight: 54)
              .contentShape(Rectangle())
              .glass(RoundedRectangle(cornerRadius: 14, style: .continuous), fallback: p.field)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("suchfeld")
            if browser.isPrivate {
              Text(s.t("Verlauf und Anmeldungen aus privaten Tabs werden beim Schließen verworfen.", "History and sign-ins from private tabs are discarded when you close them."))
                .typo(.body).foregroundStyle(p.text2).multilineTextAlignment(.center)
            }
            if !store.bookmarks.isEmpty {
              LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4, alignment: .top), count: 4), spacing: 8) {
                ForEach(store.bookmarks.prefix(8)) { b in tile(b) }
              }
            }
            if s.backdrop == .stripes { Stripes().padding(.trailing, -16) }
          }
          .frame(maxWidth: 520)
          .padding(.horizontal, 16)
          .padding(.top, g.size.height * (g.size.height > 420 ? 0.26 : 0.08))
          .padding(.bottom, GlassMode.on ? 98 : 16)
          .frame(maxWidth: .infinity, minHeight: g.size.height, alignment: .top)
        }
        .scrollBounceBehavior(.basedOnSize)
      }
    }
  }

  private func tile(_ b: Bookmark) -> some View {
    let name = Address.title(b.title, b.url)
    return Button { browser.open(b.url) } label: {
      VStack(spacing: 8) {
        SiteIcon(url: b.url, size: 26)
          .frame(width: 48, height: 48)
          .background(p.field, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        Text(name).typo(.meta).foregroundStyle(p.text2).lineLimit(1)
      }
      .padding(.vertical, 8)
      .frame(maxWidth: .infinity)
      .contentShape(Rectangle())
    }
    .buttonStyle(Press())
    .accessibilityLabel(name)
  }
}

struct SearchScreen: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var store: Store
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  let tab: Tab, close: () -> Void
  let filled: (Bool) -> Void
  @State private var text = ""
  @State private var original = ""
  @State private var hits: [Store.Hit] = []
  @State private var copied = false

  init(tab: Tab, filled: @escaping (Bool) -> Void = { _ in }, close: @escaping () -> Void) {
    self.tab = tab
    self.filled = filled
    self.close = close
    let u = tab.url?.absoluteString ?? ""
    _text = State(initialValue: u)
    _original = State(initialValue: u)
  }

  private var query: String { text.trimmingCharacters(in: .whitespacesAndNewlines) }

  // Erkennt nur, dass eine Adresse kopiert ist. Gelesen wird sie erst beim Antippen.
  private func lookForCopied() {
    let wanted: Set<UIPasteboard.DetectionPattern> = [.probableWebURL]
    UIPasteboard.general.detectPatterns(for: wanted) { result in
      let found = ((try? result.get()) ?? []).contains(.probableWebURL)
      DispatchQueue.main.async { copied = found }
    }
  }

  private func go(_ url: URL?) {
    guard let url else { return }
    close()
    browser.open(url)
  }

  var body: some View {
    VStack(spacing: 0) {
      HStack(spacing: 4) {
        HStack(spacing: 10) {
          Icon("search", size: 18).foregroundStyle(p.text3)
          AddressInput(text: $text, prompt: s.t("Suchen oder Adresse", "Search or address"), palette: p) { go(Address.resolve(text)) }
          if !text.isEmpty {
            Button { text = "" } label: {
              Icon("x", size: 18).foregroundStyle(p.text2).frame(width: 36, height: 44).contentShape(Rectangle())
            }
            .accessibilityLabel(s.t("Eingabe löschen", "Clear text"))
            .accessibilityIdentifier("leeren")
          }
        }
        .padding(.leading, 14)
        .padding(.trailing, 4)
        .frame(height: 50)
        .background(p.field, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        Button(action: close) {
          Text(s.t("Abbrechen", "Cancel")).typo(.body, .medium).foregroundStyle(p.text)
            .padding(.horizontal, 8).frame(minHeight: 44).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
      }
      .padding(.leading, 12).padding(.trailing, 4).padding(.vertical, 8)
      ScrollView {
        LazyVStack(spacing: 0) {
          if copied, query.isEmpty || text == original {
            Button { go(Address.pick(from: UIPasteboard.general.string ?? UIPasteboard.general.url?.absoluteString ?? "")) } label: {
              HStack(spacing: 12) {
                Icon("copy", size: 20).foregroundStyle(p.text2).frame(width: 22)
                Text(s.t("Kopierte Adresse öffnen", "Open copied address")).typo(.body).foregroundStyle(p.text)
                Spacer(minLength: 0)
              }
              .padding(.horizontal, 12).frame(minHeight: 52).contentShape(Rectangle())
            }
            .buttonStyle(Press())
          }
          if !query.isEmpty, text != original {
            Button { go(Address.search(query)) } label: {
              HStack(spacing: 12) {
                Icon("search", size: 20).foregroundStyle(p.text2).frame(width: 22)
                VStack(alignment: .leading, spacing: 2) {
                  Text(query).typo(.body).foregroundStyle(p.text).lineLimit(1)
                  Text(s.t("Mit \(s.engine.name) suchen", "Search with \(s.engine.name)")).typo(.meta).foregroundStyle(p.text2)
                }
                Spacer(minLength: 0)
              }
              .padding(.horizontal, 12).frame(minHeight: 52).contentShape(Rectangle())
            }
            .buttonStyle(Press())
            .accessibilityIdentifier("suche-start")
          }
          ForEach(hits) { h in
            Button { go(h.url) } label: {
              SiteRow(url: h.url, title: Address.title(h.title, h.url), detail: Address.display(h.url))
            }
            .buttonStyle(Press())
          }
        }
        .padding(.horizontal, 8)
      }
      .scrollDismissesKeyboard(.interactively)
    }
    .background(p.bg.ignoresSafeArea())
    .onAppear(perform: lookForCopied)
    .onChange(of: text) { t in
      hits = t == original ? [] : store.suggestions(t)
      filled(!query.isEmpty && t != original)
    }
  }
}
