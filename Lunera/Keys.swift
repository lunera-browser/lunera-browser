import Combine
import UIKit

// Wo die Bildschirmtastatur wirklich steht. Aendert sie nachtraeglich ihre Hoehe, rechnet WebKit das nicht in den Platz zum Schieben ein.
@MainActor
final class Keys {
  static let shared = Keys()
  private var frame: CGRect?
  private var watch: [AnyCancellable] = []

  private init() {
    let all = NotificationCenter.default
    let up: [Notification.Name] = [
      UIResponder.keyboardWillShowNotification, UIResponder.keyboardWillChangeFrameNotification,
      UIResponder.keyboardDidShowNotification, UIResponder.keyboardDidChangeFrameNotification,
    ]
    for name in up {
      all.publisher(for: name).sink { [weak self] note in self?.take(note) }.store(in: &watch)
    }
    all.publisher(for: UIResponder.keyboardDidHideNotification).sink { [weak self] _ in self?.frame = nil }.store(in: &watch)
  }

  private func take(_ note: Notification) {
    if let f = note.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect { frame = f }
  }

  // Oberkante in der Ansicht. Eine schwebende oder angeschlossene Tastatur verdeckt nichts, was weichen muesste.
  func top(in view: UIView) -> CGFloat? {
    guard let frame, let window = view.window, frame.width >= window.bounds.width - 1 else { return nil }
    let r: CGRect = view.convert(frame, from: window.screen.coordinateSpace)
    guard r.minY > 0, view.bounds.maxY - r.minY > 100 else { return nil }
    return r.minY
  }
}
