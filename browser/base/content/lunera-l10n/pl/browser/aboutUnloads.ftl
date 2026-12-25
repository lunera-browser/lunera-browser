# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-unloads-page-title = Usuwanie kart z pamięci
about-unloads-intro =
    { -brand-short-name } automatycznie usuwa karty z pamięci, aby zapobiec
    awarii programu, gdy w systemie brakuje wolnej pamięci.
    Kolejna karta do usunięcia jest wybierana na podstawie
    wielu cech. Ta strona pokazuje, jak { -brand-short-name }
    ustala priorytety kart i która karta zostanie usunięta
    po uruchomieniu tego mechanizmu. Można go uruchomić ręcznie,
    klikając poniżej przycisk <em>Usuń z pamięci</em>.
about-unloads-learn-more =
    Na stronie <a data-l10n-name="doc-link">Tab Unloading</a> można dowiedzieć się
    więcej o tej funkcji i tej stronie.
about-unloads-last-updated = Ostatnia aktualizacja: { DATETIME($date, year: "numeric", month: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric", hour12: "false") }
about-unloads-button-unload = Usuń z pamięci
    .title = Usuń z pamięci kartę o najwyższym priorytecie
about-unloads-no-unloadable-tab = Nie ma kart, które można usunąć z pamięci.
about-unloads-column-priority = Priorytet
about-unloads-column-last-accessed = Ostatni dostęp
about-unloads-column-weight = Waga podstawowa
    .title = Karty są najpierw sortowane według tej wartości, która wynika ze specjalnych cech, takich jak odtwarzanie dźwięku, WebRTC itp.
about-unloads-column-sortweight = Waga dodatkowa
    .title = Jeśli jest dostępna, karty są sortowane według niej po posortowaniu według wagi podstawowej. Wynika ona z użycia pamięci przez kartę i liczby procesów.
about-unloads-column-memory = Pamięć
    .title = Szacowane użycie pamięci przez kartę
about-unloads-column-processes = Identyfikatory procesów
    .title = Identyfikatory procesów obsługujących zawartość karty

### en-US

### Strings used in about:unloads, allowing users to manage the "tab unloading"
### feature.

about-unloads-column-host = Host

about-unloads-last-accessed = { DATETIME($date,
        year: "numeric", month: "numeric", day: "numeric",
        hour: "numeric", minute: "numeric", second: "numeric",
        hour12: "false") }
about-unloads-memory-in-mb = { NUMBER($mem, maxFractionalUnits: 2) } MB
about-unloads-memory-in-mb-tooltip =
  .title = { NUMBER($mem, maxFractionalUnits: 2) } MB
