# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logging-title = O protokolování
about-logging-page-title = Správce protokolování
about-logging-current-log-file = Aktuální soubor protokolu:
about-logging-new-log-file = Nový soubor protokolu:
about-logging-currently-enabled-log-modules = Aktuálně zapnuté moduly protokolování:
about-logging-log-tutorial =
    Návod k použití tohoto nástroje najdete v článku
    <a data-l10n-name="logging">HTTP Logging</a>.
about-logging-open-log-file-dir = Otevřít složku
about-logging-set-log-file = Nastavit soubor protokolu
about-logging-set-log-modules = Nastavit moduly protokolování
about-logging-start-logging = Spustit protokolování
about-logging-stop-logging = Zastavit protokolování
about-logging-copy-as-url = Kopírovat aktuální nastavení jako URL
about-logging-url-copied = Nastavení protokolování zkopírováno do schránky jako URL s předvolbou
about-logging-buttons-disabled = Protokolování je nastaveno proměnnými prostředí, dynamická konfigurace není k dispozici.
about-logging-some-elements-disabled = Protokolování je nastaveno přes URL, některé možnosti konfigurace nejsou k dispozici
about-logging-info = Informace:
about-logging-log-modules-selection = Výběr modulů protokolování
about-logging-new-log-modules = Nové moduly protokolování:
about-logging-logging-output-selection = Výstup protokolování
about-logging-logging-to-file = Protokolování do souboru
about-logging-logging-to-profiler = Protokolování do nástroje { -profiler-brand-name }
about-logging-no-log-modules = Žádné
about-logging-no-log-file = Žádný
about-logging-logging-preset-selector-text = Předvolba protokolování:
about-logging-with-profiler-stacks-checkbox = Zapnout trasování zásobníku u zpráv protokolu
about-logging-with-javascript-tracing-checkbox = Zapnout trasování JavaScriptu
about-logging-menu =
    .title = Pokročilé možnosti
about-logging-preset-networking-label = Síť
about-logging-preset-networking-description = Moduly protokolování pro diagnostiku problémů se sítí
about-logging-preset-networking-cookie-description = Moduly protokolování pro diagnostiku problémů s cookies
about-logging-preset-networking-websocket-description = Moduly protokolování pro diagnostiku problémů s WebSocket
about-logging-preset-networking-http3-description = Moduly protokolování pro diagnostiku problémů s HTTP/3 a QUIC
about-logging-preset-networking-http3-upload-speed-label = Rychlost odesílání HTTP/3
about-logging-preset-networking-http3-upload-speed-description = Moduly protokolování pro diagnostiku problémů s rychlostí odesílání HTTP/3
about-logging-preset-media-playback-label = Přehrávání médií
about-logging-preset-media-playback-description = Moduly protokolování pro diagnostiku problémů s přehráváním médií (ne s videokonferencemi)
about-logging-preset-webrtc-description = Moduly protokolování pro diagnostiku hovorů WebRTC
about-logging-preset-webcodecs-description = Moduly protokolování pro diagnostiku problémů s dekodéry a kodéry zvuku a videa WebCodecs a s dekodéry obrázků
about-logging-preset-ml-label = Strojové učení
about-logging-preset-ml-description = Moduly protokolování pro diagnostiku problémů se strojovým učením
about-logging-preset-web-compat-label = Kompatibilita s webem
about-logging-preset-web-compat-description = Moduly protokolování pro diagnostiku problémů s kompatibilitou s webem
about-logging-preset-navigation = Navigace
about-logging-preset-navigation-description = Moduly protokolování pro diagnostiku problémů s navigací a historií relace
about-logging-preset-webgpu-description = Moduly protokolování pro diagnostiku problémů s WebGPU
about-logging-preset-gfx-label = Grafika
about-logging-preset-gfx-description = Moduly protokolování pro diagnostiku problémů s grafikou
about-logging-preset-windows-description = Moduly protokolování pro diagnostiku problémů specifických pro Microsoft Windows
about-logging-preset-custom-label = Vlastní
about-logging-preset-custom-description = Ručně vybrané moduly protokolování
about-logging-error = Chyba:
about-logging-invalid-output = Neplatná hodnota „{ $v }“ pro klíč „{ $k }“
about-logging-unknown-logging-preset = Neznámá předvolba protokolování „{ $v }“
about-logging-unknown-profiler-preset = Neznámá předvolba profileru „{ $v }“
about-logging-unknown-option = Neznámá volba about:logging „{ $k }“
about-logging-configuration-url-ignored = Konfigurační URL byla ignorována
about-logging-file-and-profiler-override = Nelze současně vynutit výstup do souboru a přepsat možnosti profileru
about-logging-unknown-error = Došlo k chybě: { $errorText }
about-logging-configured-via-url = Volba nastavena přes URL
about-logging-upload-question = Data profilu byla zachycena. Chcete je uložit, nebo nahrát?
about-logging-save-button = Uložit
about-logging-upload-button = Nahrát
about-logging-saved = Uloženo do { $path }
about-logging-uploading-progress = Nahrávání dat profilu: { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
about-logging-uploaded = Nahráno na <a data-l10n-name="uploaded-message-url">{ $url }</a>
about-logging-share-uploaded-url = <img data-l10n-name="share-image"/> Sdílet URL
about-logging-upload-error = Při nahrávání profilu došlo k chybě: { $errorText }
about-logging-profile-storage-error = Při ukládání nahraného profilu došlo k chybě: { $errorText }
about-logging-save-error = Při ukládání souboru došlo k chybě: { $errorText }
about-logging-uploaded-profile-name = Profil { DATETIME($date, dateStyle: "short", timeStyle: "medium") }
about-logging-uploaded-profiles-title = Nahrané profily
about-logging-no-uploaded-profiles = Zatím nebyly nahrány žádné profily.
about-logging-delete-uploaded-profile = Smazat
about-logging-view-uploaded-profile = Zobrazit profil
about-logging-delete-profile-confirm-title = Smazat profil
about-logging-delete-profile-confirm = Opravdu chcete smazat profil „{ $profileName }“? Tuto akci nelze vrátit zpět.
about-logging-deleting-profile = Mazání…

### en-US

## Logging presets

about-logging-preset-networking-cookie-label = Cookies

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
