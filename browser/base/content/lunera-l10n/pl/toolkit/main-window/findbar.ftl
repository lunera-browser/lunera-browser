# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

findbar-next =
    .tooltiptext = Znajdź następne wystąpienie frazy
findbar-previous =
    .tooltiptext = Znajdź poprzednie wystąpienie frazy
findbar-find-button-close =
    .tooltiptext = Zamknij pasek wyszukiwania
findbar-highlight-all2 =
    .label = Wyróżnij wszystkie
    .accesskey =
        { PLATFORM() ->
            [macos] s
           *[other] w
        }
    .tooltiptext = Wyróżnij wszystkie wystąpienia frazy
findbar-case-sensitive =
    .label = Rozróżniaj wielkość liter
    .accesskey = l
    .tooltiptext = Wyszukuj z rozróżnianiem wielkości liter
findbar-match-diacritics =
    .label = Rozróżniaj znaki diakrytyczne
    .accesskey = i
    .tooltiptext = Odróżniaj litery ze znakami diakrytycznymi od liter podstawowych (np. przy szukaniu „resume” nie zostanie znalezione „résumé”)
findbar-entire-word =
    .label = Całe słowa
    .accesskey = C
    .tooltiptext = Wyszukuj tylko całe słowa
findbar-not-found = Nie znaleziono frazy
findbar-wrapped-to-top = Osiągnięto koniec strony, kontynuacja od początku
findbar-wrapped-to-bottom = Osiągnięto początek strony, kontynuacja od końca
findbar-normal-find =
    .placeholder = Znajdź na stronie
findbar-fast-find =
    .placeholder = Szybkie wyszukiwanie
findbar-fast-find-links =
    .placeholder = Szybkie wyszukiwanie (tylko odnośniki)
findbar-case-sensitive-status =
    .value = (Rozróżnianie wielkości liter)
findbar-match-diacritics-status =
    .value = (Rozróżnianie znaków diakrytycznych)
findbar-entire-word-status =
    .value = (Tylko całe słowa)
findbar-found-matches =
    .value =
        { $total ->
            [one] { $current } z { $total } trafienia
            [few] { $current } z { $total } trafień
           *[many] { $current } z { $total } trafień
        }
findbar-found-matches-count-limit =
    .value =
        { $limit ->
            [one] Więcej niż { $limit } trafienie
            [few] Więcej niż { $limit } trafienia
           *[many] Więcej niż { $limit } trafień
        }

### en-US

### This file contains the entities needed to use the Find Bar.
