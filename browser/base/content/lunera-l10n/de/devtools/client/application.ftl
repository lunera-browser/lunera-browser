# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

serviceworker-list-aboutdebugging = <a>about:debugging</a> für Service Workers von anderen Domains öffnen
serviceworker-worker-unregister = Deregistrieren
serviceworker-worker-inspect-icon =
    .alt = Untersuchen
serviceworker-worker-start3 = Starten
serviceworker-worker-updated = Aktualisiert <time>{ DATETIME($date, month: "long", year: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric") }</time>
serviceworker-worker-status-running = Läuft
serviceworker-worker-status-stopped = Angehalten
serviceworker-empty-intro2 = Keine Service Workers gefunden
serviceworker-empty-intro-link = Weitere Informationen
serviceworker-empty-suggestions2 = Falls die aktuelle Seite einen Service Worker haben sollte, können Sie in der <a>Konsole</a> nach Fehlern suchen oder die Registrierung des Service Workers im <span>Debugger</span> schrittweise durchgehen.
serviceworker-empty-suggestions-aboutdebugging2 = Service Workers von anderen Domains anzeigen
manifest-view-header = App-Manifest
manifest-empty-intro2 = Kein Web-App-Manifest erkannt
manifest-empty-intro-link = So fügen Sie ein Manifest hinzu
manifest-item-warnings = Fehler und Warnungen
manifest-item-identity = Identität
manifest-item-presentation = Darstellung
manifest-item-icons = Symbole
manifest-loading = Manifest wird geladen…
manifest-loaded-ok = Manifest geladen.
manifest-loaded-error = Beim Laden des Manifests ist ein Fehler aufgetreten:
manifest-loaded-devtools-error = Fehler in den Entwicklerwerkzeugen von { -brand-short-name }
manifest-non-existing = Kein Manifest zum Untersuchen gefunden.
manifest-json-link-data-url = Das Manifest ist in eine Data-URL eingebettet.
manifest-icon-purpose = Zweck: <code>{ $purpose }</code>
manifest-icon-img =
    .alt = Symbol
manifest-icon-img-title = Symbol mit Größen: { $sizes }
manifest-icon-img-title-no-sizes = Symbol ohne Größenangabe
sidebar-item-manifest = Manifest
    .alt = Manifest-Symbol
    .title = Manifest
sidebar-item-service-workers = Service Workers
    .alt = Service-Workers-Symbol
    .title = Service Workers
sidebar-item-session-history = Sitzungsverlauf
    .alt = Sitzungsverlauf-Symbol
    .title = Sitzungsverlauf
session-history-entry-info-button-title =
    .title = Daten des Sitzungsverlaufs anzeigen
session-history-unavailable = Diagramm des Sitzungsverlaufs nicht verfügbar
session-history-target-unsupported = Das Ziel unterstützt die Anzeige von Diagrammen des Sitzungsverlaufs nicht
icon-warning =
    .alt = Warnsymbol
    .title = Warnung
icon-error =
    .alt = Fehlersymbol
    .title = Fehler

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
