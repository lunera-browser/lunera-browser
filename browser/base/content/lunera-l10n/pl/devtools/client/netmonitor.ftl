# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

network-menu-summary-tooltip-perf =
    .title = Rozpocznij analizę wydajności
network-menu-summary-tooltip-domcontentloaded =
    .title = Czas wystąpienia zdarzenia „DOMContentLoaded”
network-menu-summary-tooltip-load =
    .title = Czas wystąpienia zdarzenia „load”
network-menu-summary-requests-count =
    { $requestCount ->
        [0] Brak żądań
        [one] { $requestCount } żądanie
        [few] { $requestCount } żądania
       *[many] { $requestCount } żądań
    }
network-menu-summary-tooltip-requests-count =
    .title = Liczba żądań
network-menu-summary-transferred = Przesłano { $formattedContentSize } / { $formattedTransferredSize }
network-menu-summary-tooltip-transferred =
    .title = Rozmiar/przesłany rozmiar wszystkich żądań
network-menu-summary-finish = Zakończenie: { $formattedTime }
network-menu-summary-tooltip-finish =
    .title = Całkowity czas potrzebny na wczytanie wszystkich żądań

### en-US

## Strings used in the status bar of the DevTools Network Panel
