#if targetEnvironment(macCatalyst)
import SwiftUI
import UIKit

struct MacRoot: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @EnvironmentObject private var downloads: Downloads
  @State private var panel: Panel?
  @State private var searching = false
  @State private var filled = false
  @State private var sidebar = true
  @State private var editing: Space?

  private let sideWidth: CGFloat = 256
  private var lead: CGFloat { sidebar ? sideWidth : 0 }

  var body: some View {
    let p = browser.palette
    ZStack(alignment: .topLeading) {
      p.bg
      if let tab = browser.current {
        MacPage(tab: tab, lead: lead, sidebar: $sidebar, panel: $panel, search: { searching = true })
      }
      if sidebar {
        MacSidebar(editing: $editing, search: { searching = true })
          .frame(width: sideWidth)
          .transition(.move(edge: .leading))
      }
      if searching, let tab = browser.current {
        Color.black.opacity(0.12).onTapGesture { searching = false; filled = false }
        SearchScreen(tab: tab, filled: { filled = $0 }, close: { searching = false; filled = false })
          .frame(width: 660, height: filled ? 440 : 66)
          .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
          .shadow(color: .black.opacity(0.25), radius: 24, y: 8)
          .frame(maxWidth: .infinity)
          .padding(.top, 96)
      }
    }
    .ignoresSafeArea()
    .animation(.easeOut(duration: 0.18), value: sidebar)
    .overlay(alignment: .bottom) {
      if case .saved(let name) = downloads.notice {
        NoticeBar(text: s.t("Geladen: \(name)", "Downloaded: \(name)"), action: s.t("Öffnen", "Open")) { downloads.open(name) }
          .fixedSize().padding(24)
      }
    }
    .background { shortcuts }
    .environment(\.palette, p)
    .tint(p.accent)
    .sheet(item: $panel) { which in
      Group {
        switch which {
        case .history: LibraryScreen(start: .history)
        case .bookmarks: LibraryScreen(start: .bookmarks)
        case .downloads: LibraryScreen(start: .downloads)
        default: SettingsScreen()
        }
      }
      .data(browser)
      .environment(\.palette, p).tint(p.accent)
    }
    .sheet(item: $editing) { SpaceEditor(space: $0).data(browser).environment(\.palette, p).tint(p.accent) }
    .onAppear {
      hideTitle()
      #if DEBUG
      let env = ProcessInfo.processInfo.environment
      if let u = env["LUNERA_OPEN"].flatMap(URL.init(string:)) { browser.open(u) }
      panel = env["LUNERA_PANEL"].flatMap(Panel.init(rawValue:))
      searching = env["LUNERA_PANEL"] == "search"
      #endif
    }
  }

  private var shortcuts: some View {
    Group {
      Button("") { browser.newTab() }.keyboardShortcut("t")
      Button("") { searching = true }.keyboardShortcut("l")
      Button("") { browser.current?.reload() }.keyboardShortcut("r")
      Button("") { browser.current?.goBack() }.keyboardShortcut("[")
      Button("") { browser.current?.goForward() }.keyboardShortcut("]")
      Button("") { browser.current?.find() }.keyboardShortcut("f")
      Button("") { sidebar.toggle() }.keyboardShortcut("s", modifiers: [.command, .control])
      Button("") { searching = false }.keyboardShortcut(.cancelAction).disabled(!searching)
    }
    .opacity(0)
    .accessibilityHidden(true)
  }

  private func hideTitle() {
    for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
      scene.titlebar?.titleVisibility = .hidden
      scene.titlebar?.toolbar = nil
      scene.sizeRestrictions?.minimumSize = CGSize(width: 820, height: 520)
    }
  }
}

