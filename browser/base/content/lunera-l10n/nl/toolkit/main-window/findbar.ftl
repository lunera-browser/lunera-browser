# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

findbar-next =
    .tooltiptext = De volgende overeenkomst met de tekst zoeken
findbar-previous =
    .tooltiptext = De vorige overeenkomst met de tekst zoeken
findbar-find-button-close =
    .tooltiptext = Zoekbalk sluiten
findbar-highlight-all2 =
    .label = Alles markeren
    .accesskey =
        { PLATFORM() ->
            [macos] l
           *[other] a
        }
    .tooltiptext = Alle overeenkomsten met de tekst markeren
findbar-case-sensitive =
    .label = Hoofdlettergevoelig
    .accesskey = H
    .tooltiptext = Hoofdlettergevoelig zoeken
findbar-match-diacritics =
    .label = Diakritische tekens
    .accesskey = D
    .tooltiptext = Onderscheid maken tussen letters met accenten en hun basisletters (bij zoeken naar ‘resume’ wordt ‘résumé’ bijvoorbeeld niet gevonden)
findbar-entire-word =
    .label = Hele woorden
    .accesskey = w
    .tooltiptext = Alleen hele woorden zoeken
findbar-not-found = Tekst niet gevonden
findbar-wrapped-to-top = Einde van pagina bereikt, doorgegaan vanaf het begin
findbar-wrapped-to-bottom = Begin van pagina bereikt, doorgegaan vanaf het einde
findbar-normal-find =
    .placeholder = Zoeken op pagina
findbar-fast-find =
    .placeholder = Snel zoeken
findbar-fast-find-links =
    .placeholder = Snel zoeken (alleen koppelingen)
findbar-case-sensitive-status =
    .value = (Hoofdlettergevoelig)
findbar-match-diacritics-status =
    .value = (Met diakritische tekens)
findbar-entire-word-status =
    .value = (Alleen hele woorden)
findbar-found-matches =
    .value =
        { $total ->
            [one] { $current } van { $total } overeenkomst
           *[other] { $current } van { $total } overeenkomsten
        }
findbar-found-matches-count-limit =
    .value =
        { $limit ->
            [one] Meer dan { $limit } overeenkomst
           *[other] Meer dan { $limit } overeenkomsten
        }

### en-US

### This file contains the entities needed to use the Find Bar.
