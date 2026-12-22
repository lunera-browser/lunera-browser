# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

account-finish-account-setup = Dokończ konfigurację konta
account-disconnected2 = Konto rozłączone
account-send-to-all-devices = Wyślij na wszystkie urządzenia
account-manage-devices = Zarządzaj urządzeniami…
account-reconnect = Połącz ponownie { $email }
account-verify = Zweryfikuj { $email }
account-send-to-all-devices-titlecase = Wyślij na wszystkie urządzenia
account-manage-devices-titlecase = Zarządzaj urządzeniami…
account-send-tab-to-device-verify-status = Niezweryfikowane konto
account-send-tab-to-device-verify2 = Zweryfikuj konto
account-connection-title-2 = Konto
account-connection-connected-with = Ten komputer jest teraz połączony z urządzeniem { $deviceName }.
account-connection-connected-with-noname = Ten komputer jest teraz połączony z nowym urządzeniem.
account-connection-connected = Zalogowano
account-connection-disconnected = Ten komputer został rozłączony.
account-single-tab-arriving-title = Odebrano kartę
account-single-tab-arriving-from-device-title = Karta z urządzenia { $deviceName }
account-multiple-tabs-arriving-title = Odebrano karty
account-multiple-tabs-arriving-from-single-device =
    { $tabCount ->
        [one] Odebrano { $tabCount } kartę z urządzenia { $deviceName }
        [few] Odebrano { $tabCount } karty z urządzenia { $deviceName }
       *[many] Odebrano { $tabCount } kart z urządzenia { $deviceName }
    }
account-multiple-tabs-arriving-from-multiple-devices =
    { $tabCount ->
        [one] Odebrano { $tabCount } kartę z połączonych urządzeń
        [few] Odebrano { $tabCount } karty z połączonych urządzeń
       *[many] Odebrano { $tabCount } kart z połączonych urządzeń
    }
account-multiple-tabs-arriving-from-unknown-device =
    { $tabCount ->
        [one] Odebrano { $tabCount } kartę
        [few] Odebrano { $tabCount } karty
       *[many] Odebrano { $tabCount } kart
    }
account-view-recently-closed-tabs = Wyświetl ostatnio zamknięte karty
account-tabs-closed-remotely =
    { $closedCount ->
        [one] Zamknięto { $closedCount } kartę przeglądarki { -brand-short-name }
        [few] Zamknięto { $closedCount } karty przeglądarki { -brand-short-name }
       *[many] Zamknięto { $closedCount } kart przeglądarki { -brand-short-name }
    }

### en-US

## Variables:
##   $email (String): = Email address of user's Firefox Account.

## Displayed in the Send Tab/Page/Link to Device context menu when right clicking a tab, a page or a link.

## Displayed in the Send Tabs context menu when right clicking a tab, a page or a link
## and the Sync account is unverified. Redirects to the Sync preferences page.

## These strings are used in a notification shown when a new device joins the Firefox account.

## These strings are used in a notification shown when we're opening
## a single tab another device sent us to display.
## The body for this notification is the URL of the received tab.

# Used when a tab from a remote device arrives but the URL must be truncated.
# Should display the URL with an indication that it's been truncated.
# Variables:
#   $url (String): the portion of the URL that remains after truncation.
account-single-tab-arriving-truncated-url = { $url }…

## These strings are used in a notification shown when we're opening
## multiple tabs another device or devices sent us to display.
## Variables:
##   $tabCount (Number): the number of tabs received

## These strings are used in notifications in which the user remotely closed
## tabs from other devices
## Variables:
##   $closedCount (Number): the number of tabs closed
