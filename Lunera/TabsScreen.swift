import SwiftUI

struct TabsScreen: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.dismiss) private var dismiss
  @Environment(\.dynamicTypeSize) private var typeSize
  @State private var editing: Space?

  var body: some View {
    VStack(spacing: 0) {
      SheetHeader(title: browser.spaceName) {
        if !browser.isPrivate {
          IconButton("edit", s.t("Space bearbeiten", "Edit space")) { editing = browser.space }
        }
      }
      ScrollViewReader { scroll in
        Group { if s.tabLook == .images { grid } else { list } }
        .onAppear { if let c = browser.current { scroll.scrollTo(c.id, anchor: .center) } }
        .id(browser.spaceID)
      }
      .safeAreaInset(edge: .bottom, spacing: 0) {
        VStack(spacing: 0) {
          ClosedNotice().padding(.horizontal, 12)
          if GlassMode.on { glassBar }
        }
        .padding(.bottom, GlassMode.on || browser.closed == nil ? 0 : 8)
      }
      if !GlassMode.on { bottom }
    }
    .background(p.bg.ignoresSafeArea())
    .sheet(item: $editing) { sp in
      SpaceEditor(space: sp).data(browser).environment(\.palette, p).tint(p.accent)
    }
  }

  private var list: some View {
    List {
      ForEach(browser.spaceTabs) { t in
        TabRow(tab: t, selected: t === browser.current) {
          browser.select(t)
          dismiss()
        }
        .id(t.id)
        .listRowInsets(EdgeInsets(top: 1, leading: 8, bottom: 1, trailing: 8))
        .listRowSeparator(.hidden)
        .listRowBackground(Color.clear)
      }
    }
    .listStyle(.plain)
    .scrollContentBackground(.hidden)
    .environment(\.defaultMinListRowHeight, 44)
  }

  private var grid: some View {
    ScrollView {
      LazyVGrid(columns: [GridItem(.adaptive(minimum: typeSize.isAccessibilitySize ? 280 : 150), spacing: 8)], spacing: 8) {
        ForEach(browser.spaceTabs) { t in
          TabTile(tab: t, selected: t === browser.current) {
            browser.select(t)
            dismiss()
          }
          .id(t.id)
        }
      }
      .padding(.horizontal, 8).padding(.bottom, 8)
    }
  }

  private var newLabel: String { browser.isPrivate ? s.t("Neuer privater Tab", "New private tab") : s.t("Neuer Tab", "New tab") }

  private func add() {
    if browser.isPrivate { browser.newPrivateTab() } else { browser.newTab() }
    dismiss()
  }

  private var hasPrivate: Bool { !browser.tabs(in: Browser.privateID).isEmpty }

  private var mask: some View {
    Button {
      if hasPrivate { browser.select(space: Browser.privateID) } else {
        browser.newPrivateTab()
        dismiss()
      }
    } label: {
      Icon("mask").foregroundStyle(p.text).frame(width: 44, height: 44)
        .background(browser.isPrivate ? p.text.opacity(0.12) : .clear, in: RoundedRectangle(cornerRadius: GlassMode.on ? 22 : 10, style: .continuous))
        .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(hasPrivate ? s.t("Private Tabs", "Private tabs") : s.t("Neuer privater Tab", "New private tab"))
    .accessibilityAddTraits(browser.isPrivate ? .isSelected : [])
    .accessibilityIdentifier("privat")
    .contextMenu {
      if hasPrivate {
        Button(s.t("Private Tabs schließen", "Close private tabs"), role: .destructive) { browser.closePrivate() }
      }
    }
  }

  private var glassBar: some View {
    GlassGroup {
      HStack(spacing: 8) {
        spaces.glass(Capsule(), interactive: false)
        IconButton("plus", newLabel) { add() }
        .accessibilityIdentifier("neuer-tab")
        .frame(width: 52, height: 52)
        .glass(Circle())
      }
    }
    .padding(.horizontal, 12)
    .padding(.vertical, 8)
  }

  private var bottom: some View {
    VStack(spacing: 0) {
      Button(action: add) {
        HStack(spacing: 12) {
          Icon("plus")
          Text(newLabel).typo(.body, .medium)
          Spacer(minLength: 0)
        }
        .foregroundStyle(p.text)
        .padding(.horizontal, 20).frame(minHeight: 52).contentShape(Rectangle())
      }
      .buttonStyle(Press())
      .accessibilityIdentifier("neuer-tab")
      Hairline()
      spaces
    }
  }

  private var spaces: some View {
    HStack(spacing: 0) {
      ScrollViewReader { scroll in
        ScrollView(.horizontal, showsIndicators: false) {
          HStack(spacing: 4) {
            ForEach(browser.spaces) { sp in
              let on = sp.id == browser.spaceID
              Button { browser.select(space: sp.id) } label: {
                SpaceMark(space: sp, name: browser.name(sp))
                  .frame(width: 48, height: 44)
                  .background(on ? p.text.opacity(0.12) : .clear, in: RoundedRectangle(cornerRadius: GlassMode.on ? 22 : 10, style: .continuous))
                  .contentShape(Rectangle())
              }
              .buttonStyle(.plain)
              .accessibilityLabel(browser.name(sp))
              .accessibilityAddTraits(on ? .isSelected : [])
              .id(sp.id)
              .contextMenu { Button(s.t("Bearbeiten …", "Edit …")) { editing = sp } }
            }
          }
          .padding(.horizontal, GlassMode.on ? 4 : 12)
        }
        .onAppear { scroll.scrollTo(browser.spaceID) }
      }
      mask
      IconButton("layers", s.t("Neuer Space", "New space")) { editing = Space() }
        .accessibilityIdentifier("neuer-space")
        .padding(.trailing, 8)
    }
    .frame(height: GlassMode.on ? 52 : 60)
    .clipShape(RoundedRectangle(cornerRadius: GlassMode.on ? 26 : 0, style: .continuous))
  }
}

