import SwiftUI

struct LibraryScreen: View {
  enum Part: Hashable { case history, bookmarks, downloads }

  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var store: Store
  @EnvironmentObject private var browser: Browser
  @EnvironmentObject private var downloads: Downloads
  @Environment(\.palette) private var p
  @Environment(\.dismiss) private var dismiss
  @Environment(\.glassy) private var glassy
  @State private var part: Part
  @State private var query = ""
  @State private var asking = false
  @State private var editing: Bookmark?

  // Meldet, dass eine Seite gewaehlt ist, damit auch die Tab-Uebersicht darunter zugeht.
  private let opened: () -> Void

  init(start: Part, opened: @escaping () -> Void = {}) {
    _part = State(initialValue: start)
    self.opened = opened
  }

  private struct Day: Identifiable {
    let id: Date, name: String
    var visits: [Visit]
  }

  private var days: [Day] {
    let q = query.trimmingCharacters(in: .whitespaces)
    let cal = Calendar.current
    let f = DateFormatter()
    f.locale = s.locale
    f.setLocalizedDateFormatFromTemplate("EEEEdMMMMyyyy")
    var out: [Day] = []
    for v in store.history where q.isEmpty || Store.matches(q, v.title, v.url) {
      // Meist gehoert der Eintrag zum selben Tag wie der davor, das spart den Kalender.
      if let start = out.last?.id, v.date >= start, v.date < start.addingTimeInterval(82800) { out[out.count - 1].visits.append(v); continue }
      let d = cal.startOfDay(for: v.date)
      if out.last?.id == d { out[out.count - 1].visits.append(v); continue }
      let name = cal.isDateInToday(d) ? s.t("Heute", "Today") : cal.isDateInYesterday(d) ? s.t("Gestern", "Yesterday") : f.string(from: d)
      out.append(Day(id: d, name: name, visits: [v]))
    }
    return out
  }

  private var prompt: String {
    switch part {
    case .history: return s.t("Verlauf durchsuchen", "Search history")
    case .bookmarks: return s.t("Lesezeichen durchsuchen", "Search bookmarks")
    case .downloads: return s.t("Downloads durchsuchen", "Search downloads")
    }
  }

  private var files: [DownloadRecord] {
    let q = query.trimmingCharacters(in: .whitespaces)
    return q.isEmpty ? downloads.records : downloads.records.filter { $0.name.range(of: q, options: [.caseInsensitive, .diacriticInsensitive]) != nil }
  }

  private var marks: [Bookmark] {
    let q = query.trimmingCharacters(in: .whitespaces)
    return q.isEmpty ? store.bookmarks : store.bookmarks.filter { Store.matches(q, $0.title, $0.url) }
  }

  var body: some View {
    VStack(spacing: 0) {
      HStack(spacing: 0) {
        Segments(options: [(.history, s.t("Verlauf", "History")), (.bookmarks, s.t("Lesezeichen", "Bookmarks")), (.downloads, s.t("Downloads", "Downloads"))], value: $part)
        if part == .history, !store.history.isEmpty {
          IconButton("trash", s.t("Verlauf löschen", "Clear history"), glass: true) { asking = true }
        }
        IconButton("x", s.t("Schließen", "Close"), glass: true) { dismiss() }.accessibilityIdentifier("schliessen")
      }
      .padding(.leading, 16).padding(.trailing, 4).padding(.top, 12)
      SearchField(prompt: prompt, text: $query)
        .padding(.horizontal, 16).padding(.vertical, 12)
      content
    }
    .modifier(SheetSurface(cover: .sheet, tall: true))
    .onChange(of: part) { _ in query = "" }
    .confirmationDialog(s.t("Verlauf löschen", "Clear history"), isPresented: $asking, titleVisibility: .visible) {
      Button(s.t("Letzte Stunde", "Last hour"), role: .destructive) { store.clearHistory(since: Date().addingTimeInterval(-3600)) }
      Button(s.t("Heute", "Today"), role: .destructive) { store.clearHistory(since: Calendar.current.startOfDay(for: Date())) }
      Button(s.t("Letzte 7 Tage", "Last 7 days"), role: .destructive) { store.clearHistory(since: Date().addingTimeInterval(-7 * 86400)) }
      Button(s.t("Alles", "Everything"), role: .destructive) { store.clearHistory(since: nil) }
      Button(s.t("Abbrechen", "Cancel"), role: .cancel) {}
    }
    .sheet(item: $editing) { b in BookmarkEditor(bookmark: b).data(browser).environment(\.palette, p.over(home: false)).tint(p.accent) }
  }

