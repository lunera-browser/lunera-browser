// swift bogen.swift <ziel.jpg> <ordner>...: alle PNG klein nebeneinander mit Namen, hoechstens 250 KB.
import AppKit

let args = Array(CommandLine.arguments.dropFirst())
guard args.count > 1 else { fatalError("bogen.swift <ziel.jpg> <ordner>...") }
let high: CGFloat = 430, gap: CGFloat = 10, label: CGFloat = 20, most: CGFloat = 1900

struct Place { let image: NSImage, name: String, x: CGFloat, row: Int, width: CGFloat }
var places: [Place] = []
var row = 0
for dir in args.dropFirst() {
  let names = ((try? FileManager.default.contentsOfDirectory(atPath: dir)) ?? []).filter { $0.hasSuffix(".png") }.sorted()
  if names.isEmpty { continue }
  var x: CGFloat = gap
  for name in names {
    guard let data = FileManager.default.contents(atPath: dir + "/" + name), let bits = NSBitmapImageRep(data: data), bits.pixelsHigh > 0 else { continue }
    let size = NSSize(width: bits.pixelsWide, height: bits.pixelsHigh)
    let image = NSImage(size: size)
    image.addRepresentation(bits)
    let width: CGFloat = (size.width * high / size.height).rounded()
    if x > gap, x + width + gap > most {
      row += 1
      x = gap
    }
    let device = (dir as NSString).lastPathComponent
    places.append(Place(image: image, name: device + " " + name.replacingOccurrences(of: ".png", with: ""), x: x, row: row, width: width))
    x += width + gap
  }
  row += 1
}
guard !places.isEmpty else { fatalError("Keine Bilder") }

let full = NSSize(width: places.map { $0.x + $0.width + gap }.max() ?? most, height: CGFloat(row) * (high + label + gap) + gap)

func sheet(_ scale: CGFloat) -> NSBitmapImageRep {
  let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(full.width * scale), pixelsHigh: Int(full.height * scale), bitsPerSample: 8, samplesPerPixel: 4,
                             hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
  rep.size = full
  NSGraphicsContext.saveGraphicsState()
  let context = NSGraphicsContext(bitmapImageRep: rep)!
  context.imageInterpolation = .high
  NSGraphicsContext.current = context
  NSColor(white: 0.5, alpha: 1).setFill()
  NSRect(origin: .zero, size: full).fill()
  let style: [NSAttributedString.Key: Any] = [.font: NSFont.systemFont(ofSize: 13, weight: .medium), .foregroundColor: NSColor.white]
  for p in places {
    let top: CGFloat = full.height - gap - CGFloat(p.row) * (high + label + gap)
    (p.name as NSString).draw(in: NSRect(x: p.x, y: top - label, width: p.width, height: label), withAttributes: style)
    p.image.draw(in: NSRect(x: p.x, y: top - label - high, width: p.width, height: high))
  }
  context.flushGraphics()
  NSGraphicsContext.restoreGraphicsState()
  return rep
}

for scale in [1, 0.8, 0.6, 0.45] as [CGFloat] {
  let rep = sheet(scale)
  for quality in [0.75, 0.6, 0.45] {
    guard let data = rep.representation(using: .jpeg, properties: [.compressionFactor: quality]), data.count <= 250_000 else { continue }
    try data.write(to: URL(fileURLWithPath: args[0]))
    print("\(places.count) Bilder, \(data.count) Bytes, Massstab \(scale), Guete \(quality)")
    exit(0)
  }
}
fatalError("Uebersicht zu gross")
