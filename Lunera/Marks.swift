import Foundation

enum Marks {
  #if DEBUG
  private static let begun = Date()
  private static let file = ProcessInfo.processInfo.environment["LUNERA_ZEITEN"]
  #endif

  static func add(_ name: String) {
    #if DEBUG
    let line = String(format: "%.1f s %@\n", Date().timeIntervalSince(begun), name)
    guard let file else { return }
    if let h = FileHandle(forWritingAtPath: file) {
      h.seekToEndOfFile()
      h.write(Data(line.utf8))
      try? h.close()
    } else {
      try? Data(line.utf8).write(to: URL(fileURLWithPath: file))
    }
    #endif
  }
}
