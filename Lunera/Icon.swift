import SwiftUI

struct IconShape: Shape {
  let ops: String

  func path(in rect: CGRect) -> Path {
    var p = Path()
    let k = min(rect.width, rect.height) / 24
    let t = ops.split(separator: " ")
    var i = 0
    func point() -> CGPoint {
      defer { i += 2 }
      guard i + 1 < t.count, let x = Double(t[i]), let y = Double(t[i + 1]) else { return .zero }
      return CGPoint(x: rect.minX + CGFloat(x) * k, y: rect.minY + CGFloat(y) * k)
    }
    while i < t.count {
      let op = t[i]
      i += 1
      switch op {
      case "M": p.move(to: point())
      case "L": p.addLine(to: point())
      case "C":
        let a = point(), b = point(), c = point()
        p.addCurve(to: c, control1: a, control2: b)
      case "Z": p.closeSubpath()
      default: break
      }
    }
    return p
  }
}

struct Icon: View {
  private let parts: [(kind: Character, ops: String)]
  private let size: CGFloat
  // Farbe der Teile mit C, sonst gilt die Schriftfarbe.
  private let tint: Color?

  init(_ name: String, size: CGFloat = 22) {
    self.init(data: IconData.ui[name] ?? "", size: size)
  }

  init(space name: String, tint: Color? = nil, size: CGFloat = 22) {
    self.init(data: IconData.space[name] ?? "", size: size, tint: tint)
  }

  private init(data: String, size: CGFloat, tint: Color? = nil) {
    self.size = size
    self.tint = tint
    parts = data.split(separator: "|").map { ($0.first ?? "S", String($0.dropFirst(2))) }
  }

  var body: some View {
    ZStack {
      ForEach(parts.indices, id: \.self) { i in
        if parts[i].kind == "C", let tint {
          IconShape(ops: parts[i].ops).fill(tint)
        } else if parts[i].kind != "S" {
          IconShape(ops: parts[i].ops).fill()
        } else {
          IconShape(ops: parts[i].ops)
            .stroke(style: StrokeStyle(lineWidth: 1.75 * size / 24, lineCap: .round, lineJoin: .round))
        }
      }
    }
    .frame(width: size, height: size)
    .accessibilityHidden(true)
  }
}

// Das Zeichen von Lunera, wie das App-Symbol.
struct Curve: View {
  let size: CGFloat

  var body: some View {
    let k: CGFloat = size * 0.0072
    let o: CGFloat = size * 0.14
    RoundedRectangle(cornerRadius: max(8, size * 0.22), style: .continuous)
      .fill(RGBA(hex: 0x1C59D6).color)
      .overlay {
        Path { b in
          func at(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: o + x * k, y: o + y * k) }
          b.move(to: at(30, 15))
          b.addLine(to: at(30, 48))
          b.addArc(center: at(64, 48), radius: 34 * k, startAngle: .degrees(180), endAngle: .degrees(90), clockwise: true)
          b.addLine(to: at(84, 82))
        }
        .stroke(.white, style: StrokeStyle(lineWidth: 17 * k, lineCap: .round, lineJoin: .round))
      }
      .frame(width: size, height: size)
      .accessibilityHidden(true)
  }
}

// Zwei Ebenen, jede wiederholt sich in ihrem eigenen Abstand. Die hellsten Sterne leuchten weich.
struct Stars: View {
  @Environment(\.colorScheme) private var scheme

  struct Dot { let x, y, r: CGFloat, kind: Int, alpha: Double }
  struct Layer { let edge: CGFloat, dots: [Dot] }

  static let night = read(PatternData.night), day = read(PatternData.day)
  private static let nightInk: [Color] = inks([0xFFFFFF, 0xDBE7FF, 0xBCD3FF, 0xFFF0DC])
  private static let dayInk: [Color] = inks([0x1D3F7D, 0x2B5299, 0x41619C])
  private static let nightGlow: [Gradient] = [glow(0x8FBCFF, 0.42), glow(0xC4B8FF, 0.42)]
  private static let dayGlow: [Gradient] = [glow(0x3D78E0, 0.2), glow(0x6B7FE0, 0.2)]

