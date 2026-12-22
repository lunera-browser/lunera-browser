# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-debugging-page-title-setup-page = Ladění - Nastavení
about-debugging-page-title-runtime-page = Ladění - Běhové prostředí / { $selectedRuntimeId }
about-debugging-this-firefox-runtime-name = Tento { -brand-shorter-name }
about-debugging-sidebar-this-firefox =
    .name = { about-debugging-this-firefox-runtime-name }
about-debugging-sidebar-setup =
    .name = Nastavení
about-debugging-sidebar-usb-enabled = USB zapnuto
about-debugging-sidebar-usb-disabled = USB vypnuto
aboutdebugging-sidebar-runtime-connection-status-connected = Připojeno
aboutdebugging-sidebar-runtime-connection-status-disconnected = Odpojeno
about-debugging-sidebar-no-devices = Nenalezena žádná zařízení
about-debugging-sidebar-item-connect-button = Připojit
about-debugging-sidebar-item-connect-button-connecting = Připojování…
about-debugging-sidebar-item-connect-button-connection-failed = Připojení selhalo
about-debugging-sidebar-item-connect-button-connection-not-responding = Připojování stále probíhá, zkontrolujte hlášení v cílovém prohlížeči
about-debugging-sidebar-item-connect-button-connection-timeout = Vypršel časový limit připojení
about-debugging-sidebar-runtime-item-waiting-for-browser = Čekání na prohlížeč…
about-debugging-sidebar-runtime-item-unplugged = Odpojeno
about-debugging-sidebar-support = Podpora ladění
about-debugging-sidebar-support-icon =
    .alt = Ikona nápovědy
about-debugging-refresh-usb-devices-button = Obnovit zařízení
about-debugging-setup-title = Nastavení
about-debugging-setup-intro = Nastavte způsob připojení, kterým chcete zařízení vzdáleně ladit.
about-debugging-setup-this-firefox2 = Pro ladění rozšíření a service workerů v této verzi aplikace { -brand-shorter-name } použijte <a>{ about-debugging-this-firefox-runtime-name }</a>.
about-debugging-setup-connect-heading = Připojit zařízení
about-debugging-setup-usb-disabled = Po zapnutí se stáhnou a do aplikace { -brand-shorter-name } přidají potřebné komponenty pro ladění Androidu přes USB.
about-debugging-setup-usb-enable-button = Zapnout zařízení USB
about-debugging-setup-usb-disable-button = Vypnout zařízení USB
about-debugging-setup-usb-updating-button = Aktualizace…
about-debugging-setup-usb-status-enabled = Zapnuto
about-debugging-setup-usb-status-disabled = Vypnuto
about-debugging-setup-usb-status-updating = Aktualizace…
about-debugging-setup-usb-step-enable-dev-menu2 = Na zařízení s Androidem zapněte nabídku pro vývojáře.
about-debugging-setup-usb-step-enable-debug2 = V nabídce pro vývojáře v Androidu zapněte ladění USB.
about-debugging-setup-usb-step-enable-file-transfer = Zapněte přenos souborů a ověřte, že zařízení není jen v režimu nabíjení.
about-debugging-setup-usb-step-enable-debug-firefox2 = V aplikaci { -brand-short-name } na zařízení s Androidem zapněte ladění přes USB.
about-debugging-setup-usb-step-plug-device = Připojte zařízení s Androidem k počítači.
about-debugging-setup-usb-troubleshoot = Máte potíže s připojením k zařízení USB? <a>Řešení potíží</a>
about-debugging-setup-network =
    .title = Síťové umístění
about-debugging-setup-network-troubleshoot = Máte potíže s připojením přes síťové umístění? <a>Řešení potíží</a>
about-debugging-network-locations-add-button = Přidat
about-debugging-network-locations-host-input-label = Hostitel
about-debugging-network-locations-remove-button = Odebrat
about-debugging-network-location-form-invalid = Neplatný hostitel „{ $host-value }“. Očekávaný formát je „název_hostitele:číslo_portu“.
about-debugging-network-location-form-duplicate = Hostitel „{ $host-value }“ už je zaregistrován
about-debugging-runtime-temporary-extensions =
    .name = Dočasná rozšíření
about-debugging-runtime-extensions =
    .name = Rozšíření
about-debugging-runtime-tabs =
    .name = Panely
about-debugging-runtime-service-workers =
    .name = Service workery
about-debugging-runtime-shared-workers =
    .name = Sdílené workery
about-debugging-runtime-other-workers =
    .name = Ostatní workery
about-debugging-runtime-processes =
    .name = Procesy
