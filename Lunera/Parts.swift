import SwiftUI
import UIKit

struct IconButton: View {
  @Environment(\.palette) private var p
  @Environment(\.isEnabled) private var enabled
  @Environment(\.glassy) private var glassy
  let icon: String, label: String
  // Eigenes Glas, nur wo der Knopf nicht schon auf einer Leiste aus Glas liegt.
  let glass: Bool
  let action: () -> Void

  init(_ icon: String, _ label: String, glass: Bool = false, action: @escaping () -> Void) {
    self.icon = icon; self.label = label; self.glass = glass; self.action = action
  }

  var body: some View {
    Button(action: action) {
      Icon(icon)
        .foregroundStyle(enabled ? p.text : p.text3.opacity(0.45))
        .modifier(RoundGlass(on: glass))
        .frame(width: 44, height: 44)
        .contentShape(Rectangle())
    }
    .buttonStyle(Press(quiet: glass && glassy, inset: glass ? 3 : 5, radius: glass ? 19 : 10))
    .accessibilityLabel(label)
  }
}

private struct RoundGlass: ViewModifier {
  let on: Bool

  @ViewBuilder
  func body(content: Content) -> some View {
    if on { content.frame(width: 38, height: 38).modifier(Pane(shape: Circle(), live: true)) } else { content }
  }
}

struct Press: ButtonStyle {
  @Environment(\.palette) private var p
  // Glas unter dem Knopf antwortet selbst auf den Finger.
  var quiet = false
  // Zeichen brauchen 44 Punkte fuer den Finger, die Markierung bleibt kleiner und damit in der Leiste.
  var inset: CGFloat = 0, radius: CGFloat = 10

  func makeBody(configuration: Configuration) -> some View {
    // Darueber, denn runde Knoepfe haben ohne Glas eine deckende Flaeche.
    configuration.label.overlay {
      RoundedRectangle(cornerRadius: radius, style: .continuous)
        .fill(configuration.isPressed && !quiet ? p.text.opacity(0.08) : .clear).padding(inset).allowsHitTesting(false)
    }
  }
}

// Der wichtigste Knopf eines Bogens.
struct MainLabel: View {
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  let text: String, blocked: Bool

  var body: some View {
    let shape = RoundedRectangle(cornerRadius: 14, style: .continuous)
    let label = Text(text).typo(.body, .semibold).frame(maxWidth: .infinity, minHeight: 52)
    if blocked {
      label.foregroundStyle(glassy ? p.text2 : p.text3).pane(shape)
    } else {
      label.modifier(Strong(shape: shape))
    }
  }
}

// .plain blasst gesperrte Knoepfe zusaetzlich aus, dieser Stil nicht.
struct Filled: ButtonStyle {
  func makeBody(configuration: Configuration) -> some View {
    configuration.label.opacity(configuration.isPressed ? 0.75 : 1)
  }
}

struct Hairline: View {
  @Environment(\.palette) private var p
  @Environment(\.displayScale) private var scale
  var body: some View { p.edge.frame(height: 1 / max(scale, 1)).accessibilityHidden(true) }
}

struct SheetHeader<Extra: View>: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  @Environment(\.dismiss) private var dismiss
  @Environment(\.panelClose) private var panelClose
  let title: String
  var height: CGFloat = 56
  // Das X als eigenes Stueck Glas. Neben anderen Knoepfen saehe es allein so aus.
  var round = true
  // Schliesst anders als das System, wenn gesetzt.
  var leave: (() -> Void)?
  @ViewBuilder let extra: Extra

  var body: some View {
    HStack(spacing: 0) {
      Text(title).typo(.view, .semibold).foregroundStyle(p.text).lineLimit(1)
        .accessibilityAddTraits(.isHeader)
      Spacer(minLength: 8)
      extra
      IconButton("x", s.t("Schließen", "Close"), glass: round && panelClose == nil) { if let c = panelClose ?? leave { c() } else { dismiss() } }
        .accessibilityIdentifier("schliessen")
    }
    .padding(.leading, 16)
    .padding(.trailing, 4)
    .frame(minHeight: height)
  }
}

extension SheetHeader where Extra == EmptyView {
  init(title: String) { self.init(title: title) { EmptyView() } }
}

