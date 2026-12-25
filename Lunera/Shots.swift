import Combine
import UIKit

// WebKit holt ein Bild einer sichtbaren Seite direkt beim Zeichendienst von iOS und haelt so lange den Hauptfaden an.
// Messungen warten deshalb, bis die Tastatur steht, und nach einem langsamen Bild laenger auf das naechste.
@MainActor
final class Shots {
  static let shared = Shots()
  private var moving = 0.0, free = 0.0
  private var watch: [AnyCancellable] = []

  private init() {
    let all = NotificationCenter.default
    for name in [UIResponder.keyboardWillShowNotification, UIResponder.keyboardWillHideNotification] {
      // Meldet iOS das Ende nicht, geht es nach 1,2 s trotzdem weiter.
      all.publisher(for: name).sink { [weak self] _ in self?.moving = Shots.now + 1.2 }.store(in: &watch)
    }
    for name in [UIResponder.keyboardDidShowNotification, UIResponder.keyboardDidHideNotification] {
      all.publisher(for: name).sink { [weak self] _ in self?.moving = Shots.now + 0.15 }.store(in: &watch)
    }
  }

  private static var now: Double { ProcessInfo.processInfo.systemUptime }

  nonisolated static func pause(after took: Double) -> Double { min(5, max(0, took) * 4) }

  var waits: Bool { max(moving, free) > Shots.now }

  func ready() async {
    while !Task.isCancelled {
      let left = max(moving, free) - Shots.now
      if left <= 0 { return }
      try? await Task.sleep(nanoseconds: UInt64(left * 1_000_000_000))
    }
  }

  func time(_ work: () -> Void) {
    let from = Shots.now
    work()
    let took = Shots.now - from
    free = max(free, Shots.now + Shots.pause(after: took))
    #if DEBUG
    if took > 0.3, ProcessInfo.processInfo.environment["LUNERA_TAKT"] != nil { Marks.add(String(format: "Bild hielt den Hauptfaden %.1f s an", took)) }
    #endif
  }
}
