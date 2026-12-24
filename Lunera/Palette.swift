import SwiftUI
import UIKit

struct RGBA: Equatable {
  var r: Double, g: Double, b: Double, a: Double = 1

  init(_ r: Double, _ g: Double, _ b: Double, _ a: Double = 1) {
    self.r = r; self.g = g; self.b = b; self.a = a
  }

  init(hex: UInt32) {
    self.init(Double(hex >> 16 & 255) / 255, Double(hex >> 8 & 255) / 255, Double(hex & 255) / 255)
  }

  init(h: Double, s: Double, l: Double) {
    let s = s / 100, l = l / 100, a = s * min(l, 1 - l)
    func f(_ n: Double) -> Double {
      let k = (n + h / 30).truncatingRemainder(dividingBy: 12)
      return l - a * max(-1, min(k - 3, 9 - k, 1))
    }
    self.init(f(0), f(8), f(4))
  }

  // Saettigung in Prozent, hoechstens 60.
  var hueSaturation: (Double, Double) {
    let top = max(r, g, b), low = min(r, g, b), d = top - low, l = (top + low) / 2
    guard d > 0 else { return (0, 0) }
    var h = top == r ? (g - b) / d : top == g ? (b - r) / d + 2 : (r - g) / d + 4
    if h < 0 { h += 6 }
    return (h * 60, min(60, d / (1 - abs(2 * l - 1)) * 100))
  }

  // Mischt Richtung o, bis der Kontrast auf allen Gruenden reicht.
  func readable(on grounds: [RGBA], towards o: RGBA, least: Double = 4.55) -> RGBA {
    for i in 0...20 {
      let f = Double(i) / 20
      let c = RGBA(r + (o.r - r) * f, g + (o.g - g) * f, b + (o.b - b) * f)
      if grounds.allSatisfy({ c.contrast($0) >= least }) { return c }
    }
    return o
  }

  var ui: UIColor { UIColor(red: r, green: g, blue: b, alpha: a) }
  var color: Color { Color(uiColor: ui) }

  var luminance: Double {
    func c(_ v: Double) -> Double { v <= 0.03928 ? v / 12.92 : pow((v + 0.055) / 1.055, 2.4) }
    return 0.2126 * c(r) + 0.7152 * c(g) + 0.0722 * c(b)
  }

  func contrast(_ o: RGBA) -> Double {
    let x = luminance, y = o.luminance
    return (max(x, y) + 0.05) / (min(x, y) + 0.05)
  }
}

enum Tint: String, CaseIterable, Codable {
  case kobalt, ozean, wald, salbei, sand, terrakotta, rubin, pflaume, violett, nacht, sturm, grau, eigene

  var names: (String, String) {
    switch self {
    case .kobalt: return ("Kobalt", "Cobalt")
    case .ozean: return ("Ozean", "Ocean")
    case .wald: return ("Wald", "Forest")
    case .salbei: return ("Salbei", "Sage")
    case .sand: return ("Sand", "Sand")
    case .terrakotta: return ("Terrakotta", "Terracotta")
    case .rubin: return ("Rubin", "Ruby")
    case .pflaume: return ("Pflaume", "Plum")
    case .violett: return ("Violett", "Violet")
    case .nacht: return ("Nachtblau", "Night blue")
    case .sturm: return ("Sturm", "Storm")
    case .grau: return ("Grau", "Gray")
    case .eigene: return ("Eigene", "Custom")
    }
  }

  // Ruhe und Schiefer gibt es nicht mehr, daraus wird Sturm. Ohne gemerkten Ton entscheidet, ob Lunera neu ist.
  static func read(_ saved: String?, fresh: Bool) -> Tint {
    guard let saved else { return fresh ? .kobalt : .sturm }
    return Tint(rawValue: saved) ?? .sturm
  }

  static func values(of c: RGBA) -> (h: Double, s: Double, sl: Double) {
    let (h, s) = c.hueSaturation
    return (h: h, s: s, sl: min(s * 2.4, 62))
  }
}

struct Pair {
  let light: RGBA, dark: RGBA
  init(_ light: RGBA, _ dark: RGBA) { self.light = light; self.dark = dark }
  init(_ light: UInt32, _ dark: UInt32) { self.init(RGBA(hex: light), RGBA(hex: dark)) }

  func value(dark isDark: Bool) -> RGBA { isDark ? dark : light }

  var color: Color {
    let l = light.ui, d = dark.ui
    return Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? d : l })
  }
}

