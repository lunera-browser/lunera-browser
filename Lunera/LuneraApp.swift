import SwiftUI
import WebKit

@main
struct LuneraApp: App {
  @StateObject private var app = AppState.make()
  @Environment(\.scenePhase) private var phase

  var body: some Scene {
    WindowGroup {
      RootView()
        .environmentObject(app.settings)
        .environmentObject(app.store)
        .environmentObject(app.icons)
        .environmentObject(app.browser)
        .environmentObject(app.browser.downloads)
        .onAppear { app.settings.applyLook() }
        .onOpenURL { if ["http", "https"].contains($0.scheme?.lowercased() ?? "") { app.browser.newTab($0) } }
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
    let settings = Settings(store: defaults)
    let store = Store(directory: directory)
    prepare(settings, store)
    let icons = SiteIcons(directory: caches)
    self.settings = settings
    self.store = store
    self.icons = icons
    browser = Browser(settings: settings, store: store, icons: icons, dataStore: dataStore)
  }

  static func make() -> AppState {
    let fm = FileManager.default
    #if DEBUG
    if let demo = Demo.state() { return demo }
    #endif
    let support = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("Lunera", isDirectory: true)
    let caches = fm.urls(for: .cachesDirectory, in: .userDomainMask)[0].appendingPathComponent("Symbole", isDirectory: true)
    return AppState(defaults: .standard, directory: support, caches: caches, dataStore: .default())
  }
}
