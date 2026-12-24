# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

account-finish-account-setup = Kontoeinrichtung abschließen
account-disconnected2 = Konto getrennt
account-send-to-all-devices = An alle Geräte senden
account-manage-devices = Geräte verwalten…
account-reconnect = { $email } erneut verbinden
account-verify = { $email } bestätigen
account-send-to-all-devices-titlecase = An alle Geräte senden
account-manage-devices-titlecase = Geräte verwalten…
account-send-tab-to-device-verify-status = Konto nicht bestätigt
account-send-tab-to-device-verify2 = Konto bestätigen
account-connection-title-2 = Konto
account-connection-connected-with = Dieser Computer ist jetzt mit { $deviceName } verbunden.
account-connection-connected-with-noname = Dieser Computer ist jetzt mit einem neuen Gerät verbunden.
account-connection-connected = Du hast dich erfolgreich angemeldet
account-connection-disconnected = Dieser Computer wurde getrennt.
account-single-tab-arriving-title = Tab empfangen
account-single-tab-arriving-from-device-title = Tab von { $deviceName }
account-multiple-tabs-arriving-title = Tabs empfangen
account-multiple-tabs-arriving-from-single-device =
    { $tabCount ->
        [one] { $tabCount } Tab von { $deviceName } empfangen
       *[other] { $tabCount } Tabs von { $deviceName } empfangen
    }
account-multiple-tabs-arriving-from-multiple-devices =
    { $tabCount ->
        [one] { $tabCount } Tab von deinen verbundenen Geräten empfangen
       *[other] { $tabCount } Tabs von deinen verbundenen Geräten empfangen
    }
account-multiple-tabs-arriving-from-unknown-device =
    { $tabCount ->
        [one] { $tabCount } Tab empfangen
       *[other] { $tabCount } Tabs empfangen
    }
account-view-recently-closed-tabs = Kürzlich geschlossene Tabs anzeigen
account-tabs-closed-remotely =
    { $closedCount ->
        [one] { $closedCount } { -brand-short-name }-Tab geschlossen
       *[other] { $closedCount } { -brand-short-name }-Tabs geschlossen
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