struct Palette {
  let bgPair, surfacePair, strongPair, fieldPair, raisedPair, edgePair, textPair, text2Pair, text3Pair, accentPair: Pair

  // Grund der Startseite, mit mehreren eigenen Farben ein Verlauf.
  let grounds: [Pair]

  // Ende des leichten Verlaufs hinter Streifen und Sternen, bei eigenen Farben leer.
  let fadePair: Pair?
  // Feine Linie um die Seitenleiste und an der Kurve: 82 % Kante, 18 % Akzent.
  let seamPair: Pair

  let bg, surface, strong, field, raised, edge, seam, text, text2, text3, accent, mark, danger: Color

  // So durchsichtig sind die Glasflaechen, aus den Einstellungen: 0 deckend, 1 ohne eigene Farbe.
  static let glassStart = 0.7
  var glass = Palette.glassStart

  // base gilt bei der Vorgabe, clear ganz rechts am Regler.
  func cover(_ base: Double, clear: Double) -> Double {
    let from = Palette.glassStart
    if glass <= from { return 1 - (1 - base) * max(0, glass) / from }
    return base + (clear - base) * (min(1, glass) - from) / (1 - from)
  }

  static let markPair = Pair(0x3F4A52, 0xB9C3CA)
  static let privat = Palette(nil)
  static let dangerPair = Pair(0xA3231A, 0xFFA59C)
  static var own = RGBA(hex: 0x3F6E8C) { didSet { cache[.eigene] = nil } }
  // Zweite bis vierte eigene Farbe.
  static var more: [RGBA] = [] { didSet { cache[.eigene] = nil } }

  static func take(_ colors: [Int]) {
    let all = colors.map { RGBA(hex: UInt32(clamping: $0)) }
    own = all.first ?? RGBA(hex: UInt32(Settings.ownStart))
    more = Array(all.dropFirst())
  }

  // Gleich hell wie der Grund mit einer Farbe, damit die Schrift ueberall lesbar bleibt.
  private static func ground(_ c: RGBA) -> Pair {
    let v = Tint.values(of: c)
    return Pair(RGBA(h: v.h, s: v.sl, l: 89), RGBA(h: v.h, s: v.s, l: 12))
  }

  // Der Verlauf in Schritten, auch zwischen zwei Farben muss Schrift lesbar sein.
  static func steps(_ g: [Pair]) -> [Pair] {
    guard g.count > 1 else { return g }
    func mid(_ a: RGBA, _ b: RGBA, _ f: Double) -> RGBA { RGBA(a.r + (b.r - a.r) * f, a.g + (b.g - a.g) * f, a.b + (b.b - a.b) * f) }
    return (0..<(g.count - 1)).flatMap { i in
      [0, 0.25, 0.5, 0.75, 1].map { Pair(mid(g[i].light, g[i + 1].light, $0), mid(g[i].dark, g[i + 1].dark, $0)) }
    }
  }
  private static var cache: [Tint: Palette] = [:]

  static func of(_ tint: Tint) -> Palette {
    if let p = cache[tint] { return p }
    let p = Palette(tint)
    cache[tint] = p
    return p
  }

  // Wellen der Startseite: vier Flaechen uebereinander, jede deckt so viel.
  static let waveCover = 0.055
  // Ganz unten liegen alle vier uebereinander.
  static let waveSum = 1 - pow(1 - waveCover, 4)

  static func waved(_ g: RGBA, _ m: RGBA) -> RGBA {
    let f = waveSum, k = 1 - f
    return RGBA(g.r * k + m.r * f, g.g * k + m.g * f, g.b * k + m.b * f)
  }

  // Mischt auch durchsichtige Farben, wie color-mix am Computer.
  static func mixed(_ x: RGBA, _ y: RGBA, _ f: Double) -> RGBA {
    let k = x.a * (1 - f), m = y.a * f, a = k + m
    guard a > 0 else { return x }
    return RGBA((x.r * k + y.r * m) / a, (x.g * k + y.g * m) / a, (x.b * k + y.b * m) / a, a)
  }

