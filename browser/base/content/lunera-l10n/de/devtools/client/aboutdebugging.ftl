# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-debugging-page-title-setup-page = Debugging - Einrichtung
about-debugging-page-title-runtime-page = Debugging - Laufzeitumgebung / { $selectedRuntimeId }
about-debugging-this-firefox-runtime-name = Dieser { -brand-shorter-name }
about-debugging-sidebar-setup =
    .name = Einrichtung
about-debugging-sidebar-usb-enabled = USB aktiviert
about-debugging-sidebar-usb-disabled = USB deaktiviert
aboutdebugging-sidebar-runtime-connection-status-connected = Verbunden
aboutdebugging-sidebar-runtime-connection-status-disconnected = Getrennt
about-debugging-sidebar-no-devices = Keine Geräte gefunden
about-debugging-sidebar-item-connect-button = Verbinden
about-debugging-sidebar-item-connect-button-connecting = Wird verbunden…
about-debugging-sidebar-item-connect-button-connection-failed = Verbindung fehlgeschlagen
about-debugging-sidebar-item-connect-button-connection-not-responding = Verbindung steht noch aus, achten Sie auf Meldungen im Zielbrowser
about-debugging-sidebar-item-connect-button-connection-timeout = Zeitüberschreitung der Verbindung
about-debugging-sidebar-runtime-item-waiting-for-browser = Warten auf Browser…
about-debugging-sidebar-runtime-item-unplugged = Nicht angeschlossen
about-debugging-sidebar-support = Hilfe zum Debugging
about-debugging-sidebar-support-icon =
    .alt = Hilfesymbol
about-debugging-refresh-usb-devices-button = Geräte neu laden
about-debugging-setup-title = Einrichtung
about-debugging-setup-intro = Konfigurieren Sie die Verbindungsmethode, mit der Sie Ihr Gerät extern debuggen möchten.
about-debugging-setup-this-firefox2 = Verwenden Sie <a>{ about-debugging-this-firefox-runtime-name }</a>, um Erweiterungen und Service-Worker in dieser Version von { -brand-shorter-name } zu debuggen.
about-debugging-setup-connect-heading = Gerät verbinden
about-debugging-setup-usb-disabled = Beim Aktivieren werden die benötigten Komponenten für Android-USB-Debugging heruntergeladen und zu { -brand-shorter-name } hinzugefügt.
about-debugging-setup-usb-enable-button = USB-Geräte aktivieren
about-debugging-setup-usb-disable-button = USB-Geräte deaktivieren
about-debugging-setup-usb-updating-button = Wird aktualisiert…
about-debugging-setup-usb-status-enabled = Aktiviert
about-debugging-setup-usb-status-disabled = Deaktiviert
about-debugging-setup-usb-status-updating = Wird aktualisiert…
about-debugging-setup-usb-step-enable-dev-menu2 = Aktivieren Sie das Entwicklermenü auf Ihrem Android-Gerät.
about-debugging-setup-usb-step-enable-debug2 = Aktivieren Sie USB-Debugging im Android-Entwicklermenü.
about-debugging-setup-usb-step-enable-file-transfer = Aktivieren Sie die Dateiübertragung und stellen Sie sicher, dass das Gerät nicht nur geladen wird.
about-debugging-setup-usb-step-enable-debug-firefox2 = Aktivieren Sie USB-Debugging in { -brand-short-name } auf dem Android-Gerät.
about-debugging-setup-usb-step-plug-device = Verbinden Sie das Android-Gerät mit Ihrem Computer.
about-debugging-setup-usb-troubleshoot = Probleme beim Verbinden mit dem USB-Gerät? <a>Fehlerbehebung</a>
about-debugging-setup-network =
    .title = Netzwerkadresse
about-debugging-setup-network-troubleshoot = Probleme beim Verbinden über die Netzwerkadresse? <a>Fehlerbehebung</a>
about-debugging-network-locations-add-button = Hinzufügen
about-debugging-network-locations-remove-button = Entfernen
about-debugging-network-location-form-invalid = Ungültiger Host „{ $host-value }“. Das erwartete Format ist „Hostname:Portnummer“.
about-debugging-network-location-form-duplicate = Der Host „{ $host-value }“ ist bereits registriert
about-debugging-runtime-temporary-extensions =
    .name = Temporäre Erweiterungen
about-debugging-runtime-extensions =
    .name = Erweiterungen
about-debugging-runtime-service-workers =
    .name = Service-Worker
about-debugging-runtime-shared-workers =
    .name = Shared-Worker
about-debugging-runtime-other-workers =
    .name = Andere Worker
about-debugging-runtime-processes =
    .name = Prozesse
