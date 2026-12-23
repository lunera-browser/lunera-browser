import SwiftUI

// Liquid Glass von Apple ab iOS 26, nur auf schwebenden Bedienelementen. Davor deckende Flächen.
enum GlassMode {
  static var on: Bool { if #available(iOS 26.0, *) { return true } else { return false } }

  // Schalter des Geraets, die Glas abstellen.
  enum Stop: Equatable { case clear, contrast }

  static func stop(solid: Bool, contrast: Bool) -> Stop? { solid ? .clear : contrast ? .contrast : nil }
}

extension EnvironmentValues {
  // Nicht vor iOS 26, nicht bei "Transparenz reduzieren" und nicht bei "Kontrast erhöhen".
  var glassReady: Bool { GlassMode.on && glassStop == nil }
  var glassStop: GlassMode.Stop? { GlassMode.stop(solid: accessibilityReduceTransparency, contrast: colorSchemeContrast != .standard) }
  // Dazu darf der Regler in den Einstellungen nicht auf Aus stehen.
  var glassy: Bool { glassReady && palette.glass > 0 }
}

struct GlassSurface<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  @Environment(\.glassy) private var glassy
  let shape: S, tint: Color?, fallback: Color?, interactive: Bool

  @ViewBuilder
  func body(content: Content) -> some View {
    if #available(iOS 26.0, *), glassy {
      if let tint = tint ?? GlassTint.fixed(p, dark: scheme == .dark) {
        // Kleines Glas schaltet die Schrift ueber dunklem Grund selbst um. Mit fester Toenung waere sie dann unlesbar.
        content.environment(\.colorScheme, scheme).glassEffect(.regular.tint(tint).interactive(interactive), in: shape)
      } else {
        content.glassEffect(.regular.tint(p.surface.opacity(p.cover(0.3, clear: 0))).interactive(interactive), in: shape)
      }
    } else if let fill = fallback ?? (GlassMode.on ? p.surface : nil) {
      content.background(fill, in: shape)
    } else {
      content
    }
  }
}

// Feld oder Auswahl auf einer Glasflaeche. Kein zweites Glas darueber, sondern eine durchscheinende Mulde.
struct Well<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  let shape: S
  var on = true, raised = false

  private var fill: Color {
    if !on { return .clear }
    return raised ? p.raised : p.field.opacity(glassy ? GlassTint.well : 1)
  }

  func body(content: Content) -> some View { content.background(fill, in: shape) }
}

// Feld oder Knopf auf einem Bogen, ein eigenes Stueck Glas. Kraeftig getoent, damit Nebentexte lesbar bleiben.
struct Pane<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  let shape: S
  // live: antwortet auf den Finger, nur fuer Knoepfe.
  var raised = false, live = false

  func body(content: Content) -> some View {
    let fill = raised ? p.raised : p.field
    content.glass(shape, tint: fill.opacity(raised ? GlassTint.strong : GlassTint.pane), fallback: fill, interactive: live)
  }
}

// Kraeftiger Knopf, der frei schwebt. Feste Farben, damit Schrift und Flaeche immer zusammenpassen.
struct Strong<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  let shape: S

  func body(content: Content) -> some View {
    let dark = scheme == .dark
    let ink = Color(uiColor: p.bgPair.value(dark: dark).ui), fill = Color(uiColor: p.textPair.value(dark: dark).ui)
    content.foregroundStyle(ink).glass(shape, tint: fill.opacity(GlassTint.strong), fallback: fill)
  }
}

// Glas der Leisten. Leicht getoent, die Farben der Seite scheinen durch.
struct BarGlass<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  @Environment(\.glassy) private var glassy
  @Environment(\.glassCover) private var around
  let shape: S
  // Seitenleiste auf dem iPad: Die Farben der Seite scheinen staerker durch.
  // Dazwischen, waehrend die Leiste zum Tropfen wird.
  var side = 0.0
  // Fuer Flaechen, die nicht dunkel werden, wenn es darunter dunkel ist.
  var cover: GlassTint?

  private var tint: Color {
    let dark = scheme == .dark
    if let cover = cover ?? around { return cover.color(p, dark: dark) }
    let bar = BarTint.tint(p, dark: dark, side: false)
    return p.surface.opacity(bar + (BarTint.tint(p, dark: dark, side: true) - bar) * side)
  }

  @ViewBuilder
  func body(content: Content) -> some View {
    if #available(iOS 26.0, *), glassy {
      if cover ?? around != nil {
        content.environment(\.colorScheme, scheme).glassEffect(.regular.tint(tint), in: shape)
      } else {
        content.glassEffect(.regular.tint(tint), in: shape)
      }
    } else {
      content.background { shape.fill(p.surface).shadow(color: .black.opacity(0.12), radius: 12, y: 4) }
    }
  }
}

