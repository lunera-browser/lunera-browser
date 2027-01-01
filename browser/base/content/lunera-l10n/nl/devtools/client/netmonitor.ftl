# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

network-menu-summary-tooltip-perf =
    .title = Prestatieanalyse starten
network-menu-summary-tooltip-domcontentloaded =
    .title = Tijdstip van de gebeurtenis ‘DOMContentLoaded’
network-menu-summary-tooltip-load =
    .title = Tijdstip van de gebeurtenis ‘load’
network-menu-summary-requests-count =
    { $requestCount ->
        [0] Geen aanvragen
        [one] { $requestCount } aanvraag
       *[other] { $requestCount } aanvragen
    }
network-menu-summary-tooltip-requests-count =
    .title = Aantal aanvragen
network-menu-summary-transferred = { $formattedContentSize } / { $formattedTransferredSize } overgedragen
network-menu-summary-tooltip-transferred =
    .title = Grootte/overgedragen grootte van alle aanvragen
network-menu-summary-finish = Voltooid: { $formattedTime }
network-menu-summary-tooltip-finish =
    .title = Totale tijd die nodig is om alle aanvragen te laden

### en-US

## Strings used in the status bar of the DevTools Network Panel
