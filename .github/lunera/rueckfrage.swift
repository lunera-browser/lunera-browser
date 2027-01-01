import CoreGraphics
import Foundation
// Meldet jede Aenderung der sichtbaren Abfragefenster von macOS: "<Zeit> <Fensternummern>". Liest nur Nummern und Besitzer, klickt nichts.
setvbuf(stdout, nil, _IOLBF, 0)
var zuletzt: [Int] = [-1]
while true {
  let w = CGWindowListCopyWindowInfo([.optionOnScreenOnly], kCGNullWindowID) as? [[String: Any]] ?? []
  let n = w.filter { ["SecurityAgent", "coreautha", "coreauthd", "UserNotificationCenter"].contains($0[kCGWindowOwnerName as String] as? String ?? "") }
    .filter { (($0[kCGWindowBounds as String] as? [String: Double])?["Width"] ?? 0) > 80 }.compactMap { $0[kCGWindowNumber as String] as? Int }.sorted()
  if n != zuletzt { print(Int(Date().timeIntervalSince1970), n.map(String.init).joined(separator: ",")); zuletzt = n }
  Thread.sleep(forTimeInterval: 0.5)
}
