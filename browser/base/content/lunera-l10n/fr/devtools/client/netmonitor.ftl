# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

network-menu-summary-tooltip-perf =
    .title = Démarrer l’analyse des performances
network-menu-summary-tooltip-domcontentloaded =
    .title = Moment où l’évènement « DOMContentLoaded » s’est produit
network-menu-summary-tooltip-load =
    .title = Moment où l’évènement « load » s’est produit
network-menu-summary-requests-count =
    { $requestCount ->
        [0] Aucune requête
        [one] { $requestCount } requête
       *[other] { $requestCount } requêtes
    }
network-menu-summary-tooltip-requests-count =
    .title = Nombre de requêtes
network-menu-summary-transferred = { $formattedContentSize } / { $formattedTransferredSize } transférés
network-menu-summary-tooltip-transferred =
    .title = Taille et taille transférée de toutes les requêtes
network-menu-summary-finish = Terminé en { $formattedTime }
network-menu-summary-tooltip-finish =
    .title = Temps total nécessaire pour charger toutes les requêtes

### en-US

## Strings used in the status bar of the DevTools Network Panel
