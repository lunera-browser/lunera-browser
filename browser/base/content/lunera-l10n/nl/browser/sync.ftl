# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

fxa-toolbar-sync-syncing2 = Synchroniseren…
sync-disconnect-dialog-title2 = Verbinding verbreken?
sync-disconnect-dialog-body = { -brand-product-name } stopt met het synchroniseren van je account, maar verwijdert geen browsegegevens op dit apparaat.
sync-disconnect-dialog-button = Verbinding verbreken
fxa-signout-dialog-title2 = Afmelden bij je account?
fxa-signout-dialog-body = Gesynchroniseerde gegevens blijven in je account.
fxa-signout-dialog2-button = Afmelden
fxa-signout-dialog2-checkbox = Gegevens van dit apparaat verwijderen (wachtwoorden, geschiedenis, bladwijzers enz.)
fxa-menu-sync-settings =
    .label = Synchronisatie-instellingen
fxa-menu-turn-on-sync =
    .value = Synchronisatie inschakelen
fxa-menu-turn-on-sync-default = Synchronisatie inschakelen
fxa-menu-connect-another-device =
    .label = Nog een apparaat verbinden…
fxa-menu-send-to-device =
    .label =
        { $tabCount ->
            [1] Naar apparaat verzenden
           *[other] { $tabCount } tabbladen naar apparaat verzenden
        }
fxa-menu-send-to-mobile =
    .label =
        { $tabCount ->
            [1] Naar mobiel verzenden
           *[other] { $tabCount } tabbladen naar mobiel verzenden
        }
fxa-menu-send-to-mobile-sign-in = Meld je aan om tabbladen te verzenden
fxa-menu-send-to-mobile-turn-on-sync = Schakel synchronisatie in om tabbladen te verzenden
fxa-menu-send-to-mobile-connect-device = Verbind een apparaat om tabbladen te verzenden
fxa-menu-send-to-mobile-device-missing2 = Zie je je apparaat niet?
fxviewtabrow-send-to-mobile-not-verified = Account niet geverifieerd
fxviewtabrow-send-to-mobile-verify-account = Verifieer je account
fxa-menu-send-tab-to-device-syncnotready =
    .label = Apparaten synchroniseren…
fxa-menu-send-tab-to-device-description = Verzend een tabblad direct naar elk apparaat waarop je bent aangemeld.
fxa-menu-sign-out =
    .label = Afmelden…
fxa-menu-sync-description = Overal toegang tot je web
fxa-avatar-sign-in = Aanmelden
fxa-avatar-sign-up = Registreren
fxa-avatar-tooltip =
    .tooltiptext = Aanmelden bij je account
sync-setup-verify-continue = Doorgaan
sync-setup-verify-title = Waarschuwing over samenvoegen
sync-setup-verify-heading = Weet je zeker dat je je wilt aanmelden bij synchronisatie?
sync-setup-verify-description = Op deze computer was eerder een andere gebruiker aangemeld bij synchronisatie. Door je aan te melden worden de bladwijzers, wachtwoorden en andere instellingen van deze browser samengevoegd met { $email }
sync-profile-different-account-title = Accountlimiet voor dit profiel bereikt
sync-profile-different-account-header = Dit profiel is eerder met een ander account gesynchroniseerd
sync-profile-different-account-description = Om je gegevens geordend en veilig te houden, kan elk { -brand-product-name }-profiel maar met één account worden gesynchroniseerd. Maak een nieuw profiel om je aan te melden met { $acctEmail }.
sync-profile-different-account-title-merge = Profiel gesynchroniseerd met ander account
sync-profile-different-account-description-merge = Om je gegevens geordend en veilig te houden, raden we aan een nieuw profiel te maken om je aan te melden met { $acctEmail }. Als je ervoor kiest op dit profiel te blijven synchroniseren, worden de gegevens van beide accounts definitief samengevoegd op ‘{ $profileName }’.
sync-account-in-use-header = Account is al in gebruik
sync-account-in-use-header-merge = { $acctEmail } is al aangemeld bij het profiel ‘{ $otherProfile }’
sync-account-in-use-description = Je kunt dit account op deze computer maar aan één profiel koppelen.
sync-account-already-signed-in-header = Dit account is bij een ander profiel aangemeld. Beide profielen synchroniseren?
sync-account-in-use-description-merge = { $acctEmail } is op deze computer aangemeld bij het profiel ‘{ $otherProfile }’. Door het profiel ‘{ $currentProfile }’ te synchroniseren worden de gegevens van beide profielen, zoals wachtwoorden en bladwijzers, definitief samengevoegd.
sync-button-switch-profile = Overschakelen naar ‘{ $profileName }’
sync-button-create-profile = Een nieuw profiel maken
sync-button-sync-and-merge = Gegevens synchroniseren en samenvoegen
sync-button-sync-profile = ‘{ $profileName }’ synchroniseren

### en-US

## The following strings are for displaying elements in the FxA send tab submenu to prompt users to sign in, enable sync, pair a device, troubleshoot device issues, or verify account.

##

## Dialog strings that we show the user when signing into Mozilla account/setting up sync

##

## Sync warning strings that support the browser profiles feature, these will be shown when the user might be merging data
