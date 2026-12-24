
import AppKit
let app = NSApplication.shared; app.setActivationPolicy(.regular)
DispatchQueue.main.async {
  let t = Date(); let p = NSSavePanel(); p.nameFieldStringValue = "probe.html"
  print("Dialog gebaut nach", Date().timeIntervalSince(t)); fflush(stdout)
  p.begin { _ in exit(0) }
  print("Dialog gerufen nach", Date().timeIntervalSince(t)); fflush(stdout)
}
app.run()
