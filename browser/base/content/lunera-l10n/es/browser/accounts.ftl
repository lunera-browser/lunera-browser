# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

account-finish-account-setup = Terminar de configurar la cuenta
account-disconnected2 = Cuenta desconectada
account-send-to-all-devices = Enviar a todos los dispositivos
account-manage-devices = Administrar dispositivos…
account-reconnect = Volver a conectar { $email }
account-verify = Verificar { $email }
account-send-to-all-devices-titlecase = Enviar a todos los dispositivos
account-manage-devices-titlecase = Administrar dispositivos…
account-send-tab-to-device-verify-status = Cuenta sin verificar
account-send-tab-to-device-verify2 = Verifica tu cuenta
account-connection-title-2 = Cuenta
account-connection-connected-with = Este equipo está ahora conectado con { $deviceName }.
account-connection-connected-with-noname = Este equipo está ahora conectado con un dispositivo nuevo.
account-connection-connected = Has iniciado sesión correctamente
account-connection-disconnected = Este equipo se ha desconectado.
account-single-tab-arriving-title = Pestaña recibida
account-single-tab-arriving-from-device-title = Pestaña de { $deviceName }
account-multiple-tabs-arriving-title = Pestañas recibidas
account-multiple-tabs-arriving-from-single-device =
    { $tabCount ->
        [one] Ha llegado { $tabCount } pestaña de { $deviceName }
       *[other] Han llegado { $tabCount } pestañas de { $deviceName }
    }
account-multiple-tabs-arriving-from-multiple-devices =
    { $tabCount ->
        [one] Ha llegado { $tabCount } pestaña de tus dispositivos conectados
       *[other] Han llegado { $tabCount } pestañas de tus dispositivos conectados
    }
account-multiple-tabs-arriving-from-unknown-device =
    { $tabCount ->
        [one] Ha llegado { $tabCount } pestaña
       *[other] Han llegado { $tabCount } pestañas
    }
account-view-recently-closed-tabs = Ver pestañas cerradas recientemente
account-tabs-closed-remotely =
    { $closedCount ->
        [one] { $closedCount } pestaña de { -brand-short-name } cerrada
       *[other] { $closedCount } pestañas de { -brand-short-name } cerradas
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
