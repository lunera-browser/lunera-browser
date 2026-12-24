# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-debugging-page-title-setup-page = Foutopsporing - Instellen
about-debugging-page-title-runtime-page = Foutopsporing - Runtime / { $selectedRuntimeId }
about-debugging-this-firefox-runtime-name = Deze { -brand-shorter-name }
about-debugging-sidebar-setup =
    .name = Instellen
about-debugging-sidebar-usb-enabled = USB ingeschakeld
about-debugging-sidebar-usb-disabled = USB uitgeschakeld
aboutdebugging-sidebar-runtime-connection-status-connected = Verbonden
aboutdebugging-sidebar-runtime-connection-status-disconnected = Niet verbonden
about-debugging-sidebar-no-devices = Geen apparaten gevonden
about-debugging-sidebar-item-connect-button = Verbinden
about-debugging-sidebar-item-connect-button-connecting = Verbinden…
about-debugging-sidebar-item-connect-button-connection-failed = Verbinding mislukt
about-debugging-sidebar-item-connect-button-connection-not-responding = Verbinding nog in afwachting, controleer op berichten in de doelbrowser
about-debugging-sidebar-item-connect-button-connection-timeout = Time-out van verbinding
about-debugging-sidebar-runtime-item-waiting-for-browser = Wachten op browser…
about-debugging-sidebar-runtime-item-unplugged = Losgekoppeld
about-debugging-sidebar-support = Hulp bij foutopsporing
about-debugging-sidebar-support-icon =
    .alt = Hulppictogram
about-debugging-refresh-usb-devices-button = Apparaten vernieuwen
about-debugging-setup-title = Instellen
about-debugging-setup-intro = Configureer de verbindingsmethode waarmee je op afstand fouten in je apparaat wilt opsporen.
about-debugging-setup-this-firefox2 = Gebruik <a>{ about-debugging-this-firefox-runtime-name }</a> om fouten op te sporen in extensies en service-workers in deze versie van { -brand-shorter-name }.
about-debugging-setup-connect-heading = Een apparaat verbinden
about-debugging-setup-usb-disabled = Als je dit inschakelt, worden de benodigde componenten voor USB-foutopsporing op Android gedownload en aan { -brand-shorter-name } toegevoegd.
about-debugging-setup-usb-enable-button = USB-apparaten inschakelen
about-debugging-setup-usb-disable-button = USB-apparaten uitschakelen
about-debugging-setup-usb-updating-button = Bijwerken…
about-debugging-setup-usb-status-enabled = Ingeschakeld
about-debugging-setup-usb-status-disabled = Uitgeschakeld
about-debugging-setup-usb-status-updating = Bijwerken…
about-debugging-setup-usb-step-enable-dev-menu2 = Schakel het menu Ontwikkelaar in op je Android-apparaat.
about-debugging-setup-usb-step-enable-debug2 = Schakel USB-foutopsporing in het ontwikkelaarsmenu van Android in.
about-debugging-setup-usb-step-enable-file-transfer = Schakel bestandsoverdracht in en zorg dat je apparaat niet in de modus alleen opladen staat.
about-debugging-setup-usb-step-enable-debug-firefox2 = Schakel USB-foutopsporing in { -brand-short-name } op het Android-apparaat in.
about-debugging-setup-usb-step-plug-device = Sluit het Android-apparaat aan op je computer.
about-debugging-setup-usb-troubleshoot = Problemen met verbinden met het USB-apparaat? <a>Problemen oplossen</a>
about-debugging-setup-network =
    .title = Netwerklocatie
about-debugging-setup-network-troubleshoot = Problemen met verbinden via een netwerklocatie? <a>Problemen oplossen</a>
about-debugging-network-locations-add-button = Toevoegen
about-debugging-network-locations-remove-button = Verwijderen
about-debugging-network-location-form-invalid = Ongeldige host ‘{ $host-value }’. De verwachte indeling is ‘hostnaam:poortnummer’.
about-debugging-network-location-form-duplicate = De host ‘{ $host-value }’ is al geregistreerd
about-debugging-runtime-temporary-extensions =
    .name = Tijdelijke extensies
about-debugging-runtime-extensions =
    .name = Extensies
about-debugging-runtime-tabs =
    .name = Tabbladen
about-debugging-runtime-service-workers =
    .name = Service-workers
about-debugging-runtime-shared-workers =
    .name = Gedeelde workers
about-debugging-runtime-other-workers =
    .name = Overige workers
about-debugging-runtime-processes =
    .name = Processen
