# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

network-menu-summary-tooltip-perf =
    .title = Leistungsanalyse starten
network-menu-summary-tooltip-domcontentloaded =
    .title = Zeitpunkt, zu dem das Ereignis „DOMContentLoaded“ eintrat
network-menu-summary-tooltip-load =
    .title = Zeitpunkt, zu dem das Ereignis „load“ eintrat
network-menu-summary-requests-count =
    { $requestCount ->
        [0] Keine Anfragen
        [one] { $requestCount } Anfrage
       *[other] { $requestCount } Anfragen
    }
network-menu-summary-tooltip-requests-count =
    .title = Anzahl der Anfragen
network-menu-summary-transferred = { $formattedContentSize } / { $formattedTransferredSize } übertragen
network-menu-summary-tooltip-transferred =
    .title = Größe/übertragene Größe aller Anfragen
network-menu-summary-finish = Beendet: { $formattedTime }
network-menu-summary-tooltip-finish =
    .title = Gesamtzeit zum Laden aller Anfragen

### en-US

## Strings used in the status bar of the DevTools Network Panel
