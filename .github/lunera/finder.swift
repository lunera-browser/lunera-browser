import Foundation
// Hoert wie der Finder auf den Fortschritt der Dateien in einem Ordner
setbuf(stdout, nil)
let u = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
let s = Progress.addSubscriber(forFileURL: u) { p in
  print("START \(p.fileURL?.lastPathComponent ?? "?") \(p.fileOperationKind?.rawValue ?? "?")")
  return { print("ENDE") }
}
print("BEREIT")
RunLoop.main.run(until: Date(timeIntervalSinceNow: 600))
withExtendedLifetime(s) {}
