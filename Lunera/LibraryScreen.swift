import SwiftUI

struct LibraryScreen: View {
  enum Part: Hashable { case history, bookmarks }

  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var store: Store
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.dismiss) private var dismiss
  @State private var part: Part
  @State private var query = ""
  @State private var asking = false
  @State private var editing: Bookmark?

  init(start: Part) { _part = State(initialValue: start) }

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
      let d = cal.startOfDay(for: v.date)
      if out.last?.id == d { out[out.count - 1].visits.append(v); continue }
      let name = cal.isDateInToday(d) ? s.t("Heute", "Today") : cal.isDateInYesterday(d) ? s.t("Gestern", "Yesterday") : f.string(from: d)
      out.append(Day(id: d, name: name, visits: [v]))
    }
    return out
  }

  private var marks: [Bookmark] {
    let q = query.trimmingCharacters(in: .whitespaces)
    return q.isEmpty ? store.bookmarks : store.bookmarks.filter { Store.matches(q, $0.title, $0.url) }
  }

  var body: some View {
    VStack(spacing: 0) {
      HStack(spacing: 0) {
        Segments(options: [(.history, s.t("Verlauf", "History")), (.bookmarks, s.t("Lesezeichen", "Bookmarks"))], value: $part)
        if part == .history, !store.history.isEmpty {
          IconButton("trash", s.t("Verlauf löschen", "Clear history")) { asking = true }
        }
        IconButton("x", s.t("Schließen", "Close")) { dismiss() }.accessibilityIdentifier("schliessen")
      }
      .padding(.leading, 16).padding(.trailing, 4).padding(.top, 12)
      SearchField(prompt: part == .history ? s.t("Verlauf durchsuchen", "Search history") : s.t("Lesezeichen durchsuchen", "Search bookmarks"), text: $query)
        .padding(.horizontal, 16).padding(.vertical, 12)
      content
    }
    .background(p.bg.ignoresSafeArea())
    .presentationCornerRadius(14)
    .onChange(of: part) { _ in query = "" }
    .confirmationDialog(s.t("Verlauf löschen", "Clear history"), isPresented: $asking, titleVisibility: .visible) {
      Button(s.t("Letzte Stunde", "Last hour"), role: .destructive) { store.clearHistory(since: Date().addingTimeInterval(-3600)) }
      Button(s.t("Heute", "Today"), role: .destructive) { store.clearHistory(since: Calendar.current.startOfDay(for: Date())) }
      Button(s.t("Alles", "Everything"), role: .destructive) { store.clearHistory(since: nil) }
      Button(s.t("Abbrechen", "Cancel"), role: .cancel) {}
    }
    .sheet(item: $editing) { b in BookmarkEditor(bookmark: b).data(browser).environment(\.palette, p).tint(p.accent) }
  }

  @ViewBuilder
  private var content: some View {
    switch part {
    case .history:
      let list = days
      if list.isEmpty {
        Empty(query.isEmpty ? s.t("Kein Verlauf.", "No history.") : s.t("Nichts gefunden.", "Nothing found."))
      } else {
        List {
          ForEach(list) { d in
            Section {
              ForEach(d.visits) { v in
                row(v.url, v.title, detail(v)) { store.removeVisit(v.id) }
              }
            } header: {
              Text(d.name).typo(.meta, .semibold).foregroundStyle(p.text2).textCase(nil)
                .frame(maxWidth: .infinity, minHeight: 32, alignment: .leading)
                .padding(.horizontal, 20).background(p.bg)
                .listRowInsets(EdgeInsets())
            }
          }
        }
        .modifier(PlainList())
      }
    case .bookmarks:
      let list = marks
      if list.isEmpty {
        Empty(query.isEmpty ? s.t("Keine Lesezeichen.", "No bookmarks.") : s.t("Nichts gefunden.", "Nothing found."))
      } else {
        List {
          ForEach(list) { b in
            row(b.url, b.title, Address.display(b.url)) { store.removeBookmark(b.id) }
              .contextMenu {
                Button(s.t("Bearbeiten …", "Edit …")) { editing = b }
                Button(s.t("Löschen", "Delete"), role: .destructive) { store.removeBookmark(b.id) }
              }
          }
          .onMove { from, to in if query.isEmpty { store.moveBookmarks(from, to) } }
        }
        .modifier(PlainList())
      }
    }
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
  @Environment(\.dismiss) private var dismiss
  let bookmark: Bookmark
  @State private var title: String
  @State private var address: String

  init(bookmark: Bookmark) {
    self.bookmark = bookmark
    _title = State(initialValue: bookmark.title)
    _address = State(initialValue: bookmark.url.absoluteString)
  }

  private var url: URL? {
    guard let u = Address.resolve(address), !address.contains(" "), address.contains(".") || address.contains("localhost") else { return nil }
    return u
  }

  var body: some View {
    VStack(spacing: 0) {
      SheetHeader(title: s.t("Lesezeichen bearbeiten", "Edit bookmark"))
      ScrollView {
        VStack(spacing: 12) {
          field(s.t("Titel", "Title"), $title)
          field(s.t("Adresse", "Address"), $address).keyboardType(.URL).textInputAutocapitalization(.never).autocorrectionDisabled()
          Button {
            guard let url else { return }
            store.updateBookmark(Bookmark(id: bookmark.id, url: url, title: title.trimmingCharacters(in: .whitespacesAndNewlines)))
            dismiss()
          } label: {
            Text(s.t("Speichern", "Save")).typo(.body, .semibold).foregroundStyle(url == nil ? p.text3 : p.bg)
              .frame(maxWidth: .infinity, minHeight: 48)
              .background(url == nil ? p.field : p.text, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
          }
          .buttonStyle(Filled()).disabled(url == nil).padding(.top, 8)
        }
        .padding(.horizontal, 16).padding(.bottom, 24)
      }
    }
    .background(p.bg.ignoresSafeArea())
    .presentationDetents([.medium, .large])
    .presentationCornerRadius(14)
  }

  private func field(_ label: String, _ value: Binding<String>) -> some View {
    TextField("", text: value, prompt: Text(label).foregroundColor(p.text3))
      .typo(.body).foregroundStyle(p.text).padding(.horizontal, 12).frame(minHeight: 46)
      .background(p.field, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
      .accessibilityLabel(label)
  }
}
