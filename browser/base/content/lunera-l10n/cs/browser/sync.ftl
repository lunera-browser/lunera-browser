# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

fxa-toolbar-sync-syncing2 = Probíhá synchronizace…
sync-disconnect-dialog-title2 = Odpojit?
sync-disconnect-dialog-body = { -brand-product-name } přestane synchronizovat váš účet, ale žádná data o prohlížení z tohoto zařízení nesmaže.
sync-disconnect-dialog-button = Odpojit
fxa-signout-dialog-title2 = Odhlásit se z účtu?
fxa-signout-dialog-body = Synchronizovaná data zůstanou ve vašem účtu.
fxa-signout-dialog2-button = Odhlásit se
fxa-signout-dialog2-checkbox = Smazat data z tohoto zařízení (hesla, historii, záložky atd.)
fxa-menu-sync-settings =
    .label = Nastavení synchronizace
fxa-menu-turn-on-sync =
    .value = Zapnout synchronizaci
fxa-menu-turn-on-sync-default = Zapnout synchronizaci
fxa-menu-connect-another-device =
    .label = Připojit další zařízení…
fxa-menu-send-to-device =
    .label =
        { $tabCount ->
            [1] Odeslat do zařízení
            [few] Odeslat { $tabCount } panely do zařízení
            [many] Odeslat { $tabCount } panelu do zařízení
           *[other] Odeslat { $tabCount } panelů do zařízení
        }
fxa-menu-send-to-mobile =
    .label =
        { $tabCount ->
            [1] Odeslat do mobilu
            [few] Odeslat { $tabCount } panely do mobilu
            [many] Odeslat { $tabCount } panelu do mobilu
           *[other] Odeslat { $tabCount } panelů do mobilu
        }
fxa-menu-send-to-mobile-sign-in = Pro odesílání panelů se přihlaste
fxa-menu-send-to-mobile-turn-on-sync = Pro odesílání panelů zapněte synchronizaci
fxa-menu-send-to-mobile-connect-device = Pro odesílání panelů připojte zařízení
fxa-menu-send-to-mobile-device-missing2 = Nevidíte své zařízení?
fxviewtabrow-send-to-mobile-not-verified = Účet není ověřen
fxviewtabrow-send-to-mobile-verify-account = Ověřte svůj účet
fxa-menu-send-tab-to-device-syncnotready =
    .label = Synchronizace zařízení…
fxa-menu-send-tab-to-device-description = Pošlete panel okamžitě do kteréhokoliv zařízení, kde jste přihlášeni.
fxa-menu-sign-out =
    .label = Odhlásit se…
fxa-menu-sync-description = Přístup k vašemu webu odkudkoliv
fxa-avatar-sign-in = Přihlásit se
fxa-avatar-sign-up = Zaregistrovat se
fxa-avatar-tooltip =
    .tooltiptext = Přihlaste se ke svému účtu
sync-setup-verify-continue = Pokračovat
sync-setup-verify-title = Upozornění na sloučení
sync-setup-verify-heading = Opravdu se chcete přihlásit k synchronizaci?
sync-setup-verify-description = Na tomto počítači byl dříve k synchronizaci přihlášen jiný uživatel. Přihlášením se záložky, hesla a další nastavení tohoto prohlížeče sloučí s účtem { $email }
sync-profile-different-account-title = Pro tento profil byl dosažen limit účtů
sync-profile-different-account-header = Tento profil byl dříve synchronizován s jiným účtem
sync-profile-different-account-description = Aby vaše data zůstala uspořádaná a v bezpečí, lze každý profil aplikace { -brand-product-name } synchronizovat jen s jedním účtem. Chcete-li se přihlásit jako { $acctEmail }, vytvořte nový profil.
sync-profile-different-account-title-merge = Profil je synchronizován s jiným účtem
sync-profile-different-account-description-merge = Aby vaše data zůstala uspořádaná a v bezpečí, doporučujeme pro přihlášení jako { $acctEmail } vytvořit nový profil. Pokud budete synchronizovat dál v tomto profilu, data z obou účtů se v profilu „{ $profileName }“ trvale sloučí.
sync-account-in-use-header = Účet se už používá
sync-account-in-use-header-merge = Účet { $acctEmail } je už přihlášen v profilu „{ $otherProfile }“
sync-account-in-use-description = Tento účet lze na tomto počítači propojit jen s jedním profilem.
sync-account-already-signed-in-header = Tento účet je přihlášen v jiném profilu. Synchronizovat oba profily?
sync-account-in-use-description-merge = Účet { $acctEmail } je na tomto počítači přihlášen v profilu „{ $otherProfile }“. Synchronizací profilu „{ $currentProfile }“ se data z obou profilů, například hesla a záložky, trvale sloučí.
sync-button-switch-profile = Přepnout na „{ $profileName }“
sync-button-create-profile = Vytvořit nový profil
sync-button-sync-and-merge = Synchronizovat a sloučit data
sync-button-sync-profile = Synchronizovat „{ $profileName }“

### en-US

## The following strings are for displaying elements in the FxA send tab submenu to prompt users to sign in, enable sync, pair a device, troubleshoot device issues, or verify account.

##

## Dialog strings that we show the user when signing into Mozilla account/setting up sync

##

## Sync warning strings that support the browser profiles feature, these will be shown when the user might be merging data
