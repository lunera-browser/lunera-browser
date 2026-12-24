import SwiftUI

// Liquid Glass von Apple ab iOS 26, nur auf schwebenden Bedienelementen. Davor deckende Flächen.
enum GlassMode {
  static var on: Bool { if #available(iOS 26.0, *) { return true } else { return false } }
}

extension EnvironmentValues {
  // Nicht vor iOS 26 und nicht bei "Transparenz reduzieren". "Kontrast erhöhen" beachtet das Glas von iOS selbst.
  var glassReady: Bool { GlassMode.on && !accessibilityReduceTransparency }
  // Dazu darf der Regler in den Einstellungen nicht auf Aus stehen.
  var glassy: Bool { glassReady && palette.glass > 0 }
}

struct GlassSurface<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  @Environment(\.glassy) private var glassy
  let shape: S, tint: Color?, fallback: Color?, interactive: Bool
  // Darunter liegt nur die Startseite, dann darf es rechts am Regler ganz klar werden.
  var clear = false

  @ViewBuilder
  func body(content: Content) -> some View {
    if #available(iOS 26.0, *), glassy {
      if clear, p.clarity > 0 {
        content.environment(\.colorScheme, scheme).glassEffect(.clear.tint(tint).interactive(interactive), in: shape)
      } else if let tint = tint ?? GlassTint.fixed(p, dark: scheme == .dark) {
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
    return raised ? p.raised : p.field.opacity(glassy ? p.well : 1)
  }

  func body(content: Content) -> some View { content.background(fill, in: shape) }
}

// Feld oder Knopf auf einem Bogen, ein eigenes Stueck Glas. Kraeftig getoent, damit Nebentexte lesbar bleiben.
struct Pane<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  let shape: S
  // Nur bei einer Auswahl gesetzt. Ihre Flaechen sind deckend, damit die Schrift ueberall lesbar bleibt.
  var chosen: Bool?
  // live: antwortet auf den Finger, nur fuer Knoepfe.
  var live = false

  private var fill: Color {
    guard let chosen else { return p.field }
    return chosen ? p.chosen : p.calm
  }

