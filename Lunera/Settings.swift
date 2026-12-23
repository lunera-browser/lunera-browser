import SwiftUI
import UIKit

enum Look: String, CaseIterable { case auto, light, dark }
enum Lang: String, CaseIterable { case auto, de, en }
enum PageText: Int, CaseIterable {
  case small = 90, normal = 100, large = 120, larger = 140
}
enum BarLook: String, CaseIterable {
  case curve, buttons

  // Auf dem iPad gibt es unten nur die Kurve, auch wenn frueher etwas anderes gewaehlt war.
  static func read(_ saved: String?, pad: Bool) -> BarLook { pad ? .curve : saved.flatMap(BarLook.init(rawValue:)) ?? .curve }
}
enum TabLook: String, CaseIterable { case list, images }
enum Backdrop: String, CaseIterable {
  case stripes, waves, stars, plain

  // Auf dem iPad stehen die Wellen an der Stelle der Streifen.
  static func read(_ saved: String?, pad: Bool) -> Backdrop {
    let v = saved.flatMap(Backdrop.init(rawValue:)) ?? .stripes
    return pad && v == .stripes ? .waves : v
  }
}

@MainActor
final class Settings: ObservableObject {
  private let store: UserDefaults

  @Published var look: Look { didSet { store.set(look.rawValue, forKey: "look"); applyLook() } }
  @Published var tint: Tint { didSet { store.set(tint.rawValue, forKey: "tint") } }
  // Nur Farbton und Saettigung davon wirken.
  @Published var ownColor: Int { didSet { store.set(ownColor, forKey: "ownColor"); Palette.own = RGBA(hex: UInt32(clamping: ownColor)) } }
  @Published var backdrop: Backdrop { didSet { store.set(backdrop.rawValue, forKey: "backdrop") } }
  @Published var lang: Lang { didSet { store.set(lang.rawValue, forKey: "lang") } }
  @Published var engine: Engine { didSet { store.set(engine.rawValue, forKey: "engine"); Address.engine = engine } }
  @Published var pageText: PageText { didSet { store.set(pageText.rawValue, forKey: "pageText") } }
  @Published var barLook: BarLook { didSet { store.set(barLook.rawValue, forKey: "barLook") } }
  // Flaeche hinter der Adresse in der Kurve.
  @Published var barField: Bool { didSet { store.set(barField, forKey: "barField") } }
  // Regler fuer das Glas der Leisten, Menues und Boegen.
  @Published var glass: Double { didSet { store.set(glass, forKey: "glass") } }
  @Published var tabLook: TabLook { didSet { store.set(tabLook.rawValue, forKey: "tabLook") } }
  // iPad: Aufteilung, Ecke der Kurve, Seitenleiste sichtbar und mit Karten.
  @Published var padLook: PadLook { didSet { store.set(padLook.rawValue, forKey: "padLook") } }
  @Published var cornerLeft: Bool { didSet { store.set(cornerLeft, forKey: "cornerLeft") } }
  @Published var sideOpen: Bool { didSet { store.set(sideOpen, forKey: "sideOpen") } }
  @Published var sideWide: Bool { didSet { store.set(sideWide, forKey: "sideWide") } }
  // Leiste oben ueber das ganze Fenster, der Knopf der Seitenleiste bleibt dann links stehen.
  @Published var topWide: Bool { didSet { store.set(topWide, forKey: "topWide") } }
  @Published var blockAds: Bool { didSet { store.set(blockAds, forKey: "blockAds") } }
  @Published var blockTrackers: Bool { didSet { store.set(blockTrackers, forKey: "blockTrackers") } }
  @Published var allowedHosts: [String] { didSet { store.set(allowedHosts, forKey: "allowedHosts") } }

  init(store: UserDefaults) {
    self.store = store
    look = Look(rawValue: store.string(forKey: "look") ?? "") ?? .auto
    tint = Tint(rawValue: store.string(forKey: "tint") ?? "") ?? .sturm
    let own = store.object(forKey: "ownColor") as? Int ?? 0x3F6E8C
    ownColor = own
    Palette.own = RGBA(hex: UInt32(clamping: own))
    backdrop = Backdrop.read(store.string(forKey: "backdrop"), pad: Pad.on)
    lang = Lang(rawValue: store.string(forKey: "lang") ?? "") ?? .auto
    let search = Engine(rawValue: store.string(forKey: "engine") ?? "") ?? .duckduckgo
    engine = search
    Address.engine = search
    pageText = PageText(rawValue: store.integer(forKey: "pageText")) ?? .normal
    barLook = BarLook.read(store.string(forKey: "barLook"), pad: Pad.on)
    barField = store.object(forKey: "barField") as? Bool ?? true
    glass = max(0, min(1, store.object(forKey: "glass") as? Double ?? Palette.glassStart))
    tabLook = TabLook(rawValue: store.string(forKey: "tabLook") ?? "") ?? .images
    padLook = PadLook(rawValue: store.string(forKey: "padLook") ?? "") ?? .side
    cornerLeft = store.bool(forKey: "cornerLeft")
    sideOpen = store.object(forKey: "sideOpen") as? Bool ?? true
    sideWide = store.bool(forKey: "sideWide")
    topWide = store.bool(forKey: "topWide")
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
