# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

fxa-toolbar-sync-syncing2 = Synchronizowanie…
sync-disconnect-dialog-title2 = Rozłączyć?
sync-disconnect-dialog-body = { -brand-product-name } przestanie synchronizować konto, ale nie usunie żadnych danych przeglądania z tego urządzenia.
sync-disconnect-dialog-button = Rozłącz
fxa-signout-dialog-title2 = Wylogować się z konta?
fxa-signout-dialog-body = Zsynchronizowane dane pozostaną na koncie.
fxa-signout-dialog2-button = Wyloguj się
fxa-signout-dialog2-checkbox = Usuń dane z tego urządzenia (hasła, historię, zakładki itp.)
fxa-menu-sync-settings =
    .label = Ustawienia synchronizacji
fxa-menu-turn-on-sync =
    .value = Włącz synchronizację
fxa-menu-turn-on-sync-default = Włącz synchronizację
fxa-menu-connect-another-device =
    .label = Połącz inne urządzenie…
fxa-menu-send-to-device =
    .label =
        { $tabCount ->
            [1] Wyślij na urządzenie
            [few] Wyślij { $tabCount } karty na urządzenie
            [many] Wyślij { $tabCount } kart na urządzenie
           *[other] Wyślij { $tabCount } karty na urządzenie
        }
fxa-menu-send-to-mobile =
    .label =
        { $tabCount ->
            [1] Wyślij na telefon
            [few] Wyślij { $tabCount } karty na telefon
            [many] Wyślij { $tabCount } kart na telefon
           *[other] Wyślij { $tabCount } karty na telefon
        }
fxa-menu-send-to-mobile-sign-in = Zaloguj się, aby wysyłać karty
fxa-menu-send-to-mobile-turn-on-sync = Włącz synchronizację, aby wysyłać karty
fxa-menu-send-to-mobile-connect-device = Połącz urządzenie, aby wysyłać karty
fxa-menu-send-to-mobile-device-missing2 = Nie widzisz swojego urządzenia?
fxviewtabrow-send-to-mobile-not-verified = Konto niezweryfikowane
fxviewtabrow-send-to-mobile-verify-account = Zweryfikuj konto
fxa-menu-send-tab-to-device-syncnotready =
    .label = Synchronizowanie urządzeń…
fxa-menu-send-tab-to-device-description = Natychmiast wyślij kartę na dowolne urządzenie, na którym jesteś zalogowany.
fxa-menu-sign-out =
    .label = Wyloguj się…
fxa-menu-sync-description = Twój Internet w każdym miejscu
fxa-avatar-sign-in = Zaloguj się
fxa-avatar-sign-up = Zarejestruj się
fxa-avatar-tooltip =
    .tooltiptext = Zaloguj się na konto
sync-setup-verify-continue = Kontynuuj
sync-setup-verify-title = Ostrzeżenie o scalaniu
sync-setup-verify-heading = Czy na pewno zalogować się do synchronizacji?
sync-setup-verify-description = Na tym komputerze synchronizowano wcześniej konto innego użytkownika. Zalogowanie połączy zakładki, hasła i inne ustawienia tej przeglądarki z kontem { $email }
sync-profile-different-account-title = Osiągnięto limit kont dla tego profilu
sync-profile-different-account-header = Ten profil był wcześniej synchronizowany z innym kontem
sync-profile-different-account-description = Aby dane były uporządkowane i bezpieczne, każdy profil programu { -brand-product-name } może być synchronizowany tylko z jednym kontem. Aby zalogować się na konto { $acctEmail }, utwórz nowy profil.
sync-profile-different-account-title-merge = Profil zsynchronizowany z innym kontem
sync-profile-different-account-description-merge = Aby dane były uporządkowane i bezpieczne, zalecamy utworzenie nowego profilu i zalogowanie się na nim na konto { $acctEmail }. Jeśli synchronizacja będzie kontynuowana w tym profilu, dane z obu kont zostaną trwale połączone w profilu „{ $profileName }”.
sync-account-in-use-header = Konto jest już używane
sync-account-in-use-header-merge = Konto { $acctEmail } jest już zalogowane w profilu „{ $otherProfile }”
sync-account-in-use-description = To konto można powiązać tylko z jednym profilem na tym komputerze.
sync-account-already-signed-in-header = To konto jest zalogowane w innym profilu. Synchronizować oba profile?
sync-account-in-use-description-merge = Konto { $acctEmail } jest zalogowane w profilu „{ $otherProfile }” na tym komputerze. Synchronizacja profilu „{ $currentProfile }” trwale połączy dane z obu profili, takie jak hasła i zakładki.
sync-button-switch-profile = Przełącz na „{ $profileName }”
sync-button-create-profile = Utwórz nowy profil
sync-button-sync-and-merge = Synchronizuj i połącz dane
sync-button-sync-profile = Synchronizuj „{ $profileName }”

### en-US

## The following strings are for displaying elements in the FxA send tab submenu to prompt users to sign in, enable sync, pair a device, troubleshoot device issues, or verify account.

##

## Dialog strings that we show the user when signing into Mozilla account/setting up sync

##

## Sync warning strings that support the browser profiles feature, these will be shown when the user might be merging data
