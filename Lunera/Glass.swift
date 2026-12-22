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