  func body(content: Content) -> some View {
    content.background(chosen == nil ? Color.clear : fill, in: shape)
      .glass(shape, tint: fill.opacity(GlassTint.pane), fallback: fill, interactive: live)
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
  @Environment(\.glassVeil) private var veil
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

  // Klares Glas nur dort, wo jemand die Seite dahinter misst.
  private var thin: Double? { cover == nil && around == nil && p.clarity > 0 ? veil : nil }

  @ViewBuilder
  func body(content: Content) -> some View {
    if #available(iOS 26.0, *), glassy {
      if let thin {
        // Die Schrift richtet sich nach der Messung, das Glas darf sie nicht selbst umschalten.
        content.environment(\.colorScheme, scheme).glassEffect(.clear.tint(p.surface.opacity(BarTint.thin(p, veil: thin))), in: shape)
      } else if cover ?? around != nil {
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

  static func tile(_ p: Palette, clear: Bool = false) -> Double { p.cover(0.5, clear: clear ? 0 : 0.5) }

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
    let bare = GlassTint.bare(p, dark: dark)
    var f = p.home ? 0.2 : dark ? 0.38 : 0.5
    while f < 0.96 {
      let clear = bare.allSatisfy { b in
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
  static func bare(_ p: Palette, dark: Bool) -> [RGBA] {
    guard p.home else { return dark ? BarTint.bareDark : [BarTint.bare(gray: 0), BarTint.bare(gray: 255)] }
    if dark { return Array(BarTint.bareDark.prefix(2)) }
    let tones = p.floors(dark: false).map(\.tone)
    // iOS dunkelt die Startseite hinter einem Bogen etwas ab.
    return [BarTint.bare(gray: (tones.min() ?? 0) * 0.75), BarTint.bare(gray: tones.max() ?? 255)]
  }

  func grounds(_ p: Palette, dark: Bool) -> [RGBA] {
    let f = amount(p, dark: dark), base = ground(p).value(dark: dark)
    return GlassTint.bare(p, dark: dark).map { BarTint.mix($0, base, f) }
  }

  // Farbe auf dem Glas: Schrift 4,5:1, Schalter und Zeichen 3:1.
  func ink(_ c: Pair, _ p: Palette, least: Double = 4.55) -> Pair {
    Pair(c.light.readable(on: grounds(p, dark: false), towards: p.textPair.light, least: least),
         c.dark.readable(on: grounds(p, dark: true), towards: p.textPair.dark, least: least))
  }

  static func danger(_ p: Palette) -> Color { GlassTint.sheet.ink(Palette.dangerPair, p).color }
  static func accent(_ p: Palette) -> Color { GlassTint.sheet.ink(p.accentPair, p, least: 3.05).color }
}

// Klares Glas zeigt die Seite fast unveraendert. Hier steht, wie viel eigene Farbe die Schrift darauf braucht.
struct Veil: Equatable {
  struct Look: Equatable { let text, surface: RGBA }

  // So viel heller oder dunkler als gemessen darf es sein.
  static let slack = 12.0 / 255
  let light, dark: Look
  // Aussehen des Geraets.
  let night: Bool

  init(_ p: Palette, night: Bool) {
    light = Look(text: p.textPair.light, surface: p.surfacePair.light)
    dark = Look(text: p.textPair.dark, surface: p.surfacePair.dark)
    self.night = night
  }

  static func gray(_ v: Double) -> RGBA {
    let g = max(0, min(255, v)) / 255
    return RGBA(g, g, g)
  }

  // Kleinster Schleier, mit dem die Schrift auf allen diesen Farben 4,5:1 erreicht.
  static func need(_ l: Look, _ cells: [RGBA], slack: Double = Veil.slack) -> Double {
    let move = l.text.luminance < l.surface.luminance ? -slack : slack
    func shift(_ v: Double) -> Double { max(0, min(1, v + move)) }
    var i = 0
    for c in cells {
      let worst = RGBA(shift(c.r), shift(c.g), shift(c.b))
      while i < 48, l.text.contrast(BarTint.mix(worst, l.surface, Double(i) / 50)) < 4.55 { i += 1 }
    }
    return Double(i) / 50
  }

  // Auf der Startseite sind alle Farben bekannt. Unter der hereingeschobenen Leiste ist sie abgedunkelt.
  static func rest(_ p: Palette, night: Bool, shade: Double) -> Double {
    let v = Veil(p, night: night), floors = p.floors(dark: night)
    var all: [RGBA] = floors
    for c in floors { all.append(RGBA(c.r * shade, c.g * shade, c.b * shade)) }
    return need(night ? v.dark : v.light, all, slack: 0)
  }

  func need(dark: Bool, _ cells: [RGBA]) -> Double { Veil.need(dark ? self.dark : light, cells) }

  // Das Aussehen mit weniger Schleier gewinnt. Bei wenig Unterschied bleibt es beim Geraet, und wer gewechselt hat, bleibt etwas laenger.
  func choose(dark now: Bool, _ cells: [RGBA]) -> (dark: Bool, veil: Double) {
    let day = Veil.need(light, cells), dusk = Veil.need(dark, cells)
    let own = night ? dusk : day, other = night ? day : dusk
    let gain: Double = now == night ? 0.1 : 0.02
    let turn: Bool = other + gain < own
    return (turn ? !night : night, turn ? other : own)
  }
}

private struct GlassVeilKey: EnvironmentKey { static let defaultValue: Double? = nil }
private struct GlassCoverKey: EnvironmentKey { static let defaultValue: GlassTint? = nil }

extension EnvironmentValues {
  // Eigene Farbe, die klares Glas hier mindestens braucht. Leer, wo niemand die Seite misst.
  var glassVeil: Double? {
    get { self[GlassVeilKey.self] }
    set { self[GlassVeilKey.self] = newValue }
  }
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

  // Eigene Farbe auf klarem Glas: zur Mitte des Reglers hin milchiger, ganz rechts nur so viel wie noetig.
  static func thin(_ p: Palette, veil: Double) -> Double { max(veil, 0.5 * (1 - p.clarity)) }

  // Dunkelstes oder hellstes Grau, auf dem die Schrift ohne Schleier lesbar ist.
  static func edge(_ p: Palette, dark: Bool) -> RGBA {
    let t = p.textPair.value(dark: dark).luminance + 0.05
    let raw: Double = dark ? t / 4.55 - 0.05 : t * 4.55 - 0.05
    let l: Double = max(0, min(1, raw))
    return Veil.gray(255 * RGBA.level(l))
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
    if p.clarity > 0 {
      let far: RGBA = Veil.gray(isDark ? 0 : 255)
      return [edge(p, dark: isDark), far, s, p.fieldPair.value(dark: isDark)]
    }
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
  func glass<S: Shape>(_ shape: S, tint: Color? = nil, fallback: Color? = nil, interactive: Bool = true, clear: Bool = false) -> some View {
    modifier(GlassSurface(shape: shape, tint: tint, fallback: fallback, interactive: interactive, clear: clear))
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