  @ViewBuilder
  private var content: some View {
    switch part {
    case .history:
      let list = days
      if list.isEmpty {
        Empty(query.isEmpty ? s.t("Kein Verlauf", "No history") : s.t("Nichts gefunden", "Nothing found"))
      } else {
        List {
          ForEach(list) { d in
            if glassy {
              // Ein Streifen, der oben stehen bleibt, braeuchte auf dem Glas eine eigene Flaeche. Deshalb laeuft er mit.
              name(d).listRowInsets(EdgeInsets()).listRowSeparator(.hidden).listRowBackground(Color.clear)
              visits(d)
            } else {
              Section { visits(d) } header: { name(d).background(p.bg).listRowInsets(EdgeInsets()) }
            }
          }
        }
        .modifier(PlainList())
        .environment(\.defaultMinListRowHeight, 32)
      }
    case .bookmarks:
      let list = marks
      if list.isEmpty {
        Empty(query.isEmpty ? s.t("Keine Lesezeichen", "No bookmarks") : s.t("Nichts gefunden", "Nothing found"))
      } else {
        List {
          ForEach(list) { b in
            row(b.url, b.title, Address.display(b.url)) { store.removeBookmark(b.id) }
              .contextMenu {
                Button(s.t("Bearbeiten …", "Edit …")) { editing = b }
                let tile = store.shortcut(for: b.url)
                Button(tile == nil ? s.t("Zur Startseite hinzufügen", "Add to start page") : s.t("Von der Startseite entfernen", "Remove from start page")) {
                  if let tile { store.removeShortcut(tile.id) } else { store.saveShortcut(Bookmark(url: b.url, title: b.title)) }
                }
                Button(s.t("Löschen", "Delete"), role: .destructive) { store.removeBookmark(b.id) }
              }
          }
          .onMove { from, to in if query.isEmpty { store.moveBookmarks(from, to) } }
        }
        .modifier(PlainList())
      }
    case .downloads:
      let list = files, jobs = query.isEmpty ? downloads.jobs : []
      if list.isEmpty, jobs.isEmpty {
        Empty(query.isEmpty ? s.t("Keine Downloads", "No downloads") : s.t("Nichts gefunden", "Nothing found"))
      } else {
        List {
          ForEach(jobs) { j in
            JobRow(job: j).listRowInsets(EdgeInsets(top: 0, leading: 8, bottom: 0, trailing: 8)).listRowSeparator(.hidden).listRowBackground(Color.clear)
          }
          ForEach(list) { f in
            let there = downloads.exists(f.name)
            Button { downloads.open(f.name) } label: {
              FileRow(name: f.name, detail: there ? downloads.size(f.size) + "  " + day(f.date) : s.t("Datei nicht mehr vorhanden", "File no longer there"))
            }
            .buttonStyle(Press()).disabled(!there)
            .listRowInsets(EdgeInsets(top: 0, leading: 8, bottom: 0, trailing: 8))
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
            .swipeActions(edge: .trailing) {
              Button(s.t("Aus Liste entfernen", "Remove from list")) { downloads.forget(f.id) }
            }
          }
        }
        .modifier(PlainList())
      }
    }
  }

  private func name(_ d: Day) -> some View {
    Text(d.name).typo(.meta, .semibold).foregroundStyle(p.text2).textCase(nil)
      .frame(maxWidth: .infinity, minHeight: 32, alignment: .leading)
      .padding(.horizontal, 20)
      .accessibilityAddTraits(.isHeader)
  }

  private func visits(_ d: Day) -> some View {
    ForEach(d.visits) { v in
      row(v.url, v.title, detail(v)) { store.removeVisit(v.id) }
    }
  }

  private func day(_ d: Date) -> String {
    d.formatted(Date.FormatStyle(date: .abbreviated, time: .omitted, locale: s.locale))
  }

  private func detail(_ v: Visit) -> String {
    let host = Address.display(v.url)
    return Address.title(v.title, v.url) == host ? time(v.date) : time(v.date) + "  " + host
  }

  private func time(_ d: Date) -> String {
    d.formatted(Date.FormatStyle(date: .omitted, time: .shortened, locale: s.locale))
  }

