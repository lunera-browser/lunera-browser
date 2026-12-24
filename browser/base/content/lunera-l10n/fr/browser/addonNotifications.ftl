# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xpinstall-prompt = { -brand-short-name } a empêché ce site de te demander d’installer un logiciel sur ton ordinateur.
xpinstall-prompt-header = Autoriser { $host } à installer un module ?
xpinstall-prompt-message = Tu essaies d’installer un module depuis { $host }. Assure-toi de faire confiance à ce site avant de continuer.
xpinstall-prompt-header-unknown = Autoriser un site inconnu à installer un module ?
xpinstall-prompt-message-unknown = Tu essaies d’installer un module depuis un site inconnu. Assure-toi de faire confiance à ce site avant de continuer.
xpinstall-prompt-dont-allow =
    .label = Ne pas autoriser
    .accesskey = N
xpinstall-prompt-never-allow =
    .label = Ne jamais autoriser
    .accesskey = j
xpinstall-prompt-never-allow-and-report =
    .label = Signaler un site suspect
    .accesskey = S
xpinstall-prompt-install =
    .label = Continuer l’installation
    .accesskey = C
site-permission-install-first-prompt-midi-header = Ce site demande à accéder à tes périphériques MIDI (Musical Instrument Digital Interface). L’accès peut être activé en installant un module.
site-permission-install-first-prompt-midi-message = La sécurité de cet accès n’est pas garantie. Ne continue que si tu fais confiance à ce site.
site-permission-install-first-prompt-serial-header = Ce site demande à accéder à tes périphériques série. L’accès peut être activé en installant un module.
site-permission-install-first-prompt-serial-message = La sécurité de cet accès n’est pas garantie. Ne continue que si tu fais confiance à ce site.
xpinstall-disabled-by-policy = L’installation de logiciels a été désactivée par ton organisation.
xpinstall-disabled = L’installation de logiciels est actuellement désactivée. Clique sur Activer et réessaie.
xpinstall-disabled-button =
    .label = Activer
    .accesskey = v
addon-installation-blocked-by-policy = { $addonName } ({ $addonId }) est bloqué par ton organisation.
addon-install-domain-blocked-by-policy = Ton organisation a empêché ce site de te demander d’installer un logiciel sur ton ordinateur.
addon-install-full-screen-blocked = L’installation de modules n’est pas autorisée en mode plein écran ni au moment d’y passer.
webext-perms-sideload-menu-item = { $addonName } ajouté à { -brand-short-name }
webext-perms-update-menu-item = { $addonName } requiert de nouvelles permissions
webext-imported-addons = Terminer l’installation des extensions importées dans { -brand-short-name }
addon-removal-title = Supprimer { $name } ?
addon-removal-button = Supprimer
addon-removal-abuse-report-checkbox = Signaler cette extension à { -vendor-short-name }
addon-mlmodel-removal-body = Si tu utilises les fonctionnalités ou les extensions qui font appel à ce modèle, il sera de nouveau ajouté.
addon-downloading-and-verifying =
    { $addonCount ->
        [1] Téléchargement et vérification du module…
       *[other] Téléchargement et vérification de { $addonCount } modules…
    }
addon-download-verifying = Vérification
addon-install-cancel-button =
    .label = Annuler
    .accesskey = n
addon-install-accept-button =
    .label = Ajouter
    .accesskey = A
addon-confirm-install-message =
    { $addonCount ->
        [1] Ce site souhaite installer un module dans { -brand-short-name } :
       *[other] Ce site souhaite installer { $addonCount } modules dans { -brand-short-name } :
    }
addon-confirm-install-unsigned-message =
    { $addonCount ->
        [1] Attention : ce site souhaite installer un module non vérifié dans { -brand-short-name }. Continue à tes risques et périls.
       *[other] Attention : ce site souhaite installer { $addonCount } modules non vérifiés dans { -brand-short-name }. Continue à tes risques et périls.
    }
addon-confirm-install-some-unsigned-message =
    { $addonCount ->
       *[other] Attention : ce site souhaite installer { $addonCount } modules dans { -brand-short-name }, dont certains ne sont pas vérifiés. Continue à tes risques et périls.
    }
addon-install-error-network-failure = Le module n’a pas pu être téléchargé en raison d’un échec de connexion.
addon-install-error-incorrect-hash = Le module n’a pas pu être installé, car il ne correspond pas au module attendu par { -brand-short-name }.
addon-install-error-corrupt-file = Le module téléchargé depuis ce site n’a pas pu être installé, car il semble corrompu.
addon-install-error-file-access = { $addonName } n’a pas pu être installé, car { -brand-short-name } ne peut pas modifier le fichier requis.
addon-install-error-not-signed = { -brand-short-name } a empêché ce site d’installer un module non vérifié.
addon-install-error-invalid-domain = Le module { $addonName } ne peut pas être installé depuis cet emplacement.
addon-install-error-no-addon-name-file-access = Le module n’a pas pu être installé, car { -brand-short-name } ne peut pas modifier le fichier requis.
addon-local-install-error-network-failure = Ce module n’a pas pu être installé en raison d’une erreur du système de fichiers.
addon-local-install-error-incorrect-hash = Ce module n’a pas pu être installé, car il ne correspond pas au module attendu par { -brand-short-name }.
addon-local-install-error-corrupt-file = Ce module n’a pas pu être installé, car il semble corrompu.
addon-local-install-error-file-access = { $addonName } n’a pas pu être installé, car { -brand-short-name } ne peut pas modifier le fichier requis.
addon-local-install-error-not-signed = Ce module n’a pas pu être installé, car il n’a pas été vérifié.
addon-local-install-no-addon-name-error-file-access = Le module n’a pas pu être installé, car { -brand-short-name } ne peut pas modifier le fichier requis.
addon-install-error-incompatible = { $addonName } n’a pas pu être installé, car il n’est pas compatible avec { -brand-short-name } { $appVersion }.
addon-install-error-hard-blocked = { $addonName } enfreint les politiques relatives aux modules et ne peut pas être installé sur { -brand-short-name }.
addon-install-error-soft-blocked2 = { $addonName } fait l’objet de restrictions et ne peut pas être installé sur { -brand-short-name }.
addon-install-error-admin-install-only = Tu ne peux pas installer { $addonName } en tant qu’utilisateur final ; seule une organisation utilisant les stratégies d’entreprise peut l’installer.

### en-US

## Variables:
##   $host (String): The hostname of the site the add-on is being installed from.

##

# These messages are shown when a website invokes navigator.requestMIDIAccess.

##

## Add-on removal warning

## Variables:
##   $addonCount (Number): the number of add-ons being installed

## Add-on install errors
## Variables:
##   $addonName (String): the add-on name.