private struct MacPage: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @EnvironmentObject private var store: Store
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  let lead: CGFloat
  @Binding var sidebar: Bool
  @Binding var panel: Panel?
  let search: () -> Void

  var body: some View {
    ZStack(alignment: .top) {
      ZStack {
        WebHost(view: tab.url == nil ? nil : tab.view, inset: 0, top: GlassMode.on ? 60 : 0)
        if tab.url != nil, let f = tab.failure { FailureScreen(tab: tab, failure: f).id(f.url) }
      }
      .padding(.leading, lead)
      .padding(.top, GlassMode.on ? 0 : 60)
      if tab.url == nil {
        if s.backdrop == .stripes { Stripes(scale: 1) } else if s.backdrop == .waves { Waves() } else if s.backdrop == .stars { Stars() }
        start.padding(.leading, lead)
      }
      bar.padding(.leading, lead)
    }
  }

  private var start: some View {
    VStack(spacing: 28) {
      Button(action: search) {
        HStack(spacing: 12) {
          Icon("search", size: 20)
          Text(s.t("Suchen oder Adresse eingeben", "Search or enter address")).typo(.title)
          Spacer(minLength: 0)
        }
        .foregroundStyle(p.text2)
        .padding(.horizontal, 18)
        .frame(height: 56)
        .contentShape(Rectangle())
        .glass(RoundedRectangle(cornerRadius: 14, style: .continuous), fallback: p.field)
      }
      .buttonStyle(.plain)
      .frame(maxWidth: 640)
      if !store.bookmarks.isEmpty {
        HStack(alignment: .top, spacing: 8) {
          ForEach(store.bookmarks.prefix(6)) { b in
            Button { browser.open(b.url) } label: {
              VStack(spacing: 8) {
                SiteIcon(url: b.url, size: 26).frame(width: 48, height: 48)
                  .background(p.field, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                Text(Address.title(b.title, b.url)).typo(.meta).foregroundStyle(p.text2).lineLimit(1)
              }
              .frame(width: 96).contentShape(Rectangle())
            }
            .buttonStyle(Press())
          }
        }
      }
    }
    .padding(32)
    .frame(maxWidth: .infinity, maxHeight: .infinity)
  }

  private var bar: some View {
    GlassGroup {
      HStack(spacing: 8) {
        HStack(spacing: 0) {
          IconButton("sidebar", s.t("Seitenleiste", "Sidebar")) { sidebar.toggle() }
          IconButton("back", s.t("Zurück", "Back")) { tab.goBack() }.disabled(!tab.canGoBack)
          IconButton("forward", s.t("Vorwärts", "Forward")) { tab.goForward() }.disabled(!tab.canGoForward)
        }
        .glass(Capsule())
        Spacer(minLength: 0)
        if tab.url != nil {
          HStack(spacing: 0) {
            Button(action: search) {
              HStack(spacing: 8) {
                Icon(tab.failure == nil && browser.isSecure(tab.url) ? "lock" : "warn", size: 16).foregroundStyle(p.text2)
                Text(Address.display(tab.url)).typo(.body).foregroundStyle(p.text).lineLimit(1)
                Spacer(minLength: 0)
              }
              .padding(.leading, 16).frame(height: 44).contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            IconButton(tab.loading ? "x" : "reload", tab.loading ? s.t("Anhalten", "Stop") : s.t("Neu laden", "Reload")) {
              tab.loading ? tab.stop() : tab.reload()
            }
          }
          .frame(maxWidth: 520)
          .glass(Capsule())
        }
        Spacer(minLength: 0)
        menu.glass(Capsule())
      }
    }
    .padding(.leading, sidebar ? 8 : 88)
    .padding(.trailing, 12)
    .padding(.top, 8)
  }

  private var menu: some View {
    MacMenuButton(name: s.t("Menü", "Menu"), color: UIColor(p.text), items: items).frame(width: 44, height: 44)
  }

  private func items() -> [UIMenuElement] {
    var out: [UIMenuElement] = []
    if let url = tab.url {
      var page = [
        UIAction(title: store.bookmark(for: url) != nil ? s.t("Lesezeichen entfernen", "Remove bookmark") : s.t("Lesezeichen hinzufügen", "Add bookmark")) { _ in
          store.toggleBookmark(url, title: tab.title)
        },
        UIAction(title: s.t("Auf der Seite suchen", "Find in page")) { _ in tab.find() },
      ]
      if s.blockAds || s.blockTrackers {
        let allowed = browser.isAllowed(url, in: tab)
        page.append(UIAction(title: allowed ? s.t("Werbeblocker hier einschalten", "Turn ad blocker on here") : s.t("Werbeblocker hier ausschalten", "Turn ad blocker off here")) { _ in
          browser.setAllowed(!allowed, for: url, in: tab)
        })
      }
      out.append(UIMenu(options: .displayInline, children: page))
    }
    out.append(UIMenu(options: .displayInline, children: [
      UIAction(title: s.t("Lesezeichen", "Bookmarks")) { _ in panel = .bookmarks },
      UIAction(title: s.t("Verlauf", "History")) { _ in panel = .history },
      UIAction(title: s.t("Downloads", "Downloads")) { _ in panel = .downloads },
      UIAction(title: s.t("Einstellungen", "Settings")) { _ in panel = .settings },
    ]))
    return out
  }
}

// Der Menueknopf von SwiftUI zeigt auf dem Mac keine eigenen Symbole.
private struct MacMenuButton: UIViewRepresentable {
  let name: String, color: UIColor, items: () -> [UIMenuElement]

  @MainActor
  final class Coordinator {
    var items: () -> [UIMenuElement] = { [] }
  }

  func makeCoordinator() -> Coordinator { Coordinator() }

  func makeUIView(context: Context) -> UIButton {
    let b = UIButton(type: .custom)
    b.preferredBehavioralStyle = .pad
    let r = ImageRenderer(content: Icon("dots").foregroundStyle(Color.black))
    r.scale = 3
    b.setImage(r.uiImage?.withRenderingMode(.alwaysTemplate), for: .normal)
    b.showsMenuAsPrimaryAction = true
    let c = context.coordinator
    b.menu = UIMenu(children: [UIDeferredMenuElement.uncached { done in done(c.items()) }])
    return b
  }

  func updateUIView(_ b: UIButton, context: Context) {
    context.coordinator.items = items
    b.tintColor = color
    b.accessibilityLabel = name
  }
}

private struct MacSidebar: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Binding var editing: Space?
  let search: () -> Void

  var body: some View {
    VStack(alignment: .leading, spacing: 0) {
      Text(browser.spaceName).typo(.body, .semibold).foregroundStyle(p.text).lineLimit(1)
        .padding(.leading, 14).padding(.top, 44).padding(.bottom, 8)
      ScrollView {
        LazyVStack(spacing: 2) {
          ForEach(browser.spaceTabs) { t in MacTabRow(tab: t, selected: t === browser.current) }
          Button { browser.newTab() } label: {
            HStack(spacing: 10) {
              Icon("plus", size: 18).frame(width: 20)
              Text(s.t("Neuer Tab", "New tab")).typo(.body)
              Spacer(minLength: 0)
            }
            .foregroundStyle(p.text2).padding(.horizontal, 10).frame(height: 36).contentShape(Rectangle())
          }
          .buttonStyle(Press())
        }
        .padding(.horizontal, 6)
      }
      ScrollView(.horizontal, showsIndicators: false) {
        HStack(spacing: 4) {
          ForEach(browser.spaces) { sp in
            let on = sp.id == browser.spaceID
            Button { browser.select(space: sp.id) } label: {
              SpaceMark(space: sp, name: browser.name(sp)).frame(width: 40, height: 36)
                .background(on ? p.text.opacity(0.1) : .clear, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(browser.name(sp))
            .contextMenu { Button(s.t("Bearbeiten …", "Edit …")) { editing = sp } }
          }
          if browser.roomForSpace {
            Button { editing = Space() } label: {
              Icon("plus", size: 18).foregroundStyle(p.text2).frame(width: 40, height: 36).contentShape(Rectangle())
            }
            .buttonStyle(Press())
            .accessibilityLabel(s.t("Neuer Space", "New space"))
          }
        }
        .padding(8)
      }
      .frame(height: 52)
    }
    .frame(maxHeight: .infinity)
    .glass(Rectangle(), fallback: p.surface, interactive: false)
  }
}

private struct MacTabRow: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  let selected: Bool
  @State private var hover = false

  var body: some View {
    HStack(spacing: 0) {
      Button { browser.select(tab) } label: {
        HStack(spacing: 10) {
          SiteIcon(url: tab.url, size: 20)
          Text(tab.url == nil ? s.t("Startseite", "Start page") : Address.title(tab.title, tab.url))
            .typo(.body).foregroundStyle(selected ? p.text : p.text2).lineLimit(1)
          Spacer(minLength: 0)
        }
        .padding(.leading, 10).frame(height: 36).contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      if hover || selected {
        Button { browser.close(tab) } label: {
          Icon("x", size: 16).foregroundStyle(p.text2).frame(width: 32, height: 36).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(s.t("Tab schließen", "Close tab"))
      }
    }
    .background(selected ? p.text.opacity(0.1) : hover ? p.text.opacity(0.05) : .clear, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
    .onHover { hover = $0 }
  }
}
#endif