  private static func inks(_ all: [UInt32]) -> [Color] { all.map { (hex: UInt32) -> Color in RGBA(hex: hex).color } }

  private static func read(_ all: [(edge: Int, dots: String)]) -> [Layer] {
    var layers: [Layer] = []
    for one in all {
      let n: [Int] = one.dots.split(separator: " ").compactMap { Int($0) }
      var dots: [Dot] = []
      for i in stride(from: 0, to: n.count - 4, by: 5) {
        let x: CGFloat = CGFloat(n[i]) / 10
        let y: CGFloat = CGFloat(n[i + 1]) / 10
        let r: CGFloat = CGFloat(n[i + 2]) / 100
        let alpha: Double = Double(n[i + 4]) / 100
        dots.append(Dot(x: x, y: y, r: r, kind: n[i + 3], alpha: alpha))
      }
      layers.append(Layer(edge: CGFloat(one.edge), dots: dots))
    }
    return layers
  }

  private static func glow(_ hex: UInt32, _ a: Double) -> Gradient {
    let c: Color = RGBA(hex: hex).color
    let steps: [(Double, CGFloat)] = [(1, 0), (0.5, 0.18), (0.14, 0.5), (0, 1)]
    var stops: [Gradient.Stop] = []
    for (part, at) in steps { stops.append(Gradient.Stop(color: c.opacity(a * part), location: at)) }
    return Gradient(stops: stops)
  }

  var body: some View {
    let dark = scheme == .dark
    let sky: [Layer] = dark ? Stars.night : Stars.day
    let ink: [Color] = dark ? Stars.nightInk : Stars.dayInk
    let glow: [Gradient] = dark ? Stars.nightGlow : Stars.dayGlow
    Canvas { (c: inout GraphicsContext, size: CGSize) in
      for layer in sky {
        for d in layer.dots { Stars.draw(d, edge: layer.edge, size: size, ink: ink, glow: glow, in: &c) }
      }
    }
    .allowsHitTesting(false)
    .accessibilityHidden(true)
  }

  nonisolated private static func draw(_ d: Dot, edge: CGFloat, size: CGSize, ink: [Color], glow: [Gradient], in c: inout GraphicsContext) {
    let wide: CGFloat = size.width + d.r
    let high: CGFloat = size.height + d.r
    let side: CGFloat = d.r * 2
    for x in stride(from: d.x - edge, to: wide, by: edge) where x > -d.r {
      for y in stride(from: d.y - edge, to: high, by: edge) where y > -d.r {
        let spot = Path(ellipseIn: CGRect(x: x - d.r, y: y - d.r, width: side, height: side))
        if d.kind >= 8 {
          let middle = CGPoint(x: x, y: y)
          c.fill(spot, with: .radialGradient(glow[d.kind - 8], center: middle, startRadius: 0, endRadius: d.r))
        } else {
          c.fill(spot, with: .color(ink[d.kind].opacity(d.alpha)))
        }
      }
    }
  }
}

// Ruhige Wellen am unteren Rand, ueber die ganze Breite. Vier Flaechen liegen uebereinander.
struct Waves: View {
  @Environment(\.palette) private var p
  static let count = 4

  var body: some View {
    GeometryReader { g in
      ForEach(0..<Waves.count, id: \.self) { i in
        Waves.path(i, in: g.size).fill(p.mark.opacity(Palette.waveCover))
      }
    }
    .clipped()
    .allowsHitTesting(false)
    .accessibilityHidden(true)
  }

  // Niedrige Fenster bekommen niedrigere, schmale flachere Wellen.
  static func path(_ i: Int, in size: CGSize) -> Path {
    let n = CGFloat(i), w = size.width, h = size.height
    let k: CGFloat = min(1, h / 820), a: CGFloat = (70 - 8 * n) * k * min(1, w / 900)
    let y: CGFloat = h - (300 - 72 * n) * k
    return Path { b in
      b.move(to: CGPoint(x: -20, y: y + a))
      b.addCurve(to: CGPoint(x: w * 0.55, y: y - a * 0.2),
                 control1: CGPoint(x: w * 0.22, y: y + a * 1.5), control2: CGPoint(x: w * 0.3, y: y - a))
      b.addCurve(to: CGPoint(x: w + 20, y: y - a * 0.9),
                 control1: CGPoint(x: w * 0.8, y: y + a * 0.6), control2: CGPoint(x: w * 0.85, y: y + a))
      b.addLine(to: CGPoint(x: w + 20, y: h + 20))
      b.addLine(to: CGPoint(x: -20, y: h + 20))
      b.closeSubpath()
    }
  }
}

