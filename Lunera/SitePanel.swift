import SwiftUI

// Schloss vor der Adresse. Zeigt, wie die Verbindung ist und was der Werbeblocker hier aufhaelt.
struct SiteButton: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  @Environment(\.outerScheme) private var outer
  @Environment(\.horizontalSizeClass) private var wide
  @ObservedObject var tab: Tab
  let height: CGFloat
  @State private var open = false

  var body: some View {
    Button { open = true } label: {
      Icon(browser.isSecure(tab.url) ? "lock" : "warn", size: 16).foregroundStyle(p.text)
        .frame(width: 44, height: height)
        .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(s.t("Infos zur Website", "Site information"))
    .accessibilityIdentifier("website-infos")
    .popover(isPresented: $open) {
      SitePanel(tab: tab, floats: Pad.on && wide == .regular).data(browser).environment(\.palette, p).tint(p.accent).environment(\.colorScheme, outer ?? scheme)
    }
  }
}

private struct SitePanel: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  // Schwebt neben dem Schloss. In schmalen Fenstern kommt es auch auf dem iPad als Blatt von unten.
  let floats: Bool

  private var blockable: Bool { (s.blockAds || s.blockTrackers) && BlockRules.cleanHost(tab.url?.host) != nil }

  var body: some View {
    Group {
      if floats {
        content.frame(width: 340).fixedSize(horizontal: false, vertical: true)
      } else {
        ScrollView { content }.scrollBounceBehavior(.basedOnSize)
      }
    }
    .modifier(SheetSurface(cover: .sheet))
    .presentationDetents([.height(blockable ? 300 : 160), .top(GlassMode.on)])
    .presentationDragIndicator(.visible)
  }

  private var content: some View {
    let secure = browser.isSecure(tab.url)
    return VStack(alignment: .leading, spacing: 16) {
      Text(Address.display(tab.url)).typo(.title, .semibold).foregroundStyle(p.text).lineLimit(2).truncationMode(.head)
        .accessibilityAddTraits(.isHeader)
      HStack(alignment: .firstTextBaseline, spacing: 12) {
        Icon(secure ? "lock" : "warn", size: 18).foregroundStyle(p.text2).frame(width: 22).alignmentGuide(.firstTextBaseline) { $0[.bottom] - 4 }
        Text(secure ? s.t("Verbindung ist verschlüsselt", "Connection is encrypted")
             : s.t("Verbindung ist nicht verschlüsselt. Gib hier keine Passwörter ein.", "Connection is not encrypted. Do not enter passwords here."))
          .typo(.body).foregroundStyle(p.text).fixedSize(horizontal: false, vertical: true)
      }
      if blockable {
        VStack(alignment: .leading, spacing: 0) {
          // Waehrend die Seite laedt, zaehlt es weiter.
          TimelineView(.periodic(from: .now, by: 1)) { _ in VStack(spacing: 0) { count } }
          SwitchRow(title: s.t("Werbeblocker auf dieser Website", "Ad blocker on this site"),
                    hint: s.t("Ausschalten, wenn die Seite nicht richtig funktioniert", "Turn off if the page does not work properly"),
                    on: Binding(get: { !browser.isAllowed(tab.url, in: tab) }, set: { browser.setAllowed(!$0, for: tab.url, in: tab) }))
            .accessibilityIdentifier("blocker-hier")
        }
      }
    }
    .padding(.horizontal, 24).padding(.top, 28).padding(.bottom, 20)
    .frame(maxWidth: .infinity, alignment: .leading)
  }

  // Ohne Meldung von WebKit steht hier nichts, nie eine Null.
  @ViewBuilder
  private var count: some View {
    if tab.blocked > 0 {
      HStack(alignment: .firstTextBaseline, spacing: 12) {
        Text("\(tab.blocked)").typo(.body, .semibold).monospacedDigit().foregroundStyle(p.text).frame(minWidth: 22)
        Text(s.t("Werbung und Tracker auf dieser Seite blockiert", "ads and trackers blocked on this page")).typo(.body).foregroundStyle(p.text)
          .fixedSize(horizontal: false, vertical: true)
      }
      .accessibilityElement(children: .combine)
      .accessibilityIdentifier("blockiert")
      .padding(.bottom, 16)
    }
  }
}
