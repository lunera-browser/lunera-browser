# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

findbar-next =
    .tooltiptext = Najít další výskyt fráze
findbar-previous =
    .tooltiptext = Najít předchozí výskyt fráze
findbar-find-button-close =
    .tooltiptext = Zavřít lištu hledání
findbar-highlight-all2 =
    .label = Zvýraznit vše
    .accesskey =
        { PLATFORM() ->
            [macos] r
           *[other] a
        }
    .tooltiptext = Zvýraznit všechny výskyty fráze
findbar-case-sensitive =
    .label = Rozlišovat velikost
    .accesskey = R
    .tooltiptext = Hledat s rozlišováním velkých a malých písmen
findbar-match-diacritics =
    .label = Rozlišovat diakritiku
    .accesskey = d
    .tooltiptext = Rozlišovat mezi písmeny s diakritikou a bez ní (například při hledání „resume“ nebude nalezeno „résumé“)
findbar-entire-word =
    .label = Celá slova
    .accesskey = C
    .tooltiptext = Hledat pouze celá slova
findbar-not-found = Fráze nenalezena
findbar-wrapped-to-top = Dosažen konec stránky, pokračuje se od začátku
findbar-wrapped-to-bottom = Dosažen začátek stránky, pokračuje se od konce
findbar-normal-find =
    .placeholder = Najít na stránce
findbar-fast-find =
    .placeholder = Rychlé hledání
findbar-fast-find-links =
    .placeholder = Rychlé hledání (pouze odkazy)
findbar-case-sensitive-status =
    .value = (Rozlišuje se velikost písmen)
findbar-match-diacritics-status =
    .value = (Rozlišuje se diakritika)
findbar-entire-word-status =
    .value = (Pouze celá slova)
findbar-found-matches =
    .value =
        { $total ->
            [one] { $current }. z { $total } výskytu
            [few] { $current }. ze { $total } výskytů
           *[other] { $current }. z { $total } výskytů
        }
findbar-found-matches-count-limit =
    .value =
        { $limit ->
            [one] Více než { $limit } výskyt
            [few] Více než { $limit } výskyty
           *[other] Více než { $limit } výskytů
        }

### en-US

### This file contains the entities needed to use the Find Bar.
