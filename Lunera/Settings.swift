import SwiftUI
import UIKit

enum Look: String, CaseIterable { case auto, light, dark }
enum Lang: String, CaseIterable { case auto, de, en }
enum PageText: Int, CaseIterable {
  case small = 90, normal = 100, large = 120, larger = 140
}
enum Backdrop: String, CaseIterable { case stripes, plain }

@MainActor
final class Settings: ObservableObject {
  private let store: UserDefaults

  @Published var look: Look { didSet { store.set(look.rawValue, forKey: "look"); applyLook() } }
  @Published var tint: Tint { didSet { store.set(tint.rawValue, forKey: "tint") } }
  @Published var backdrop: Backdrop { didSet { store.set(backdrop.rawValue, forKey: "backdrop") } }
  @Published var lang: Lang { didSet { store.set(lang.rawValue, forKey: "lang") } }
  @Published var engine: Engine { didSet { store.set(engine.rawValue, forKey: "engine"); Address.engine = engine } }
  @Published var pageText: PageText { didSet { store.set(pageText.rawValue, forKey: "pageText") } }
  @Published var blockAds: Bool { didSet { store.set(blockAds, forKey: "blockAds") } }
  @Published var blockTrackers: Bool { didSet { store.set(blockTrackers, forKey: "blockTrackers") } }
  @Published var allowedHosts: [String] { didSet { store.set(allowedHosts, forKey: "allowedHosts") } }

  init(store: UserDefaults) {
    self.store = store
    look = Look(rawValue: store.string(forKey: "look") ?? "") ?? .auto
    tint = Tint(rawValue: store.string(forKey: "tint") ?? "") ?? .sturm
    backdrop = Backdrop(rawValue: store.string(forKey: "backdrop") ?? "") ?? .stripes
    lang = Lang(rawValue: store.string(forKey: "lang") ?? "") ?? .auto
    let search = Engine(rawValue: store.string(forKey: "engine") ?? "") ?? .duckduckgo
    engine = search
    Address.engine = search
    pageText = PageText(rawValue: store.integer(forKey: "pageText")) ?? .normal
    blockAds = store.object(forKey: "blockAds") as? Bool ?? true
    blockTrackers = store.object(forKey: "blockTrackers") as? Bool ?? true
    allowedHosts = store.stringArray(forKey: "allowedHosts") ?? []
  }

  var german: Bool {
    switch lang {
    case .de: return true
    case .en: return false
    case .auto: return Settings.systemIsGerman(Locale.preferredLanguages)
    }
  }

  nonisolated static func systemIsGerman(_ preferred: [String]) -> Bool {
    for l in preferred {
      let code = l.lowercased().prefix(2)
      if code == "de" { return true }
      if code == "en" { return false }
    }
    return false
  }

  var locale: Locale { Locale(identifier: german ? "de_DE" : "en_GB") }

  func t(_ de: String, _ en: String) -> String { german ? de : en }

  func applyLook() {
    let style: UIUserInterfaceStyle = look == .auto ? .unspecified : look == .dark ? .dark : .light
    for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
      for w in scene.windows { w.overrideUserInterfaceStyle = style }
    }
  }
}