// Drei zarte Bahnen aus kleinen Kacheln, unten rechts. Das Bild wird je Groesse einmal gezeichnet und dann behalten.
struct Stripes: View {
  @Environment(\.palette) private var p
  @Environment(\.displayScale) private var scale
  // So hoch steht unten die Leiste, ohne sie laeuft das Muster ueber den Rand hinaus.
  var bar: CGFloat?

  var body: some View {
    GeometryReader { g in
      let m = Mosaic(size: g.size, bar: bar, scale: scale)
      if m.cell > 0 {
        Image(uiImage: Mosaic.image(cell: m.cell, scale: scale)).renderingMode(.template)
          .foregroundStyle(p.accent)
          .offset(x: m.origin.x, y: m.origin.y)
      }
    }
    .clipped()
    .allowsHitTesting(false)
    .accessibilityHidden(true)
  }
}

struct Mosaic {
  // Vorlage: 1400 auf 900 in Kacheln zu 10. Links von Spalte 91 und unter 800 ist sie leer.
  static let first = 91, columns = 140, rows = 80, foot: CGFloat = 800
  static let step = 0.016, most = 0.16

  // Kante einer Kachel in Pixeln, immer ganz, damit alle gleich scharf sind.
  let cell: Int
  let origin: CGPoint

  init(size: CGSize, bar: CGFloat?, scale: CGFloat) {
    let room: CGFloat = size.height - (bar ?? 0)
    let fit: CGFloat = min(1, min(size.width / 640, room / 760))
    guard fit > 0, scale > 0 else { cell = 0; origin = .zero; return }
    let pixels: CGFloat = (10 * fit * scale).rounded(.down)
    let c: Int = max(4, Int(pixels))
    let k: CGFloat = CGFloat(c) / scale / 10
    // Mit Leiste endet der Bogen knapp darueber.
    var low: CGFloat = size.height - 870 * k
    if let bar { low = size.height - bar - 8 - Mosaic.foot * k }
    let span: CGFloat = 1360 - CGFloat(Mosaic.first * 10)
    let left: CGFloat = size.width - span * k
    func whole(_ v: CGFloat) -> CGFloat { (v * scale).rounded() / scale }
    cell = c
    origin = CGPoint(x: whole(left), y: whole(low))
  }

  @MainActor private static var kept: (cell: Int, scale: CGFloat, image: UIImage)?

  @MainActor static func image(cell: Int, scale: CGFloat) -> UIImage {
    if let k = kept, k.cell == cell, k.scale == scale { return k.image }
    let f = UIGraphicsImageRendererFormat()
    f.scale = scale
    f.opaque = false
    f.preferredRange = .standard
    let wide: CGFloat = CGFloat((columns - first) * cell) / scale
    let high: CGFloat = CGFloat(rows * cell) / scale
    let size = CGSize(width: wide, height: high)
    let image = UIGraphicsImageRenderer(size: size, format: f).image { r in
      let c = r.cgContext
      c.scaleBy(x: 1 / scale, y: 1 / scale)
      for (i, level) in PatternData.mosaic.enumerated() {
        let n: [Int] = level.split(separator: " ").compactMap { Int($0) }
        let alpha: CGFloat = CGFloat(Double(i + 1) * step)
        c.setFillColor(UIColor(white: 0, alpha: alpha).cgColor)
        var tiles: [CGRect] = []
        for j in stride(from: 0, to: n.count - 2, by: 3) {
          let part: Double = Double(n[j + 2] * cell) / 100
          let side: Int = max(1, Int(part.rounded()))
          let gap: Int = (cell - side) / 2
          let x: Int = (n[j] - first) * cell + gap
          let y: Int = n[j + 1] * cell + gap
          tiles.append(CGRect(x: x, y: y, width: side, height: side))
        }
        c.fill(tiles)
      }
    }
    kept = (cell, scale, image)
    return image
  }
}
