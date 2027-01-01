# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

perftools-intro-title = Ustawienia profilera
perftools-intro-description =
    Nagrania otwierają profiler.firefox.com w nowej karcie. Wszystkie dane są
    przechowywane lokalnie, ale można je przesłać, aby je udostępnić.
perftools-heading-settings = Wszystkie ustawienia
perftools-heading-buffer = Ustawienia bufora
perftools-heading-features = Funkcje
perftools-heading-features-default = Funkcje (zalecane domyślnie włączone)
perftools-heading-features-disabled = Wyłączone funkcje
perftools-heading-features-experimental = Eksperymentalne
perftools-heading-threads = Wątki
perftools-heading-threads-jvm = Wątki JVM
perftools-heading-local-build = Lokalna kompilacja
perftools-description-intro =
    Nagrania otwierają <a>profiler.firefox.com</a> w nowej karcie. Wszystkie dane są
    przechowywane lokalnie, ale można je przesłać, aby je udostępnić.
perftools-description-local-build =
    W przypadku profilowania wersji samodzielnie skompilowanej na tym
    komputerze należy dodać jej katalog objdir do poniższej listy,
    aby można było wyszukiwać informacje o symbolach.
perftools-pick-local-build-directory = Wybierz katalog kompilacji
perftools-range-interval-label = Częstotliwość próbkowania:
perftools-range-entries-label = Rozmiar bufora:
perftools-custom-threads-label = Dodaj własne wątki według nazwy:
perftools-devtools-interval-label = Interwał:
perftools-devtools-threads-label = Wątki:
perftools-devtools-settings-label = Ustawienia
perftools-status-recording-stopped-by-another-tool = Nagrywanie zostało zatrzymane przez inne narzędzie.
perftools-status-restart-required = Należy ponownie uruchomić przeglądarkę, aby włączyć tę funkcję.
perftools-request-to-stop-profiler = Zatrzymywanie nagrywania
perftools-request-to-get-profile-and-stop-profiler = Przechwytywanie profilu
perftools-button-start-recording = Rozpocznij nagrywanie
perftools-button-capture-recording = Przechwyć nagranie
perftools-button-cancel-recording = Anuluj nagrywanie
perftools-button-save-settings = Zapisz ustawienia i wróć
perftools-button-restart = Uruchom ponownie
perftools-button-add-directory = Dodaj katalog
perftools-button-remove-directory = Usuń zaznaczone
perftools-button-edit-settings = Edytuj ustawienia…
perftools-menu-more-actions-button =
    .title = Więcej działań
perftools-menu-more-actions-restart-with-profiling = Uruchom ponownie { -brand-shorter-name } z profilowaniem uruchamiania
perftools-menu-more-actions-copy-for-startup = Kopiuj zmienne środowiskowe do profilowania uruchamiania
perftools-menu-more-actions-copy-for-perf-tests = Kopiuj parametry do testów wydajności
perftools-thread-gecko-main =
    .title = Główne procesy zarówno procesu nadrzędnego, jak i procesów treści
perftools-thread-compositor =
    .title = Składa razem różne narysowane elementy strony
perftools-thread-dom-worker =
    .title = Obsługuje zarówno web workery, jak i service workery
perftools-thread-renderer =
    .title = Po włączeniu WebRendera wątek wykonujący wywołania OpenGL
perftools-thread-render-backend =
    .title = Wątek RenderBackend WebRendera
perftools-thread-timer =
    .title = Wątek obsługujący liczniki czasu (setTimeout, setInterval, nsITimer)
perftools-thread-style-thread =
    .title = Obliczanie stylów jest podzielone na wiele wątków
pref-thread-stream-trans =
    .title = Transport strumieni sieciowych
perftools-thread-socket-thread =
    .title = Wątek, w którym kod sieciowy wykonuje blokujące wywołania gniazd
perftools-thread-img-decoder =
    .title = Wątki dekodowania obrazów
perftools-thread-dns-resolver =
    .title = W tym wątku odbywa się rozwiązywanie nazw DNS
perftools-thread-task-controller =
    .title = Wątki puli TaskController
perftools-thread-jvm-gecko =
    .title = Główny wątek JVM silnika Gecko
perftools-thread-jvm-nimbus =
    .title = Główne wątki SDK eksperymentów Nimbus
perftools-thread-jvm-default-dispatcher =
    .title = Dyspozytor Default biblioteki współprogramów języka Kotlin
perftools-thread-jvm-glean =
    .title = Główne wątki SDK telemetrii Glean
perftools-thread-jvm-arch-disk-io =
    .title = Dyspozytor IO biblioteki współprogramów języka Kotlin
