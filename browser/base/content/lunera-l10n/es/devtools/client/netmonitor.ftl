# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

network-menu-summary-tooltip-perf =
    .title = Iniciar análisis de rendimiento
network-menu-summary-tooltip-domcontentloaded =
    .title = Momento en que se produjo el evento «DOMContentLoaded»
network-menu-summary-tooltip-load =
    .title = Momento en que se produjo el evento «load»
network-menu-summary-requests-count =
    { $requestCount ->
        [0] Sin solicitudes
        [one] { $requestCount } solicitud
       *[other] { $requestCount } solicitudes
    }
network-menu-summary-tooltip-requests-count =
    .title = Número de solicitudes
network-menu-summary-transferred = { $formattedContentSize } / { $formattedTransferredSize } transferidos
network-menu-summary-tooltip-transferred =
    .title = Tamaño/tamaño transferido de todas las solicitudes
network-menu-summary-finish = Fin: { $formattedTime }
network-menu-summary-tooltip-finish =
    .title = Tiempo total necesario para cargar todas las solicitudes

### en-US

## Strings used in the status bar of the DevTools Network Panel
