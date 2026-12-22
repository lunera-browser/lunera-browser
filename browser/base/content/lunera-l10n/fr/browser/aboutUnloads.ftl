# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-unloads-page-title = Déchargement d’onglets
about-unloads-intro =
    { -brand-short-name } peut décharger automatiquement des onglets
    pour éviter que l’application ne plante par manque de mémoire
    lorsque la mémoire disponible du système est faible. Le prochain onglet à décharger est
    choisi selon plusieurs critères. Cette page montre comment
    { -brand-short-name } hiérarchise les onglets et lequel sera déchargé
    lorsque le déchargement est déclenché. Vous pouvez le déclencher manuellement
    en cliquant sur le bouton <em>Décharger</em> ci-dessous.
about-unloads-learn-more =
    Consultez <a data-l10n-name="doc-link">Déchargement d’onglets</a> pour en savoir plus
    sur cette fonctionnalité et cette page.
about-unloads-last-updated = Dernière mise à jour : { DATETIME($date, year: "numeric", month: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric", hour12: "false") }
about-unloads-button-unload = Décharger
    .title = Décharger l’onglet le plus prioritaire
about-unloads-no-unloadable-tab = Aucun onglet ne peut être déchargé.
about-unloads-column-priority = Priorité
about-unloads-column-host = Hôte
about-unloads-column-last-accessed = Dernier accès
about-unloads-column-weight = Poids de base
    .title = Les onglets sont d’abord triés selon cette valeur, qui dépend d’attributs particuliers comme la lecture d’un son, WebRTC, etc.
about-unloads-column-sortweight = Poids secondaire
    .title = Si disponible, les onglets sont triés selon cette valeur après le poids de base. Elle dépend de l’utilisation mémoire de l’onglet et du nombre de processus.
about-unloads-column-memory = Mémoire
    .title = Utilisation mémoire estimée de l’onglet
about-unloads-column-processes = ID des processus
    .title = Identifiants des processus hébergeant le contenu de l’onglet
about-unloads-memory-in-mb = { NUMBER($mem, maxFractionalUnits: 2) } Mo
about-unloads-memory-in-mb-tooltip =
    .title = { NUMBER($mem, maxFractionalUnits: 2) } Mo

### en-US

### Strings used in about:unloads, allowing users to manage the "tab unloading"
### feature.

about-unloads-last-accessed = { DATETIME($date,
        year: "numeric", month: "numeric", day: "numeric",
        hour: "numeric", minute: "numeric", second: "numeric",
        hour12: "false") }
