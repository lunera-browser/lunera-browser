import SwiftUI
import WebKit

@main
struct LuneraApp: App {
  @StateObject private var app = AppState.make()
  @Environment(\.scenePhase) private var phase

  @ViewBuilder
  private var root: some View {
    #if targetEnvironment(macCatalyst)
    MacRoot()
    #else
    RootView()
    #endif
  }

  var body: some Scene {
    WindowGroup {
      root
        .data(app.browser)
        .onAppear { app.settings.applyLook() }
        .onOpenURL { if ["http", "https"].contains($0.scheme?.lowercased() ?? "") { app.browser.newNormalTab($0) } }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.didReceiveMemoryWarningNotification)) { _ in
          app.browser.trim(1)
        }
    }
    .onChange(of: phase) { p in
      if p == .active { app.settings.applyLook() }
      if p == .background {
        app.browser.persist()
        app.store.flush()
      }
    }
  }
}

@MainActor
final class AppState: ObservableObject {
  let settings: Settings, store: Store, icons: SiteIcons, browser: Browser

  init(defaults: UserDefaults, directory: URL, caches: URL, dataStore: WKWebsiteDataStore, prepare: (Settings, Store) -> Void = { _, _ in }) {
    // Den Ordner legt gleich der Store an, auch in allen frueheren Fassungen.
    let settings = Settings(store: defaults, fresh: !FileManager.default.fileExists(atPath: directory.path))
    let store = Store(directory: directory)
    prepare(settings, store)
    let icons = SiteIcons(directory: caches)
    self.settings = settings
    self.store = store
    self.icons = icons
    browser = Browser(settings: settings, store: store, icons: icons,
                      previews: Previews(directory: caches.appendingPathComponent("Tabs", isDirectory: true)), dataStore: dataStore, defaults: defaults)
  }

  static func make() -> AppState {
    let fm = FileManager.default
    #if DEBUG
    if let demo = Demo.state() { return demo }
    #endif
    #if targetEnvironment(macCatalyst)
    let own = "Lunera WebKit-Probe", icons = "Lunera WebKit-Probe"
    #else
    let own = "Lunera", icons = "Symbole"
    #endif
    let support = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent(own, isDirectory: true)
    let caches = fm.urls(for: .cachesDirectory, in: .userDomainMask)[0].appendingPathComponent(icons, isDirectory: true)
    let app = AppState(defaults: .standard, directory: support, caches: caches, dataStore: .default())
    app.browser.watch()
    return app
  }
}

extension View {
  // Dialoge erben diese Daten auf dem Mac nicht von selbst.
  @MainActor
  func data(_ b: Browser) -> some View {
    environmentObject(b.settings)
      .environmentObject(b.store)
      .environmentObject(b.icons)
      .environmentObject(b.downloads)
      .environmentObject(b.previews)
      .environmentObject(b.news)
      .environmentObject(b)
  }
}
