// Stellt den Hauptbildschirm auf einen HiDPI-Modus (2x), sofern er einen anbietet, der fuer ein 1440x900-Fenster reicht.
import CoreGraphics
let id = CGMainDisplayID()
let opts = [kCGDisplayShowDuplicateLowResolutionModes: true] as CFDictionary
let modes = (CGDisplayCopyAllDisplayModes(id, opts) as? [CGDisplayMode]) ?? []
for m in modes { print("Modus \(m.width)x\(m.height) Punkte, \(m.pixelWidth)x\(m.pixelHeight) Pixel") }
let fit = modes.filter { $0.pixelWidth == 2 * $0.width && $0.width >= 1512 && $0.height >= 945 }
  .min { $0.width < $1.width }
if let m = fit {
  var c: CGDisplayConfigRef?
  CGBeginDisplayConfiguration(&c)
  CGConfigureDisplayWithDisplayMode(c, id, m, nil)
  print("HiDPI gesetzt: \(m.width)x\(m.height), Ergebnis \(CGCompleteDisplayConfiguration(c, .forSession).rawValue)")
} else {
  print("Kein passender HiDPI-Modus: Fensterbilder in 1x, scharfe Fassungen in render-2x")
}
