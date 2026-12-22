# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

serviceworker-list-header = Service workery
serviceworker-list-aboutdebugging = Otwórz <a>about:debugging</a>, aby zobaczyć service workery z innych domen
serviceworker-worker-unregister = Wyrejestruj
serviceworker-worker-inspect-icon =
    .alt = Zbadaj
serviceworker-worker-start3 = Uruchom
serviceworker-worker-updated = Zaktualizowano <time>{ DATETIME($date, month: "long", year: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric") }</time>
serviceworker-worker-status-running = Działa
serviceworker-worker-status-stopped = Zatrzymany
serviceworker-empty-intro2 = Nie znaleziono service workerów
serviceworker-empty-intro-link = Więcej informacji
serviceworker-empty-suggestions2 = Jeśli bieżąca strona powinna mieć service workera, można poszukać błędów w <a>konsoli</a> lub prześledzić rejestrację service workera w <span>debugerze</span>.
serviceworker-empty-suggestions-aboutdebugging2 = Wyświetl service workery z innych domen
manifest-view-header = Manifest aplikacji
manifest-empty-intro2 = Nie wykryto manifestu aplikacji internetowej
manifest-empty-intro-link = Jak dodać manifest
manifest-item-warnings = Błędy i ostrzeżenia
manifest-item-identity = Tożsamość
manifest-item-presentation = Prezentacja
manifest-item-icons = Ikony
manifest-loading = Wczytywanie manifestu…
manifest-loaded-ok = Wczytano manifest.
manifest-loaded-error = Wystąpił błąd podczas wczytywania manifestu:
manifest-loaded-devtools-error = Błąd narzędzi { -brand-short-name }
manifest-non-existing = Nie znaleziono manifestu do zbadania.
manifest-json-link-data-url = Manifest jest osadzony w adresie URL typu „data”.
manifest-icon-purpose = Przeznaczenie: <code>{ $purpose }</code>
manifest-icon-img =
    .alt = Ikona
manifest-icon-img-title = Ikona o rozmiarach: { $sizes }
manifest-icon-img-title-no-sizes = Ikona o nieokreślonym rozmiarze
sidebar-item-manifest = Manifest
    .alt = Ikona manifestu
    .title = Manifest
sidebar-item-service-workers = Service workery
    .alt = Ikona service workerów
    .title = Service workery
sidebar-item-session-history = Historia sesji
    .alt = Ikona historii sesji
    .title = Historia sesji
session-history-entry-info-button-title =
    .title = Pokaż dane historii sesji
session-history-unavailable = Diagram historii sesji jest niedostępny
session-history-target-unsupported = Cel nie obsługuje wyświetlania diagramów historii sesji
icon-warning =
    .alt = Ikona ostrzeżenia
    .title = Ostrzeżenie
icon-error =
    .alt = Ikona błędu
    .title = Błąd

### en-US

### These strings are used inside the Application panel which is available
### by setting the preference `devtools-application-enabled` to true.

### The correct localization of this file might be to keep it in English, or another
### language commonly spoken among web developers. You want to make that choice consistent
### across the developer tools. A good criteria is the language in which you'd find the
### best documentation on web development on the web.

## Service Worker status strings: all serviceworker-worker-status-* strings are also
## defined in aboutdebugging.properties and should be synchronized with them.
