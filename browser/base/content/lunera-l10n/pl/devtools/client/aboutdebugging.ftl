# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-debugging-page-title-setup-page = Debugowanie – konfiguracja
about-debugging-page-title-runtime-page = Debugowanie – środowisko / { $selectedRuntimeId }
about-debugging-this-firefox-runtime-name = Ten { -brand-shorter-name }
about-debugging-sidebar-setup =
    .name = Konfiguracja
about-debugging-sidebar-usb-enabled = USB włączone
about-debugging-sidebar-usb-disabled = USB wyłączone
aboutdebugging-sidebar-runtime-connection-status-connected = Połączono
aboutdebugging-sidebar-runtime-connection-status-disconnected = Rozłączono
about-debugging-sidebar-no-devices = Nie wykryto urządzeń
about-debugging-sidebar-item-connect-button = Połącz
about-debugging-sidebar-item-connect-button-connecting = Łączenie…
about-debugging-sidebar-item-connect-button-connection-failed = Połączenie się nie powiodło
about-debugging-sidebar-item-connect-button-connection-not-responding = Trwa łączenie, sprawdź komunikaty w przeglądarce docelowej
about-debugging-sidebar-item-connect-button-connection-timeout = Przekroczono czas połączenia
about-debugging-sidebar-runtime-item-waiting-for-browser = Oczekiwanie na przeglądarkę…
about-debugging-sidebar-runtime-item-unplugged = Odłączone
about-debugging-sidebar-support = Pomoc z debugowaniem
about-debugging-sidebar-support-icon =
    .alt = Ikona pomocy
about-debugging-refresh-usb-devices-button = Odśwież urządzenia
about-debugging-setup-title = Konfiguracja
about-debugging-setup-intro = Skonfiguruj sposób połączenia do zdalnego debugowania urządzenia.
about-debugging-setup-this-firefox2 = Użyj strony <a>{ about-debugging-this-firefox-runtime-name }</a>, aby debugować rozszerzenia i wątki usługowe w tej wersji programu { -brand-shorter-name }.
about-debugging-setup-connect-heading = Połącz urządzenie
about-debugging-setup-usb-disabled = Włączenie spowoduje pobranie i dodanie do programu { -brand-shorter-name } składników wymaganych do debugowania Androida przez USB.
about-debugging-setup-usb-enable-button = Włącz urządzenia USB
about-debugging-setup-usb-disable-button = Wyłącz urządzenia USB
about-debugging-setup-usb-updating-button = Aktualizowanie…
about-debugging-setup-usb-status-enabled = Włączone
about-debugging-setup-usb-status-disabled = Wyłączone
about-debugging-setup-usb-status-updating = Aktualizowanie…
about-debugging-setup-usb-step-enable-dev-menu2 = Włącz menu programisty na urządzeniu z Androidem.
about-debugging-setup-usb-step-enable-debug2 = Włącz debugowanie USB w menu programisty Androida.
about-debugging-setup-usb-step-enable-file-transfer = Włącz przesyłanie plików i upewnij się, że urządzenie nie jest w trybie samego ładowania.
about-debugging-setup-usb-step-enable-debug-firefox2 = Włącz debugowanie USB w programie { -brand-short-name } na urządzeniu z Androidem.
about-debugging-setup-usb-step-plug-device = Podłącz urządzenie z Androidem do komputera.
about-debugging-setup-usb-troubleshoot = Problemy z połączeniem z urządzeniem USB? <a>Rozwiązywanie problemów</a>
about-debugging-setup-network =
    .title = Adres sieciowy
about-debugging-setup-network-troubleshoot = Problemy z połączeniem przez adres sieciowy? <a>Rozwiązywanie problemów</a>
about-debugging-network-locations-add-button = Dodaj
about-debugging-network-locations-remove-button = Usuń
about-debugging-network-location-form-invalid = Nieprawidłowy host „{ $host-value }”. Oczekiwany format to „nazwahosta:numerportu”.
about-debugging-network-location-form-duplicate = Host „{ $host-value }” jest już zarejestrowany
about-debugging-runtime-temporary-extensions =
    .name = Rozszerzenia tymczasowe
about-debugging-runtime-extensions =
    .name = Rozszerzenia
about-debugging-runtime-tabs =
    .name = Karty
about-debugging-runtime-service-workers =
    .name = Wątki usługowe
about-debugging-runtime-shared-workers =
    .name = Wątki współdzielone
about-debugging-runtime-other-workers =
    .name = Inne wątki
about-debugging-runtime-processes =
    .name = Procesy
