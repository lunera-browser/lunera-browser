import SwiftUI
import UIKit

struct BarSize: Equatable {
  // home: unten liegt der Strich zum Wischen. flat: Querformat.
  var width: CGFloat = 402, home = true, flat = false
  // iPad-Fenster: Platz der Fensterknoepfe links oben, soweit er nicht schon frei ist.
  var corner = CGSize.zero

  // Hoehe der Leiste ueber dem sicheren Bereich, bei der Kurve mit Linie.
  func inset(_ look: BarLook) -> CGFloat {
    switch look {
    case .curve: return Kurve(self).inset
    case .buttons: return tall + bottom + 8
    }
  }

  var tall: CGFloat { flat ? 46 : 56 }
  var bottom: CGFloat { flat ? 4 : home ? 8 : 12 }
  // Unter 360 Breite (vergroesserte Anzeige) wandert Plus ins lange Druecken auf Tabs.
  var narrow: Bool { width < 360 }
}

// Masse der Kurve: Kleines iPhone ohne Strich und Querformat bekommen eine flachere.
struct Kurve {
  let radius, line, top, bottom, leading: CGFloat

  init(_ s: BarSize) {
    if s.flat {
      radius = 28; line = 0; top = 5; bottom = 5; leading = 16
    } else if s.home {
      radius = 64; line = 14; top = 14; bottom = 10; leading = 30
    } else {
      radius = 44; line = 10; top = 10; bottom = 10; leading = 22
    }
  }

  var inset: CGFloat { line + top + 46 + bottom }
  // Rundung eines Feldes, das in der Ecke der Kurve liegt. Es folgt ihr mit gleichem Abstand.
  var nest: CGFloat { max(23, min(34, radius - max(top, leading - line))) }
}

private struct BarSizeKey: EnvironmentKey { static let defaultValue = BarSize() }

extension EnvironmentValues {
  var barSize: BarSize {
    get { self[BarSizeKey.self] }
    set { self[BarSizeKey.self] = newValue }
  }
}

struct MeasureBar: ViewModifier {
  @Environment(\.verticalSizeClass) private var vertical
  @State private var size = BarSize()

  func body(content: Content) -> some View {
    content
      .environment(\.barSize, BarSize(width: size.width, home: size.home, flat: vertical == .compact, corner: size.corner))
      .background {
        GeometryReader { g in
          Color.clear
            .onAppear { read(g) }
            .onChange(of: g.size) { _ in read(g) }
        }
      }
      .background { if Pad.on { CornerProbe { size.corner = $0 }.ignoresSafeArea().accessibilityHidden(true) } }
  }

  private func read(_ g: GeometryProxy) {
    var n = size
    if g.size.width > 0 { n.width = g.size.width }
    // Groessere Werte kommen von der Tastatur.
    if g.safeAreaInsets.bottom < 40 { n.home = g.safeAreaInsets.bottom > 0 }
    if n != size { size = n }
  }
}

struct CurveShape: Shape {
  let radius: CGFloat
  // Gespiegelt fuer die linke Ecke auf dem iPad.
  var flip = false

  func path(in r: CGRect) -> Path {
    let path = Path { b in
      b.move(to: CGPoint(x: r.minX, y: r.maxY))
      b.addLine(to: CGPoint(x: r.minX, y: r.minY + radius))
      b.addArc(center: CGPoint(x: r.minX + radius, y: r.minY + radius), radius: radius,
               startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false)
      b.addLine(to: CGPoint(x: r.maxX, y: r.minY))
      b.addLine(to: CGPoint(x: r.maxX, y: r.maxY))
      b.closeSubpath()
    }
    return flip ? path.applying(Self.mirror(r)) : path
  }

  nonisolated static func mirror(_ r: CGRect) -> CGAffineTransform { CGAffineTransform(a: -1, b: 0, c: 0, d: 1, tx: r.minX + r.maxX, ty: 0) }
}

// Feld in der Ecke der Kurve: links oben gross gerundet, sonst wie die Knoepfe.
struct NestShape: Shape {
  var corner: CGFloat

  var animatableData: CGFloat {
    get { corner }
    set { corner = newValue }
  }

