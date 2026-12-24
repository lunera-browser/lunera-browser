# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logging-title = Über die Protokollierung
about-logging-page-title = Protokollverwaltung
about-logging-current-log-file = Aktuelle Protokolldatei:
about-logging-new-log-file = Neue Protokolldatei:
about-logging-currently-enabled-log-modules = Derzeit aktivierte Protokollmodule:
about-logging-log-tutorial =
    Unter <a data-l10n-name="logging">HTTP-Protokollierung</a>
    findest du eine Anleitung zur Verwendung dieses Werkzeugs.
about-logging-open-log-file-dir = Verzeichnis öffnen
about-logging-set-log-file = Protokolldatei festlegen
about-logging-set-log-modules = Protokollmodule festlegen
about-logging-start-logging = Protokollierung starten
about-logging-stop-logging = Protokollierung beenden
about-logging-copy-as-url = Aktuelle Einstellungen als URL kopieren
about-logging-url-copied = Protokollierungseinstellungen als voreingestellte URL in die Zwischenablage kopiert
about-logging-buttons-disabled = Protokollierung über Umgebungsvariablen konfiguriert, dynamische Konfiguration nicht verfügbar.
about-logging-some-elements-disabled = Protokollierung über URL konfiguriert, einige Konfigurationsoptionen sind nicht verfügbar
about-logging-info = Information:
about-logging-log-modules-selection = Auswahl der Protokollmodule
about-logging-new-log-modules = Neue Protokollmodule:
about-logging-logging-output-selection = Protokollausgabe
about-logging-logging-to-file = Protokollierung in eine Datei
about-logging-logging-to-profiler = Protokollierung in den { -profiler-brand-name }
about-logging-no-log-modules = Keine
about-logging-no-log-file = Keine
about-logging-logging-preset-selector-text = Protokollierungs-Voreinstellung:
about-logging-with-profiler-stacks-checkbox = Stacktraces für Protokollmeldungen aktivieren
about-logging-with-javascript-tracing-checkbox = JavaScript-Ablaufverfolgung aktivieren
about-logging-menu =
    .title = Erweiterte Optionen
about-logging-preset-networking-label = Netzwerk
about-logging-preset-networking-description = Protokollmodule zur Diagnose von Netzwerkproblemen
about-logging-preset-networking-cookie-description = Protokollmodule zur Diagnose von Cookie-Problemen
about-logging-preset-networking-websocket-description = Protokollmodule zur Diagnose von WebSocket-Problemen
about-logging-preset-networking-http3-description = Protokollmodule zur Diagnose von HTTP/3- und QUIC-Problemen
about-logging-preset-networking-http3-upload-speed-label = HTTP/3-Hochladegeschwindigkeit
about-logging-preset-networking-http3-upload-speed-description = Protokollmodule zur Diagnose von Problemen mit der HTTP/3-Hochladegeschwindigkeit
about-logging-preset-media-playback-label = Medienwiedergabe
about-logging-preset-media-playback-description = Protokollmodule zur Diagnose von Problemen bei der Medienwiedergabe (nicht bei Videokonferenzen)
about-logging-preset-webrtc-description = Protokollmodule zur Diagnose von WebRTC-Anrufen
about-logging-preset-webcodecs-description = Protokollmodule zur Diagnose von Problemen mit Audio-/Video-Decodern und -Encodern sowie Bild-Decodern von WebCodecs
about-logging-preset-ml-label = Maschinelles Lernen
about-logging-preset-ml-description = Protokollmodule zur Diagnose von Problemen beim maschinellen Lernen
about-logging-preset-web-compat-label = Web-Kompatibilität
about-logging-preset-web-compat-description = Protokollmodule zur Diagnose von Web-Kompatibilitätsproblemen
about-logging-preset-navigation-description = Protokollmodule zur Diagnose von Problemen mit Navigation und Sitzungsverlauf
about-logging-preset-webgpu-description = Protokollmodule zur Diagnose von WebGPU-Problemen
about-logging-preset-gfx-label = Grafik
about-logging-preset-gfx-description = Protokollmodule zur Diagnose von Grafikproblemen
about-logging-preset-windows-description = Protokollmodule zur Diagnose von Problemen speziell unter Microsoft Windows
about-logging-preset-custom-label = Benutzerdefiniert
about-logging-preset-custom-description = Manuell ausgewählte Protokollmodule
about-logging-error = Fehler:
about-logging-invalid-output = Ungültiger Wert „{ $v }“ für Schlüssel „{ $k }“
about-logging-unknown-logging-preset = Unbekannte Protokollierungs-Voreinstellung „{ $v }“
about-logging-unknown-profiler-preset = Unbekannte Profiler-Voreinstellung „{ $v }“
about-logging-unknown-option = Unbekannte about:logging-Option „{ $k }“
about-logging-configuration-url-ignored = Konfigurations-URL ignoriert
about-logging-file-and-profiler-override = Dateiausgabe und Überschreiben der Profiler-Optionen sind nicht gleichzeitig möglich
about-logging-unknown-error = Ein Fehler ist aufgetreten: { $errorText }
about-logging-configured-via-url = Option über URL konfiguriert
about-logging-upload-question = Die Profildaten wurden erfasst. Möchtest du sie speichern oder hochladen?
about-logging-save-button = Speichern
about-logging-upload-button = Hochladen
about-logging-saved = Gespeichert unter { $path }
about-logging-uploading-progress = Profildaten werden hochgeladen: { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
about-logging-uploaded = Hochgeladen nach <a data-l10n-name="uploaded-message-url">{ $url }</a>
about-logging-share-uploaded-url = <img data-l10n-name="share-image"/> URL teilen
about-logging-upload-error = Beim Hochladen des Profils ist ein Fehler aufgetreten: { $errorText }
about-logging-profile-storage-error = Beim Speichern des hochgeladenen Profils ist ein Fehler aufgetreten: { $errorText }
about-logging-save-error = Beim Speichern der Datei ist ein Fehler aufgetreten: { $errorText }
about-logging-uploaded-profile-name = Profil { DATETIME($date, dateStyle: "short", timeStyle: "medium") }
about-logging-uploaded-profiles-title = Hochgeladene Profile
about-logging-no-uploaded-profiles = Es wurden noch keine Profile hochgeladen.
about-logging-delete-uploaded-profile = Löschen
about-logging-view-uploaded-profile = Profil ansehen
about-logging-delete-profile-confirm-title = Profil löschen
about-logging-delete-profile-confirm = Möchtest du das Profil „{ $profileName }“ wirklich löschen? Dies kann nicht rückgängig gemacht werden.
about-logging-deleting-profile = Wird gelöscht…

### en-US

## Logging presets

about-logging-preset-networking-cookie-label = Cookies

about-logging-preset-networking-websocket-label = WebSockets

about-logging-preset-networking-http3-label = HTTP/3

about-logging-preset-webrtc-label = WebRTC

about-logging-preset-webcodecs-label = WebCodecs

about-logging-preset-navigation = Navigation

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