  // Dieselben Werte wie auf allen Geraeten: Grund, Flaeche, hervorgehoben, Feld, Feld aktiv, Kante, Ende des Verlaufs, Text, Text 2, Text 3, Akzent.
  // Nur das aktive Feld ist dunkel heller, sonst hebt sich die Auswahl im Schieber nicht vom Feld ab.
  private static let tones: [Tint: (light: [UInt32], dark: [UInt32])] = [
    .kobalt: (light: [0xDFECFE, 0xF1F7FF, 0xFAFCFF, 0xCFE0FA, 0xFAFCFF, 0xB4CDF2, 0xBDD6FB, 0x0B1F55, 0x2B4176, 0x41568A, 0x1746B8],
      dark: [0x08173C, 0x0E2355, 0x132C68, 0x17316F, 0x2F529F, 0x24407F, 0x143C88, 0xF2F7FF, 0xC3D3F0, 0x9DB3DD, 0x6FB0FF]),
    .ozean: (light: [0xE1F6FA, 0xF2FBFD, 0xFBFEFE, 0xD0EEF3, 0xFBFEFE, 0xB7E0E6, 0xBAEBF3, 0x0A3238, 0x1F545C, 0x2F6972, 0x186C79],
      dark: [0x073036, 0x0B434B, 0x104F59, 0x145762, 0x387984, 0x23707B, 0x0D5C68, 0xF3FBFC, 0xF8FCFC, 0xBEDDE2, 0x7DE5F4]),
    .wald: (light: [0xE3F8EF, 0xF3FCF8, 0xFBFEFD, 0xD3F0E4, 0xFBFEFD, 0xBBE2D1, 0xBFEED9, 0x0E3424, 0x1D583F, 0x2D6E52, 0x206F4D],
      dark: [0x0C3221, 0x12452F, 0x175138, 0x1C5A3F, 0x407C62, 0x2C7254, 0x165F3F, 0xF3FCF8, 0xF8FCFA, 0xBAE0D0, 0x77EEBA]),
    .salbei: (light: [0xEEF6E4, 0xF8FBF3, 0xFDFEFB, 0xE3EFD5, 0xFDFEFB, 0xD0E0BD, 0xD8EBC1, 0x223210, 0x3A541C, 0x4D6B2C, 0x4B6D25],
      dark: [0x202D11, 0x2D3E18, 0x364A1F, 0x3C5224, 0x5C7144, 0x516935, 0x3C5620, 0xF8FBF4, 0xF0F7E9, 0xC2D8A9, 0xB5DE87]),
    .sand: (light: [0xFCF3DE, 0xFEFAF1, 0xFFFDFA, 0xF7EACD, 0xFFFDFA, 0xEBDAB2, 0xF8E4B4, 0x382A0A, 0x604C20, 0x766130, 0x7F5E12],
      dark: [0x33270A, 0x473610, 0x534115, 0x5C481A, 0x7E6A3E, 0x755E29, 0x725717, 0xFCF9F3, 0xFCFBF8, 0xE1D6BC, 0xF3D181]),
    .terrakotta: (light: [0xFDE7DE, 0xFEF5F1, 0xFFFCFA, 0xF7D9CC, 0xFFFCFA, 0xECC3B1, 0xF9C8B3, 0x38180A, 0x633521, 0x7F4A34, 0x953C15],
      dark: [0x33170A, 0x472010, 0x532815, 0x5C2D1A, 0x7B4D39, 0x754029, 0x723317, 0xFCF6F3, 0xEAD2C8, 0xD4AE9E, 0xF3A07D]),
    .rubin: (light: [0xFCDEE3, 0xFEF1F3, 0xFFFAFB, 0xF7CDD4, 0xFFFAFB, 0xEBB2BC, 0xF8B4BF, 0x380A12, 0x67222E, 0x843643, 0x9C162D],
      dark: [0x320C12, 0x45121A, 0x511721, 0x5A1C26, 0x7C404A, 0x722C38, 0x701A28, 0xFCF3F4, 0xE9C4CA, 0xD199A2, 0xF08799]),
    .pflaume: (light: [0xFAE0F3, 0xFDF2FA, 0xFEFBFD, 0xF4D0EA, 0xFEFBFD, 0xE7B6DA, 0xF4B9E4, 0x380A2C, 0x672255, 0x84366F, 0x961C76],
      dark: [0x2F0F26, 0x411635, 0x4D1C40, 0x552147, 0x774469, 0x6D315D, 0x692156, 0xFBF3F9, 0xE9C4DF, 0xD29BC3, 0xE78DCF]),
    .violett: (light: [0xECDEFC, 0xF7F1FE, 0xFCFAFF, 0xE0CDF7, 0xFCFAFF, 0xCDB2EB, 0xD4B4F8, 0x200A38, 0x47256F, 0x5F398B, 0x5C18AA],
      dark: [0x1D0D30, 0x2A1343, 0x321950, 0x391E58, 0x5C427A, 0x4D2E70, 0x421D6D, 0xF7F3FC, 0xD5C4E9, 0xB195D0, 0xB88AEC]),
    .nacht: (light: [0xE0DFFB, 0xF2F1FD, 0xFBFAFE, 0xD0CEF5, 0xFBFAFE, 0xB6B4E9, 0xB8B6F6, 0x0B0A38, 0x292673, 0x403D96, 0x1E19A9],
      dark: [0x11112D, 0x1A183E, 0x201F4A, 0x252452, 0x494874, 0x373569, 0x272565, 0xF4F4FB, 0xC5C4E9, 0x9997D0, 0x9593E2]),
    .sturm: (light: [0xE8EEF3, 0xF5F8FA, 0xFCFDFD, 0xDAE2E9, 0xFCFDFD, 0xC4CFD9, 0xCAD7E2, 0x17222B, 0x30465A, 0x3F5C76, 0x415C74],
      dark: [0x181F25, 0x232C34, 0x2B353E, 0x313B45, 0x515B64, 0x44505A, 0x374653, 0xF6F7F9, 0xCED7DE, 0xA8B7C5, 0xA3B6C8]),
    .grau: (light: [0xEDEDED, 0xF7F7F7, 0xFCFCFC, 0xE2E2E2, 0xFCFCFC, 0xCFCFCF, 0xD6D6D6, 0x212121, 0x454545, 0x595959, 0x595959],
      dark: [0x1F1F1F, 0x2B2B2B, 0x343434, 0x3B3B3B, 0x5A5A5A, 0x4F4F4F, 0x454545, 0xF7F7F7, 0xD6D6D6, 0xB6B6B6, 0xB4B4B4]),
  ]

