import AppKit
let w = 660.0, h = 400.0
for (i, out) in CommandLine.arguments.dropFirst().enumerated() {
  let s = Double(i + 1)
  let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(w * s), pixelsHigh: Int(h * s), bitsPerSample: 8, samplesPerPixel: 4,
                             hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
  NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
  let c = NSGraphicsContext.current!.cgContext
  c.scaleBy(x: s, y: s)
  c.setFillColor(NSColor(srgbRed: 0.89, green: 0.91, blue: 0.93, alpha: 1).cgColor)
  c.fill(CGRect(x: 0, y: 0, width: w, height: h))
  c.setStrokeColor(NSColor(srgbRed: 0.33, green: 0.39, blue: 0.45, alpha: 1).cgColor)
  c.setLineWidth(4); c.setLineCap(.round); c.setLineJoin(.round)
  let y = h - 190
  c.move(to: CGPoint(x: 296, y: y)); c.addLine(to: CGPoint(x: 362, y: y))
  c.move(to: CGPoint(x: 342, y: y + 20)); c.addLine(to: CGPoint(x: 362, y: y)); c.addLine(to: CGPoint(x: 342, y: y - 20))
  c.strokePath()
  try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: out))
}