about-debugging-runtime-profile-button2 = Profilovat výkon
about-debugging-runtime-service-workers-not-compatible = Nastavení vašeho prohlížeče není kompatibilní se service workery. <a>Zjistit více</a>
about-debugging-browser-version-too-old = Připojený prohlížeč má starou verzi ({ $runtimeVersion }). Nejnižší podporovaná verze je ({ $minVersion }). Toto nastavení není podporované a nástroje pro vývojáře v něm nemusí fungovat. Aktualizujte prosím připojený prohlížeč. <a>Řešení potíží</a>
about-debugging-browser-version-too-old-fennec = Tato verze aplikace { -brand-short-name } neumí ladit { -brand-short-name } pro Android (68). Pro testování doporučujeme nainstalovat do telefonu verzi Nightly pro Android. <a>Více podrobností</a>
about-debugging-browser-version-too-recent = Připojený prohlížeč je novější ({ $runtimeVersion }, buildID { $runtimeID }) než váš { -brand-shorter-name } ({ $localVersion }, buildID { $localID }). Toto nastavení není podporované a nástroje pro vývojáře v něm nemusí fungovat. Aktualizujte prosím { -brand-short-name }. <a>Řešení potíží</a>
about-debugging-runtime-disconnect-button = Odpojit
about-debugging-connection-prompt-enable-button = Zapnout výzvu k připojení
about-debugging-connection-prompt-disable-button = Vypnout výzvu k připojení
about-debugging-collapse-expand-debug-targets = Sbalit / rozbalit
about-debugging-debug-target-list-empty = Zatím nic.
about-debugging-debug-target-inspect-button = Prozkoumat
about-debugging-tmp-extension-install-button = Načíst dočasný doplněk…
about-debugging-tmp-extension-install-error = Během instalace dočasného doplňku nastala chyba.
about-debugging-tmp-extension-reload-button = Znovu načíst
about-debugging-tmp-extension-remove-button = Odebrat
about-debugging-tmp-extension-terminate-bgscript-button = Ukončit skript na pozadí
about-debugging-tmp-extension-install-message = Vyberte soubor manifest.json nebo archiv .xpi/.zip
about-debugging-tmp-extension-temporary-id = Toto WebExtension má dočasné ID. <a>Zjistit více</a>
about-debugging-extension-manifest-url =
    .label = URL manifestu
about-debugging-extension-uuid =
    .label = Interní UUID
about-debugging-extension-location =
    .label = Umístění
about-debugging-extension-id =
    .label = ID rozšíření
about-debugging-extension-backgroundscript =
    .label = Skript na pozadí
about-debugging-extension-backgroundscript-status-running = Běží
about-debugging-extension-backgroundscript-status-stopped = Zastaven
about-debugging-worker-action-push2 = Push
    .disabledTitle = Push pro service workery je ve víceprocesové aplikaci { -brand-shorter-name } momentálně zakázán
about-debugging-worker-action-start2 = Spustit
    .disabledTitle = Spouštění service workerů je ve víceprocesové aplikaci { -brand-shorter-name } momentálně zakázáno
about-debugging-worker-action-unregister = Zrušit registraci
about-debugging-worker-fetch-listening =
    .label = Fetch
    .value = Naslouchá událostem fetch
about-debugging-worker-fetch-not-listening =
    .label = Fetch
    .value = Nenaslouchá událostem fetch
about-debugging-worker-status-running = Běží
about-debugging-worker-status-stopped = Zastaven
about-debugging-worker-status-registering = Registruje se
about-debugging-worker-scope =
    .label = Rozsah
about-debugging-worker-push-service =
    .label = Služba Push
about-debugging-worker-origin =
    .label = Původ
about-debugging-worker-inspect-action-disabled =
    .title = Prozkoumávání service workerů je ve víceprocesové aplikaci { -brand-shorter-name } momentálně zakázáno
about-debugging-zombie-tab-inspect-action-disabled =
    .title = Panel není plně načtený a nelze ho prozkoumat
about-debugging-multiprocess-toolbox-name = Víceprocesové nástroje
about-debugging-multiprocess-toolbox-description = Hlavní proces a procesy obsahu cílového prohlížeče
about-debugging-message-close-icon =
    .alt = Zavřít zprávu
about-debugging-message-details-label-error = Podrobnosti o chybě
about-debugging-message-details-label-warning = Podrobnosti o varování
about-debugging-message-details-label = Podrobnosti

### en-US

### These strings are used inside the about:debugging UI.

# Page Title strings

# Sidebar strings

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

# Runtime Page strings

# Displayed for runtime info in runtime pages.
# { $name } is brand name such as "Firefox Nightly"
# { $version } is version such as "64.0a1"
about-debugging-runtime-name = { $name } ({ $version })

# Title of a modal dialog displayed on remote runtime pages after clicking on the Profile Runtime button.
about-debugging-profiler-dialog-title2 = Profiler

# Debug Targets strings
