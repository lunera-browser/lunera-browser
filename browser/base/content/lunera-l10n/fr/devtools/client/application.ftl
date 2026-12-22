# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

serviceworker-list-aboutdebugging = Ouvrez <a>about:debugging</a> pour les service workers d’autres domaines
serviceworker-worker-unregister = Désinscrire
serviceworker-worker-inspect-icon =
    .alt = Inspecter
serviceworker-worker-start3 = Démarrer
serviceworker-worker-updated = Mis à jour le <time>{ DATETIME($date, month: "long", year: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric") }</time>
serviceworker-worker-status-running = En cours d’exécution
serviceworker-worker-status-stopped = Arrêté
serviceworker-empty-intro2 = Aucun service worker trouvé
serviceworker-empty-intro-link = En savoir plus
serviceworker-empty-suggestions2 = Si la page actuelle devrait avoir un service worker, vous pouvez rechercher des erreurs dans la <a>console</a> ou suivre pas à pas l’enregistrement du service worker dans le <span>débogueur</span>.
serviceworker-empty-suggestions-aboutdebugging2 = Voir les service workers d’autres domaines
manifest-view-header = Manifeste d’application
manifest-empty-intro2 = Aucun manifeste d’application web détecté
manifest-empty-intro-link = Apprendre à ajouter un manifeste
manifest-item-warnings = Erreurs et avertissements
manifest-item-identity = Identité
manifest-item-presentation = Présentation
manifest-item-icons = Icônes
manifest-loading = Chargement du manifeste…
manifest-loaded-ok = Manifeste chargé.
manifest-loaded-error = Une erreur s’est produite lors du chargement du manifeste :
manifest-loaded-devtools-error = Erreur des outils de développement
manifest-non-existing = Aucun manifeste à inspecter.
manifest-json-link-data-url = Le manifeste est intégré dans une URL de données.
manifest-icon-purpose = Usage : <code>{ $purpose }</code>
manifest-icon-img =
    .alt = Icône
manifest-icon-img-title = Icône aux tailles : { $sizes }
manifest-icon-img-title-no-sizes = Icône de taille non spécifiée
sidebar-item-manifest = Manifeste
    .alt = Icône de manifeste
    .title = Manifeste
sidebar-item-service-workers = Service workers
    .alt = Icône des service workers
    .title = Service workers
sidebar-item-session-history = Historique de session
    .alt = Icône d’historique de session
    .title = Historique de session
session-history-entry-info-button-title =
    .title = Afficher les données d’historique de session
session-history-unavailable = Diagramme de l’historique de session indisponible
session-history-target-unsupported = La cible ne permet pas d’afficher les diagrammes d’historique de session
icon-warning =
    .alt = Icône d’avertissement
    .title = Avertissement
icon-error =
    .alt = Icône d’erreur
    .title = Erreur

### en-US

### These strings are used inside the Application panel which is available
### by setting the preference `devtools-application-enabled` to true.

### The correct localization of this file might be to keep it in English, or another
### language commonly spoken among web developers. You want to make that choice consistent
### across the developer tools. A good criteria is the language in which you'd find the
### best documentation on web development on the web.

# Header for the list of Service Workers displayed in the application panel for the current page.
serviceworker-list-header = Service Workers

## Service Worker status strings: all serviceworker-worker-status-* strings are also
## defined in aboutdebugging.properties and should be synchronized with them.