  func path(in r: CGRect) -> Path {
    let other = min(16, r.width / 2, r.height / 2)
    let big = max(other, min(corner, r.width - other, r.height - 12))
    let foot = max(0, min(other, r.height - big))
    return Path { b in
      b.move(to: CGPoint(x: r.minX, y: r.minY + big))
      b.addArc(center: CGPoint(x: r.minX + big, y: r.minY + big), radius: big, startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false)
      b.addArc(center: CGPoint(x: r.maxX - other, y: r.minY + other), radius: other, startAngle: .degrees(270), endAngle: .degrees(360), clockwise: false)
      b.addArc(center: CGPoint(x: r.maxX - other, y: r.maxY - other), radius: other, startAngle: .degrees(0), endAngle: .degrees(90), clockwise: false)
      b.addArc(center: CGPoint(x: r.minX + foot, y: r.maxY - foot), radius: foot, startAngle: .degrees(90), endAngle: .degrees(180), clockwise: false)
      b.closeSubpath()
    }
  }
}

struct CurveLine: Shape {
  let radius, width: CGFloat
  var flip = false

  func path(in r: CGRect) -> Path {
    let i = width / 2
    let path = Path { b in
      b.move(to: CGPoint(x: r.minX + i, y: r.maxY))
      b.addLine(to: CGPoint(x: r.minX + i, y: r.minY + radius))
      b.addArc(center: CGPoint(x: r.minX + radius, y: r.minY + radius), radius: radius - i,
               startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false)
      b.addLine(to: CGPoint(x: r.maxX + width, y: r.minY + i))
    }
    return flip ? path.applying(CurveShape.mirror(r)) : path
  }
}

// Beim Laden wird die ganze Kurve farbig, von unten bis ans andere Ende.
private struct LoadLine: View {
  @Environment(\.palette) private var p
  @Environment(\.accessibilityReduceMotion) private var still
  let radius: CGFloat, flip: Bool
  @State private var end: CGFloat = 0

  var body: some View {
    CurveLine(radius: radius, width: 4, flip: flip)
      .trim(from: 0, to: still ? 1 : end)
      .stroke(p.accent, style: StrokeStyle(lineWidth: 4, lineCap: .round))
      .onAppear { withAnimation(.easeOut(duration: 0.35)) { end = 1 } }
  }
}

struct CurveBar<Content: View>: View {
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  @Environment(\.corner) private var corner
  var loading = false
  @ViewBuilder let content: Content

  var body: some View {
    let k = Kurve(size), flip = corner == .left
    HStack(spacing: 4) { content }
      .frame(maxWidth: .infinity, minHeight: 46, maxHeight: 46)
      .padding(flip ? .trailing : .leading, k.leading).padding(flip ? .leading : .trailing, 8)
      .padding(.top, k.top).padding(.bottom, k.bottom)
      .background {
        // Faengt Beruehrungen zwischen den Knoepfen ab, die Ecke links davon bleibt frei.
        CurveShape(radius: k.radius, flip: flip).fill(.clear)
          .contentShape(CurveShape(radius: k.radius, flip: flip))
          .onTapGesture {}
          .accessibilityHidden(true)
          .modifier(BarGlass(shape: CurveShape(radius: k.radius, flip: flip)))
          .padding(flip ? .trailing : .leading, k.line)
          .ignoresSafeArea(.container, edges: [.horizontal, .bottom])
      }
      .background {
        ZStack {
          if k.line > 0 {
            // Der Rand ist durchscheinend, darunter liegt deshalb der Grund.
            CurveLine(radius: k.radius + k.line, width: 4, flip: flip).stroke(p.bg, lineWidth: 4)
            CurveLine(radius: k.radius + k.line, width: 4, flip: flip).stroke(p.seam, lineWidth: 4)
          }
          if loading {
            LoadLine(radius: k.radius + k.line, flip: flip)
              .transition(.asymmetric(insertion: .identity, removal: .opacity.animation(.easeOut(duration: 0.25))))
          }
        }
        .padding(.top, k.line > 0 ? -k.line : -2)
        .ignoresSafeArea(.container, edges: [.horizontal, .bottom])
        .allowsHitTesting(false)
        .accessibilityHidden(true)
      }
      .padding(.top, k.line)
  }
}

struct ButtonsBar<Content: View>: View {
  @Environment(\.barSize) private var size
  @ViewBuilder let content: Content

  var body: some View {
    GlassGroup { HStack(spacing: size.narrow ? 6 : 10) { content } }
      .frame(maxWidth: 640)
      .padding(.horizontal, size.narrow ? 10 : 16)
      .padding(.top, 8).padding(.bottom, size.bottom)
      .frame(maxWidth: .infinity)
  }
}

extension View {
  func floating() -> some View { modifier(Floating()) }
}