perftools-thread-jvm-pool =
    .title = Wątki utworzone w nienazwanej puli wątków
perftools-record-all-registered-threads = Pomiń powyższy wybór i nagrywaj wszystkie zarejestrowane wątki
perftools-tools-threads-input-label =
    .title = Lista nazw wątków oddzielonych przecinkami, używana do włączania profilowania wątków w profilerze. Wystarczy częściowe dopasowanie nazwy wątku, aby go uwzględnić. Spacje mają znaczenie.
perftools-onboarding-message = <b>Nowość</b>: { -profiler-brand-name } jest teraz częścią narzędzi dla programistów. <a>Więcej informacji</a> o tym nowym, rozbudowanym narzędziu.
perftools-onboarding-close-button =
    .aria-label = Zamknij komunikat wprowadzający
perftools-presets-web-developer-label = Programista WWW
perftools-presets-web-developer-description = Zalecane ustawienie do debugowania większości aplikacji internetowych, z małym narzutem.
perftools-presets-firefox-description = Zalecane ustawienie do profilowania programu { -brand-shorter-name }.
perftools-presets-graphics-label = Grafika
perftools-presets-graphics-description = Ustawienie do badania błędów graficznych w programie { -brand-shorter-name }.
perftools-presets-media-label = Multimedia
perftools-presets-media-description2 = Ustawienie do badania błędów dźwięku i obrazu w programie { -brand-shorter-name }.
perftools-presets-ml-label = Uczenie maszynowe
perftools-presets-ml-description2 = Ustawienie do badania błędów uczenia maszynowego w programie { -brand-shorter-name }.
perftools-presets-networking-label = Sieć
perftools-presets-networking-description = Ustawienie do badania błędów sieciowych w programie { -brand-shorter-name }.
perftools-presets-power-label = Zużycie energii
perftools-presets-power-description = Ustawienie do badania błędów związanych ze zużyciem energii w programie { -brand-shorter-name }, z małym narzutem.
perftools-presets-debug-label = Debugowanie
perftools-presets-debug-description = Ustawienie do debugowania w programie { -brand-shorter-name }. Duży narzut; nie należy go używać do pomiarów wydajności, tylko do analizy działania przeglądarki.
perftools-presets-web-compat-label = Zgodność WWW
perftools-presets-web-compat-description = Zalecane ustawienie do debugowania problemów ze zgodnością witryn, nie do śledzenia wydajności.
perftools-presets-custom-label = Własne

### en-US

### These strings are used in DevTools’ performance-new panel, about:profiling, and
### the remote profiling panel. There are additional profiler strings in the appmenu.ftl
### file that are used for the profiler popup.

## All of the headings for the various sections.

##

## The controls for the interval at which the profiler samples the code.

perftools-range-interval-milliseconds = {NUMBER($interval, maxFractionalUnits: 2)} ms

## Generic memory units that can be used in various places, eg for the buffer size.

# Byte
perftools-memory-unit-b = { NUMBER($num, maxFractionalUnits: 2) } B
# Kibibyte
perftools-memory-unit-kib = { NUMBER($num, maxFractionalUnits: 2) } KiB
# Mebibyte
perftools-memory-unit-mib = { NUMBER($num, maxFractionalUnits: 2) } MiB
# Gibibyte
perftools-memory-unit-gib = { NUMBER($num, maxFractionalUnits: 2) } GiB
# Tebibyte
perftools-memory-unit-tib = { NUMBER($num, maxFractionalUnits: 2) } TiB
# Pebibyte
perftools-memory-unit-pib = { NUMBER($num, maxFractionalUnits: 2) } PiB
# Exbibyte
perftools-memory-unit-eib = { NUMBER($num, maxFractionalUnits: 2) } EiB
# Zebibyte
perftools-memory-unit-zib = { NUMBER($num, maxFractionalUnits: 2) } ZiB
# Yobibyte
perftools-memory-unit-yib = { NUMBER($num, maxFractionalUnits: 2) } YiB

##

## Various statuses that affect the current state of profiling, not typically displayed.

## These are shown briefly when the user is waiting for the profiler to respond.

##

## More actions menu

## These messages are descriptions of the threads that can be enabled for the profiler.

##

## Onboarding UI labels. These labels are displayed in the new performance panel UI, when
## devtools.performance.new-panel-onboarding preference is true.

## Profiler presets

# Presets and their l10n IDs are defined in the file
# devtools/client/performance-new/shared/background.sys.mjs
# The same labels and descriptions are also defined in appmenu.ftl.

perftools-presets-firefox-label = { -brand-shorter-name }

##
