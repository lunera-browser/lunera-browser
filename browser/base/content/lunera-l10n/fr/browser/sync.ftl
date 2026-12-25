# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

fxa-toolbar-sync-syncing2 = Synchronisation…
sync-disconnect-dialog-title2 = Déconnecter ?
sync-disconnect-dialog-body = { -brand-product-name } arrêtera de synchroniser votre compte, mais ne supprimera aucune donnée de navigation sur cet appareil.
sync-disconnect-dialog-button = Déconnecter
fxa-signout-dialog-title2 = Se déconnecter de votre compte ?
fxa-signout-dialog-body = Les données synchronisées resteront dans votre compte.
fxa-signout-dialog2-button = Se déconnecter
fxa-signout-dialog2-checkbox = Supprimer les données de cet appareil (mots de passe, historique, marque-pages, etc.)
fxa-menu-sync-settings =
    .label = Paramètres de synchronisation
fxa-menu-turn-on-sync =
    .value = Activer la synchronisation
fxa-menu-turn-on-sync-default = Activer la synchronisation
fxa-menu-connect-another-device =
    .label = Connecter un autre appareil…
fxa-menu-send-to-device =
    .label =
        { $tabCount ->
            [1] Envoyer à un appareil
           *[other] Envoyer { $tabCount } onglets à un appareil
        }
fxa-menu-send-to-mobile =
    .label =
        { $tabCount ->
            [1] Envoyer vers un mobile
           *[other] Envoyer { $tabCount } onglets vers un mobile
        }
fxa-menu-send-to-mobile-sign-in = Connectez-vous pour envoyer des onglets
fxa-menu-send-to-mobile-turn-on-sync = Activez la synchronisation pour envoyer des onglets
fxa-menu-send-to-mobile-connect-device = Connectez un appareil pour envoyer des onglets
fxa-menu-send-to-mobile-device-missing2 = Vous ne voyez pas votre appareil ?
fxviewtabrow-send-to-mobile-not-verified = Compte non vérifié
fxviewtabrow-send-to-mobile-verify-account = Vérifiez votre compte
fxa-menu-send-tab-to-device-syncnotready =
    .label = Synchronisation des appareils…
fxa-menu-send-tab-to-device-description = Envoyez instantanément un onglet à tout appareil sur lequel vous êtes connecté.
fxa-menu-sign-out =
    .label = Se déconnecter…
fxa-menu-sync-description = Accédez à votre Web partout
fxa-avatar-sign-in = Se connecter
fxa-avatar-sign-up = S’inscrire
fxa-avatar-tooltip =
    .tooltiptext = Connectez-vous à votre compte
sync-setup-verify-continue = Continuer
sync-setup-verify-title = Avertissement de fusion
sync-setup-verify-heading = Voulez-vous vraiment vous connecter à la synchronisation ?
sync-setup-verify-description = Un autre utilisateur s’est précédemment connecté à la synchronisation sur cet ordinateur. La connexion fusionnera les marque-pages, mots de passe et autres paramètres de ce navigateur avec { $email }
sync-profile-different-account-title = Limite de comptes atteinte pour ce profil
sync-profile-different-account-header = Ce profil était auparavant synchronisé avec un autre compte
sync-profile-different-account-description = Pour que vos données restent organisées et sécurisées, chaque profil { -brand-product-name } ne peut être synchronisé qu’avec un seul compte. Pour vous connecter avec { $acctEmail }, créez un nouveau profil.
sync-profile-different-account-title-merge = Profil synchronisé avec un autre compte
sync-profile-different-account-description-merge = Pour que vos données restent organisées et sécurisées, nous recommandons de créer un nouveau profil pour vous connecter avec { $acctEmail }. Si vous continuez à synchroniser ce profil, les données des deux comptes seront définitivement fusionnées dans « { $profileName } ».
sync-account-in-use-header = Compte déjà utilisé
sync-account-in-use-header-merge = { $acctEmail } est déjà connecté au profil « { $otherProfile } »
sync-account-in-use-description = Vous ne pouvez associer ce compte qu’à un seul profil sur cet ordinateur.
sync-account-already-signed-in-header = Ce compte est connecté à un autre profil. Synchroniser les deux profils ?
sync-account-in-use-description-merge = { $acctEmail } est connecté au profil « { $otherProfile } » sur cet ordinateur. La synchronisation du profil « { $currentProfile } » combinera définitivement les données des deux profils, comme les mots de passe et les marque-pages.
sync-button-switch-profile = Passer à « { $profileName } »
sync-button-create-profile = Créer un nouveau profil
sync-button-sync-and-merge = Synchroniser et fusionner les données
sync-button-sync-profile = Synchroniser « { $profileName } »

### en-US

## The following strings are for displaying elements in the FxA send tab submenu to prompt users to sign in, enable sync, pair a device, troubleshoot device issues, or verify account.

##

## Dialog strings that we show the user when signing into Mozilla account/setting up sync

##

## Sync warning strings that support the browser profiles feature, these will be shown when the user might be merging data