private struct Floating: ViewModifier {
  @Environment(\.palette) private var p

  // Mit viel eigener Farbe schaltet das Glas die Schrift nicht mehr selbst um.
  func body(content: Content) -> some View {
    content.modifier(BarGlass(shape: RoundedRectangle(cornerRadius: 20, style: .continuous), cover: p.glass < Palette.glassStart ? .bar : nil))
  }
}

// Kraeftiger Knopf fuer einen neuen Tab in der Tab-Uebersicht.
struct AddButton: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.dynamicTypeSize) private var typeSize
  let side, radius: CGFloat
  // Mit Aufschrift neben den Spaces, die ein eigenes Plus haben. Kurz, damit deren Plus im Bild bleibt.
  // Ohne Aufschrift schwebt er frei und ist selbst aus Glas.
  var titled = false
  let done: () -> Void

  private var word: Bool { titled && !typeSize.isAccessibilitySize }

  private var sign: some View {
    HStack(spacing: 6) {
      Icon("plus", size: word ? 18 : 22)
      if word { Text(s.t("Tab", "Tab")).typo(.body, .semibold).lineLimit(1).fixedSize() }
    }
    .padding(.leading, word ? 11 : 0).padding(.trailing, word ? 14 : 0)
    .frame(minWidth: side).frame(height: side)
  }

  var body: some View {
    let shape = RoundedRectangle(cornerRadius: radius, style: .continuous)
    Button {
      browser.addTab()
      done()
    } label: {
      Group {
        if titled { sign.foregroundStyle(p.bg).background(p.text, in: shape) } else { sign.modifier(Strong(shape: shape)) }
      }
      .contentShape(Rectangle())
    }
    .buttonStyle(Filled())
    .accessibilityLabel(browser.isPrivate ? s.t("Neuer privater Tab", "New private tab") : s.t("Neuer Tab", "New tab"))
    .accessibilityIdentifier("neuer-tab")
    .contextMenu {
      Button(s.t("Neuer privater Tab", "New private tab")) {
        browser.newPrivateTab()
        done()
      }
    }
  }
}

// MARK: Beim Surfen

struct PageBar: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  @Environment(\.corner) private var corner
  @ObservedObject var tab: Tab
  let search: () -> Void, tabs: () -> Void, menu: () -> Void

  var body: some View {
    switch corner == nil ? s.barLook : .curve {
    case .curve:
      CurveBar(loading: tab.loading) {
        // Liegt die Kurve links in der Ecke, steht das Feld auf der geraden Seite.
        let nested = corner != .left
        if s.fieldTop {
          Spacer(minLength: 0)
        } else {
          AddressField(tab: tab, height: 46, lead: nested ? 18 : 12, search: search)
            .modifier(Well(shape: NestShape(corner: nested ? Kurve(size).nest : 16)))
        }
        // Auf dem iPhone waere Plus im leeren Tab ein zweites neben dem fuer Verknuepfungen.
        if !size.narrow, tab.url != nil || corner != nil { plus }
        overview(44)
        more(44)
      }
    case .buttons:
      ButtonsBar {
        overview(size.tall).floating()
        if s.fieldTop {
          Spacer(minLength: 0)
          if tab.url != nil {
            plus.frame(width: size.tall, height: size.tall).floating()
            Spacer(minLength: 0)
          }
        } else {
          HStack(spacing: 0) {
            AddressField(tab: tab, height: size.tall, search: search)
            if tab.url != nil { plus }
          }
          .padding(.trailing, 6)
          .overlay(alignment: .bottom) { LoadBar(tab: tab) }
          .floating()
        }
        more(size.tall).floating()
      }
    }
  }

  private var plus: some View {
    IconButton("plus", browser.isPrivate ? s.t("Neuer privater Tab", "New private tab") : s.t("Neuer Tab", "New tab")) { browser.addTab() }
      .accessibilityIdentifier("plus")
      .contextMenu { Button(s.t("Neuer privater Tab", "New private tab")) { browser.newPrivateTab() } }
  }

  private func more(_ side: CGFloat) -> some View {
    Button(action: menu) {
      Icon("dots").foregroundStyle(p.text).frame(width: side, height: max(side, 44)).contentShape(Rectangle())
    }
    .buttonStyle(Press())
    .accessibilityLabel(s.t("Menü", "Menu"))
    .accessibilityIdentifier("menue")
    .modifier(MenuPopover())
  }

  private func overview(_ side: CGFloat) -> some View {
    Button(action: tabs) {
      TabsMark(count: browser.spaceTabs.count, color: browser.isPrivate ? BarTint.accent(p) : SpaceMark.color(browser.space.color, p))
        .frame(width: side, height: max(side, 44)).contentShape(Rectangle())
    }
    .buttonStyle(Press())
    .accessibilityLabel(s.t("Tabs, \(browser.spaceTabs.count) offen", "Tabs, \(browser.spaceTabs.count) open"))
    .accessibilityValue(browser.spaceName)
    .accessibilityIdentifier("tabs")
    .contextMenu {
      SpaceChoices()
      Button(s.t("Neuer Tab", "New tab")) { browser.newNormalTab() }
      Button(s.t("Tab schließen", "Close tab")) { browser.close(tab) }
    }
  }
}

