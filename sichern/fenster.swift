
import CoreGraphics
import Foundation
for w in CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]] ?? [] {
  let b = w[kCGWindowBounds as String] as? [String: Double] ?? [:]
  if (b["Width"] ?? 0) > 200, (b["Height"] ?? 0) > 100, (w[kCGWindowLayer as String] as? Int ?? 0) < 25 { print(w[kCGWindowNumber as String] ?? 0, w[kCGWindowOwnerName as String] ?? "", Int(b["Width"]!), Int(b["Height"]!)) }
}