  // Deckkraft des Mosaiks. Bei hellem Akzent auf mittlerem Grund weniger, damit Namen auch auf den kraeftigsten Kacheln lesbar sind.
  func mosaic(dark: Bool) -> Double {
    let a = accentPair.value(dark: dark), t = textPair.value(dark: dark)
    let floors = Palette.steps(grounds.count > 1 ? grounds : [bgPair, fadePair ?? bgPair]).map { $0.value(dark: dark) }
    for i in stride(from: 20, to: 0, by: -1) {
      let f = Double(i) / 20
      if floors.allSatisfy({ t.contrast(Palette.mixed($0, a, Mosaic.most * f)) >= 4.55 }) { return f }
    }
    return 0
  }

  // Ohne Farbton: das Violett der privaten Tabs.
  init(_ tint: Tint?) {
    let all = tint == .eigene ? [Palette.own] + Palette.more : []
    grounds = all.count > 1 ? all.map(Palette.ground) : []
    if let t = tint.flatMap({ Palette.tones[$0] }) {
      func pair(_ i: Int) -> Pair { Pair(t.light[i], t.dark[i]) }
      bgPair = pair(0)
      surfacePair = pair(1)
      strongPair = pair(2)
      fieldPair = pair(3)
      raisedPair = pair(4)
      edgePair = pair(5)
      fadePair = pair(6)
      textPair = pair(7)
      text2Pair = pair(8)
      text3Pair = pair(9)
      accentPair = pair(10)
    } else if tint == nil {
      bgPair = Pair(0xE7DDF1, 0x1E1527)
      surfacePair = Pair(0xF2ECF8, 0x261B31)
      strongPair = Pair(0xFCFAFF, 0x30233D)
      fieldPair = Pair(0xDBCDEA, 0x33263F)
      raisedPair = Pair(0xFCFAFF, 0x523F66)
      edgePair = Pair(RGBA(60 / 255, 25 / 255, 95 / 255, 0.15), RGBA(hex: 0x43354F))
      fadePair = nil
      textPair = Pair(0x1D1428, 0xEFE8F6)
      text2Pair = Pair(0x3F3152, 0xCDBFE0)
      text3Pair = Pair(0x56466B, 0xB09FC6)
      accentPair = Pair(0x6A3FA0, 0xC9AAF2)
    } else {
      let (h, s, sl) = Tint.values(of: Palette.own)
      func c(_ s: Double, _ l: Double) -> RGBA { RGBA(h: h, s: s, l: l) }
      let ground = Pair(c(sl, 89), c(s, 12)), face = Pair(c(sl, 96), c(s, 15)), strong = Pair(c(sl, 98), c(s, 19)), field = Pair(c(sl, 82), c(s, 19))
      bgPair = ground
      surfacePair = face
      strongPair = strong
      fieldPair = field
      raisedPair = Pair(c(sl, 98), c(min(s, 20), 31))
      edgePair = Pair(RGBA(0, 0, 0, 0.12), RGBA(1, 1, 1, 0.10))
      fadePair = nil
      textPair = Pair(c(12, 10), c(8, 93))
      let mark = Palette.markPair, floors: [Pair] = [ground] + Palette.steps(grounds)
      let waves: [Pair] = floors.map { Pair(Palette.waved($0.light, mark.light), Palette.waved($0.dark, mark.dark)) }
      let low: [Pair] = floors + waves + [face, strong, field]
      func clear(_ x: Pair) -> Pair {
        Pair(x.light.readable(on: low.map(\.light), towards: c(12, 10)), x.dark.readable(on: low.map(\.dark), towards: c(8, 93)))
      }
      text2Pair = clear(Pair(c(8, 28), c(6, 71)))
      text3Pair = clear(Pair(c(6, 31), c(5, 63)))
      // Der Akzent kommt von der kraeftigsten eigenen Farbe.
      let vivid = all.map { Tint.values(of: $0) }.max { $0.s < $1.s } ?? (h: h, s: s, sl: sl)
      accentPair = Pair(RGBA(h: vivid.h, s: min(vivid.sl * 1.2, 72), l: 36), RGBA(h: vivid.h, s: min(vivid.s * 2.3, 60), l: 74))
    }
    seamPair = Pair(Palette.mixed(edgePair.light, accentPair.light, 0.18), Palette.mixed(edgePair.dark, accentPair.dark, 0.18))
    bg = bgPair.color
    surface = surfacePair.color
    strong = strongPair.color
    field = fieldPair.color
    raised = raisedPair.color
    edge = edgePair.color
    seam = seamPair.color
    text = textPair.color
    text2 = text2Pair.color
    text3 = text3Pair.color
    accent = accentPair.color
    mark = Palette.markPair.color
    danger = Palette.dangerPair.color
  }
}