about-debugging-runtime-profile-button2 = Leistung analysieren
about-debugging-runtime-service-workers-not-compatible = Ihre Browserkonfiguration ist nicht mit Service-Workern kompatibel. <a>Weitere Informationen</a>
about-debugging-browser-version-too-old = Der verbundene Browser hat eine alte Version ({ $runtimeVersion }). Die älteste unterstützte Version ist ({ $minVersion }). Diese Konstellation wird nicht unterstützt und kann zu Fehlern in den Entwicklerwerkzeugen führen. Bitte aktualisieren Sie den verbundenen Browser. <a>Fehlerbehebung</a>
about-debugging-browser-version-too-old-fennec = Diese Version von { -brand-short-name } kann { -brand-short-name } für Android (68) nicht debuggen. Wir empfehlen, zum Testen { -brand-short-name } für Android Nightly auf Ihrem Smartphone zu installieren. <a>Weitere Details</a>
about-debugging-browser-version-too-recent = Der verbundene Browser ist neuer ({ $runtimeVersion }, Build-ID { $runtimeID }) als Ihr { -brand-shorter-name } ({ $localVersion }, Build-ID { $localID }). Diese Konstellation wird nicht unterstützt und kann zu Fehlern in den Entwicklerwerkzeugen führen. Bitte aktualisieren Sie { -brand-short-name }. <a>Fehlerbehebung</a>
about-debugging-runtime-disconnect-button = Trennen
about-debugging-connection-prompt-enable-button = Verbindungsabfrage aktivieren
about-debugging-connection-prompt-disable-button = Verbindungsabfrage deaktivieren
about-debugging-profiler-dialog-title2 = Leistungsanalyse
about-debugging-collapse-expand-debug-targets = Ein-/ausklappen
about-debugging-debug-target-list-empty = Noch nichts vorhanden.
about-debugging-debug-target-inspect-button = Untersuchen
about-debugging-tmp-extension-install-button = Temporäres Add-on laden…
about-debugging-tmp-extension-install-error = Bei der Installation des temporären Add-ons ist ein Fehler aufgetreten.
about-debugging-tmp-extension-reload-button = Neu laden
about-debugging-tmp-extension-remove-button = Entfernen
about-debugging-tmp-extension-terminate-bgscript-button = Hintergrundskript beenden
about-debugging-tmp-extension-install-message = Datei manifest.json oder .xpi-/.zip-Archiv auswählen
about-debugging-tmp-extension-temporary-id = Diese WebExtension hat eine temporäre ID. <a>Weitere Informationen</a>
about-debugging-extension-manifest-url =
    .label = Manifest-URL
about-debugging-extension-uuid =
    .label = Interne UUID
about-debugging-extension-location =
    .label = Speicherort
about-debugging-extension-id =
    .label = Erweiterungs-ID
about-debugging-extension-backgroundscript =
    .label = Hintergrundskript
about-debugging-extension-backgroundscript-status-running = Wird ausgeführt
about-debugging-extension-backgroundscript-status-stopped = Angehalten
about-debugging-worker-action-push2 = Push
    .disabledTitle = Service-Worker-Push ist derzeit für { -brand-shorter-name } mit mehreren Prozessen deaktiviert
about-debugging-worker-action-start2 = Starten
    .disabledTitle = Das Starten von Service-Workern ist derzeit für { -brand-shorter-name } mit mehreren Prozessen deaktiviert
about-debugging-worker-action-unregister = Registrierung aufheben
about-debugging-worker-fetch-listening =
    .label = Fetch
    .value = Wartet auf Fetch-Ereignisse
about-debugging-worker-fetch-not-listening =
    .label = Fetch
    .value = Wartet nicht auf Fetch-Ereignisse
about-debugging-worker-status-running = Wird ausgeführt
about-debugging-worker-status-stopped = Angehalten
about-debugging-worker-status-registering = Wird registriert
about-debugging-worker-scope =
    .label = Geltungsbereich
about-debugging-worker-push-service =
    .label = Push-Dienst
about-debugging-worker-origin =
    .label = Ursprung
about-debugging-worker-inspect-action-disabled =
    .title = Das Untersuchen von Service-Workern ist derzeit für { -brand-shorter-name } mit mehreren Prozessen deaktiviert
about-debugging-zombie-tab-inspect-action-disabled =
    .title = Der Tab ist nicht vollständig geladen und kann nicht untersucht werden
about-debugging-multiprocess-toolbox-name = Werkzeugkasten für mehrere Prozesse
about-debugging-multiprocess-toolbox-description = Hauptprozess und Inhaltsprozesse des Zielbrowsers
about-debugging-message-close-icon =
    .alt = Meldung schließen
about-debugging-message-details-label-error = Fehlerdetails
about-debugging-message-details-label-warning = Warnungsdetails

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

# Title of the tabs category.
# .name is processed by fluent-react / DebugTargetPane
about-debugging-runtime-tabs =
  .name = Tabs

# Displayed for runtime info in runtime pages.
# { $name } is brand name such as "Firefox Nightly"
# { $version } is version such as "64.0a1"
about-debugging-runtime-name = { $name } ({ $version })

# Debug Targets strings

# Label text used for default state of details of message component.
about-debugging-message-details-label = Details