// Balken unter der Adresse, wo es keine Kurve gibt.
private struct LoadBar: View {
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab

  var body: some View {
    if tab.loading {
      GeometryReader { g in
        p.accent.frame(width: g.size.width * max(0.05, tab.progress), height: 2)
          .animation(.linear(duration: 0.2), value: tab.progress)
      }
      .frame(height: 2)
      .padding(.horizontal, 18).padding(.bottom, 4)
      .allowsHitTesting(false)
      .accessibilityHidden(true)
    }
  }
}

// iPhone: Die Adresse als eigenes Feld ueber der Seite, wenn sie oben stehen soll.
struct TopField: View {
  // Hoehe mit Rand.
  static let high: CGFloat = 58
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  @ObservedObject var tab: Tab
  let search: () -> Void

  var body: some View {
    AddressField(tab: tab, height: 46, lead: 14, search: search)
      .overlay(alignment: .bottom) { if s.barLook == .buttons { LoadBar(tab: tab) } }
      // Milchiges Glas ist hier ueber allem lesbar, nur fuer klares wird die Seite dahinter gemessen.
      .modifier(BarGlass(shape: RoundedRectangle(cornerRadius: 20, style: .continuous), cover: p.clarity > 0 ? nil : .bar))
      .frame(maxWidth: 640)
      .padding(.horizontal, 12).padding(.vertical, 6)
      .frame(maxWidth: .infinity)
  }
}

private struct LockSpot: PreferenceKey {
  static let defaultValue: Anchor<CGRect>? = nil
  static func reduce(value: inout Anchor<CGRect>?, nextValue: () -> Anchor<CGRect>?) { value = value ?? nextValue() }
}

// Rechts Neu laden, beim Laden Anhalten. Bei schmaler Anzeige steht Neu laden im Menue.
struct AddressField: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  @ObservedObject var tab: Tab
  let height: CGFloat
  // trail gleicht aus, was links neben dem Feld mehr steht als rechts.
  var centered = false, lead: CGFloat = 12, trail: CGFloat = 0
  let search: () -> Void

  private var secure: Bool { browser.isSecure(tab.url) && tab.failure?.kind != .insecure && tab.failure?.kind != .danger }

  var body: some View {
    // Ohne Seite gibt es rechts kein Neu laden, die Mitte bleibt trotzdem die Mitte.
    // Ohne geladene Seite gibt es keine Verbindung, ueber die sich etwas sagen laesst.
    let failed = tab.failure != nil
    let empty = tab.url == nil, shift = centered && empty ? trail + 44 : trail
    HStack(spacing: 0) {
      Button(action: search) {
        HStack(spacing: 6) {
          if centered { Spacer(minLength: 0) }
          // Mit Seite haelt es nur den Platz fuer das Schloss frei, das ein eigener Knopf ist.
          Icon(empty ? "search" : failed ? "warn" : "lock", size: 16).foregroundStyle(p.text).opacity(empty || failed ? 1 : 0)
            .anchorPreference(key: LockSpot.self, value: .bounds) { empty || failed ? nil : $0 }
          Text(empty ? s.t("Suchen oder Adresse", "Search or address") : Address.display(tab.url)).typo(.body, .medium).foregroundStyle(p.text)
            .lineLimit(1).minimumScaleFactor(0.75).truncationMode(empty ? .tail : .head)
          Spacer(minLength: 0)
        }
        .padding(.leading, centered ? max(0, -shift) : lead).padding(.trailing, max(0, shift))
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .contentShape(Rectangle())
      }
      .buttonStyle(.plain)
      .accessibilityElement(children: .ignore)
      .accessibilityAddTraits(.isButton)
      .accessibilityLabel(s.t("Adresse", "Address"))
      .accessibilityValue(empty ? "" : Address.display(tab.url) + (secure ? "" : s.t(", nicht sicher", ", not secure")))
      .accessibilityIdentifier("adressfeld")
      // Wischen geht mit VoiceOver nicht.
      .accessibilityAction(named: s.t("Zurück", "Back")) { if tab.canGoBack { tab.goBack() } }
      .accessibilityAction(named: s.t("Vorwärts", "Forward")) { if tab.canGoForward { tab.goForward() } }
      if !empty, tab.loading || !size.narrow {
        Button { tab.loading ? tab.stop() : tab.reload() } label: {
          Icon(tab.loading ? "x" : "reload", size: 18).foregroundStyle(p.text)
            .frame(width: 44, height: height).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(tab.loading ? s.t("Anhalten", "Stop") : s.t("Neu laden", "Reload"))
        .accessibilityIdentifier("neu-laden")
      }
    }
    .frame(height: height)
    .overlayPreferenceValue(LockSpot.self) { spot in
      GeometryReader { g in
        if let spot { SiteButton(tab: tab, height: height).position(x: max(22, g[spot].midX), y: g[spot].midY) }
      }
    }
    .modifier(AddressSwipe(tab: tab))
  }
}

