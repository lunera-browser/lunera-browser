# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

fxa-toolbar-sync-syncing2 = Wird synchronisiert…
sync-disconnect-dialog-title2 = Verbindung trennen?
sync-disconnect-dialog-body = { -brand-product-name } synchronisiert Ihr Konto dann nicht mehr, löscht aber keine Browserdaten auf diesem Gerät.
sync-disconnect-dialog-button = Trennen
fxa-signout-dialog-title2 = Vom Konto abmelden?
fxa-signout-dialog-body = Synchronisierte Daten bleiben in Ihrem Konto erhalten.
fxa-signout-dialog2-button = Abmelden
fxa-signout-dialog2-checkbox = Daten von diesem Gerät löschen (Passwörter, Verlauf, Lesezeichen usw.)
fxa-menu-sync-settings =
    .label = Synchronisationseinstellungen
fxa-menu-turn-on-sync =
    .value = Synchronisation einschalten
fxa-menu-turn-on-sync-default = Synchronisation einschalten
fxa-menu-connect-another-device =
    .label = Weiteres Gerät verbinden…
fxa-menu-send-to-device =
    .label =
        { $tabCount ->
            [1] An Gerät senden
           *[other] { $tabCount } Tabs an Gerät senden
        }
fxa-menu-send-to-mobile =
    .label =
        { $tabCount ->
            [1] An Mobilgerät senden
           *[other] { $tabCount } Tabs an Mobilgerät senden
        }
fxa-menu-send-to-mobile-sign-in = Anmelden, um Tabs zu senden
fxa-menu-send-to-mobile-turn-on-sync = Synchronisation einschalten, um Tabs zu senden
fxa-menu-send-to-mobile-connect-device = Gerät verbinden, um Tabs zu senden
fxa-menu-send-to-mobile-device-missing2 = Wird Ihr Gerät nicht angezeigt?
fxviewtabrow-send-to-mobile-not-verified = Konto nicht bestätigt
fxviewtabrow-send-to-mobile-verify-account = Konto bestätigen
fxa-menu-send-tab-to-device-syncnotready =
    .label = Geräte werden synchronisiert…
fxa-menu-send-tab-to-device-description = Senden Sie einen Tab sofort an jedes Gerät, auf dem Sie angemeldet sind.
fxa-menu-sign-out =
    .label = Abmelden…
fxa-menu-sync-description = Überall auf Ihr Web zugreifen
fxa-avatar-sign-in = Anmelden
fxa-avatar-sign-up = Registrieren
fxa-avatar-tooltip =
    .tooltiptext = Im Konto anmelden
sync-setup-verify-continue = Fortfahren
sync-setup-verify-title = Warnung vor Zusammenführung
sync-setup-verify-heading = Möchten Sie sich wirklich zum Synchronisieren anmelden?
sync-setup-verify-description = Auf diesem Computer war zuvor ein anderer Benutzer zum Synchronisieren angemeldet. Durch die Anmeldung werden Lesezeichen, Passwörter und andere Einstellungen dieses Browsers mit { $email } zusammengeführt
sync-profile-different-account-title = Kontolimit für dieses Profil erreicht
sync-profile-different-account-header = Dieses Profil wurde zuvor mit einem anderen Konto synchronisiert
sync-profile-different-account-description = Damit Ihre Daten geordnet und sicher bleiben, kann jedes { -brand-product-name }-Profil nur mit einem Konto synchronisiert werden. Um sich mit { $acctEmail } anzumelden, erstellen Sie ein neues Profil.
sync-profile-different-account-title-merge = Profil mit anderem Konto synchronisiert
sync-profile-different-account-description-merge = Damit Ihre Daten geordnet und sicher bleiben, empfehlen wir, für die Anmeldung mit { $acctEmail } ein neues Profil zu erstellen. Wenn Sie die Synchronisation mit diesem Profil fortsetzen, werden die Daten beider Konten dauerhaft in „{ $profileName }“ zusammengeführt.
sync-account-in-use-header = Konto wird bereits verwendet
sync-account-in-use-header-merge = { $acctEmail } ist bereits im Profil „{ $otherProfile }“ angemeldet
sync-account-in-use-description = Dieses Konto kann auf diesem Computer nur mit einem Profil verknüpft werden.
sync-account-already-signed-in-header = Dieses Konto ist in einem anderen Profil angemeldet. Beide Profile synchronisieren?
sync-account-in-use-description-merge = { $acctEmail } ist auf diesem Computer im Profil „{ $otherProfile }“ angemeldet. Wenn Sie das Profil „{ $currentProfile }“ synchronisieren, werden die Daten beider Profile, etwa Passwörter und Lesezeichen, dauerhaft zusammengeführt.
sync-button-switch-profile = Zu „{ $profileName }“ wechseln
sync-button-create-profile = Neues Profil erstellen
sync-button-sync-and-merge = Daten synchronisieren und zusammenführen
sync-button-sync-profile = „{ $profileName }“ synchronisieren

### en-US

## The following strings are for displaying elements in the FxA send tab submenu to prompt users to sign in, enable sync, pair a device, troubleshoot device issues, or verify account.

##

## Dialog strings that we show the user when signing into Mozilla account/setting up sync

##

## Sync warning strings that support the browser profiles feature, these will be shown when the user might be merging data
