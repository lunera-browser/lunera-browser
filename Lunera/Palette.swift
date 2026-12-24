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
  case kobalt, sturm, ruhe, nacht, grau, schiefer, ozean, salbei, wald, sand, terrakotta, pflaume, eigene

  var names: (String, String) {
    switch self {
    case .kobalt: return ("Kobalt", "Cobalt")
    case .sturm: return ("Sturm", "Storm")
    case .ruhe: return ("Ruhe", "Calm")
    case .nacht: return ("Nachtblau", "Night blue")
    case .grau: return ("Grau", "Gray")
    case .schiefer: return ("Schiefer", "Slate")
    case .ozean: return ("Ozean", "Ocean")
    case .salbei: return ("Salbei", "Sage")
    case .wald: return ("Wald", "Forest")
    case .sand: return ("Sand", "Sand")
    case .terrakotta: return ("Terrakotta", "Terracotta")
    case .pflaume: return ("Pflaume", "Plum")
    case .eigene: return ("Eigene", "Custom")
    }
  }

  var values: (h: Double, s: Double, sl: Double) {
    switch self {
    case .kobalt: return (222, 55, 62)
    case .sturm: return (210, 20, 16)
    case .ruhe: return (70, 12, 24)
    case .nacht: return (232, 20, 55)
    case .grau: return (0, 0, 0)
    case .schiefer: return (205, 16, 24)
    case .ozean: return (192, 42, 55)
    case .salbei: return (95, 26, 38)
    case .wald: return (150, 32, 40)
    case .sand: return (40, 32, 62)
    case .terrakotta: return (14, 38, 60)
    case .pflaume: return (285, 32, 45)
    case .eigene:
      return Tint.values(of: Palette.own)
    }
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

  // Nur Kobalt: Ende des leichten Verlaufs hinter den Sternen und die feine Linie davor.
  let fadePair, seamPair: Pair?
  // Linie der Kurve. Die Kante allein waere auf dem Verlauf kaum zu sehen.
  var seam: Color { seamPair?.color ?? edge }

  let bg, surface, strong, field, raised, edge, text, text2, text3, accent, mark, danger: Color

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

  // Ohne Farbton: das Violett der privaten Tabs.
  init(_ tint: Tint?) {
    let (h, s, sl) = tint?.values ?? (h: 270, s: 30, sl: 45)
    func c(_ s: Double, _ l: Double) -> RGBA { RGBA(h: h, s: s, l: l) }
    let all = tint == .eigene ? [Palette.own] + Palette.more : []
    grounds = all.count > 1 ? all.map(Palette.ground) : []
    fadePair = tint == .kobalt ? Pair(0xBDD6FB, 0x143C88) : nil
    // 82 % Kante, 18 % Akzent.
    seamPair = tint == .kobalt ? Pair(0x98B5E8, 0x325496) : nil
    switch tint {
    case nil:
      bgPair = Pair(0xE7DDF1, 0x1E1527)
      surfacePair = Pair(0xF2ECF8, 0x261B31)
      strongPair = Pair(0xFCFAFF, 0x30233D)
      fieldPair = Pair(0xDBCDEA, 0x33263F)
      raisedPair = Pair(0xFCFAFF, 0x523F66)
      edgePair = Pair(RGBA(60 / 255, 25 / 255, 95 / 255, 0.15), RGBA(hex: 0x43354F))
      textPair = Pair(0x1D1428, 0xEFE8F6)
      text2Pair = Pair(0x3F3152, 0xCDBFE0)
      text3Pair = Pair(0x56466B, 0xB09FC6)
      accentPair = Pair(0x6A3FA0, 0xC9AAF2)
    case .kobalt:
      bgPair = Pair(0xDFECFE, 0x08173C)
      surfacePair = Pair(0xF1F7FF, 0x0E2355)
      strongPair = Pair(0xFAFCFF, 0x132C68)
      fieldPair = Pair(0xCFE0FA, 0x17316F)
      // Dunkel heller als am Computer, sonst hebt sich die Auswahl im Schieber nicht vom Feld ab.
      raisedPair = Pair(0xFAFCFF, 0x2F529F)
      edgePair = Pair(0xB4CDF2, 0x24407F)
      textPair = Pair(0x0B1F55, 0xF2F7FF)
      text2Pair = Pair(0x2B4176, 0xC3D3F0)
      text3Pair = Pair(0x41568A, 0x9DB3DD)
      accentPair = Pair(0x1746B8, 0x6FB0FF)
    case .sturm:
      bgPair = Pair(0xE1E6EA, 0x12171C)
      surfacePair = Pair(0xEEF1F3, 0x181D23)
      strongPair = Pair(0xF9FAFB, 0x20262D)
      fieldPair = Pair(0xD4DAE0, 0x282F37)
      raisedPair = Pair(0xF9FAFB, 0x434D58)
      edgePair = Pair(RGBA(20 / 255, 35 / 255, 50 / 255, 0.14), RGBA(hex: 0x353D45))
      textPair = Pair(0x121A22, 0xE6EAED)
      text2Pair = Pair(0x36424D, 0xB9C3CA)
      text3Pair = Pair(0x4C5965, 0x97A3AD)
      accentPair = Pair(0x2F5980, 0x8FB3D9)
    case .ruhe:
      bgPair = Pair(c(24, 86), c(9, 13))
      surfacePair = Pair(RGBA(h: 66, s: 30, l: 92), c(8, 16))
      strongPair = Pair(RGBA(h: 62, s: 36, l: 95), c(8, 20))
      fieldPair = Pair(c(20, 80), c(8, 20))
      raisedPair = Pair(RGBA(h: 62, s: 36, l: 95), c(8, 32))
      edgePair = Pair(RGBA(0, 0, 0, 0.12), RGBA(1, 1, 1, 0.10))
      textPair = Pair(c(14, 16), RGBA(h: 60, s: 12, l: 85))
      text2Pair = Pair(c(10, 28), RGBA(h: 60, s: 8, l: 70))
      text3Pair = Pair(c(8, 32), RGBA(h: 60, s: 7, l: 64))
      accentPair = Pair(RGBA(h: 78, s: 34, l: 26), RGBA(h: 66, s: 30, l: 72))
    default:
      bgPair = Pair(c(sl, 89), c(s, 12))
      surfacePair = Pair(c(sl, 96), c(s, 15))
      strongPair = Pair(c(sl, 98), c(s, 19))
      fieldPair = Pair(c(sl, 82), c(s, 19))
      edgePair = Pair(RGBA(0, 0, 0, 0.12), RGBA(1, 1, 1, 0.10))
      textPair = Pair(c(12, 10), c(8, 93))
      if tint == .eigene {
        let mark = Palette.markPair, floors: [Pair] = [bgPair] + Palette.steps(grounds)
        let waves: [Pair] = floors.map { Pair(Palette.waved($0.light, mark.light), Palette.waved($0.dark, mark.dark)) }
        let low: [Pair] = floors + waves + [surfacePair, strongPair, fieldPair]
        func clear(_ x: Pair) -> Pair {
          Pair(x.light.readable(on: low.map(\.light), towards: c(12, 10)), x.dark.readable(on: low.map(\.dark), towards: c(8, 93)))
        }
        raisedPair = Pair(c(sl, 98), c(min(s, 20), 31))
        text2Pair = clear(Pair(c(8, 28), c(6, 71)))
        text3Pair = clear(Pair(c(6, 31), c(5, 63)))
      } else {
        raisedPair = Pair(c(sl, 98), c(s, 31))
        text2Pair = Pair(c(8, 28), c(6, 71))
        text3Pair = Pair(c(6, 31), c(5, 63))
      }
      // Der Akzent kommt von der kraeftigsten eigenen Farbe.
      let vivid = all.map { Tint.values(of: $0) }.max { $0.s < $1.s } ?? (h: h, s: s, sl: sl)
      accentPair = Pair(RGBA(h: vivid.h, s: min(vivid.sl * 1.2, 72), l: 36), RGBA(h: vivid.h, s: min(vivid.s * 2.3, 60), l: 74))
    }
    bg = bgPair.color
    surface = surfacePair.color
    strong = strongPair.color
    field = fieldPair.color
    raised = raisedPair.color
    edge = edgePair.color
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
  var stars = false

  // Farbverlauf mit 165 Grad wie am Computer, von oben links leicht schraeg nach unten rechts.
  nonisolated static func line(_ size: CGSize) -> (from: UnitPoint, to: UnitPoint) {
    let w = max(1, size.width), h = max(1, size.height), turn = 165 * CGFloat.pi / 180
    let x = sin(turn), y = -cos(turn), half = (w * abs(x) + h * abs(y)) / 2
    let dx = x * half / w, dy = y * half / h
    return (UnitPoint(x: 0.5 - dx, y: 0.5 - dy), UnitPoint(x: 0.5 + dx, y: 0.5 + dy))
  }

  var body: some View {
    let p = palette ?? outer
    if stars, let end = p.fadePair {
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
