import SwiftUI
import UIKit
import WebKit

// Bilder fuer die Tab-Uebersicht. Private Tabs kommen nie auf die Platte.
@MainActor
final class Previews: ObservableObject {
  @Published private var version = 0
  private let cache = NSCache<NSString, UIImage>()
  private var secret: [UUID: UIImage] = [:]
  private var cached = Set<UUID>()
  // Hier liegt nichts auf der Platte, dann wird nicht bei jedem Zeichnen wieder gesucht.
  private var none = Set<UUID>()
  private let directory: URL
  private let queue = DispatchQueue(label: "lu.lunera.vorschau", qos: .utility)

  init(directory: URL) {
    self.directory = directory
    cache.countLimit = 40
  }

  private func file(_ id: UUID) -> URL { directory.appendingPathComponent(id.uuidString + ".jpg") }

  func image(for id: UUID) -> UIImage? {
    if let i = secret[id] { return i }
    let key = id.uuidString as NSString
    if let i = cache.object(forKey: key) { return i }
    if none.contains(id) { return nil }
    guard let i = UIImage(contentsOfFile: file(id).path) else {
      none.insert(id)
      return nil
    }
    cache.setObject(i, forKey: key)
    cached.insert(id)
    return i
  }

  func put(_ image: UIImage, for id: UUID, secret isSecret: Bool) {
    version += 1
    none.remove(id)
    if isSecret {
      secret[id] = image
      return
    }
    cache.setObject(image, forKey: id.uuidString as NSString)
    cached.insert(id)
    let target = file(id), folder = directory
    queue.async {
      try? FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
      try? image.jpegData(compressionQuality: 0.7)?.write(to: target, options: .atomic)
    }
  }

  // Behaelt nur die Bilder dieser Tabs.
  func keep(_ ids: Set<UUID>) {
    secret = secret.filter { ids.contains($0.key) }
    for id in cached.subtracting(ids) { cache.removeObject(forKey: id.uuidString as NSString) }
    cached.formIntersection(ids)
    none.formIntersection(ids)
    let names = Set(ids.map { $0.uuidString + ".jpg" }), folder = directory
    queue.async {
      let files = (try? FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)) ?? []
      for f in files where !names.contains(f.lastPathComponent) { try? FileManager.default.removeItem(at: f) }
    }
  }

  func clear() {
    cache.removeAllObjects()
    cached = []
    secret = [:]
    version += 1
    let folder = directory
    queue.async { try? FileManager.default.removeItem(at: folder) }
  }

  func flush() { queue.sync {} }

  func capture(_ tab: Tab) {
    guard tab.browser.settings.tabLook == .images, tab.failure == nil, let page = tab.url,
          let w = tab.view, w.window != nil, !w.isHidden, w.url != nil, w.bounds.width > 0 else { return }
    let c = WKSnapshotConfiguration()
    c.snapshotWidth = NSNumber(value: Pad.on ? 320 : 200)
    c.afterScreenUpdates = false
    // Ohne den leeren Streifen, den die Seite fuer das schwebende Feld frei haelt.
    if w.scrollView.contentInset.top > 0 { c.rect = w.bounds.inset(by: UIEdgeInsets(top: max(0, w.scrollView.contentInset.top), left: 0, bottom: 0, right: 0)) }
    let ground = (w.backgroundColor ?? .white).resolvedColor(with: w.traitCollection)
    Shots.shared.time {
      w.takeSnapshot(with: c) { [weak self, weak tab, weak w] image, _ in
        MainActor.assumeIsolated {
          guard let self, let tab, let w, let image, tab.view === w, tab.url == page,
                tab.browser.settings.tabLook == .images else { return }
          let format = UIGraphicsImageRendererFormat.preferred()
          format.opaque = true
          let area = CGRect(origin: .zero, size: image.size)
          let solid = UIGraphicsImageRenderer(size: image.size, format: format).image { x in
            ground.setFill()
            x.fill(area)
            image.draw(in: area)
          }
          self.put(solid, for: tab.id, secret: tab.isPrivate)
        }
      }
    }
  }
}
