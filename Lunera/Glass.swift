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
      content.glassEffect(.regular.tint(p.surface.opacity(0.6)).interactive(interactive), in: shape)
    } else if let fallback {
      content.background(fallback, in: shape)
    } else {
      content
    }
  }
}

// Glas nur fuer die Leiste unten. Staerker getoent, damit Text und Zeichen ueber jeder Seite lesbar bleiben.
struct BarGlass<S: Shape>: ViewModifier {
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  @Environment(\.colorSchemeContrast) private var contrast
  @Environment(\.accessibilityReduceTransparency) private var solid
  let shape: S

  @ViewBuilder
  func body(content: Content) -> some View {
    if #available(iOS 26.0, *), !solid, contrast == .standard {
      content.glassEffect(.regular.tint(p.surface.opacity(scheme == .dark ? BarTint.dark : BarTint.light)), in: shape)
    } else {
      content.background { shape.fill(p.surface).shadow(color: .black.opacity(0.12), radius: 12, y: 4) }
    }
  }
}

enum BarTint {
  static let light = 0.8, dark = 0.85

  // Was hinter einem Zeichen der Leiste hoechstens zu sehen ist: ganz schwarze oder ganz weisse Seite, Feld, Flaeche.
  static func grounds(_ p: Palette, dark isDark: Bool) -> [RGBA] {
    let f = isDark ? dark : light, s = p.surfacePair.value(dark: isDark)
    func over(_ v: Double) -> RGBA { RGBA(s.r * f + v * (1 - f), s.g * f + v * (1 - f), s.b * f + v * (1 - f)) }
    return [over(0), over(1), s, p.fieldPair.value(dark: isDark)]
  }

  // Akzent fuer Raender und Balken direkt auf dem Glas.
  static func accent(_ p: Palette) -> Color {
    Pair(p.accentPair.light.readable(on: grounds(p, dark: false), towards: p.textPair.light, least: 3.05),
         p.accentPair.dark.readable(on: grounds(p, dark: true), towards: p.textPair.dark, least: 3.05)).color
  }
}

extension View {
  func glass<S: Shape>(_ shape: S, fallback: Color? = nil, interactive: Bool = true) -> some View {
    modifier(GlassSurface(shape: shape, fallback: fallback, interactive: interactive))
  }
}

struct GlassGroup<Content: View>: View {
  @ViewBuilder let content: Content

  var body: some View {
    if #available(iOS 26.0, *) {
      GlassEffectContainer(spacing: 4) { content }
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
