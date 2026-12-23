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

struct Curve: View {
  @Environment(\.palette) private var p
  let size: CGFloat

  var body: some View {
    Path { b in
      let k = size / 100
      b.move(to: CGPoint(x: 30 * k, y: 15 * k))
      b.addLine(to: CGPoint(x: 30 * k, y: 48 * k))
      b.addArc(center: CGPoint(x: 64 * k, y: 48 * k), radius: 34 * k, startAngle: .degrees(180), endAngle: .degrees(90), clockwise: true)
      b.addLine(to: CGPoint(x: 84 * k, y: 82 * k))
    }
    .stroke(p.mark, style: StrokeStyle(lineWidth: 17 * size / 100, lineCap: .round, lineJoin: .round))
    .frame(width: size, height: size)
    .accessibilityHidden(true)
  }
}

// Feste Punkte, gleich verteilt wie in den anderen Fassungen.
struct Stars: View {
  @Environment(\.palette) private var p

  private static let dots: [(x: Double, y: Double, r: Double)] = {
    var n = 7
    func next() -> Double {
      n = n * 16807 % 2147483647
      return Double(n) / 2147483647
    }
    return (0..<70).map { _ in
      let x = next(), y = next()
      return (x: x, y: y, r: 0.6 + next() * 1.1)
    }
  }()

  var body: some View {
    GeometryReader { g in
      let w = Double(g.size.width), h = Double(g.size.height)
      Path { b in
        for d in Stars.dots {
          let x = d.x * w - d.r, y = d.y * h - d.r, q = d.r * 2
          b.addEllipse(in: CGRect(x: x, y: y, width: q, height: q))
        }
      }
      .fill(p.mark.opacity(0.35))
    }
    .allowsHitTesting(false)
    .accessibilityHidden(true)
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

struct Stripes: View {
  @Environment(\.palette) private var p
  // Ohne festen Wert passt sich das Zeichen in die freie Flaeche ein.
  var scale: CGFloat?
  var offset = CGSize(width: 40, height: 30)

  var body: some View {
    GeometryReader { g in
      let k = scale ?? min(900.0 / 1400, g.size.height / 538)
      let ox = scale == nil ? g.size.width - 1420 * k : g.size.width + offset.width - 1400 * k
      let oy = scale == nil ? g.size.height - 805 * k : g.size.height + offset.height - 900 * k
      ForEach(0..<(scale == nil && g.size.height < 120 ? 0 : 4), id: \.self) { i in
        Path { b in
          let n = CGFloat(i)
          func at(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: ox + x * k, y: oy + y * k) }
          b.move(to: at(1040 - 42 * n, 420 - 48 * n))
          b.addLine(to: at(1040 - 42 * n, 560))
          b.addArc(center: at(1150, 560), radius: (110 + 42 * n) * k, startAngle: .degrees(180), endAngle: .degrees(90), clockwise: true)
          b.addLine(to: at(1440, 670 + 42 * n))
        }
        .stroke(p.mark.opacity(0.1), style: StrokeStyle(lineWidth: 17 * k, lineCap: .round))
      }
    }
    .clipped()
    .allowsHitTesting(false)
    .accessibilityHidden(true)
  }
}