about-debugging-runtime-profile-button2 = Prestaties profileren
about-debugging-runtime-service-workers-not-compatible = Je browserconfiguratie is niet compatibel met service-workers. <a>Meer info</a>
about-debugging-browser-version-too-old = De verbonden browser heeft een oude versie ({ $runtimeVersion }). De minimaal ondersteunde versie is ({ $minVersion }). Dit is een niet-ondersteunde configuratie en kan ertoe leiden dat DevTools niet werkt. Werk de verbonden browser bij. <a>Problemen oplossen</a>
about-debugging-browser-version-too-old-fennec = Deze versie van { -brand-short-name } kan geen fouten opsporen in { -brand-short-name } voor Android (68). We raden aan { -brand-short-name } voor Android Nightly op je telefoon te installeren om te testen. <a>Meer details</a>
about-debugging-browser-version-too-recent = De verbonden browser is recenter ({ $runtimeVersion }, buildID { $runtimeID }) dan je { -brand-shorter-name } ({ $localVersion }, buildID { $localID }). Dit is een niet-ondersteunde configuratie en kan ertoe leiden dat DevTools niet werkt. Werk { -brand-short-name } bij. <a>Problemen oplossen</a>
about-debugging-runtime-disconnect-button = Verbinding verbreken
about-debugging-connection-prompt-enable-button = Verbindingsvraag inschakelen
about-debugging-connection-prompt-disable-button = Verbindingsvraag uitschakelen
about-debugging-collapse-expand-debug-targets = Samenvouwen / uitvouwen
about-debugging-debug-target-list-empty = Nog niets.
about-debugging-debug-target-inspect-button = Inspecteren
about-debugging-tmp-extension-install-button = Tijdelijke add-on laden…
about-debugging-tmp-extension-install-error = Er is een fout opgetreden bij het installeren van de tijdelijke add-on.
about-debugging-tmp-extension-reload-button = Opnieuw laden
about-debugging-tmp-extension-remove-button = Verwijderen
about-debugging-tmp-extension-terminate-bgscript-button = Achtergrondscript beëindigen
about-debugging-tmp-extension-install-message = Selecteer een manifest.json-bestand of .xpi/.zip-archief
about-debugging-tmp-extension-temporary-id = Deze WebExtension heeft een tijdelijke ID. <a>Meer info</a>
about-debugging-extension-manifest-url =
    .label = Manifest-URL
about-debugging-extension-uuid =
    .label = Interne UUID
about-debugging-extension-location =
    .label = Locatie
about-debugging-extension-id =
    .label = Extensie-ID
about-debugging-extension-backgroundscript =
    .label = Achtergrondscript
about-debugging-extension-backgroundscript-status-running = Actief
about-debugging-extension-backgroundscript-status-stopped = Gestopt
about-debugging-worker-action-push2 = Push
    .disabledTitle = Push voor service-workers is momenteel uitgeschakeld voor multiprocess-{ -brand-shorter-name }
about-debugging-worker-action-start2 = Starten
    .disabledTitle = Het starten van service-workers is momenteel uitgeschakeld voor multiprocess-{ -brand-shorter-name }
about-debugging-worker-action-unregister = Registratie opheffen
about-debugging-worker-fetch-listening =
    .label = Fetch
    .value = Luistert naar fetch-gebeurtenissen
about-debugging-worker-fetch-not-listening =
    .label = Fetch
    .value = Luistert niet naar fetch-gebeurtenissen
about-debugging-worker-status-running = Actief
about-debugging-worker-status-stopped = Gestopt
about-debugging-worker-status-registering = Registreren
about-debugging-worker-scope =
    .label = Bereik
about-debugging-worker-push-service =
    .label = Push-service
about-debugging-worker-origin =
    .label = Oorsprong
about-debugging-worker-inspect-action-disabled =
    .title = Inspecteren van service-workers is momenteel uitgeschakeld voor multiprocess-{ -brand-shorter-name }
about-debugging-zombie-tab-inspect-action-disabled =
    .title = Tabblad is niet volledig geladen en kan niet worden geïnspecteerd
about-debugging-multiprocess-toolbox-name = Multiprocess-toolbox
about-debugging-multiprocess-toolbox-description = Hoofdproces en inhoudsprocessen voor de doelbrowser
about-debugging-message-close-icon =
    .alt = Bericht sluiten
about-debugging-message-details-label-error = Foutdetails
about-debugging-message-details-label-warning = Waarschuwingsdetails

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

# Title of a modal dialog displayed on remote runtime pages after clicking on the Profile Runtime button.
about-debugging-profiler-dialog-title2 = Profiler

# Debug Targets strings

# Label text used for default state of details of message component.
about-debugging-message-details-label = Details
