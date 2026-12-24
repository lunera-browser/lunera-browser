# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

findbar-next =
    .tooltiptext = Nächstes Vorkommen des Ausdrucks suchen
findbar-previous =
    .tooltiptext = Vorheriges Vorkommen des Ausdrucks suchen
findbar-find-button-close =
    .tooltiptext = Suchleiste schließen
findbar-highlight-all2 =
    .label = Alle hervorheben
    .accesskey =
        { PLATFORM() ->
            [macos] l
           *[other] A
        }
    .tooltiptext = Alle Vorkommen des Ausdrucks hervorheben
findbar-case-sensitive =
    .label = Groß-/Kleinschreibung
    .accesskey = G
    .tooltiptext = Groß- und Kleinschreibung bei der Suche beachten
findbar-match-diacritics =
    .label = Akzente
    .accesskey = z
    .tooltiptext = Zwischen Buchstaben mit Akzent und ihren Grundbuchstaben unterscheiden (z. B. wird bei der Suche nach „resume“ nicht „résumé“ gefunden)
findbar-entire-word =
    .label = Ganze Wörter
    .accesskey = W
    .tooltiptext = Nur ganze Wörter suchen
findbar-not-found = Ausdruck nicht gefunden
findbar-wrapped-to-top = Seitenende erreicht, Suche von oben fortgesetzt
findbar-wrapped-to-bottom = Seitenanfang erreicht, Suche von unten fortgesetzt
findbar-normal-find =
    .placeholder = Auf Seite suchen
findbar-fast-find =
    .placeholder = Schnellsuche
findbar-fast-find-links =
    .placeholder = Schnellsuche (nur Links)
findbar-case-sensitive-status =
    .value = (Groß-/Kleinschreibung beachtet)
findbar-match-diacritics-status =
    .value = (Akzente beachtet)
findbar-entire-word-status =
    .value = (Nur ganze Wörter)
findbar-found-matches =
    .value =
        { $total ->
            [one] { $current } von { $total } Übereinstimmung
           *[other] { $current } von { $total } Übereinstimmungen
        }
findbar-found-matches-count-limit =
    .value =
        { $limit ->
            [one] Mehr als { $limit } Übereinstimmung
           *[other] Mehr als { $limit } Übereinstimmungen
        }

### en-US

### This file contains the entities needed to use the Find Bar.