  private func row(_ url: URL, _ title: String, _ detail: String, delete: @escaping () -> Void) -> some View {
    Button {
      browser.open(url)
      opened()
      dismiss()
    } label: {
      SiteRow(url: url, title: Address.title(title, url), detail: detail)
    }
    .buttonStyle(Press())
    .listRowInsets(EdgeInsets(top: 0, leading: 8, bottom: 0, trailing: 8))
    .listRowSeparator(.hidden)
    .listRowBackground(Color.clear)
    .swipeActions(edge: .trailing) {
      Button(s.t("Löschen", "Delete"), role: .destructive, action: delete)
    }
  }
}

private struct FileRow: View {
  @Environment(\.palette) private var p
  let name: String, detail: String

  var body: some View {
    HStack(spacing: 12) {
      Icon("download").foregroundStyle(p.text2)
      VStack(alignment: .leading, spacing: 2) {
        Text(name).typo(.body).foregroundStyle(p.text).lineLimit(1).truncationMode(.middle)
        Text(detail).typo(.meta).foregroundStyle(p.text2).lineLimit(1)
      }
      Spacer(minLength: 0)
    }
    .padding(.horizontal, 12).padding(.vertical, 6)
    .frame(maxWidth: .infinity, minHeight: 52, alignment: .leading)
    .contentShape(Rectangle())
  }
}

private struct JobRow: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var downloads: Downloads
  @ObservedObject var job: Downloads.Job

  var body: some View {
    HStack(spacing: 0) {
      FileRow(name: job.name, detail: job.percent.map { s.t("Lädt, \($0) %", "Downloading, \($0)%") } ?? s.t("Lädt", "Downloading"))
      IconButton("x", s.t("Download abbrechen", "Cancel download")) { downloads.cancel(job) }
    }
  }
}

struct PlainList: ViewModifier {
  func body(content: Content) -> some View {
    let list = content.listStyle(.plain).scrollContentBackground(.hidden).scrollDismissesKeyboard(.immediately)
    if #available(iOS 17.0, *) { list.listSectionSpacing(0).contentMargins(.top, 0, for: .scrollContent) } else { list }
  }
}

struct BookmarkEditor: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var store: Store
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  @Environment(\.dismiss) private var dismiss
  // Auch fuer die Kacheln der Startseite, ohne Vorlage entsteht eine neue.
  let bookmark: Bookmark?, heading: String?, save: ((Bookmark) -> Void)?
  @State private var title: String
  @State private var address: String

  init(bookmark: Bookmark?, heading: String? = nil, save: ((Bookmark) -> Void)? = nil) {
    self.bookmark = bookmark
    self.heading = heading
    self.save = save
    _title = State(initialValue: bookmark?.title ?? "")
    _address = State(initialValue: bookmark?.url.absoluteString ?? "")
  }

  private var url: URL? {
    guard let u = Address.resolve(address), !address.contains(" "), address.contains(".") || address.contains("localhost") else { return nil }
    return u
  }

  var body: some View {
    VStack(spacing: 0) {
      // Oben liegt der Griff, darunter braucht der Titel Luft.
      SheetHeader(title: heading ?? s.t("Lesezeichen bearbeiten", "Edit bookmark"))
        .padding(.horizontal, 8).padding(.top, 16)
      ScrollView {
        VStack(spacing: 16) {
          field(save == nil ? s.t("Titel", "Title") : s.t("Name", "Name"), $title)
          field(s.t("Adresse", "Address"), $address).keyboardType(.URL).textInputAutocapitalization(.never).autocorrectionDisabled()
          Button {
            guard let url else { return }
            let done = Bookmark(id: bookmark?.id ?? UUID(), url: url, title: title.trimmingCharacters(in: .whitespacesAndNewlines))
            if let save { save(done) } else { store.updateBookmark(done) }
            dismiss()
          } label: {
            MainLabel(text: s.t("Speichern", "Save"), blocked: url == nil)
          }
          .buttonStyle(Filled()).disabled(url == nil).padding(.top, 8)
        }
        .padding(.horizontal, 24).padding(.top, 12).padding(.bottom, 24)
      }
    }
    .presentationDetents([.height(304), .top(GlassMode.on)])
    .modifier(SheetSurface(cover: .sheet))
  }

  private func field(_ label: String, _ value: Binding<String>) -> some View {
    TextField("", text: value, prompt: Text(label).foregroundColor(glassy ? p.text2 : p.text3))
      .typo(.body).foregroundStyle(p.text).padding(.horizontal, 16).frame(minHeight: 52)
      .pane(RoundedRectangle(cornerRadius: 14, style: .continuous))
      .accessibilityLabel(label)
  }
}
