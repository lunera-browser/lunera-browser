import SwiftUI
import UIKit

enum Look: String, CaseIterable { case auto, light, dark }
// Die Reihenfolge ab nl gilt auch fuer die Tabelle in Words.
enum Lang: String, CaseIterable {
  case auto, de, en, nl, fr, es, ja, pl, zh, cs

  var name: String {
    switch self {
    case .auto: return ""
    case .de: return "Deutsch"
    case .en: return "English"
    case .nl: return "Nederlands"
    case .fr: return "Français"
    case .es: return "Español"
    case .ja: return "日本語"
    case .pl: return "Polski"
    case .zh: return "中文"
    case .cs: return "Čeština"
    }
  }

  var region: String {
    switch self {
    case .de: return "de_DE"
    case .auto, .en: return "en_GB"
    case .nl: return "nl_NL"
    case .fr: return "fr_FR"
    case .es: return "es_ES"
    case .ja: return "ja_JP"
    case .pl: return "pl_PL"
    case .zh: return "zh_Hans_CN"
    case .cs: return "cs_CZ"
    }
  }

  // Die erste Sprache des Geraets, die Lunera kann, sonst Englisch.
  static func system(_ preferred: [String]) -> Lang {
    for l in preferred {
      let code = l.lowercased().split(whereSeparator: { $0 == "-" || $0 == "_" }).first.map(String.init) ?? ""
      if code != "auto", let found = Lang(rawValue: code) { return found }
    }
    return .en
  }
}

// Ein Text mit Platzhaltern. Aus "\(n) tabs" wird der Schluessel "{0} tabs", damit er sich in anderen Sprachen findet.
struct Phrase: ExpressibleByStringInterpolation {
  struct StringInterpolation: StringInterpolationProtocol {
    var key = "", values: [String] = []

    init(literalCapacity: Int, interpolationCount: Int) {}
    mutating func appendLiteral(_ literal: String) { key += literal }

    mutating func appendInterpolation<T>(_ value: T) {
      key += "{\(values.count)}"
      values.append("\(value)")
    }
  }

  let key: String, values: [String]

  init(stringLiteral value: String) {
    key = value
    values = []
  }

  init(stringInterpolation i: StringInterpolation) {
    key = i.key
    values = i.values
  }

  // Setzt die Werte ein. Was darin selbst wie ein Platzhalter aussieht, bleibt stehen.
  static func fill(_ text: String, _ values: [String]) -> String {
    guard !values.isEmpty else { return text }
    var out = "", rest = Substring(text)
    while let open = rest.firstIndex(of: "{") {
      out += rest[..<open]
      rest = rest[open...]
      if let end = rest.firstIndex(of: "}"), let n = Int(rest[rest.index(after: open)..<end]), values.indices.contains(n) {
        out += values[n]
        rest = rest[rest.index(after: end)...]
      } else {
        out += "{"
        rest = rest.dropFirst()
      }
    }
    return out + rest
  }
}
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
  case stripes, stars, waves, plain

  // Neu beginnt Lunera mit den Streifen. Wer es schon hat und nie gewaehlt hat, behaelt die Sterne.
  static func read(_ saved: String?, fresh: Bool) -> Backdrop {
    saved.flatMap(Backdrop.init(rawValue:)) ?? (fresh ? .stripes : .stars)
  }
}

@MainActor
final class Settings: ObservableObject {
  private let store: UserDefaults

