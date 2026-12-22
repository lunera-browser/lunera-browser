# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

serviceworker-list-header = Service workery
serviceworker-list-aboutdebugging = Service workery z jiných domén najdete v <a>about:debugging</a>
serviceworker-worker-unregister = Zrušit registraci
serviceworker-worker-inspect-icon =
    .alt = Prozkoumat
serviceworker-worker-start3 = Spustit
serviceworker-worker-updated = Aktualizováno <time>{ DATETIME($date, month: "long", year: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric") }</time>
serviceworker-worker-status-running = Běží
serviceworker-worker-status-stopped = Zastaven
serviceworker-empty-intro2 = Žádné service workery nenalezeny
serviceworker-empty-intro-link = Zjistit více
serviceworker-empty-suggestions2 = Pokud by aktuální stránka měla mít service worker, můžete hledat chyby v <a>Konzoli</a> nebo registraci service workeru krokovat v <span>Debuggeru</span>.
serviceworker-empty-suggestions-aboutdebugging2 = Zobrazit service workery z jiných domén
manifest-view-header = Manifest aplikace
manifest-empty-intro2 = Nebyl zjištěn žádný manifest webové aplikace
manifest-empty-intro-link = Jak přidat manifest
manifest-item-warnings = Chyby a varování
manifest-item-identity = Identita
manifest-item-presentation = Prezentace
manifest-item-icons = Ikony
manifest-loading = Načítání manifestu…
manifest-loaded-ok = Manifest načten.
manifest-loaded-error = Při načítání manifestu nastala chyba:
manifest-loaded-devtools-error = Chyba vývojářských nástrojů { -brand-short-name }
manifest-non-existing = Nenalezen žádný manifest k prozkoumání.
manifest-json-link-data-url = Manifest je vložen v datové URL.
manifest-icon-purpose = Účel: <code>{ $purpose }</code>
manifest-icon-img =
    .alt = Ikona
manifest-icon-img-title = Ikona o velikostech: { $sizes }
manifest-icon-img-title-no-sizes = Ikona neurčené velikosti
sidebar-item-manifest = Manifest
    .alt = Ikona manifestu
    .title = Manifest
sidebar-item-service-workers = Service workery
    .alt = Ikona service workerů
    .title = Service workery
sidebar-item-session-history = Historie relace
    .alt = Ikona historie relace
    .title = Historie relace
session-history-entry-info-button-title =
    .title = Zobrazit data historie relace
session-history-unavailable = Diagram historie relace není k dispozici
session-history-target-unsupported = Cíl nepodporuje zobrazení diagramů historie relace
icon-warning =
    .alt = Ikona varování
    .title = Varování
icon-error =
    .alt = Ikona chyby
    .title = Chyba

### en-US

### These strings are used inside the Application panel which is available
### by setting the preference `devtools-application-enabled` to true.

### The correct localization of this file might be to keep it in English, or another
### language commonly spoken among web developers. You want to make that choice consistent
### across the developer tools. A good criteria is the language in which you'd find the
### best documentation on web development on the web.

## Service Worker status strings: all serviceworker-worker-status-* strings are also
## defined in aboutdebugging.properties and should be synchronized with them.
