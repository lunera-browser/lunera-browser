import SwiftUI

// Liquid Glass von Apple ab iOS 26, nur auf schwebenden Bedienelementen. Davor deckende Flächen.
enum GlassMode {
  static var on: Bool { if #available(iOS 26.0, *) { return true } else { return false } }
}

struct GlassSurface<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  let shape: S, fallback: Color?, interactive: Bool

  func body(content: Content) -> some View {
    if #available(iOS 26.0, *) {
      content.glassEffect(.regular.tint(p.surface.opacity(0.3)).interactive(interactive), in: shape)
    } else if let fallback {
      content.background(fallback, in: shape)
    } else {
      content
    }
  }
}

// Glas der Leisten. Leicht getoent, die Farben der Seite scheinen durch.
struct BarGlass<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  @Environment(\.colorSchemeContrast) private var contrast
  @Environment(\.accessibilityReduceTransparency) private var solid
  let shape: S
  // Seitenleiste auf dem iPad: Die Farben der Seite scheinen staerker durch.
  // Dazwischen, waehrend die Leiste zum Tropfen wird.
  var side = 0.0
  // Feste Toenung fuer Flaechen mit viel Text.
  var cover: Double?

  private var tint: Double {
    if let cover { return cover }
    let dark = scheme == .dark, bar = BarTint.tint(dark: dark, side: false)
    return bar + (BarTint.tint(dark: dark, side: true) - bar) * side
  }

  @ViewBuilder
  func body(content: Content) -> some View {
    if #available(iOS 26.0, *), !solid, contrast == .standard {
      content.glassEffect(.regular.tint(p.surface.opacity(tint)), in: shape)
    } else {
      content.background { shape.fill(p.surface).shadow(color: .black.opacity(0.12), radius: 12, y: 4) }
    }
  }
}

enum BarTint {
  // Eigene Farbe auf dem Glas. Mehr deckt es zu, dann sieht es nicht mehr nach Glas aus.
  static func tint(dark: Bool, side: Bool) -> Double {
    if side { return dark ? 0.3 : 0.22 }
    return dark ? 0.38 : 0.3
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
    let s = p.surfacePair.light, t = p.textPair.light, f = tint(dark: false, side: side)
    var v = Dusk.least
    while v < 255, t.contrast(mix(bare(gray: v), s, f)) < 4.55 { v += 1 }
    return v
  }

  // Was hinter einem Zeichen der Leiste zu sehen ist: Glas ueber jeder Seite, bei der dieses Aussehen gilt, Flaeche, Feld.
  static func grounds(_ p: Palette, dark isDark: Bool, side: Bool = false) -> [RGBA] {
    let s = p.surfacePair.value(dark: isDark), f = tint(dark: isDark, side: side)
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
  func glass<S: Shape>(_ shape: S, fallback: Color? = nil, interactive: Bool = true) -> some View {
    modifier(GlassSurface(shape: shape, fallback: fallback, interactive: interactive))
  }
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

struct SheetSurface: ViewModifier {
  @Environment(\.palette) private var p

  func body(content: Content) -> some View {
    if #available(iOS 26.0, *) {
      content
    } else {
      content.background(p.surface.ignoresSafeArea()).presentationCornerRadius(14)
    }
  }
}
