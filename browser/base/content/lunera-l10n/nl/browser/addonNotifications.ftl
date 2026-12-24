# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xpinstall-prompt = { -brand-short-name } heeft voorkomen dat deze website je vraagt om software op je computer te installeren.
xpinstall-prompt-header = { $host } toestaan om een add-on te installeren?
xpinstall-prompt-message = Je probeert een add-on van { $host } te installeren. Zorg dat je deze website vertrouwt voordat je doorgaat.
xpinstall-prompt-header-unknown = Een onbekende website toestaan om een add-on te installeren?
xpinstall-prompt-message-unknown = Je probeert een add-on van een onbekende website te installeren. Zorg dat je deze website vertrouwt voordat je doorgaat.
xpinstall-prompt-dont-allow =
    .label = Niet toestaan
    .accesskey = N
xpinstall-prompt-never-allow =
    .label = Nooit toestaan
    .accesskey = o
xpinstall-prompt-never-allow-and-report =
    .label = Verdachte website melden
    .accesskey = m
xpinstall-prompt-install =
    .label = Doorgaan naar installatie
    .accesskey = D
site-permission-install-first-prompt-midi-header = Deze website vraagt toegang tot je MIDI-apparaten (Musical Instrument Digital Interface). Toegang tot apparaten kan worden ingeschakeld door een add-on te installeren.
site-permission-install-first-prompt-midi-message = Deze toegang is niet gegarandeerd veilig. Ga alleen door als je deze website vertrouwt.
site-permission-install-first-prompt-serial-header = Deze website vraagt toegang tot je seriële apparaten. Toegang tot apparaten kan worden ingeschakeld door een add-on te installeren.
site-permission-install-first-prompt-serial-message = Deze toegang is niet gegarandeerd veilig. Ga alleen door als je deze website vertrouwt.
xpinstall-disabled-by-policy = Software-installatie is uitgeschakeld door je organisatie.
xpinstall-disabled = Software-installatie is momenteel uitgeschakeld. Klik op Inschakelen en probeer het opnieuw.
xpinstall-disabled-button =
    .label = Inschakelen
    .accesskey = n
addon-installation-blocked-by-policy = { $addonName } ({ $addonId }) is geblokkeerd door je organisatie.
addon-install-domain-blocked-by-policy = Je organisatie heeft voorkomen dat deze website je vraagt om software op je computer te installeren.
addon-install-full-screen-blocked = Installatie van add-ons is niet toegestaan in of vlak voor de modus Volledig scherm.
webext-perms-sideload-menu-item = { $addonName } toegevoegd aan { -brand-short-name }
webext-perms-update-menu-item = { $addonName } vereist nieuwe toestemmingen
webext-imported-addons = Installatie van in { -brand-short-name } geïmporteerde extensies voltooien
addon-removal-title = { $name } verwijderen?
addon-removal-button = Verwijderen
addon-removal-abuse-report-checkbox = Deze extensie melden bij { -vendor-short-name }
addon-mlmodel-removal-body = Als je de functies of extensies gebruikt die dit model gebruiken, wordt het opnieuw toegevoegd.
addon-downloading-and-verifying =
    { $addonCount ->
        [1] Add-on downloaden en verifiëren…
       *[other] { $addonCount } add-ons downloaden en verifiëren…
    }
addon-download-verifying = Verifiëren
addon-install-cancel-button =
    .label = Annuleren
    .accesskey = A
addon-install-accept-button =
    .label = Toevoegen
    .accesskey = T
addon-confirm-install-message =
    { $addonCount ->
        [1] Deze website wil een add-on in { -brand-short-name } installeren:
       *[other] Deze website wil { $addonCount } add-ons in { -brand-short-name } installeren:
    }
addon-confirm-install-unsigned-message =
    { $addonCount ->
        [1] Let op: deze website wil een niet-geverifieerde add-on in { -brand-short-name } installeren. Doorgaan is op eigen risico.
       *[other] Let op: deze website wil { $addonCount } niet-geverifieerde add-ons in { -brand-short-name } installeren. Doorgaan is op eigen risico.
    }
addon-confirm-install-some-unsigned-message =
    { $addonCount ->
       *[other] Let op: deze website wil { $addonCount } add-ons in { -brand-short-name } installeren, waarvan sommige niet zijn geverifieerd. Doorgaan is op eigen risico.
    }
addon-install-error-network-failure = De add-on kan niet worden gedownload vanwege een verbindingsfout.
addon-install-error-incorrect-hash = De add-on kan niet worden geïnstalleerd, omdat deze niet overeenkomt met de add-on die { -brand-short-name } verwachtte.
addon-install-error-corrupt-file = De van deze website gedownloade add-on kan niet worden geïnstalleerd, omdat deze beschadigd lijkt te zijn.
addon-install-error-file-access = { $addonName } kan niet worden geïnstalleerd, omdat { -brand-short-name } het benodigde bestand niet kan wijzigen.
addon-install-error-not-signed = { -brand-short-name } heeft voorkomen dat deze website een niet-geverifieerde add-on installeert.
addon-install-error-invalid-domain = De add-on { $addonName } kan niet vanaf deze locatie worden geïnstalleerd.
addon-install-error-no-addon-name-file-access = De add-on kan niet worden geïnstalleerd, omdat { -brand-short-name } het benodigde bestand niet kan wijzigen.
addon-local-install-error-network-failure = Deze add-on kan niet worden geïnstalleerd vanwege een fout in het bestandssysteem.
addon-local-install-error-incorrect-hash = Deze add-on kan niet worden geïnstalleerd, omdat deze niet overeenkomt met de add-on die { -brand-short-name } verwachtte.
addon-local-install-error-corrupt-file = Deze add-on kan niet worden geïnstalleerd, omdat deze beschadigd lijkt te zijn.
addon-local-install-error-file-access = { $addonName } kan niet worden geïnstalleerd, omdat { -brand-short-name } het benodigde bestand niet kan wijzigen.
addon-local-install-error-not-signed = Deze add-on kan niet worden geïnstalleerd, omdat deze niet is geverifieerd.
addon-local-install-no-addon-name-error-file-access = De add-on kan niet worden geïnstalleerd, omdat { -brand-short-name } het benodigde bestand niet kan wijzigen.
addon-install-error-incompatible = { $addonName } kan niet worden geïnstalleerd, omdat deze niet compatibel is met { -brand-short-name } { $appVersion }.
addon-install-error-hard-blocked = { $addonName } schendt het add-onbeleid en kan niet op { -brand-short-name } worden geïnstalleerd.
addon-install-error-soft-blocked2 = { $addonName } is beperkt en kan niet op { -brand-short-name } worden geïnstalleerd.
addon-install-error-admin-install-only = Je kunt { $addonName } niet als eindgebruiker installeren; dit kan alleen door een organisatie via bedrijfsbeleid.

### en-US

## Variables:
##   $host (String): The hostname of the site the add-on is being installed from.

##

# These messages are shown when a website invokes navigator.requestMIDIAccess.

##

## Add-on removal warning

## Variables:
##   $addonCount (Number): the number of add-ons being installed

## Add-on install errors
## Variables:
##   $addonName (String): the add-on name.
