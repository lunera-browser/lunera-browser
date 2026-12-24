import SwiftUI

struct MenuSheet: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @EnvironmentObject private var store: Store
  @Environment(\.palette) private var p
  @Environment(\.dismiss) private var dismiss
  @Environment(\.glassy) private var glassy
  @Environment(\.barSize) private var size
  @Environment(\.padMenu) private var padMenu
  @Environment(\.corner) private var corner
  let go: (Panel) -> Void

  // Sonst steht Plus in der Leiste.
  private var offersTab: Bool {
    browser.isPrivate || (size.narrow && s.barLook == .curve && browser.current?.url != nil)
  }

  // Auf dem iPad stehen die Pfeile oben in der Suchleiste, ausser bei der Kurve in der Ecke.
  private var steps: Bool { padMenu == nil || corner != nil }

  private var height: CGFloat {
    guard let tab = browser.current, tab.url != nil else { return browser.isPrivate ? 366 : 318 }
    return 674 + 48 * CGFloat([size.narrow, steps && tab.canGoBack, steps && tab.canGoForward, offersTab].filter { $0 }.count)
  }

  var body: some View {
    ScrollView {
      VStack(spacing: 0) {
        if let tab = browser.current, tab.url != nil {
          if steps, tab.canGoBack { row("back", s.t("Zurück", "Back")) { tab.goBack() } }
          if steps, tab.canGoForward { row("forward", s.t("Vorwärts", "Forward")) { tab.goForward() } }
          if size.narrow { row("reload", s.t("Neu laden", "Reload")) { tab.reload() } }
        }
        if offersTab { row("plus", s.t("Neuer Tab", "New tab")) { browser.newNormalTab() } }
        row("mask", s.t("Neuer privater Tab", "New private tab")) { browser.newPrivateTab() }
        if let tab = browser.current, let url = tab.url {
          let marked = store.bookmark(for: url) != nil
          row("bookmark", marked ? s.t("Lesezeichen entfernen", "Remove bookmark") : s.t("Lesezeichen hinzufügen", "Add bookmark")) {
            store.toggleBookmark(url, title: tab.title)
          }
          let tile = store.shortcut(for: url)
          row("home", tile == nil ? s.t("Zur Startseite hinzufügen", "Add to start page") : s.t("Von der Startseite entfernen", "Remove from start page")) {
            if let tile { store.removeShortcut(tile.id) } else { store.saveShortcut(Bookmark(url: url, title: tab.title)) }
          }
          row("upload", s.t("Seite teilen", "Share page"), after: true) { browser.share(url) }
          row("print", s.t("Drucken", "Print"), after: true) { tab.print() }
          row("search", s.t("Auf der Seite suchen", "Find in page"), after: true) { tab.find() }
          row("monitor", tab.desktop ? s.t("Mobile Ansicht", "Mobile site") : s.t("Computer-Ansicht", "Desktop site")) {
            tab.setDesktop(!tab.desktop)
          }
          if s.blockAds || s.blockTrackers, BlockRules.cleanHost(url.host) != nil {
            let allowed = browser.isAllowed(url, in: tab)
            row("shield", allowed ? s.t("Werbeblocker hier einschalten", "Turn ad blocker on here") : s.t("Werbeblocker hier ausschalten", "Turn ad blocker off here")) {
              browser.setAllowed(!allowed, for: url, in: tab)
            }
          }
        }
        Hairline().padding(.horizontal, 12).padding(.vertical, 8)
        row("bookmark", s.t("Lesezeichen", "Bookmarks"), id: "m-lesezeichen") { go(.bookmarks) }
        row("history", s.t("Verlauf", "History"), id: "m-verlauf") { go(.history) }
        row("download", s.t("Downloads", "Downloads"), id: "m-downloads") { go(.downloads) }
        row("settings", s.t("Einstellungen", "Settings"), id: "m-einstellungen") { go(.settings) }
      }
      .padding(.horizontal, 8).padding(.top, padMenu == nil ? 20 : 8).padding(.bottom, 8)
    }
    .scrollBounceBehavior(.basedOnSize)
    .modifier(MenuFrame(height: padMenu == nil ? nil : height - 12))
    .modifier(SheetSurface(cover: .bar))
    .presentationDetents(browser.current?.url == nil ? [.height(height)] : [.height(height), .top(GlassMode.on)])
    .presentationDragIndicator(.visible)
  }

  private func row(_ icon: String, _ label: String, id: String? = nil, after: Bool = false, action: @escaping () -> Void) -> some View {
    Button {
      if after {
        atOnce { dismiss() }
        // Erst wenn das Menue weg ist, nimmt iOS das naechste Blatt an.
        Task { @MainActor in
          try? await Task.sleep(nanoseconds: 150_000_000)
          if await Browser.freeController() != nil { action() }
        }
      } else {
        action()
        if id == nil { dismiss() }
      }
    } label: {
      HStack(spacing: 14) {
        Icon(icon).foregroundStyle(p.text2)
        Text(label).typo(.body).foregroundStyle(p.text)
        Spacer(minLength: 0)
      }
      .padding(.horizontal, 12).frame(minHeight: 48).contentShape(Rectangle())
    }
    .buttonStyle(Press())
    .accessibilityIdentifier(id ?? "")
  }
}