// Toenung fuer Glas, das ueber allem lesbar sein muss, auch ueber einer schwarzen Seite.
enum GlassTint {
  // Leiste oder Menue: Schrift und Zeichen. Bogen: auch Nebentexte und Felder.
  case bar, sheet

  static let well = 0.6, pane = 0.8, strong = 0.9

  static func tile(_ p: Palette) -> Double { p.cover(0.5, clear: 0.5) }

  // Mit viel eigener Farbe darf kleines Glas die Schrift nicht mehr selbst umschalten.
  static func fixed(_ p: Palette, dark: Bool) -> Color? { p.glass < Palette.glassStart ? GlassTint.bar.color(p, dark: dark) : nil }

  func ground(_ p: Palette) -> Pair { self == .bar ? p.surfacePair : p.bgPair }

  // Nur so viel eigene Farbe, wie die Schrift braucht. Der Regler kann mehr daraus machen, nie weniger.
  func amount(_ p: Palette, dark: Bool) -> Double {
    let least = self.least(p, dark: dark)
    return p.cover(least, clear: least)
  }

  private func least(_ p: Palette, dark: Bool) -> Double {
    let base = ground(p).value(dark: dark), field = p.fieldPair.value(dark: dark)
    let text = p.textPair.value(dark: dark), text2 = p.text2Pair.value(dark: dark)
    var f = dark ? 0.38 : 0.5
    while f < 0.96 {
      let clear = GlassTint.bare(dark: dark).allSatisfy { b in
        let g = BarTint.mix(b, base, f)
        if text.contrast(g) < 4.55 { return false }
        if self == .bar { return text2.contrast(g) >= 3.05 }
        return text2.contrast(g) >= 4.55 && text2.contrast(BarTint.mix(g, field, GlassTint.well)) >= 4.55
      }
      if clear { break }
      f += 0.02
    }
    return f
  }

  func color(_ p: Palette, dark: Bool) -> Color {
    (self == .bar ? p.surface : p.bg).opacity(amount(p, dark: dark))
  }

  // Glas ohne Toenung ueber den schwierigsten Seiten.
  static func bare(dark: Bool) -> [RGBA] { dark ? BarTint.bareDark : [BarTint.bare(gray: 0), BarTint.bare(gray: 255)] }

  func grounds(_ p: Palette, dark: Bool) -> [RGBA] {
    let f = amount(p, dark: dark), base = ground(p).value(dark: dark)
    return GlassTint.bare(dark: dark).map { BarTint.mix($0, base, f) }
  }

  // Farbe auf dem Glas: Schrift 4,5:1, Schalter und Zeichen 3:1.
  func ink(_ c: Pair, _ p: Palette, least: Double = 4.55) -> Pair {
    Pair(c.light.readable(on: grounds(p, dark: false), towards: p.textPair.light, least: least),
         c.dark.readable(on: grounds(p, dark: true), towards: p.textPair.dark, least: least))
  }

  static func danger(_ p: Palette) -> Color { GlassTint.sheet.ink(Palette.dangerPair, p).color }
  static func accent(_ p: Palette) -> Color { GlassTint.sheet.ink(p.accentPair, p, least: 3.05).color }
}

private struct GlassCoverKey: EnvironmentKey { static let defaultValue: GlassTint? = nil }

extension EnvironmentValues {
  var glassCover: GlassTint? {
    get { self[GlassCoverKey.self] }
    set { self[GlassCoverKey.self] = newValue }
  }
}

enum BarTint {
  // Eigene Farbe auf dem Glas. Mehr deckt es zu, dann sieht es nicht mehr nach Glas aus.
  // Ohne eigene Farbe bleibt es lesbar, weil die Leiste dann frueher dunkel wird.
  static func tint(_ p: Palette, dark: Bool, side: Bool) -> Double {
    let base = side ? (dark ? 0.3 : 0.22) : (dark ? 0.38 : 0.3)
    return p.cover(base, clear: 0)
  }