// Das Bedienelement von iOS: rund, die Markierung laesst sich ziehen, ab iOS 26 mit Glas.
struct Segments<T: Hashable>: View {
  let options: [(T, String)]
  @Binding var value: T
  @Environment(\.palette) private var p

  var body: some View {
    SegmentControl(titles: options.map { $0.1 }, index: options.firstIndex { $0.0 == value } ?? UISegmentedControl.noSegment) { i in
      if options.indices.contains(i) { value = options[i].0 }
    }
    .background(GlassMode.on ? p.calm : .clear, in: Capsule())
  }
}

// Alle Felder gleich breit. Passt der laengste Name nicht hinein, wird die Schrift fuer alle kleiner.
private final class EvenSegments: UISegmentedControl {
  var full: CGFloat = 14, plain = UIColor.label, chosen = UIColor.label
  private var shown: (size: CGFloat, plain: UIColor, chosen: UIColor)?

  private static func font(_ size: CGFloat) -> UIFont { .systemFont(ofSize: size, weight: .medium) }

  override func layoutSubviews() {
    super.layoutSubviews()
    fit()
  }

  func fit() {
    var size = full
    if bounds.width > 0, numberOfSegments > 0 {
      let room = bounds.width / CGFloat(numberOfSegments) - 16
      let widest = (0..<numberOfSegments).map { ((titleForSegment(at: $0) ?? "") as NSString).size(withAttributes: [.font: Self.font(full)]).width }.max() ?? 0
      if widest > room { size = max(12, (full * room / widest * 2).rounded(.down) / 2) }
    }
    if let s = shown, s.size == size, s.plain == plain, s.chosen == chosen { return }
    shown = (size, plain, chosen)
    setTitleTextAttributes([.font: Self.font(size), .foregroundColor: plain], for: .normal)
    setTitleTextAttributes([.font: Self.font(size), .foregroundColor: chosen], for: .selected)
  }
}

private struct SegmentControl: UIViewRepresentable {
  @Environment(\.palette) private var p
  @Environment(\.dynamicTypeSize) private var typeSize
  let titles: [String], index: Int
  let pick: (Int) -> Void

  @MainActor
  final class Coordinator: NSObject {
    var pick: (Int) -> Void
    init(_ pick: @escaping (Int) -> Void) { self.pick = pick }
    @objc func changed(_ c: UISegmentedControl) { pick(c.selectedSegmentIndex) }
  }

  func makeCoordinator() -> Coordinator { Coordinator(pick) }

  func makeUIView(context: Context) -> EvenSegments {
    let c = EvenSegments(items: titles)
    c.apportionsSegmentWidthsByContent = false
    c.addTarget(context.coordinator, action: #selector(Coordinator.changed(_:)), for: .valueChanged)
    return c
  }

  func updateUIView(_ c: EvenSegments, context: Context) {
    _ = typeSize
    _ = context.environment.colorScheme
    context.coordinator.pick = pick
    if c.numberOfSegments != titles.count {
      c.removeAllSegments()
      for (i, t) in titles.enumerated() { c.insertSegment(withTitle: t, at: i, animated: false) }
    }
    for (i, t) in titles.enumerated() where c.titleForSegment(at: i) != t { c.setTitle(t, forSegmentAt: i) }
    if c.selectedSegmentIndex != index { c.selectedSegmentIndex = index }
    c.full = min(18, UIFontMetrics.default.scaledValue(for: 14))
    c.plain = UIColor(p.text2)
    c.chosen = UIColor(p.onChosen)
    c.fit()
    c.selectedSegmentTintColor = UIColor(p.chosen)
    if !GlassMode.on { c.backgroundColor = UIColor(p.calm) }
  }

  func sizeThatFits(_ size: ProposedViewSize, uiView c: EvenSegments, context: Context) -> CGSize? {
    let own = c.intrinsicContentSize.width
    guard let w = size.width, w.isFinite else { return CGSize(width: own, height: 40) }
    return CGSize(width: w, height: 40)
  }
}

struct SearchField: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  @Environment(\.glassy) private var glassy
  let prompt: String
  @Binding var text: String