// Auf der Adresse nach rechts wischen geht zurueck, nach links vorwaerts.
struct AddressSwipe: ViewModifier {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  @Environment(\.accessibilityReduceMotion) private var still
  @GestureState(resetTransaction: Transaction(animation: .spring(response: 0.32, dampingFraction: 0.86))) private var pull: CGFloat = 0
  @ObservedObject var tab: Tab

  private static let enough: CGFloat = 56

  private func allowed(_ x: CGFloat) -> Bool { x > 0 ? tab.canGoBack : tab.canGoForward }

  func body(content: Content) -> some View {
    let open = pull != 0 && allowed(pull)
    let ready = open && abs(pull) >= Self.enough
    let done = Double(min(1, abs(pull) / Self.enough))
    let shift: CGFloat = still ? 0 : max(-40, min(40, open ? pull * 0.5 : pull * 0.1))
    content
      .opacity(open ? 1 - 0.7 * done : 1)
      .offset(x: shift)
      .overlay {
        if open {
          Text(pull > 0 ? s.t("Zurück", "Back") : s.t("Vorwärts", "Forward"))
            .typo(.body, .semibold).foregroundStyle(p.text).lineLimit(1)
            .opacity(ready ? 1 : 0.6 * done)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
        }
      }
      // Keine contentShape hier: Sie gilt auch fuer VoiceOver, dann haette jeder Knopf darin die Flaeche des ganzen Felds.
      // Die Knoepfe fuellen das Feld, der Finger trifft es ueberall.
      .clipped()
      .highPriorityGesture(
        DragGesture(minimumDistance: 12, coordinateSpace: .global)
          .updating($pull) { v, state, _ in
            if state != 0 || abs(v.translation.width) > abs(v.translation.height) { state = v.translation.width }
          }
          .onEnded { v in
            let x = v.translation.width
            guard abs(x) >= Self.enough, abs(x) > abs(v.translation.height), allowed(x) else { return }
            UISelectionFeedbackGenerator().selectionChanged()
            if x > 0 { tab.goBack() } else { tab.goForward() }
          })
  }
}

struct SpaceChoices: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser

  var body: some View {
    if !browser.bare {
      Section(s.t("Spaces", "Spaces")) {
        ForEach(browser.stops, id: \.self) { id in
          Button { browser.select(space: id) } label: {
            if id == browser.spaceID { Label(browser.stopName(id), systemImage: "checkmark") } else { Text(browser.stopName(id)) }
          }
        }
      }
    }
  }
}

// MARK: Spaces in der Tab-Uebersicht

@MainActor
enum Snap {
  static func motion(_ still: Bool) -> Animation? { still ? nil : .spring(response: 0.26, dampingFraction: 0.86) }

  static func go(_ browser: Browser, to index: Int, still: Bool) {
    let stops = browser.stops
    guard !stops.isEmpty else { return }
    let id = stops[max(0, min(stops.count - 1, index))]
    guard id != browser.spaceID else { return }
    UISelectionFeedbackGenerator().selectionChanged()
    withAnimation(motion(still)) { browser.show(space: id) }
  }
}

