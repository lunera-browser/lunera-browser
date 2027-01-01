# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webext-perms-header2 = { $extension } toevoegen
webext-perms-list-intro-unsigned = Deze niet-geverifieerde extensie kan je privacy in gevaar brengen of je apparaat compromitteren. Voeg deze alleen toe als je de bron vertrouwt.
webext-perms-sideload-header = { $extension } toegevoegd
webext-perms-optional-perms-header2 = { $extension } vraagt extra machtigingen
webext-perms-header-required-perms = Vereiste machtigingen:
webext-perms-header-optional-settings = Optionele instellingen:
webext-perms-header-update-required-perms = Nieuwe vereiste machtigingen:
webext-perms-header-optional-required-perms = Nieuwe machtigingen:
webext-perms-header-data-collection-perms = Vereiste gegevensverzameling:
webext-perms-header-data-collection-is-none = Gegevensverzameling:
webext-perms-header-update-data-collection-perms = Nieuwe vereiste gegevensverzameling:
webext-perms-header-optional-data-collection-perms = Nieuwe gegevensverzameling:
webext-perms-add =
    .label = Toevoegen
    .accesskey = T
webext-perms-cancel =
    .label = Annuleren
    .accesskey = A
webext-perms-sideload-text = Een ander programma op je computer heeft een add-on geïnstalleerd die invloed kan hebben op je browser. Bekijk de gevraagde machtigingen van deze add-on en kies Inschakelen of Annuleren (om deze uitgeschakeld te laten).
webext-perms-sideload-text-no-perms = Een ander programma op je computer heeft een add-on geïnstalleerd die invloed kan hebben op je browser. Kies Inschakelen of Annuleren (om deze uitgeschakeld te laten).
webext-perms-sideload-enable =
    .label = Inschakelen
    .accesskey = I
webext-perms-sideload-cancel =
    .label = Annuleren
    .accesskey = A
webext-perms-update-text2 = { $extension } is bijgewerkt. Je moet nieuwe machtigingen goedkeuren voordat de bijgewerkte versie wordt geïnstalleerd. Als je ‘Annuleren’ kiest, behoud je de huidige versie van de extensie.
webext-perms-update-accept =
    .label = Bijwerken
    .accesskey = B
webext-perms-optional-perms-list-intro = Deze wil:
webext-perms-optional-perms-allow =
    .label = Toestaan
    .accesskey = T
webext-perms-optional-perms-deny =
    .label = Weigeren
    .accesskey = W
webext-perms-host-description-all-urls = Toegang tot je gegevens voor alle websites
webext-perms-host-description-file-urls = Toegang tot lokale bestanden op je computer
webext-perms-host-description-wildcard = Toegang tot je gegevens voor websites in het domein { $domain }
webext-perms-host-description-one-site = Toegang tot je gegevens voor { $domain }
webext-perms-host-description-one-domain = Toegang tot je gegevens voor websites in { $domain }-domeinen
webext-perms-host-description-multiple-domains =
    { $domainCount ->
       *[other] Toegang tot je gegevens voor websites in { $domainCount } domeinen
    }
webext-perms-description-data-none = Volgens de ontwikkelaar hoeft deze extensie geen gegevens te verzamelen.
webext-perms-description-data-some = Volgens de ontwikkelaar verzamelt deze extensie: { $permissions }
webext-perms-description-data-some-update = Volgens de ontwikkelaar zal de extensie verzamelen: { $permissions }
webext-perms-description-data-some-optional = Volgens de ontwikkelaar wil de extensie verzamelen: { $permissions }
webext-perms-update-text-with-data-collection = { $extension } vereist nieuwe instellingen om bij te werken
webext-perms-update-list-intro-with-data-collection = Annuleer om je huidige versie en instellingen te behouden, of werk bij om de nieuwe versie te krijgen en de wijzigingen goed te keuren.
webext-perms-optional-text-with-data-collection = { $extension } vraagt extra instellingen
webext-perms-optional-text-with-data-collection-only = { $extension } vraagt extra gegevensverzameling
webext-site-perms-header-with-gated-perms-midi = Deze add-on geeft { $hostname } toegang tot je MIDI-apparaten.
webext-site-perms-header-with-gated-perms-midi-sysex = Deze add-on geeft { $hostname } toegang tot je MIDI-apparaten (met SysEx-ondersteuning).
webext-site-perms-header-with-gated-perms-serial = Deze add-on geeft { $hostname } toegang tot je seriële apparaten.
webext-site-perms-description-gated-perms-midi =
    Dit zijn meestal aansluitbare apparaten zoals audiosynthesizers, maar ze kunnen ook in je computer zijn ingebouwd.
    
    Websites hebben normaal geen toegang tot MIDI-apparaten. Onjuist gebruik kan schade veroorzaken of de beveiliging in gevaar brengen.
webext-site-perms-description-gated-perms-webserial =
    Dit zijn apparaten zoals microcontrollers, 3D-printers en andere apparaten die via USB, seriële poorten of Bluetooth worden aangesloten.
    
    Je kunt kiezen tot welke apparaten de website toegang heeft.
    
    Websites hebben normaal geen toegang tot seriële apparaten. Onjuist gebruik kan schade veroorzaken of de beveiliging in gevaar brengen.
webext-site-perms-header-with-perms = { $extension } toevoegen? Deze extensie geeft { $hostname } de volgende mogelijkheden:
webext-site-perms-header-unsigned-with-perms = { $extension } toevoegen? Deze extensie is niet geverifieerd. Schadelijke extensies kunnen je privégegevens stelen of je computer compromitteren. Voeg deze alleen toe als je de bron vertrouwt. Deze extensie geeft { $hostname } de volgende mogelijkheden:
webext-site-perms-midi = Toegang tot MIDI-apparaten
webext-site-perms-midi-sysex = Toegang tot MIDI-apparaten met SysEx-ondersteuning
webext-site-perms-serial = Toegang tot seriële apparaten
webext-colorway-theme-migration-notification-message = <b>Je kleurstellingsthema is verwijderd.</b> { -brand-shorter-name } heeft de collectie kleurstellingen bijgewerkt. Je vindt de nieuwste versies op de add-onswebsite.
webext-colorway-theme-migration-notification-button = Bijgewerkte kleurstellingen ophalen

### en-US

## Headers used in the webextension permissions dialog,
## See https://bug1308309.bmoattachments.org/attachment.cgi?id=8814612
## for an example of the full dialog.
## Note: This string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $extension (String): replaced with the localized name of the extension.

## Headers used in the webextension permissions dialog, inside the content.

##

## Strings for data collection permissions in the permission prompt.

## Headers used in the webextension permissions dialog for synthetic add-ons.
## The part of the string describing what privileges the extension gives should be consistent
## with the value of webext-site-perms-description-gated-perms-{sitePermission}.
## Note, this string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $hostname (String): the hostname of the site the add-on is being installed from.

##

## Headers used in the webextension permissions dialog.
## Note: This string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $extension (String): replaced with the localized name of the extension being installed.
##   $hostname (String): will be replaced by the DNS host name for which a webextension enables permissions.

## These should remain in sync with permissions.NAME.label in sitePermissions.properties

## Colorway theme migration
