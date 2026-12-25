# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webext-perms-header2 = Dodaj { $extension }
webext-perms-list-intro-unsigned = To niezweryfikowane rozszerzenie może zagrażać prywatności lub bezpieczeństwu urządzenia. Dodaj je tylko, jeśli ufasz źródłu.
webext-perms-sideload-header = Dodano { $extension }
webext-perms-optional-perms-header2 = { $extension } prosi o dodatkowe uprawnienia
webext-perms-header-required-perms = Wymagane uprawnienia:
webext-perms-header-optional-settings = Ustawienia opcjonalne:
webext-perms-header-update-required-perms = Nowe wymagane uprawnienia:
webext-perms-header-optional-required-perms = Nowe uprawnienia:
webext-perms-header-data-collection-perms = Wymagane zbieranie danych:
webext-perms-header-data-collection-is-none = Zbieranie danych:
webext-perms-header-update-data-collection-perms = Nowe wymagane zbieranie danych:
webext-perms-header-optional-data-collection-perms = Nowe zbieranie danych:
webext-perms-add =
    .label = Dodaj
    .accesskey = D
webext-perms-cancel =
    .label = Anuluj
    .accesskey = A
webext-perms-sideload-text = Inny program na komputerze zainstalował dodatek, który może wpływać na przeglądarkę. Przejrzyj uprawnienia, o które prosi ten dodatek, i wybierz „Włącz” lub „Anuluj” (aby pozostał wyłączony).
webext-perms-sideload-text-no-perms = Inny program na komputerze zainstalował dodatek, który może wpływać na przeglądarkę. Wybierz „Włącz” lub „Anuluj” (aby pozostał wyłączony).
webext-perms-sideload-enable =
    .label = Włącz
    .accesskey = W
webext-perms-sideload-cancel =
    .label = Anuluj
    .accesskey = A
webext-perms-update-text2 = Rozszerzenie { $extension } zostało zaktualizowane. Przed instalacją nowej wersji należy zaakceptować nowe uprawnienia. Wybranie „Anuluj” pozostawi obecną wersję rozszerzenia.
webext-perms-update-accept =
    .label = Zaktualizuj
    .accesskey = Z
webext-perms-optional-perms-list-intro = Chce ono:
webext-perms-optional-perms-allow =
    .label = Zezwól
    .accesskey = Z
webext-perms-optional-perms-deny =
    .label = Odmów
    .accesskey = O
webext-perms-host-description-all-urls = Dostęp do danych użytkownika na wszystkich stronach
webext-perms-host-description-file-urls = Dostęp do lokalnych plików na komputerze
webext-perms-host-description-wildcard = Dostęp do danych użytkownika na stronach w domenie { $domain }
webext-perms-host-description-one-site = Dostęp do danych użytkownika w witrynie { $domain }
webext-perms-host-description-one-domain = Dostęp do danych użytkownika na stronach w domenach { $domain }
webext-perms-host-description-multiple-domains =
    { $domainCount ->
       *[other] Dostęp do danych użytkownika na stronach w { $domainCount } domenach
    }
webext-perms-description-data-none = Autor deklaruje, że to rozszerzenie nie wymaga zbierania danych.
webext-perms-description-data-some = Autor deklaruje, że to rozszerzenie zbiera: { $permissions }
webext-perms-description-data-some-update = Autor deklaruje, że rozszerzenie będzie zbierać: { $permissions }
webext-perms-description-data-some-optional = Autor deklaruje, że rozszerzenie chce zbierać: { $permissions }
webext-perms-update-text-with-data-collection = { $extension } wymaga nowych ustawień, aby się zaktualizować
webext-perms-update-list-intro-with-data-collection = Anuluj, aby zachować obecną wersję i ustawienia, lub zaktualizuj, aby otrzymać nową wersję i zaakceptować zmiany.
webext-perms-optional-text-with-data-collection = { $extension } prosi o dodatkowe ustawienia
webext-perms-optional-text-with-data-collection-only = { $extension } prosi o dodatkowe zbieranie danych
webext-site-perms-header-with-gated-perms-midi = Ten dodatek daje witrynie { $hostname } dostęp do urządzeń MIDI.
webext-site-perms-header-with-gated-perms-midi-sysex = Ten dodatek daje witrynie { $hostname } dostęp do urządzeń MIDI (z obsługą SysEx).
webext-site-perms-header-with-gated-perms-serial = Ten dodatek daje witrynie { $hostname } dostęp do urządzeń szeregowych.
webext-site-perms-description-gated-perms-midi =
    Są to zwykle podłączane urządzenia, takie jak syntezatory dźwięku, ale mogą też być wbudowane w komputer.
    
    Witryny zazwyczaj nie mają dostępu do urządzeń MIDI. Niewłaściwe użycie może spowodować uszkodzenia lub zagrozić bezpieczeństwu.
webext-site-perms-description-gated-perms-webserial =
    Są to urządzenia takie jak mikrokontrolery, drukarki 3D i inne, które łączą się przez USB, porty szeregowe lub Bluetooth.
    
    Będzie można wybrać, do których urządzeń witryna ma dostęp.
    
    Witryny zazwyczaj nie mają dostępu do urządzeń szeregowych. Niewłaściwe użycie może spowodować uszkodzenia lub zagrozić bezpieczeństwu.
webext-site-perms-header-with-perms = Dodać { $extension }? To rozszerzenie przyznaje witrynie { $hostname } następujące możliwości:
webext-site-perms-header-unsigned-with-perms = Dodać { $extension }? To rozszerzenie jest niezweryfikowane. Złośliwe rozszerzenia mogą wykraść prywatne informacje lub zaszkodzić komputerowi. Dodaj je tylko, jeśli ufasz źródłu. To rozszerzenie przyznaje witrynie { $hostname } następujące możliwości:
webext-site-perms-midi = Dostęp do urządzeń MIDI
webext-site-perms-midi-sysex = Dostęp do urządzeń MIDI z obsługą SysEx
webext-site-perms-serial = Dostęp do urządzeń szeregowych
webext-colorway-theme-migration-notification-message = <b>Usunięto motyw kolorystyczny.</b> { -brand-shorter-name } zaktualizował kolekcję kolorystyk. Najnowsze wersje można znaleźć na stronie z dodatkami.
webext-colorway-theme-migration-notification-button = Pobierz zaktualizowane kolorystyki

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