// Die Markierung gleitet zum gewaehlten Space und laesst sich ziehen. Daneben schiebt man die Reihe.
struct SpaceSlider: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.dynamicTypeSize) private var typeSize
  @Environment(\.accessibilityReduceMotion) private var still
  @GestureState(resetTransaction: Transaction(animation: .spring(response: 0.32, dampingFraction: 0.86))) private var drag: CGFloat = 0
  @State private var doomed: Space?
  // Rundung links oben, solange die Markierung ganz links liegt.
  var nest: CGFloat = 16
  let edit: (Space) -> Void

  private static let unit: CGFloat = 48

  private func full(_ id: String) -> CGFloat {
    if typeSize.isAccessibilitySize { return 44 }
    return 22 + 11 + 8 + label(id) + 14
  }

  private func label(_ id: String) -> CGFloat {
    let f = UIFontMetrics.default.scaledFont(for: .systemFont(ofSize: 14, weight: .semibold), maximumPointSize: 22.4)
    return min(100, ceil((browser.stopName(id) as NSString).size(withAttributes: [.font: f]).width) + 2)
  }

  var body: some View {
    let stops = browser.stops
    let at = stops.firstIndex(of: browser.spaceID) ?? 0
    let last = CGFloat(max(0, stops.count - 1))
    let place = still ? CGFloat(at) : min(max(CGFloat(at) + drag, 0), last)
    let low = Int(place), part = place - CGFloat(low)
    let wide = full(stops[low]) * (1 - part) + full(stops[min(low + 1, stops.count - 1)]) * part
    ScrollViewReader { scroll in
      ScrollView(.horizontal, showsIndicators: false) {
        HStack(spacing: 4) {
          if !browser.bare {
            ForEach(Array(stops.enumerated()), id: \.element) { i, id in
              // In privaten Tabs ist kein Space gewaehlt.
              stop(id, near: browser.isPrivate ? 0 : max(0, 1 - abs(place - CGFloat(i))), at: at, on: i == at && !browser.isPrivate, many: stops.count > 1)
                .id(id)
            }
          }
          if browser.roomForSpace { plus } else {
            Text(s.t("Höchstens 20 Spaces.", "Up to 20 spaces.")).typo(.meta).foregroundStyle(p.text).fixedSize().padding(.horizontal, 11)
          }
        }
        .background(alignment: .leading) {
          if stops.count > 1, !browser.isPrivate {
            Group {
              if Pad.on {
                Thumb(shape: RoundedRectangle(cornerRadius: 23, style: .continuous), held: drag != 0)
              } else {
                Thumb(shape: NestShape(corner: 16 + (nest - 16) * max(0, 1 - place)), held: drag != 0)
              }
            }
            .frame(width: wide, height: 46).offset(x: place * Self.unit)
          }
        }
      }
      .scrollBounceBehavior(.basedOnSize, axes: .horizontal)
      .clipShape(Pad.on ? AnyShape(RoundedRectangle(cornerRadius: 23, style: .continuous)) : AnyShape(NestShape(corner: nest)))
      .modifier(DeleteSpace(space: $doomed))
      .onAppear { scroll.scrollTo(browser.spaceID) }
      .scrollDisabled(drag != 0)
      .onChange(of: browser.spaceID) { id in withAnimation(Snap.motion(still)) { scroll.scrollTo(id) } }
      .onChange(of: Int(place.rounded())) { i in
        let now = browser.stops
        if now.indices.contains(i) { withAnimation(Snap.motion(still)) { scroll.scrollTo(now[i]) } }
      }
    }
  }

  // Ohne eigene Spaces steht das Wort dabei, sonst haengt das Plus hinter den Zeichen.
  private var plus: some View {
    let word = browser.bare && !typeSize.isAccessibilitySize
    return Button { edit(Space()) } label: {
      HStack(spacing: 6) {
        Icon(typeSize.isAccessibilitySize ? "layers" : "plus", size: 18).frame(width: 22)
        if word { Text(s.t("Space", "Space")).typo(.body, .medium).lineLimit(1).fixedSize() }
      }
      .foregroundStyle(p.text)
      .padding(.leading, 11).padding(.trailing, word ? 14 : 11)
      .frame(height: 46)
      .contentShape(Rectangle())
    }
    .buttonStyle(Press())
    .accessibilityLabel(s.t("Neuer Space", "New space"))
    .accessibilityIdentifier("neuer-space")
  }

  private func stop(_ id: String, near: CGFloat, at: Int, on: Bool, many: Bool) -> some View {
    let space = browser.spaces.first { $0.id == id }
    let name = browser.stopName(id)
    return Button { Snap.go(browser, to: browser.stops.firstIndex(of: id) ?? at, still: still) } label: {
      HStack(spacing: 8) {
        Group {
          if let space { SpaceMark(space: space, name: name) }
        }
        .frame(width: 22)
        if !typeSize.isAccessibilitySize, near > 0.01 {
          Text(name).typo(.body, .semibold).foregroundStyle(p.text).lineLimit(1)
            .frame(width: label(id), alignment: .leading).opacity(near)
        }
      }
      .padding(.leading, 11)
      .frame(width: 44 + (full(id) - 44) * near, height: 46, alignment: .leading)
      .clipped()
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(name)
    .accessibilityAddTraits(on ? .isSelected : [])
    .contextMenu {
      if let space {
        Button(s.t("Bearbeiten …", "Edit …")) { edit(space) }
        if browser.spaces.count > 1 {
          Button(s.t("Löschen …", "Delete …"), role: .destructive) { doomed = space }
        }
      }
    }
    .highPriorityGesture(
      DragGesture(minimumDistance: 6, coordinateSpace: .global)
        .updating($drag) { v, state, _ in state = v.translation.width / Self.unit }
        .onEnded { v in Snap.go(browser, to: Int((CGFloat(at) + v.translation.width / Self.unit).rounded()), still: still) },
      including: on && many ? .all : .subviews)
  }
}

