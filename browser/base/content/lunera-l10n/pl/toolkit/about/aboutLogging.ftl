# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logging-title = Dzienniki
about-logging-page-title = Menedżer dzienników
about-logging-current-log-file = Bieżący plik dziennika:
about-logging-new-log-file = Nowy plik dziennika:
about-logging-currently-enabled-log-modules = Obecnie włączone moduły dzienników:
about-logging-log-tutorial =
    Instrukcje korzystania z tego narzędzia:
    <a data-l10n-name="logging">Dzienniki HTTP</a>.
about-logging-open-log-file-dir = Otwórz katalog
about-logging-set-log-file = Ustaw plik dziennika
about-logging-set-log-modules = Ustaw moduły dzienników
about-logging-start-logging = Rozpocznij rejestrowanie
about-logging-stop-logging = Zakończ rejestrowanie
about-logging-copy-as-url = Kopiuj bieżące ustawienia jako adres URL
about-logging-url-copied = Skopiowano ustawienia dzienników do schowka jako adres URL z ustawieniami
about-logging-buttons-disabled = Dzienniki skonfigurowano przez zmienne środowiskowe; dynamiczna konfiguracja jest niedostępna.
about-logging-some-elements-disabled = Dzienniki skonfigurowano przez adres URL; niektóre opcje są niedostępne
about-logging-info = Informacje:
about-logging-log-modules-selection = Wybór modułów dzienników
about-logging-new-log-modules = Nowe moduły dzienników:
about-logging-logging-output-selection = Wyjście dzienników
about-logging-logging-to-file = Zapisywanie do pliku
about-logging-logging-to-profiler = Zapisywanie do { -profiler-brand-name }
about-logging-no-log-modules = Brak
about-logging-no-log-file = Brak
about-logging-logging-preset-selector-text = Ustawienie dzienników:
about-logging-with-profiler-stacks-checkbox = Włącz ślady stosu dla komunikatów dzienników
about-logging-with-javascript-tracing-checkbox = Włącz śledzenie JavaScriptu
about-logging-menu =
    .title = Opcje zaawansowane
about-logging-preset-networking-label = Sieć
about-logging-preset-networking-description = Moduły dzienników do diagnozowania problemów z siecią
about-logging-preset-networking-cookie-label = Ciasteczka
about-logging-preset-networking-cookie-description = Moduły dzienników do diagnozowania problemów z ciasteczkami
about-logging-preset-networking-websocket-description = Moduły dzienników do diagnozowania problemów z WebSocket
about-logging-preset-networking-http3-description = Moduły dzienników do diagnozowania problemów z HTTP/3 i QUIC
about-logging-preset-networking-http3-upload-speed-label = Szybkość wysyłania HTTP/3
about-logging-preset-networking-http3-upload-speed-description = Moduły dzienników do diagnozowania problemów z szybkością wysyłania HTTP/3
about-logging-preset-media-playback-label = Odtwarzanie multimediów
about-logging-preset-media-playback-description = Moduły dzienników do diagnozowania problemów z odtwarzaniem multimediów (nie wideokonferencji)
about-logging-preset-webrtc-description = Moduły dzienników do diagnozowania połączeń WebRTC
about-logging-preset-webcodecs-description = Moduły dzienników do diagnozowania problemów z dekoderami i koderami dźwięku/obrazu WebCodecs oraz dekoderami obrazów
about-logging-preset-ml-label = Uczenie maszynowe
about-logging-preset-ml-description = Moduły dzienników do diagnozowania problemów z uczeniem maszynowym
about-logging-preset-web-compat-label = Zgodność WWW
about-logging-preset-web-compat-description = Moduły dzienników do diagnozowania problemów ze zgodnością witryn
about-logging-preset-navigation = Nawigacja
about-logging-preset-navigation-description = Moduły dzienników do diagnozowania problemów z nawigacją i historią sesji
about-logging-preset-webgpu-description = Moduły dzienników do diagnozowania problemów z WebGPU
about-logging-preset-gfx-label = Grafika
about-logging-preset-gfx-description = Moduły dzienników do diagnozowania problemów z grafiką
about-logging-preset-windows-description = Moduły dzienników do diagnozowania problemów właściwych dla systemu Microsoft Windows
about-logging-preset-custom-label = Własne
about-logging-preset-custom-description = Ręcznie wybrane moduły dzienników
about-logging-error = Błąd:
about-logging-invalid-output = Nieprawidłowa wartość „{ $v }” dla klucza „{ $k }”
about-logging-unknown-logging-preset = Nieznane ustawienie dzienników „{ $v }”
about-logging-unknown-profiler-preset = Nieznane ustawienie profilera „{ $v }”
about-logging-unknown-option = Nieznana opcja about:logging „{ $k }”
about-logging-configuration-url-ignored = Zignorowano adres URL konfiguracji
about-logging-file-and-profiler-override = Nie można jednocześnie wymusić zapisu do pliku i zastąpić opcji profilera
about-logging-unknown-error = Wystąpił błąd: { $errorText }
about-logging-configured-via-url = Opcja skonfigurowana przez adres URL
about-logging-upload-question = Przechwycono dane profilu. Zapisać je czy przesłać?
about-logging-save-button = Zapisz
about-logging-upload-button = Prześlij
about-logging-saved = Zapisano w { $path }
about-logging-uploading-progress = Przesyłanie danych profilu: { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
about-logging-uploaded = Przesłano do <a data-l10n-name="uploaded-message-url">{ $url }</a>
about-logging-share-uploaded-url = <img data-l10n-name="share-image"/> Udostępnij adres URL
about-logging-upload-error = Wystąpił błąd podczas przesyłania profilu: { $errorText }
about-logging-profile-storage-error = Wystąpił błąd podczas przechowywania przesłanego profilu: { $errorText }
about-logging-save-error = Wystąpił błąd podczas zapisywania pliku: { $errorText }
about-logging-uploaded-profile-name = Profil { DATETIME($date, dateStyle: "short", timeStyle: "medium") }
about-logging-uploaded-profiles-title = Przesłane profile
about-logging-no-uploaded-profiles = Nie przesłano jeszcze żadnych profili.
about-logging-delete-uploaded-profile = Usuń
about-logging-view-uploaded-profile = Wyświetl profil
about-logging-delete-profile-confirm-title = Usuwanie profilu
about-logging-delete-profile-confirm = Czy na pewno usunąć profil „{ $profileName }”? Nie można tego cofnąć.
about-logging-deleting-profile = Usuwanie…

### en-US

## Logging presets

about-logging-preset-networking-websocket-label = WebSockets

about-logging-preset-networking-http3-label = HTTP/3

about-logging-preset-webrtc-label = WebRTC

about-logging-preset-webcodecs-label = WebCodecs

about-logging-preset-webgpu-label = WebGPU

# This is specifically "Microsoft Windows". Microsoft normally doesn't localize it, and we should follow their convention here.
about-logging-preset-windows-label = Windows

## Variables:
##   $k (String) - Variable name
##   $v (String) - Variable value

##

## The upload interface is shown only with the preference toolkit.aboutLogging.uploadProfileToCloud
## set to true. It is false by default, except on Android.

## Uploaded Profiles section
