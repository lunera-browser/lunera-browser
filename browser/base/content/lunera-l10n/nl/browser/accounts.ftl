# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

account-finish-account-setup = Accountconfiguratie voltooien
account-disconnected2 = Account losgekoppeld
account-send-to-all-devices = Naar alle apparaten verzenden
account-manage-devices = Apparaten beheren…
account-reconnect = { $email } opnieuw verbinden
account-verify = { $email } verifiëren
account-send-to-all-devices-titlecase = Naar alle apparaten verzenden
account-manage-devices-titlecase = Apparaten beheren…
account-send-tab-to-device-verify-status = Account niet geverifieerd
account-send-tab-to-device-verify2 = Je account verifiëren
account-connection-connected-with = Deze computer is nu verbonden met { $deviceName }.
account-connection-connected-with-noname = Deze computer is nu verbonden met een nieuw apparaat.
account-connection-connected = Je bent aangemeld
account-connection-disconnected = Deze computer is losgekoppeld.
account-single-tab-arriving-title = Tabblad ontvangen
account-single-tab-arriving-from-device-title = Tabblad van { $deviceName }
account-multiple-tabs-arriving-title = Tabbladen ontvangen
account-multiple-tabs-arriving-from-single-device =
    { $tabCount ->
        [one] { $tabCount } tabblad is binnengekomen van { $deviceName }
       *[other] { $tabCount } tabbladen zijn binnengekomen van { $deviceName }
    }
account-multiple-tabs-arriving-from-multiple-devices =
    { $tabCount ->
        [one] { $tabCount } tabblad is binnengekomen van je verbonden apparaten
       *[other] { $tabCount } tabbladen zijn binnengekomen van je verbonden apparaten
    }
account-multiple-tabs-arriving-from-unknown-device =
    { $tabCount ->
        [one] { $tabCount } tabblad is binnengekomen
       *[other] { $tabCount } tabbladen zijn binnengekomen
    }
account-view-recently-closed-tabs = Onlangs gesloten tabbladen bekijken
account-tabs-closed-remotely =
    { $closedCount ->
        [one] { $closedCount } { -brand-short-name }-tabblad gesloten
       *[other] { $closedCount } { -brand-short-name }-tabbladen gesloten
    }

### en-US

## Variables:
##   $email (String): = Email address of user's Firefox Account.

## Displayed in the Send Tab/Page/Link to Device context menu when right clicking a tab, a page or a link.

## Displayed in the Send Tabs context menu when right clicking a tab, a page or a link
## and the Sync account is unverified. Redirects to the Sync preferences page.

## These strings are used in a notification shown when a new device joins the Firefox account.

# The title shown in a notification when either this device or another device
# has connected to, or disconnected from, a Firefox account.
account-connection-title-2 = Account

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