// Markierung wie bei den Reglern von iOS: Unter dem Finger wird sie zu Glas.
private struct Thumb<S: Shape>: View {
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  let shape: S, held: Bool

  var body: some View {
    if #available(iOS 26.0, *), held, glassy {
      shape.fill(.clear).glassEffect(.regular.tint(p.field.opacity(0.35)).interactive(), in: shape)
    } else {
      Color.clear.well(shape)
    }
  }
}

// Name und Punkte in einer Flaeche: Wischen oder Antippen wechselt den Space.
struct SpacePager: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.accessibilityReduceMotion) private var still
  let height: CGFloat

  var body: some View {
    let stops = browser.stops, at = stops.firstIndex(of: browser.spaceID) ?? 0
    let n = browser.spaceTabs.count, secret = browser.isPrivate, fixed = secret || browser.bare
    let name = browser.bare && !secret ? (n == 1 ? s.t("1 Tab", "1 tab") : s.t("\(n) Tabs", "\(n) tabs")) : browser.spaceName
    let count = s.t("\(at + 1) von \(stops.count)", "\(at + 1) of \(stops.count)")
    VStack(spacing: 5) {
      Text(name).typo(.body, .semibold).monospacedDigit().foregroundStyle(p.text).lineLimit(1).minimumScaleFactor(0.75)
      if secret {
        EmptyView()
      } else if stops.count > 7 {
        Text(count).typo(.meta).foregroundStyle(p.text)
      } else if stops.count > 1 {
        HStack(spacing: 6) {
          ForEach(stops.indices, id: \.self) { i in
            Capsule().fill(p.text).frame(width: i == at ? 14 : 6, height: 6)
          }
        }
      }
    }
    .padding(.horizontal, 12)
    .frame(maxWidth: .infinity, minHeight: height, maxHeight: height)
    .contentShape(Rectangle())
    .onTapGesture { if stops.count > 1, !secret { Snap.go(browser, to: (at + 1) % stops.count, still: still) } }
    .gesture(DragGesture(minimumDistance: 12).onEnded { v in
      if abs(v.translation.width) > 24, !secret { Snap.go(browser, to: at + (v.translation.width < 0 ? 1 : -1), still: still) }
    })
    .accessibilityElement(children: .ignore)
    .accessibilityLabel(name)
    .accessibilityValue(fixed ? "" : count)
    .accessibilityAddTraits(fixed ? [] : .isButton)
    .accessibilityAdjustableAction { d in if !secret { Snap.go(browser, to: at + (d == .increment ? 1 : -1), still: still) } }
    .accessibilityIdentifier("space-wechsel")
  }
}