  var body: some View {
    HStack(spacing: 8) {
      Icon("search", size: 18).foregroundStyle(glassy ? p.text2 : p.text3)
      TextField("", text: $text, prompt: Text(prompt).foregroundColor(glassy ? p.text2 : p.text3))
        .typo(.body).foregroundStyle(p.text)
        .textInputAutocapitalization(.never).autocorrectionDisabled()
        .submitLabel(.search)
      if !text.isEmpty {
        Button { text = "" } label: {
          Icon("x", size: 18).foregroundStyle(p.text2).frame(width: 36, height: 44).contentShape(Rectangle())
        }
        .accessibilityLabel(s.t("Eingabe löschen", "Clear text"))
      }
    }
    .padding(.leading, 12)
    .padding(.trailing, text.isEmpty ? 12 : 0)
    .frame(minHeight: 44)
    .pane(RoundedRectangle(cornerRadius: 14, style: .continuous))
  }
}

struct SiteRow: View {
  @Environment(\.palette) private var p
  let url: URL?, title: String, detail: String
  var chosen = false

  var body: some View {
    HStack(spacing: 12) {
      SiteIcon(url: url)
      VStack(alignment: .leading, spacing: 2) {
        Text(title).typo(.body).foregroundStyle(chosen ? p.onChosen : p.text).lineLimit(1)
        if !detail.isEmpty, detail != title {
          Text(detail).typo(.meta).foregroundStyle(chosen ? p.onChosen : p.text2).lineLimit(1)
        }
      }
      Spacer(minLength: 0)
    }
    .padding(.horizontal, 12).padding(.vertical, 6)
    .frame(maxWidth: .infinity, minHeight: 52, alignment: .leading)
    .contentShape(Rectangle())
  }
}

struct NoticeBar: View {
  @Environment(\.palette) private var p
  @Environment(\.colorScheme) private var scheme
  @Environment(\.glassy) private var glassy
  @Environment(\.panelClose) private var panelClose
  let text: String
  var action: String?
  var run: () -> Void = {}

  var body: some View {
    let shape = RoundedRectangle(cornerRadius: 14, style: .continuous)
    // In der Ecke liegt er schon auf Glas.
    if glassy, panelClose != nil {
      row.modifier(Well(shape: shape, raised: true))
    } else {
      row.glass(shape, tint: GlassTint.bar.color(p, dark: scheme == .dark), fallback: p.strong, interactive: false)
    }
  }

  private var row: some View {
    HStack(spacing: 8) {
      Text(text).typo(.body).foregroundStyle(p.text).lineLimit(2)
      if let action {
        Spacer(minLength: 0)
        Button(action: run) {
          Text(action).typo(.body, .semibold).foregroundStyle(p.text)
            .padding(.horizontal, 12).frame(minHeight: 44).contentShape(Rectangle())
        }
        .buttonStyle(Press())
      }
    }
    .padding(.leading, 16).padding(.trailing, action == nil ? 16 : 4)
    .frame(minHeight: 48)
    .frame(maxWidth: Pad.on ? 480 : nil)
  }
}

struct ClosedNotice: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var browser: Browser

  var body: some View {
    if let c = browser.closed {
      NoticeBar(text: c.items.count == 1 ? s.t("Tab geschlossen", "Tab closed") : s.t("\(c.items.count) Tabs geschlossen", "\(c.items.count) tabs closed"),
                action: s.t("Rückgängig", "Undo")) { browser.undoClose() }
    }
  }
}

struct DroppedNotice: View {
  @EnvironmentObject private var s: Settings
  @EnvironmentObject private var store: Store

  var body: some View {
    if store.dropped != nil {
      NoticeBar(text: s.t("Verknüpfung entfernt", "Shortcut removed"), action: s.t("Rückgängig", "Undo")) { store.restoreShortcut() }
    }
  }
}

struct Empty: View {
  @Environment(\.palette) private var p
  let text: String
  init(_ text: String) { self.text = text }
  var body: some View {
    Text(text).typo(.body).foregroundStyle(p.text2)
      .frame(maxWidth: .infinity, maxHeight: .infinity)
  }
}

struct AddressInput: UIViewRepresentable {
  @Binding var text: String
  let prompt: String, palette: Palette
  let cancel: () -> Void
  let submit: () -> Void
  @Environment(\.glassy) private var glassy

  final class Field: UITextField {
    var cancel: () -> Void = {}
    private var started = false, expected = false
    // Die alte Adresse steht noch da und wird markiert, sobald die Tastatur steht. Frueher wuerde es solange alles anhalten.
    var fresh = false