  @Published var look: Look { didSet { store.set(look.rawValue, forKey: "look"); applyLook() } }
  @Published var tint: Tint { didSet { store.set(tint.rawValue, forKey: "tint") } }
  // Nur Farbton und Saettigung davon wirken.
  // Die erste gibt Leisten und Flaechen ihren Ton, weitere machen aus dem Grund einen Verlauf.
  @Published var ownColors: [Int] { didSet { store.set(ownColors, forKey: "ownColors"); Palette.take(ownColors) } }
  static let ownStart = 0x3F6E8C, ownLimit = 4
  @Published var backdrop: Backdrop { didSet { store.set(backdrop.rawValue, forKey: "backdrop") } }
  @Published var lang: Lang { didSet { store.set(lang.rawValue, forKey: "lang") } }
  @Published var engine: Engine { didSet { store.set(engine.rawValue, forKey: "engine"); Address.engine = engine } }
  @Published var pageText: PageText { didSet { store.set(pageText.rawValue, forKey: "pageText") } }
  @Published var barLook: BarLook { didSet { store.set(barLook.rawValue, forKey: "barLook") } }
  // Regler fuer das Glas der Leisten, Menues und Boegen.
  @Published var glass: Double { didSet { store.set(glass, forKey: "glass") } }
  // iPhone: Adresse oben statt in der Leiste, und ob die Leisten beim Lesen verschwinden.
  @Published var addressTop: Bool { didSet { store.set(addressTop, forKey: "addressTop") } }
  @Published var hideBars: Bool { didSet { store.set(hideBars, forKey: "hideBars") } }
  @Published var suggest: Bool { didSet { store.set(suggest, forKey: "suggest") } }
  @Published var warn: Bool { didSet { store.set(warn, forKey: "warn") } }
  @Published var news: Bool { didSet { store.set(news, forKey: "news") } }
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

  // fresh: Lunera ist zum ersten Mal auf dem Geraet.
  init(store: UserDefaults, fresh: Bool = false) {
    self.store = store
    look = Look(rawValue: store.string(forKey: "look") ?? "") ?? .auto
    // Der fruehere Standard wurde nie gespeichert. Wer Lunera schon hat, behaelt ihn deshalb.
    let tone = Tint.read(store.string(forKey: "tint"), fresh: fresh)
    tint = tone
    store.set(tone.rawValue, forKey: "tint")
    // Frueher gab es nur eine eigene Farbe, sie bleibt die erste.
    let first = store.object(forKey: "ownColor") as? Int ?? Settings.ownStart
    let saved = (store.array(forKey: "ownColors") as? [Int] ?? []).prefix(Settings.ownLimit)
    let own = saved.isEmpty ? [first] : Array(saved)
    ownColors = own
    Palette.take(own)
    let ground = Backdrop.read(store.string(forKey: "backdrop"), fresh: fresh)
    backdrop = ground
    store.set(ground.rawValue, forKey: "backdrop")
    lang = Lang(rawValue: store.string(forKey: "lang") ?? "") ?? .auto
    let search = Engine(rawValue: store.string(forKey: "engine") ?? "") ?? .duckduckgo
    engine = search
    Address.engine = search
    pageText = PageText(rawValue: store.integer(forKey: "pageText")) ?? .normal
    barLook = BarLook.read(store.string(forKey: "barLook"), pad: Pad.on)
    glass = max(0, min(1, store.object(forKey: "glass") as? Double ?? Palette.glassStart))
    addressTop = store.bool(forKey: "addressTop")
    hideBars = store.object(forKey: "hideBars") as? Bool ?? true
    suggest = store.object(forKey: "suggest") as? Bool ?? true
    warn = store.object(forKey: "warn") as? Bool ?? true
    news = store.object(forKey: "news") as? Bool ?? true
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

  // Das iPad hat dafuer eigene Aufteilungen.
  var fieldTop: Bool { addressTop && !Pad.on }

  // Die Sprache, die gerade gilt, nie .auto.
  var tongue: Lang { lang == .auto ? Lang.system(Locale.preferredLanguages) : lang }

  var locale: Locale { Locale(identifier: tongue.region) }

  func t(_ de: Phrase, _ en: Phrase) -> String { Words.text(tongue, de, en) }

  // Fuer Namen, die nicht als fester Text im Aufruf stehen.
  func word(_ de: String, _ en: String) -> String { t(Phrase(stringLiteral: de), Phrase(stringLiteral: en)) }

  func applyLook() {
    let style: UIUserInterfaceStyle = look == .auto ? .unspecified : look == .dark ? .dark : .light
    for case let scene as UIWindowScene in UIApplication.shared.connectedScenes {
      for w in scene.windows { w.overrideUserInterfaceStyle = style }
    }
  }
}