struct TabsBar: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser
  @Environment(\.palette) private var p
  @Environment(\.barSize) private var size
  @Environment(\.panelClose) private var panelClose
  @Environment(\.glassy) private var glassy
  let edit: (Space) -> Void, done: () -> Void

  var body: some View {
    if panelClose != nil {
      HStack(spacing: 4) { slider(16) }
        .frame(height: 46)
        .padding(.horizontal, 16).padding(.top, 14).padding(.bottom, size.home ? 24 : 12)
        .background(glassy ? .clear : p.surface)
    } else if Pad.on, size.width >= 600 {
      HStack(spacing: 4) { slider(16) }
        .padding(.horizontal, 8).frame(height: 62)
        .floating()
        .frame(maxWidth: 560)
        .padding(.horizontal, 16).padding(.top, 8).padding(.bottom, size.home ? 4 : 12)
    } else {
      bar
    }
  }

  @ViewBuilder
  private func slider(_ nest: CGFloat) -> some View {
    SpaceSlider(nest: nest, edit: edit)
    AddButton(side: 46, radius: 16, titled: true, done: done)
  }

  @ViewBuilder
  private var bar: some View {
    switch s.barLook {
    case .curve:
      CurveBar { slider(Kurve(size).nest) }
    case .buttons:
      ButtonsBar {
        Menu {
          SpaceChoices()
          if browser.isPrivate {
            Button(s.t("Private Tabs schließen", "Close private tabs"), role: .destructive) { browser.closePrivate() }
          } else if !browser.bare {
            Button(s.t("Space bearbeiten …", "Edit space …")) { edit(browser.space) }
          }
          if browser.roomForSpace {
            Button(s.t("Neuer Space …", "New space …")) { edit(Space()) }
          } else {
            Text(s.t("Höchstens 20 Spaces.", "Up to 20 spaces."))
          }
        } label: {
          Icon("dots").foregroundStyle(p.text).frame(width: size.tall, height: size.tall).contentShape(Rectangle())
        }
        .accessibilityLabel(s.t("Menü", "Menu"))
        .accessibilityIdentifier("uebersicht-menue")
        .floating()
        SpacePager(height: size.tall).floating()
        AddButton(side: size.tall, radius: 20, done: done)
      }
    }
  }
}

// MARK: Vorschau in den Einstellungen

struct BarChoice: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p

  var body: some View {
    HStack(spacing: 8) {
      choice(.curve, s.t("Kurve", "Curve"))
      choice(.buttons, s.t("Einzelne Knöpfe", "Separate buttons"))
    }
  }

  private func choice(_ look: BarLook, _ name: String) -> some View {
    let on = s.barLook == look
    return Button { s.barLook = look } label: {
      VStack(spacing: 8) {
        sketch(look).frame(height: 64).frame(maxWidth: .infinity)
          .overlay(alignment: .top) {
            if s.fieldTop { RoundedRectangle(cornerRadius: 5, style: .continuous).fill(p.text3).frame(height: 10).padding(.horizontal, 10).padding(.top, 8) }
          }
          .background(p.bg).clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        Text(name).typo(.body, .medium).foregroundStyle(on ? p.onChosen : p.text2).lineLimit(1).minimumScaleFactor(0.75)
      }
      .padding(8)
      .modifier(Pane(shape: RoundedRectangle(cornerRadius: 14, style: .continuous), chosen: on, live: true))
      .contentShape(Rectangle())
    }
    .buttonStyle(.plain)
    .accessibilityLabel(name)
    .accessibilityAddTraits(on ? .isSelected : [])
  }

  @ViewBuilder
  private func sketch(_ look: BarLook) -> some View {
    switch look {
    case .curve:
      ZStack(alignment: .bottom) {
        CurveLine(radius: 26, width: 2).stroke(p.text3, lineWidth: 2).frame(height: 40)
        CurveShape(radius: 20).fill(p.surface).frame(height: 34).padding(.leading, 6)
        HStack(spacing: 5) {
          RoundedRectangle(cornerRadius: 5).fill(s.fieldTop ? .clear : p.text3).frame(height: 10)
          dot
          dot
          dot
        }
        .padding(.leading, 22).padding(.trailing, 10).padding(.bottom, 14)
      }
    case .buttons:
      HStack(spacing: 5) {
        block.frame(width: 20)
        if s.fieldTop { Spacer(minLength: 0); block.frame(width: 20); Spacer(minLength: 0) } else { block }
        block.frame(width: 20)
      }
      .padding(.horizontal, 10).padding(.bottom, 10).frame(maxHeight: .infinity, alignment: .bottom)
    }
  }

  private var dot: some View { Circle().fill(p.text3).frame(width: 6, height: 6) }
  private var block: some View {
    RoundedRectangle(cornerRadius: 8, style: .continuous).fill(p.text3).frame(height: 20)
  }
}
