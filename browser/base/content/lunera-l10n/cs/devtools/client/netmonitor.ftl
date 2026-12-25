# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

network-menu-summary-tooltip-perf =
    .title = Spustit analýzu výkonu
network-menu-summary-tooltip-domcontentloaded =
    .title = Čas, kdy nastala událost „DOMContentLoaded“
network-menu-summary-tooltip-load =
    .title = Čas, kdy nastala událost „load“
network-menu-summary-requests-count =
    { $requestCount ->
        [0] Žádné požadavky
        [one] { $requestCount } požadavek
        [few] { $requestCount } požadavky
       *[other] { $requestCount } požadavků
    }
network-menu-summary-tooltip-requests-count =
    .title = Počet požadavků
network-menu-summary-transferred = Přeneseno { $formattedContentSize } / { $formattedTransferredSize }
network-menu-summary-tooltip-transferred =
    .title = Velikost / přenesená velikost všech požadavků
network-menu-summary-finish = Dokončeno: { $formattedTime }
network-menu-summary-tooltip-finish =
    .title = Celkový čas potřebný k načtení všech požadavků

### en-US

## Strings used in the status bar of the DevTools Network Panel
