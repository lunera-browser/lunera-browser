import SwiftUI
import UIKit

struct IconButton: View {
  @Environment(\.palette) private var p
  @Environment(\.isEnabled) private var enabled
  let icon: String, label: String
  let action: () -> Void

  init(_ icon: String, _ label: String, action: @escaping () -> Void) {
    self.icon = icon; self.label = label; self.action = action
  }

  var body: some View {
    Button(action: action) {
      Icon(icon)
        .foregroundStyle(enabled ? p.text : p.text3.opacity(0.45))
        .frame(width: 44, height: 44)
        .contentShape(Rectangle())
    }
    .buttonStyle(Press())
    .accessibilityLabel(label)
  }
}

struct Press: ButtonStyle {
  @Environment(\.palette) private var p
  func makeBody(configuration: Configuration) -> some View {
    configuration.label
      .background(configuration.isPressed ? p.text.opacity(0.08) : .clear, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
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
  @ViewBuilder let extra: Extra

  var body: some View {
    HStack(spacing: 0) {
      Text(title).typo(.view, .semibold).foregroundStyle(p.text).lineLimit(1)
        .accessibilityAddTraits(.isHeader)
      Spacer(minLength: 8)
      extra
      IconButton("x", s.t("Schließen", "Close")) { if let panelClose { panelClose() } else { dismiss() } }
        .accessibilityIdentifier("schliessen")
    }
    .padding(.leading, 16)
    .padding(.trailing, 4)
    .frame(minHeight: 56)
  }
}

extension SheetHeader where Extra == EmptyView {
  init(title: String) { self.init(title: title) { EmptyView() } }
}

struct Segments<T: Hashable>: View {
  @Environment(\.palette) private var p
  let options: [(T, String)]
  @Binding var value: T

  var body: some View {
    HStack(spacing: 2) {
      ForEach(options.indices, id: \.self) { i in
        let o = options[i]
        Button { value = o.0 } label: {
          Text(o.1).typo(.body, .medium).lineLimit(1).minimumScaleFactor(0.8)
            .foregroundStyle(value == o.0 ? p.text : p.text2)
            .padding(.horizontal, 6)
            .frame(maxWidth: .infinity, minHeight: 40)
            .background(value == o.0 ? p.raised : .clear, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(value == o.0 ? .isSelected : [])
      }
    }
    .padding(2)
    .background(p.field, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
  }
}

struct SearchField: View {
  @EnvironmentObject private var s: Settings
  @Environment(\.palette) private var p
  let prompt: String
  @Binding var text: String

  var body: some View {
    HStack(spacing: 8) {
      Icon("search", size: 18).foregroundStyle(p.text3)
      TextField("", text: $text, prompt: Text(prompt).foregroundColor(p.text3))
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
    .background(p.field, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
  }
}

struct SiteRow: View {
  @Environment(\.palette) private var p
  let url: URL?, title: String, detail: String

  var body: some View {
    HStack(spacing: 12) {
      SiteIcon(url: url)
      VStack(alignment: .leading, spacing: 2) {
        Text(title).typo(.body).foregroundStyle(p.text).lineLimit(1)
        if !detail.isEmpty, detail != title {
          Text(detail).typo(.meta).foregroundStyle(p.text2).lineLimit(1)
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
  let text: String
  var action: String?
  var run: () -> Void = {}

  var body: some View {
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
    .glass(RoundedRectangle(cornerRadius: 14, style: .continuous), fallback: p.strong, interactive: false)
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
  let prompt: String, palette: Palette, submit: () -> Void

  final class Field: UITextField {
    private var started = false
    override func didMoveToWindow() {
      super.didMoveToWindow()
      guard window != nil, !started else { return }
      started = true
      DispatchQueue.main.async { [weak self] in
        self?.becomeFirstResponder()
        self?.selectAll(nil)
      }
    }
  }

  @MainActor
  final class Coordinator: NSObject, UITextFieldDelegate {
    var parent: AddressInput
    init(_ p: AddressInput) { parent = p }
    @objc func changed(_ f: UITextField) { parent.text = f.text ?? "" }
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
    if f.text != text { f.text = text }
    f.font = UIFontMetrics.default.scaledFont(for: .systemFont(ofSize: 18), maximumPointSize: 26)
    f.textColor = UIColor(palette.text)
    f.tintColor = UIColor(palette.accent)
    f.accessibilityLabel = prompt
    f.attributedPlaceholder = NSAttributedString(string: prompt, attributes: [.foregroundColor: UIColor(palette.text3)])
  }
}
