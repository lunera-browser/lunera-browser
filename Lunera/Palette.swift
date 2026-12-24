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

  // Grau mit dieser Helligkeit, von 0 bis 1.
  static func level(_ l: Double) -> Double {
    if l <= 0.0030353 { return l * 12.92 }
    let root: Double = pow(l, 1 / 2.4)
    return 1.055 * root - 0.055
  }

  // Grau, das gleich hell ist, von 0 bis 255.
  var tone: Double { 255 * RGBA.level(luminance) }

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

  // Auswahl: Gewaehltes traegt den Farbton, alles andere bleibt hell und ruhig.
  let chosenPair, onChosenPair, calmPair: Pair
  let chosen, onChosen, calm: Color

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

  // 0: milchiges Glas, 1: ganz klares. Beginnt rechts von der Vorgabe.
  var clarity: Double {
    let part: Double = (glass - Palette.glassStart) / (1 - Palette.glassStart)
    return max(0, min(1, part))
  }
  // So deckend ist ein Feld auf dem Glas.
  var well: Double { GlassTint.well - 0.35 * clarity }
  // Unter einem Bogen liegt nur die Startseite, deren Farben bekannt sind.
  var home = false

  // Was auf der Startseite hinter einer Flaeche liegen kann: Grund, Ende des Verlaufs, Mosaik und Wellen.
  func floors(dark: Bool) -> [RGBA] {
    let all: [Pair] = grounds.count > 1 ? grounds : [bgPair, fadePair ?? bgPair]
    let g: [RGBA] = all.map { $0.value(dark: dark) }
    let a = accentPair.value(dark: dark), m = Palette.markPair.value(dark: dark)
    let tiles: [RGBA] = g.map { Palette.mixed($0, a, Mosaic.most) }
    let waves: [RGBA] = g.map { Palette.waved($0, m) }
    return g + tiles + waves
  }

  func over(home: Bool) -> Palette {
    var p = self
    p.home = home
    return p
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
    func mid(_ a: RGBA, _ b: RGBA, _ f: Double) -> RGBA {
      let r: Double = a.r + (b.r - a.r) * f
      let g: Double = a.g + (b.g - a.g) * f
      let u: Double = a.b + (b.b - a.b) * f
      return RGBA(r, g, u)
    }
    let parts: [Double] = [0, 0.25, 0.5, 0.75, 1]
    var out: [Pair] = []
    for i in 0..<(g.count - 1) {
      let a: Pair = g[i], b: Pair = g[i + 1]
      for f in parts {
        let light: RGBA = mid(a.light, b.light, f)
        let dark: RGBA = mid(a.dark, b.dark, f)
        out.append(Pair(light, dark))
      }
    }
    return out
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
    let k: Double = x.a * (1 - f), m: Double = y.a * f, a: Double = k + m
    guard a > 0 else { return x }
    let r: Double = (x.r * k + y.r * m) / a
    let g: Double = (x.g * k + y.g * m) / a
    let b: Double = (x.b * k + y.b * m) / a
    return RGBA(r, g, b, a)
  }

  // Dieselben Werte wie auf allen Geraeten: Grund, Flaeche, hervorgehoben, Feld, Feld aktiv, Kante, Ende des Verlaufs, Text, Text 2, Text 3, Akzent.
  // Nur das aktive Feld ist dunkel heller, sonst hebt sich die Auswahl im Schieber nicht vom Feld ab.
  private static func tones(_ t: Tint) -> (light: [UInt32], dark: [UInt32])? {
    let light: [UInt32], dark: [UInt32]
    switch t {
    case .kobalt:
      light = [0xDFECFE, 0xF1F7FF, 0xFAFCFF, 0xCFE0FA, 0xFAFCFF, 0xB4CDF2, 0xBDD6FB, 0x0B1F55, 0x2B4176, 0x41568A, 0x1746B8]
      dark = [0x08173C, 0x0E2355, 0x132C68, 0x17316F, 0x2F529F, 0x24407F, 0x143C88, 0xF2F7FF, 0xC3D3F0, 0x9DB3DD, 0x6FB0FF]
    case .ozean:
      light = [0xE1F6FA, 0xF2FBFD, 0xFBFEFE, 0xD0EEF3, 0xFBFEFE, 0xB7E0E6, 0xD5F2F6, 0x0A3238, 0x205760, 0x316E77, 0x19707D]
      dark = [0x073036, 0x0A3E46, 0x0D444D, 0x114B54, 0x356D76, 0x23707B, 0x0B3C44, 0xF3FBFC, 0xCFE9ED, 0x9ECCD4, 0x71E2F4]
    case .wald:
      light = [0xE3F8EF, 0xF3FCF8, 0xFBFEFD, 0xD3F0E4, 0xFBFEFD, 0xBBE2D1, 0xD7F4E7, 0x0E3424, 0x1F5C41, 0x2F7255, 0x21734F]
      dark = [0x0C3221, 0x11402B, 0x144630, 0x184D36, 0x386D55, 0x2C7254, 0x113E2B, 0xF3FCF8, 0xCFEDE0, 0x97D0B8, 0x77EEBA]
    case .salbei:
      light = [0xEEF6E4, 0xF8FBF3, 0xFDFEFB, 0xE3EFD5, 0xFDFEFB, 0xD0E0BD, 0xE6F2D9, 0x223210, 0x3D581D, 0x51702E, 0x4E7026]
      dark = [0x202D11, 0x293A17, 0x2E401A, 0x34461F, 0x53653E, 0x516935, 0x293817, 0xF8FBF4, 0xD7E9C4, 0xB4D095, 0xB5DE87]
    case .sand:
      light = [0xFCF3DE, 0xFEFAF1, 0xFFFDFA, 0xF7EACD, 0xFFFDFA, 0xEBDAB2, 0xFAEED1, 0x382A0A, 0x635021, 0x796432, 0x846213]
      dark = [0x33270A, 0x42320F, 0x483812, 0x4F3E16, 0x6D5D36, 0x755E29, 0x403110, 0xFCF9F3, 0xE9DEC4, 0xD0BE95, 0xF2CC73]
    case .terrakotta:
      light = [0xFDE7DE, 0xFEF5F1, 0xFFFCFA, 0xF7D9CC, 0xFFFCFA, 0xECC3B1, 0xFADDD1, 0x38180A, 0x6F3B25, 0x8A5138, 0xA34117]
      dark = [0x33170A, 0x472010, 0x532815, 0x5C2D1A, 0x7B4D39, 0x754029, 0x401E10, 0xFCF6F3, 0xE9CFC4, 0xD3AD9C, 0xF29E7A]
    case .rubin:
      light = [0xFCDEE3, 0xFEF1F3, 0xFFFAFB, 0xF7CDD4, 0xFFFAFB, 0xEBB2BC, 0xFAD1D8, 0x380A12, 0x732633, 0x963D4C, 0xAA1830]
      dark = [0x320C12, 0x45121A, 0x511721, 0x5A1C26, 0x7C404A, 0x722C38, 0x3E1118, 0xFCF3F4, 0xE9C4CA, 0xD199A2, 0xF08799]
    case .pflaume:
      light = [0xFAE0F3, 0xFDF2FA, 0xFEFBFD, 0xF4D0EA, 0xFEFBFD, 0xE7B6DA, 0xF7D4EE, 0x380A2C, 0x73265E, 0x933C7C, 0xA31F80]
      dark = [0x2F0F26, 0x411635, 0x4D1C40, 0x552147, 0x774469, 0x6D315D, 0x3A1530, 0xFBF3F9, 0xE9C4DF, 0xD29BC3, 0xE68BCE]
    case .violett:
      light = [0xECDEFC, 0xF7F1FE, 0xFCFAFF, 0xE0CDF7, 0xFCFAFF, 0xCDB2EB, 0xE4D1FA, 0x200A38, 0x4A2673, 0x683E98, 0x5C18AA]
      dark = [0x1D0D30, 0x2A1343, 0x321950, 0x391E58, 0x5C427A, 0x4D2E70, 0x26123D, 0xF7F3FC, 0xD5C4E9, 0xB195D0, 0xB88AEC]
    case .nacht:
      light = [0xE0DFFB, 0xF2F1FD, 0xFBFAFE, 0xD0CEF5, 0xFBFAFE, 0xB6B4E9, 0xD4D3F8, 0x0B0A38, 0x292673, 0x413E98, 0x1E19A9]
      dark = [0x11112D, 0x1A183E, 0x201F4A, 0x252452, 0x494874, 0x373569, 0x181738, 0xF4F4FB, 0xC5C4E9, 0x9997D0, 0x9593E2]
    case .sturm:
      light = [0xE8EEF3, 0xF5F8FA, 0xFCFDFD, 0xDAE2E9, 0xFCFDFD, 0xC4CFD9, 0xDEE6ED, 0x17222B, 0x364E63, 0x456480, 0x45637D]
      dark = [0x181F25, 0x232C34, 0x2B353E, 0x313B45, 0x515B64, 0x44505A, 0x20282F, 0xF6F7F9, 0xCED7DE, 0xA8B7C5, 0xA3B6C8]
    case .grau:
      light = [0xEDEDED, 0xF7F7F7, 0xFCFCFC, 0xE2E2E2, 0xFCFCFC, 0xCFCFCF, 0xE6E6E6, 0x212121, 0x4C4C4C, 0x626262, 0x616161]
      dark = [0x1F1F1F, 0x2B2B2B, 0x343434, 0x3B3B3B, 0x5A5A5A, 0x4F4F4F, 0x282828, 0xF7F7F7, 0xD6D6D6, 0xB6B6B6, 0xB4B4B4]
    case .eigene: return nil
    }
    return (light: light, dark: dark)
  }

  // Ohne Farbton: das Violett der privaten Tabs.
  init(_ tint: Tint?) {
    let all: [RGBA] = tint == .eigene ? [Palette.own] + Palette.more : []
    grounds = all.count > 1 ? all.map(Palette.ground) : []
    if let tint, let t = Palette.tones(tint) {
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
      let ground: Pair = Pair(c(sl, 89), c(s, 12))
      let face: Pair = Pair(c(sl, 96), c(s, 15))
      let strong: Pair = Pair(c(sl, 98), c(s, 19))
      let field: Pair = Pair(c(sl, 82), c(s, 19))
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
        let light: RGBA = x.light.readable(on: low.map(\.light), towards: c(12, 10))
        let dark: RGBA = x.dark.readable(on: low.map(\.dark), towards: c(8, 93))
        return Pair(light, dark)
      }
      text2Pair = clear(Pair(c(8, 28), c(6, 71)))
      text3Pair = clear(Pair(c(6, 31), c(5, 63)))
      // Der Akzent kommt von der kraeftigsten eigenen Farbe.
      var vivid: (h: Double, s: Double, sl: Double) = (h: h, s: s, sl: sl)
      for one in all {
        let v = Tint.values(of: one)
        if v.s > vivid.s { vivid = v }
      }
      let deep: Double = min(vivid.sl * 1.2, 72), pale: Double = min(vivid.s * 2.3, 60)
      accentPair = Pair(RGBA(h: vivid.h, s: deep, l: 36), RGBA(h: vivid.h, s: pale, l: 74))
    }
    seamPair = Pair(Palette.mixed(edgePair.light, accentPair.light, 0.18), Palette.mixed(edgePair.dark, accentPair.dark, 0.18))
    let white = RGBA(1, 1, 1), night: RGBA = bgPair.dark
    let day: RGBA = accentPair.light.readable(on: [white], towards: textPair.light)
    let late: RGBA = accentPair.dark.readable(on: [night], towards: textPair.dark)
    chosenPair = Pair(day, late)
    onChosenPair = Pair(white, night)
    calmPair = Pair(raisedPair.light, fieldPair.dark)
    chosen = chosenPair.color
    onChosen = onChosenPair.color
    calm = calmPair.color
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
    let w: CGFloat = max(1, size.width), h: CGFloat = max(1, size.height)
    let turn: CGFloat = 165 * CGFloat.pi / 180
    let x: CGFloat = sin(turn), y: CGFloat = -cos(turn)
    let across: CGFloat = w * abs(x), down: CGFloat = h * abs(y)
    let half: CGFloat = (across + down) / 2
    let dx: CGFloat = x * half / w, dy: CGFloat = y * half / h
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
