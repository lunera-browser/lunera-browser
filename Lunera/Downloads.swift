import Combine
import QuickLook
import UIKit
import WebKit

@MainActor
final class Downloads: NSObject, ObservableObject, WKDownloadDelegate {
  enum Notice: Equatable { case started(String), saved(String), failed }

  @MainActor
  final class Job: ObservableObject, Identifiable {
    let id = UUID()
    let download: WKDownload
    // Aus einem privaten Tab: kommt nicht in die Liste.
    let secret: Bool
    fileprivate(set) var name = ""
    @Published fileprivate(set) var percent: Int?
    fileprivate var watcher: AnyCancellable?

    init(_ d: WKDownload, secret: Bool) {
      download = d
      self.secret = secret
    }
  }

  @Published private(set) var notice: Notice?
  @Published private(set) var jobs: [Job] = []
  @Published private(set) var records: [DownloadRecord]
  private var asking: [ObjectIdentifier: Job] = [:]
  private var preview: Preview?
  private let store: Store
  private let settings: Settings

  init(store: Store, settings: Settings) {
    self.store = store
    self.settings = settings
    records = store.loadDownloads()
  }

  static var folder: URL {
    #if targetEnvironment(macCatalyst)
    return FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask)[0]
    #else
    return FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    #endif
  }

  static func target(_ suggested: String, in dir: URL) -> URL {
    let clean = suggested.replacingOccurrences(of: "/", with: "_").replacingOccurrences(of: ":", with: "_")
      .trimmingCharacters(in: CharacterSet(charactersIn: ". "))
    let name = clean.isEmpty ? "Download" : clean
    let ext = String((name as NSString).pathExtension.prefix(16))
    let base = String((name as NSString).deletingPathExtension.prefix(80))
    func make(_ n: Int) -> URL {
      let stem = n == 0 ? base : "\(base) \(n + 1)"
      return dir.appendingPathComponent(ext.isEmpty ? stem : stem + "." + ext)
    }
    var n = 0
    while FileManager.default.fileExists(atPath: make(n).path) { n += 1 }
    return make(n)
  }

  func size(_ bytes: Int64) -> String { bytes.formatted(.byteCount(style: .file).locale(settings.locale)) }

  // MARK: Laden

  func take(_ d: WKDownload, secret: Bool) {
    asking[ObjectIdentifier(d)] = Job(d, secret: secret)
    d.delegate = self
  }

  func download(_ d: WKDownload, decideDestinationUsing response: URLResponse, suggestedFilename: String,
                completionHandler: @escaping @MainActor @Sendable (URL?) -> Void) {
    let key = ObjectIdentifier(d)
    let name = Downloads.target(suggestedFilename, in: Downloads.folder).lastPathComponent
    let length = response.expectedContentLength
    let about = [length > 0 ? size(length) : "", Address.display(response.url)].filter { !$0.isEmpty }.joined(separator: ", ")
    Task { [weak self] in
      let yes = await self?.ask(name, about) ?? false
      guard let self, yes, let job = self.asking.removeValue(forKey: key) else {
        self?.asking[key] = nil
        return completionHandler(nil)
      }
      let u = Downloads.target(suggestedFilename, in: Downloads.folder)
      job.name = u.lastPathComponent
      job.watcher = d.progress.publisher(for: \.fractionCompleted)
        .map { Int(max(0, min(1, $0)) * 100) }
        .removeDuplicates()
        .receive(on: DispatchQueue.main)
        .sink { [weak job] n in MainActor.assumeIsolated { job?.percent = d.progress.isIndeterminate ? nil : n } }
      self.jobs.insert(job, at: 0)
      self.show(.started(job.name), seconds: 4)
      completionHandler(u)
    }
  }

  private func ask(_ name: String, _ about: String) async -> Bool {
    guard let top = await Browser.freeController() else { return false }
    return await withCheckedContinuation { answer in
      let a = UIAlertController(title: settings.t("Datei herunterladen?", "Download file?"),
                                message: about.isEmpty ? name : name + "\n" + about, preferredStyle: .alert)
      a.addAction(UIAlertAction(title: settings.t("Abbrechen", "Cancel"), style: .cancel) { _ in answer.resume(returning: false) })
      a.addAction(UIAlertAction(title: settings.t("Herunterladen", "Download"), style: .default) { _ in answer.resume(returning: true) })
      top.present(a, animated: true)
    }
  }

  private func finish(_ d: WKDownload) -> Job? {
    guard let i = jobs.firstIndex(where: { $0.download === d }) else { return nil }
    return jobs.remove(at: i)
  }

  func downloadDidFinish(_ d: WKDownload) {
    guard let job = finish(d) else { return }
    let path = Downloads.folder.appendingPathComponent(job.name).path
    let bytes = (try? FileManager.default.attributesOfItem(atPath: path)[.size] as? NSNumber)?.int64Value ?? 0
    if !job.secret {
      records.insert(DownloadRecord(name: job.name, size: bytes, date: Date()), at: 0)
      store.saveDownloads(records)
    }
    show(.saved(job.name), seconds: 8)
  }

  func download(_ d: WKDownload, didFailWithError error: Error, resumeData: Data?) {
    asking[ObjectIdentifier(d)] = nil
    guard let job = finish(d) else { return }
    removePartial(job)
    show(.failed, seconds: 5)
  }

  func cancel(_ job: Job) {
    jobs.removeAll { $0 === job }
    job.download.cancel { [weak self] _ in self?.removePartial(job) }
  }

  // Nur die eigene, unfertige Datei: Ihr Name war beim Start noch frei.
  private func removePartial(_ job: Job) {
    try? FileManager.default.removeItem(at: Downloads.folder.appendingPathComponent(job.name))
  }

  // MARK: Liste

  func exists(_ name: String) -> Bool {
    FileManager.default.fileExists(atPath: Downloads.folder.appendingPathComponent(name).path)
  }

  func forget(since: Date?) {
    records.removeAll { since == nil || $0.date >= since! }
    store.saveDownloads(records)
  }

  // Die Datei selbst bleibt erhalten.
  func forget(_ id: UUID) {
    records.removeAll { $0.id == id }
    store.saveDownloads(records)
  }

  @MainActor
  private final class Preview: NSObject, QLPreviewControllerDataSource {
    let url: URL
    init(_ url: URL) { self.url = url }
    func numberOfPreviewItems(in controller: QLPreviewController) -> Int { 1 }
    func previewController(_ controller: QLPreviewController, previewItemAt index: Int) -> QLPreviewItem { url as NSURL }
  }

  func open(_ name: String) {
    guard exists(name), let top = Browser.topController() else { return }
    notice = nil
    let p = Preview(Downloads.folder.appendingPathComponent(name))
    preview = p
    let c = QLPreviewController()
    c.dataSource = p
    top.present(c, animated: true)
  }

  func hideNotice() { notice = nil }

  private func show(_ n: Notice, seconds: UInt64) {
    notice = n
    Task { [weak self] in
      try? await Task.sleep(nanoseconds: seconds * 1_000_000_000)
      if self?.notice == n { self?.notice = nil }
    }
  }
}
