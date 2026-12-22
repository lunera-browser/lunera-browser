# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

account-finish-account-setup = Dokončit nastavení účtu
account-disconnected2 = Účet odpojen
account-send-to-all-devices = Odeslat do všech zařízení
account-manage-devices = Spravovat zařízení…
account-reconnect = Znovu připojit { $email }
account-verify = Ověřit { $email }
account-send-to-all-devices-titlecase = Odeslat do všech zařízení
account-manage-devices-titlecase = Spravovat zařízení…
account-send-tab-to-device-verify-status = Účet není ověřen
account-send-tab-to-device-verify2 = Ověřte svůj účet
account-connection-title-2 = Účet
account-connection-connected-with = Tento počítač je nyní propojen se zařízením { $deviceName }.
account-connection-connected-with-noname = Tento počítač je nyní propojen s novým zařízením.
account-connection-connected = Přihlášení proběhlo úspěšně
account-connection-disconnected = Tento počítač byl odpojen.
account-single-tab-arriving-title = Přijat panel
account-single-tab-arriving-from-device-title = Panel ze zařízení { $deviceName }
account-multiple-tabs-arriving-title = Přijaty panely
account-multiple-tabs-arriving-from-single-device =
    { $tabCount ->
        [one] Ze zařízení { $deviceName } dorazil { $tabCount } panel
        [few] Ze zařízení { $deviceName } dorazily { $tabCount } panely
       *[other] Ze zařízení { $deviceName } dorazilo { $tabCount } panelů
    }
account-multiple-tabs-arriving-from-multiple-devices =
    { $tabCount ->
        [one] Z vašich připojených zařízení dorazil { $tabCount } panel
        [few] Z vašich připojených zařízení dorazily { $tabCount } panely
       *[other] Z vašich připojených zařízení dorazilo { $tabCount } panelů
    }
account-multiple-tabs-arriving-from-unknown-device =
    { $tabCount ->
        [one] Dorazil { $tabCount } panel
        [few] Dorazily { $tabCount } panely
       *[other] Dorazilo { $tabCount } panelů
    }
account-view-recently-closed-tabs = Zobrazit nedávno zavřené panely
account-tabs-closed-remotely =
    { $closedCount ->
        [one] Zavřen { $closedCount } panel aplikace { -brand-short-name }
        [few] Zavřeny { $closedCount } panely aplikace { -brand-short-name }
       *[other] Zavřeno { $closedCount } panelů aplikace { -brand-short-name }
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