struct SpaceMark: View {
  @Environment(\.palette) private var p
  let space: Space, name: String

  static func color(_ key: String, _ p: Palette) -> Color {
    Space.colors.first { $0.key == key }.map { Color(uiColor: RGBA(hex: $0.hex).ui) } ?? p.text
  }

  var body: some View {
    Group {
      if IconData.space[space.icon] != nil {
        Icon(space: space.icon)
      } else {
        Text(name.prefix(1).uppercased()).typo(.title, .semibold)
      }
    }
    .foregroundStyle(Self.color(space.color, p))
  }
}

struct TabRow: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  let selected: Bool
  let open: () -> Void

  private var title: String { tab.url == nil ? s.t("Startseite", "Start page") : Address.title(tab.title, tab.url) }

  var body: some View {
    HStack(spacing: 0) {
      Button(action: open) {
        SiteRow(url: tab.url, title: title, detail: Address.display(tab.url))
      }
      .buttonStyle(.plain)
      .accessibilityAddTraits(selected ? .isSelected : [])
      Button { browser.close(tab) } label: {
        Icon("x", size: 18).foregroundStyle(p.text2).frame(width: 44, height: 44).contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityLabel(s.t("Tab schließen", "Close tab"))
    }
    .background(selected ? p.strong : .clear, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
    .modifier(TabActions(tab: tab))
  }
}

struct TabTile: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @EnvironmentObject private var previews: Previews
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  let selected: Bool
  let open: () -> Void

  private var title: String { tab.url == nil ? s.t("Startseite", "Start page") : Address.title(tab.title, tab.url) }
  private var image: UIImage? { tab.url == nil || tab.failure != nil ? nil : previews.image(for: tab.id) }

  var body: some View {
    Button(action: open) {
      VStack(spacing: 0) {
        picture
        HStack(spacing: 8) {
          if image != nil { SiteIcon(url: tab.url, size: 16) }
          Text(title).typo(.body).foregroundStyle(p.text).lineLimit(1)
          Spacer(minLength: 0)
        }
        .padding(.leading, 4).padding(.trailing, 40)
        .frame(minHeight: 44)
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel([title, Address.display(tab.url)].filter { !$0.isEmpty }.joined(separator: ", "))
    .accessibilityAddTraits(selected ? .isSelected : [])
    .overlay(alignment: .bottomTrailing) {
      Button { browser.close(tab) } label: {
        Icon("x", size: 18).foregroundStyle(p.text2).frame(width: 44, height: 44).contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityLabel(s.t("Tab schließen", "Close tab"))
    }
    .padding(6)
    .background(selected ? p.strong : .clear, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
    .modifier(TabActions(tab: tab))
  }

  private var picture: some View {
    Color.clear
      .aspectRatio(0.85, contentMode: .fit)
      .overlay(alignment: .top) {
        if let image { Image(uiImage: image).resizable().aspectRatio(contentMode: .fill).allowsHitTesting(false) }
      }
      .overlay { if image == nil { SiteIcon(url: tab.url, size: 32) } }
      .background(p.surface)
      .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
  }
}

private struct TabActions: ViewModifier {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @ObservedObject var tab: Tab

  func body(content: Content) -> some View {
    content
      .contextMenu {
        if browser.spaces.count > 1, !tab.isPrivate {
          Menu(s.t("In Space verschieben", "Move to space")) {
            ForEach(browser.spaces.filter { $0.id != tab.space }) { sp in
              Button(browser.name(sp)) { browser.move(tab, to: sp.id) }
            }
          }
        }
        if browser.spaceTabs.count > 1 {
          Button(s.t("Andere Tabs schließen", "Close other tabs"), role: .destructive) { browser.closeOthers(than: tab) }
        }
      }
  }
}

struct SpaceEditor: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.dismiss) private var dismiss
  @State var space: Space
  @State private var name = ""
  @State private var asking = false

  init(space: Space) { _space = State(initialValue: space) }

  private var exists: Bool { browser.spaces.contains { $0.id == space.id } }
  private var trimmed: String { String(name.trimmingCharacters(in: .whitespacesAndNewlines).prefix(60)) }
  private var isHome: Bool { space.id == Space.homeID }
  private var blocked: Bool { trimmed.isEmpty && !isHome }

  var body: some View {
    VStack(spacing: 0) {
      SheetHeader(title: exists ? s.t("Space bearbeiten", "Edit space") : s.t("Neuer Space", "New space"))
      ScrollView {
        VStack(alignment: .leading, spacing: 20) {
          TextField("", text: $name, prompt: Text(isHome ? s.t("Persönlich", "Personal") : s.t("Zum Beispiel Arbeit", "For example Work")).foregroundColor(p.text3))
            .typo(.body).foregroundStyle(p.text)
            .padding(.horizontal, 12).frame(minHeight: 46)
            .background(p.field, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
            .accessibilityLabel("Name").accessibilityIdentifier("space-name")
          section(s.t("Symbol", "Icon")) {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 4), count: 7), spacing: 4) {
              choice(on: space.icon.isEmpty, s.t("Anfangsbuchstabe", "First letter")) { space.icon = "" } content: {
                Text((trimmed.isEmpty ? "S" : String(trimmed.prefix(1))).uppercased()).typo(.title, .semibold)
              }
              ForEach(IconData.spaceOrder, id: \.self) { k in
                let n = Space.iconNames[k] ?? (k, k)
                choice(on: space.icon == k, s.t(n.0, n.1)) { space.icon = k } content: { Icon(space: k) }
              }
            }
          }
          section(s.t("Farbe", "Color")) {
            HStack(spacing: 4) {
              dot("", s.t("Farbe des Designs", "Design color"))
              ForEach(Space.colors.indices, id: \.self) { i in
                let c = Space.colors[i]
                dot(c.key, s.t(c.de, c.en))
              }
            }
          }
          if !exists, Browser.canSplit {
            Toggle(isOn: Binding(get: { space.profile != nil }, set: { space.profile = $0 ? UUID() : nil })) {
              VStack(alignment: .leading, spacing: 2) {
                Text(s.t("Eigenes Profil", "Own profile")).typo(.body).foregroundStyle(p.text)
                Text(s.t("Eigene Cookies und Anmeldungen für diesen Space", "Separate cookies and sign-ins for this space")).typo(.meta).foregroundStyle(p.text2)
              }
            }
            .tint(p.accent).padding(.trailing, 2).frame(minHeight: 44)
            .accessibilityIdentifier("eigenes-profil")
          }
          Button {
            space.name = trimmed
            browser.save(space)
            dismiss()
          } label: {
            Text(exists ? s.t("Speichern", "Save") : s.t("Erstellen", "Create")).typo(.body, .semibold).foregroundStyle(blocked ? p.text3 : p.bg)
              .frame(maxWidth: .infinity, minHeight: 48)
              .background(blocked ? p.field : p.text, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
          }
          .buttonStyle(Filled())
          .disabled(blocked)
          .accessibilityIdentifier("space-sichern")
          if exists, let target = browser.neighbour(of: space) {
            Button { asking = true } label: {
              Text(s.t("Space löschen …", "Delete space …")).typo(.body, .medium).foregroundStyle(p.danger)
                .frame(maxWidth: .infinity, minHeight: 44).contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .alert(s.t("Space löschen?", "Delete space?"), isPresented: $asking) {
              Button(s.t("Abbrechen", "Cancel"), role: .cancel) {}
              Button(s.t("Löschen", "Delete"), role: .destructive) {
                browser.delete(space)
                dismiss()
              }
            } message: {
              Text(s.t("Seine Tabs bleiben offen und wandern nach „\(browser.name(target))“.", "Its tabs stay open and move to “\(browser.name(target))”.")
                + (space.profile == nil ? "" : s.t(" Seine Anmeldungen und Cookies werden gelöscht.", " Its sign-ins and cookies are deleted.")))
            }
          }
        }
        .padding(.horizontal, 16).padding(.bottom, 24)
      }
    }
    .background(p.bg.ignoresSafeArea())
    .presentationCornerRadius(14)
    .onAppear { name = space.name }
  }

  private func section<C: View>(_ title: String, @ViewBuilder content: () -> C) -> some View {
    VStack(alignment: .leading, spacing: 8) {
      Text(title).typo(.meta, .semibold).foregroundStyle(p.text2)
      content()
    }
  }

  private func choice<C: View>(on: Bool, _ label: String, action: @escaping () -> Void, @ViewBuilder content: () -> C) -> some View {
    Button(action: action) {
      content()
        .foregroundStyle(on ? p.text : p.text2)
        .frame(maxWidth: .infinity, minHeight: 44)
        .background(on ? p.accent.opacity(0.2) : .clear, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
        .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(label)
    .accessibilityAddTraits(on ? .isSelected : [])
  }

  private func dot(_ key: String, _ label: String) -> some View {
    let on = space.color == key
    return Button { space.color = key } label: {
      Circle().fill(key.isEmpty ? p.accent : SpaceMark.color(key, p)).frame(width: 26, height: 26)
        .padding(4)
        .overlay { if on { Circle().stroke(p.text, lineWidth: 2) } }
        .frame(maxWidth: .infinity, minHeight: 44)
        .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(label)
    .accessibilityAddTraits(on ? .isSelected : [])
  }
}
