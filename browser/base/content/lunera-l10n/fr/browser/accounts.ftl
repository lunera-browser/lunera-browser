# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

account-finish-account-setup = Terminer la configuration du compte
account-disconnected2 = Compte déconnecté
account-send-to-all-devices = Envoyer à tous les appareils
account-manage-devices = Gérer les appareils…
account-reconnect = Reconnecter { $email }
account-verify = Vérifier { $email }
account-send-to-all-devices-titlecase = Envoyer à tous les appareils
account-manage-devices-titlecase = Gérer les appareils…
account-send-tab-to-device-verify-status = Compte non vérifié
account-send-tab-to-device-verify2 = Vérifiez votre compte
account-connection-title-2 = Compte
account-connection-connected-with = Cet ordinateur est désormais connecté à { $deviceName }.
account-connection-connected-with-noname = Cet ordinateur est désormais connecté à un nouvel appareil.
account-connection-connected = Vous avez réussi à vous connecter
account-connection-disconnected = Cet ordinateur a été déconnecté.
account-single-tab-arriving-title = Onglet reçu
account-single-tab-arriving-from-device-title = Onglet provenant de { $deviceName }
account-multiple-tabs-arriving-title = Onglets reçus
account-multiple-tabs-arriving-from-single-device =
    { $tabCount ->
        [one] { $tabCount } onglet est arrivé depuis { $deviceName }
       *[other] { $tabCount } onglets sont arrivés depuis { $deviceName }
    }
account-multiple-tabs-arriving-from-multiple-devices =
    { $tabCount ->
        [one] { $tabCount } onglet est arrivé depuis vos appareils connectés
       *[other] { $tabCount } onglets sont arrivés depuis vos appareils connectés
    }
account-multiple-tabs-arriving-from-unknown-device =
    { $tabCount ->
        [one] { $tabCount } onglet est arrivé
       *[other] { $tabCount } onglets sont arrivés
    }
account-view-recently-closed-tabs = Voir les onglets récemment fermés
account-tabs-closed-remotely =
    { $closedCount ->
        [one] { $closedCount } onglet { -brand-short-name } fermé
       *[other] { $closedCount } onglets { -brand-short-name } fermés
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