struct Ground: View {
  @Environment(\.palette) private var outer
  var palette: Palette?
  var fade = false

  // Farbverlauf mit 165 Grad wie am Computer, von oben links leicht schraeg nach unten rechts.
  nonisolated static func line(_ size: CGSize) -> (from: UnitPoint, to: UnitPoint) {
    let w = max(1, size.width), h = max(1, size.height), turn = 165 * CGFloat.pi / 180
    let x = sin(turn), y = -cos(turn), half = (w * abs(x) + h * abs(y)) / 2
    let dx = x * half / w, dy = y * half / h
    return (UnitPoint(x: 0.5 - dx, y: 0.5 - dy), UnitPoint(x: 0.5 + dx, y: 0.5 + dy))
  }

  var body: some View {
    let p = palette ?? outer
    if fade, let end = p.fadePair {
      GeometryReader { g in
        let way = Ground.line(g.size)
        LinearGradient(stops: [.init(color: p.bg, location: 0.08), .init(color: end.color, location: 1)], startPoint: way.from, endPoint: way.to)
      }
    } else if p.grounds.count > 1 {
      LinearGradient(colors: p.grounds.map(\.color), startPoint: .topLeading, endPoint: .bottomTrailing)
    } else {
      p.bg
    }
  }
}

private struct PaletteKey: EnvironmentKey {
  static let defaultValue = Palette.of(.kobalt)
}

extension EnvironmentValues {
  var palette: Palette {
    get { self[PaletteKey.self] }
    set { self[PaletteKey.self] = newValue }
  }
}

enum TextSize: CGFloat {
  case meta = 12, body = 14, title = 18, view = 22
}

private struct Typo: ViewModifier {
  @Environment(\.dynamicTypeSize) private var dynamicType
  let size: TextSize, weight: UIFont.Weight

  func body(content: Content) -> some View {
    _ = dynamicType
    let base = UIFont.systemFont(ofSize: size.rawValue, weight: weight)
    let scaled = UIFontMetrics.default.scaledFont(for: base, maximumPointSize: size.rawValue * 1.6)
    return content.font(Font(scaled as CTFont).monospacedDigit())
  }
}

extension View {
  func typo(_ size: TextSize, _ weight: UIFont.Weight = .regular) -> some View {
    modifier(Typo(size: size, weight: weight))
  }
}