    // Das Feld bekommt Esc zuerst und gibt es sonst nicht weiter. Bei einer Eingabe mit Umschrift bricht Esc nur diese ab.
    override var keyCommands: [UIKeyCommand]? {
      guard markedTextRange == nil else { return super.keyCommands }
      let c = UIKeyCommand(input: UIKeyCommand.inputEscape, modifierFlags: [], action: #selector(escape))
      c.wantsPriorityOverSystemBehavior = true
      return (super.keyCommands ?? []) + [c]
    }

    @objc private func escape() { cancel() }

    override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
      action == #selector(escape) || super.canPerformAction(action, withSender: sender)
    }

    // Kommt Esc nicht als Kuerzel an, dann als Taste.
    override func pressesBegan(_ presses: Set<UIPress>, with event: UIPressesEvent?) {
      if markedTextRange == nil, presses.contains(where: { $0.key?.keyCode == .keyboardEscape }) { return cancel() }
      super.pressesBegan(presses, with: event)
    }

    override func didMoveToWindow() {
      super.didMoveToWindow()
      guard window != nil, !started else { return }
      started = true
      DispatchQueue.main.async { [weak self] in
        guard let self else { return }
        self.fresh = self.hasText
        if self.fresh {
          let center = NotificationCenter.default
          center.addObserver(self, selector: #selector(self.coming), name: UIResponder.keyboardWillShowNotification, object: nil)
          center.addObserver(self, selector: #selector(self.mark), name: UIResponder.keyboardDidShowNotification, object: nil)
          // Mit echter Tastatur oder wenn sie schon steht, kommt keine Meldung.
          DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { [weak self] in
            if let self, !self.expected { self.mark() }
          }
        }
        self.becomeFirstResponder()
      }
    }

    @objc private func coming() { expected = true }

    @objc private func mark() {
      guard fresh else { return }
      fresh = false
      guard isFirstResponder, markedTextRange == nil, let at = selectedTextRange, at.isEmpty,
        compare(at.end, to: endOfDocument) == .orderedSame else { return }
      selectAll(nil)
    }

    // Wer schon tippt, bevor markiert ist, ersetzt trotzdem die ganze Adresse.
    static func replaces(_ range: NSRange, in text: String) -> Bool { NSMaxRange(range) == (text as NSString).length }
  }

  @MainActor
  final class Coordinator: NSObject, UITextFieldDelegate {
    var parent: AddressInput
    init(_ p: AddressInput) { parent = p }
    @objc func changed(_ f: UITextField) { parent.text = f.text ?? "" }
    func textField(_ f: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
      guard let field = f as? Field, field.fresh else { return true }
      field.fresh = false
      guard Field.replaces(range, in: f.text ?? "") else { return true }
      f.text = string
      f.sendActions(for: .editingChanged)
      return false
    }
    func textFieldShouldReturn(_ f: UITextField) -> Bool {
      parent.text = f.text ?? ""
      parent.submit()
      return false
    }
  }

  func makeCoordinator() -> Coordinator { Coordinator(self) }

  func makeUIView(context: Context) -> Field {
    let f = Field()
    f.delegate = context.coordinator
    f.addTarget(context.coordinator, action: #selector(Coordinator.changed(_:)), for: .editingChanged)
    f.keyboardType = .webSearch
    f.returnKeyType = .go
    f.autocapitalizationType = .none
    f.autocorrectionType = .no
    f.spellCheckingType = .no
    f.smartQuotesType = .no
    f.smartDashesType = .no
    f.enablesReturnKeyAutomatically = true
    f.adjustsFontForContentSizeCategory = true
    f.clearButtonMode = .never
    f.accessibilityIdentifier = "adresse"
    f.setContentHuggingPriority(.defaultLow, for: .horizontal)
    f.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
    f.text = text
    return f
  }

  func updateUIView(_ f: Field, context: Context) {
    context.coordinator.parent = self
    f.cancel = cancel
    if f.text != text { f.text = text }
    f.font = UIFontMetrics.default.scaledFont(for: .systemFont(ofSize: 18), maximumPointSize: 26)
    f.textColor = UIColor(palette.text)
    f.tintColor = UIColor(palette.accent)
    f.accessibilityLabel = prompt
    f.attributedPlaceholder = NSAttributedString(string: prompt, attributes: [.foregroundColor: UIColor(glassy ? palette.text2 : palette.text3)])
  }
}
