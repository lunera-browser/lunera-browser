import Foundation

// Alle Texte ausser Deutsch und Englisch. Schluessel ist der englische Text mit {0}, {1} fuer eingesetzte Werte.
// Reihenfolge: nl, fr, es, ja, pl, zh, cs.
enum Words {
  static let order: [Lang] = [.nl, .fr, .es, .ja, .pl, .zh, .cs]

  static func text(_ lang: Lang, _ de: Phrase, _ en: Phrase) -> String {
    if lang == .de { return Phrase.fill(de.key, de.values) }
    if let i = order.firstIndex(of: lang), let row = table[en.key], row.indices.contains(i) { return Phrase.fill(row[i], en.values) }
    return Phrase.fill(en.key, en.values)
  }

  static let table: [String: [String]] = [:]
}