about-debugging-runtime-profile-button2 = Profiluj wydajność
about-debugging-runtime-service-workers-not-compatible = Konfiguracja przeglądarki nie jest zgodna z wątkami usługowymi. <a>Więcej informacji</a>
about-debugging-browser-version-too-old = Połączona przeglądarka ma starą wersję ({ $runtimeVersion }). Minimalna obsługiwana wersja to ({ $minVersion }). Taka konfiguracja nie jest obsługiwana i może powodować błędy narzędzi dla programistów. Zaktualizuj połączoną przeglądarkę. <a>Rozwiązywanie problemów</a>
about-debugging-browser-version-too-old-fennec = Ta wersja programu { -brand-short-name } nie może debugować programu { -brand-short-name } na Androida (68). Zalecamy zainstalowanie na telefonie wersji Nightly na Androida do testów. <a>Więcej informacji</a>
about-debugging-browser-version-too-recent = Połączona przeglądarka jest nowsza ({ $runtimeVersion }, identyfikator kompilacji { $runtimeID }) niż Twój { -brand-shorter-name } ({ $localVersion }, identyfikator kompilacji { $localID }). Taka konfiguracja nie jest obsługiwana i może powodować błędy narzędzi dla programistów. Zaktualizuj program { -brand-short-name }. <a>Rozwiązywanie problemów</a>
about-debugging-runtime-disconnect-button = Rozłącz
about-debugging-connection-prompt-enable-button = Włącz pytanie o połączenie
about-debugging-connection-prompt-disable-button = Wyłącz pytanie o połączenie
about-debugging-profiler-dialog-title2 = Profiler
about-debugging-collapse-expand-debug-targets = Zwiń / rozwiń
about-debugging-debug-target-list-empty = Jeszcze nic tu nie ma.
about-debugging-debug-target-inspect-button = Zbadaj
about-debugging-tmp-extension-install-button = Wczytaj tymczasowy dodatek…
about-debugging-tmp-extension-install-error = Wystąpił błąd podczas instalowania tymczasowego dodatku.
about-debugging-tmp-extension-reload-button = Wczytaj ponownie
about-debugging-tmp-extension-remove-button = Usuń
about-debugging-tmp-extension-terminate-bgscript-button = Zakończ skrypt działający w tle
about-debugging-tmp-extension-install-message = Wybierz plik manifest.json lub archiwum .xpi/.zip
about-debugging-tmp-extension-temporary-id = To rozszerzenie WebExtension ma tymczasowy identyfikator. <a>Więcej informacji</a>
about-debugging-extension-manifest-url =
    .label = Adres manifestu
about-debugging-extension-uuid =
    .label = Wewnętrzny UUID
about-debugging-extension-location =
    .label = Położenie
about-debugging-extension-id =
    .label = Identyfikator rozszerzenia
about-debugging-extension-backgroundscript =
    .label = Skrypt w tle
about-debugging-extension-backgroundscript-status-running = Uruchomiony
about-debugging-extension-backgroundscript-status-stopped = Zatrzymany
about-debugging-worker-action-push2 = Push
    .disabledTitle = Wysyłanie push do wątków usługowych jest obecnie wyłączone w wieloprocesowym programie { -brand-shorter-name }
about-debugging-worker-action-start2 = Uruchom
    .disabledTitle = Uruchamianie wątków usługowych jest obecnie wyłączone w wieloprocesowym programie { -brand-shorter-name }
about-debugging-worker-action-unregister = Wyrejestruj
about-debugging-worker-fetch-listening =
    .label = Fetch
    .value = Nasłuchuje zdarzeń fetch
about-debugging-worker-fetch-not-listening =
    .label = Fetch
    .value = Nie nasłuchuje zdarzeń fetch
about-debugging-worker-status-running = Uruchomiony
about-debugging-worker-status-stopped = Zatrzymany
about-debugging-worker-status-registering = Rejestrowanie
about-debugging-worker-scope =
    .label = Zakres
about-debugging-worker-push-service =
    .label = Usługa push
about-debugging-worker-origin =
    .label = Pochodzenie
about-debugging-worker-inspect-action-disabled =
    .title = Badanie wątków usługowych jest obecnie wyłączone w wieloprocesowym programie { -brand-shorter-name }
about-debugging-zombie-tab-inspect-action-disabled =
    .title = Karta nie jest w pełni wczytana i nie można jej zbadać
about-debugging-multiprocess-toolbox-name = Narzędzia wieloprocesowe
about-debugging-multiprocess-toolbox-description = Proces główny i procesy treści przeglądarki docelowej
about-debugging-message-close-icon =
    .alt = Zamknij komunikat
about-debugging-message-details-label-error = Szczegóły błędu
about-debugging-message-details-label-warning = Szczegóły ostrzeżenia
about-debugging-message-details-label = Szczegóły

### en-US

### These strings are used inside the about:debugging UI.

# Page Title strings

# Sidebar strings

# Sidebar heading for selecting the currently running instance of Firefox
# .name is processed by fluent-react / SidebarFixedItem
about-debugging-sidebar-this-firefox =
  .name = { about-debugging-this-firefox-runtime-name }

# Title for runtime sidebar items that are related to a specific device (USB, WiFi).
# Variables:
#   $displayName (string) - Displayed name
#   $deviceName (string) - Name of the device
about-debugging-sidebar-runtime-item-name =
  .title = { $displayName } ({ $deviceName })
# Title for runtime sidebar items where we cannot get device information (network
# locations).
# Variables:
#   $displayName (string) - Displayed name
about-debugging-sidebar-runtime-item-name-no-device =
  .title = { $displayName }

# Setup Page strings

# USB section of the Setup page
about-debugging-setup-usb-title = USB

# Text of the label for the text input that allows users to add new network locations in
# the Connect page. A host is a hostname and a port separated by a colon, as suggested by
# the input's placeholder "localhost:6080".
about-debugging-network-locations-host-input-label = Host

# Runtime Page strings

# Displayed for runtime info in runtime pages.
# { $name } is brand name such as "Firefox Nightly"
# { $version } is version such as "64.0a1"
about-debugging-runtime-name = { $name } ({ $version })

# Debug Targets strings
