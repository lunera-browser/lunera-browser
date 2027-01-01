# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

serviceworker-list-header = Serviceworkers
serviceworker-list-aboutdebugging = <a>about:debugging</a> openen voor serviceworkers van andere domeinen
serviceworker-worker-unregister = Registratie opheffen
serviceworker-worker-inspect-icon =
    .alt = Inspecteren
serviceworker-worker-start3 = Starten
serviceworker-worker-updated = Bijgewerkt op <time>{ DATETIME($date, month: "long", year: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric") }</time>
serviceworker-worker-status-running = Actief
serviceworker-worker-status-stopped = Gestopt
serviceworker-empty-intro2 = Geen serviceworkers gevonden
serviceworker-empty-intro-link = Meer info
serviceworker-empty-suggestions2 = Als de huidige pagina een serviceworker zou moeten hebben, kun je in de <a>Console</a> naar fouten zoeken of de registratie van je serviceworker stap voor stap doorlopen in de <span>Debugger</span>.
serviceworker-empty-suggestions-aboutdebugging2 = Serviceworkers van andere domeinen bekijken
manifest-view-header = App-manifest
manifest-empty-intro2 = Geen web-app-manifest gevonden
manifest-empty-intro-link = Ontdek hoe je een manifest toevoegt
manifest-item-warnings = Fouten en waarschuwingen
manifest-item-identity = Identiteit
manifest-item-presentation = Presentatie
manifest-item-icons = Pictogrammen
manifest-loading = Manifest laden…
manifest-loaded-ok = Manifest geladen.
manifest-loaded-error = Er is een fout opgetreden bij het laden van het manifest:
manifest-loaded-devtools-error = Fout in ontwikkelhulpmiddelen van { -brand-short-name }
manifest-non-existing = Geen manifest gevonden om te inspecteren.
manifest-json-link-data-url = Het manifest is ingesloten in een data-URL.
manifest-icon-purpose = Doel: <code>{ $purpose }</code>
manifest-icon-img =
    .alt = Pictogram
manifest-icon-img-title = Pictogram met groottes: { $sizes }
manifest-icon-img-title-no-sizes = Pictogram zonder opgegeven grootte
sidebar-item-manifest = Manifest
    .alt = Manifestpictogram
    .title = Manifest
sidebar-item-service-workers = Serviceworkers
    .alt = Pictogram Serviceworkers
    .title = Serviceworkers
sidebar-item-session-history = Sessiegeschiedenis
    .alt = Pictogram Sessiegeschiedenis
    .title = Sessiegeschiedenis
session-history-entry-info-button-title =
    .title = Gegevens van sessiegeschiedenis tonen
session-history-unavailable = Diagram van sessiegeschiedenis niet beschikbaar
session-history-target-unsupported = Doel ondersteunt het tonen van diagrammen van sessiegeschiedenis niet
icon-warning =
    .alt = Waarschuwingspictogram
    .title = Waarschuwing
icon-error =
    .alt = Foutpictogram
    .title = Fout

### en-US

### These strings are used inside the Application panel which is available
### by setting the preference `devtools-application-enabled` to true.

### The correct localization of this file might be to keep it in English, or another
### language commonly spoken among web developers. You want to make that choice consistent
### across the developer tools. A good criteria is the language in which you'd find the
### best documentation on web development on the web.

## Service Worker status strings: all serviceworker-worker-status-* strings are also
## defined in aboutdebugging.properties and should be synchronized with them.