  // Glas ohne Toenung, gemessen an Bildern aus dem Simulator (iOS 26). Hell ueber schwarzer und weisser Seite, dazwischen gerechnet.
  static func bare(gray v: Double) -> RGBA { mix(RGBA(hex: 0x0C0C0C), RGBA(hex: 0xF2F2F2), v / 255) }
  // Dunkel ueber schwarzer, weisser und gruener Seite.
  static let bareDark = [RGBA(hex: 0x181616), RGBA(hex: 0x1F242A), RGBA(hex: 0x2C6D02)]

  static func mix(_ g: RGBA, _ s: RGBA, _ f: Double) -> RGBA {
    RGBA(g.r + (s.r - g.r) * f, g.g + (s.g - g.g) * f, g.b + (s.b - g.b) * f)
  }

  // Dunkelstes Grau einer Seite, ueber dem dunkle Schrift auf dem hellen Glas sicher lesbar ist. Darunter wird die Leiste dunkel.
  static func level(_ p: Palette, side: Bool) -> Double {
    let s = p.surfacePair.light, t = p.textPair.light, f = tint(p, dark: false, side: side)
    // Mit genug eigener Farbe ist die Schrift auch ueber Schwarz lesbar, dann bleibt die Leiste hell.
    if t.contrast(mix(bare(gray: 0), s, f)) >= 4.55 { return 0 }
    var v = Dusk.least
    while v < 255, t.contrast(mix(bare(gray: v), s, f)) < 4.55 { v += 1 }
    return v
  }

  // Was hinter einem Zeichen der Leiste zu sehen ist: Glas ueber jeder Seite, bei der dieses Aussehen gilt, Flaeche, Feld.
  static func grounds(_ p: Palette, dark isDark: Bool, side: Bool = false) -> [RGBA] {
    let s = p.surfacePair.value(dark: isDark), f = tint(p, dark: isDark, side: side)
    let bases = isDark ? bareDark : [bare(gray: level(p, side: side)), bare(gray: 255)]
    return bases.map { mix($0, s, f) } + [s, p.fieldPair.value(dark: isDark)]
  }

  // Akzent fuer Raender und Balken direkt auf dem Glas.
  static func accent(_ p: Palette, side: Bool = false) -> Color {
    Pair(p.accentPair.light.readable(on: grounds(p, dark: false, side: side), towards: p.textPair.light, least: 3.05),
         p.accentPair.dark.readable(on: grounds(p, dark: true, side: side), towards: p.textPair.dark, least: 3.05)).color
  }
}

extension View {
  func glass<S: Shape>(_ shape: S, tint: Color? = nil, fallback: Color? = nil, interactive: Bool = true) -> some View {
    modifier(GlassSurface(shape: shape, tint: tint, fallback: fallback, interactive: interactive))
  }

  func pane<S: Shape>(_ shape: S) -> some View { modifier(Pane(shape: shape)) }

  func well<S: Shape>(_ shape: S) -> some View { modifier(Well(shape: shape)) }
}

struct GlassGroup<Content: View>: View {
  var spacing: CGFloat = 4
  @ViewBuilder let content: Content

  var body: some View {
    if #available(iOS 26.0, *) {
      GlassEffectContainer(spacing: spacing) { content }
    } else {
      content
    }
  }
}

// Der Bogen ist das Glas des Systems, darauf liegt nur die Toenung.
struct SheetSurface: ViewModifier {
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  @Environment(\.verticalSizeClass) private var height
  @Environment(\.glassy) private var glassy
  let cover: GlassTint
  // Fuellt fast die ganze Hoehe.
  var tall = false

  // Im Querformat fuellt ein Bogen das ganze iPhone und ist nie Glas.
  private var glass: Bool { glassy && height != .compact }
  // Form und Hoehe bleiben gleich, auch wenn der Regler auf Aus steht.
  private var free: Bool { GlassMode.on && height != .compact }

  private var fill: Color {
    if glass { return cover.color(p, dark: scheme == .dark) }
    return cover == .bar ? p.surface : p.bg
  }

  // Beim Drehen bleibt es dieselbe Ansicht, sonst ginge Getipptes verloren.
  @ViewBuilder
  func body(content: Content) -> some View {
    let sheet = content.background(fill.ignoresSafeArea()).presentationCornerRadius(free ? nil : 14)
    if tall { sheet.presentationDetents([.top(free)]) } else { sheet }
  }
}

extension PresentationDetent {
  // In voller Hoehe macht iOS den Bogen deckend, knapp darunter bleibt er Glas.
  static func top(_ free: Bool) -> PresentationDetent { free ? .fraction(0.97) : .large }
}
