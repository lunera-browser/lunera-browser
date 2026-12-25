# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webext-perms-header2 = Ajouter { $extension }
webext-perms-list-intro-unsigned = Cette extension non vérifiée pourrait menacer votre vie privée ou compromettre votre appareil. Ne l’ajoutez que si vous faites confiance à sa source.
webext-perms-sideload-header = { $extension } ajoutée
webext-perms-optional-perms-header2 = { $extension } demande des permissions supplémentaires
webext-perms-header-required-perms = Permissions requises :
webext-perms-header-optional-settings = Paramètres facultatifs :
webext-perms-header-update-required-perms = Nouvelles permissions requises :
webext-perms-header-optional-required-perms = Nouvelles permissions :
webext-perms-header-data-collection-perms = Collecte de données requise :
webext-perms-header-data-collection-is-none = Collecte de données :
webext-perms-header-update-data-collection-perms = Nouvelle collecte de données requise :
webext-perms-header-optional-data-collection-perms = Nouvelle collecte de données :
webext-perms-add =
    .label = Ajouter
    .accesskey = A
webext-perms-cancel =
    .label = Annuler
    .accesskey = n
webext-perms-sideload-text = Un autre programme de votre ordinateur a installé un module qui peut affecter votre navigateur. Veuillez examiner les permissions demandées par ce module, puis choisir Activer ou Annuler (pour le laisser désactivé).
webext-perms-sideload-text-no-perms = Un autre programme de votre ordinateur a installé un module qui peut affecter votre navigateur. Veuillez choisir Activer ou Annuler (pour le laisser désactivé).
webext-perms-sideload-enable =
    .label = Activer
    .accesskey = c
webext-perms-sideload-cancel =
    .label = Annuler
    .accesskey = n
webext-perms-update-text2 = { $extension } a été mise à jour. Vous devez approuver de nouvelles permissions avant l’installation de la nouvelle version. Si vous choisissez « Annuler », la version actuelle de l’extension sera conservée.
webext-perms-update-accept =
    .label = Mettre à jour
    .accesskey = M
webext-perms-optional-perms-list-intro = Elle souhaite :
webext-perms-optional-perms-allow =
    .label = Autoriser
    .accesskey = A
webext-perms-optional-perms-deny =
    .label = Refuser
    .accesskey = R
webext-perms-host-description-all-urls = Accéder à vos données pour tous les sites web
webext-perms-host-description-file-urls = Accéder aux fichiers locaux de votre ordinateur
webext-perms-host-description-wildcard = Accéder à vos données pour les sites du domaine { $domain }
webext-perms-host-description-one-site = Accéder à vos données pour { $domain }
webext-perms-host-description-one-domain = Accéder à vos données pour les sites des domaines { $domain }
webext-perms-host-description-multiple-domains =
    { $domainCount ->
       *[other] Accéder à vos données pour les sites de { $domainCount } domaines
    }
webext-perms-description-data-none = D’après le développeur, cette extension ne nécessite aucune collecte de données.
webext-perms-description-data-some = D’après le développeur, cette extension collecte : { $permissions }
webext-perms-description-data-some-update = D’après le développeur, l’extension collectera : { $permissions }
webext-perms-description-data-some-optional = D’après le développeur, l’extension souhaite collecter : { $permissions }
webext-perms-update-text-with-data-collection = { $extension } a besoin de nouveaux paramètres pour être mise à jour
webext-perms-update-list-intro-with-data-collection = Annulez pour conserver la version et les paramètres actuels, ou mettez à jour pour obtenir la nouvelle version et approuver les changements.
webext-perms-optional-text-with-data-collection = { $extension } demande des paramètres supplémentaires
webext-perms-optional-text-with-data-collection-only = { $extension } demande une collecte de données supplémentaire
webext-site-perms-header-with-gated-perms-midi = Ce module donne à { $hostname } l’accès à vos périphériques MIDI.
webext-site-perms-header-with-gated-perms-midi-sysex = Ce module donne à { $hostname } l’accès à vos périphériques MIDI (avec prise en charge SysEx).
webext-site-perms-header-with-gated-perms-serial = Ce module donne à { $hostname } l’accès à vos périphériques série.
webext-site-perms-description-gated-perms-midi =
    Il s’agit généralement de périphériques externes comme des synthétiseurs audio, mais ils peuvent aussi être intégrés à votre ordinateur.
    
    Les sites web ne sont normalement pas autorisés à accéder aux périphériques MIDI. Un usage inapproprié peut causer des dommages ou compromettre la sécurité.
webext-site-perms-description-gated-perms-webserial =
    Il s’agit de périphériques comme des microcontrôleurs, des imprimantes 3D et d’autres appareils connectés par USB, port série ou Bluetooth.
    
    Vous pourrez choisir les périphériques auxquels le site web peut accéder.
    
    Les sites web ne sont normalement pas autorisés à accéder aux périphériques série. Un usage inapproprié peut causer des dommages ou compromettre la sécurité.
webext-site-perms-header-with-perms = Ajouter { $extension } ? Cette extension accorde les capacités suivantes à { $hostname } :
webext-site-perms-header-unsigned-with-perms = Ajouter { $extension } ? Cette extension n’est pas vérifiée. Les extensions malveillantes peuvent voler vos informations privées ou compromettre votre ordinateur. Ne l’ajoutez que si vous faites confiance à sa source. Cette extension accorde les capacités suivantes à { $hostname } :
webext-site-perms-midi = Accéder aux périphériques MIDI
webext-site-perms-midi-sysex = Accéder aux périphériques MIDI avec prise en charge SysEx
webext-site-perms-serial = Accéder aux périphériques série
webext-colorway-theme-migration-notification-message = <b>Votre thème de coloris a été supprimé.</b> { -brand-shorter-name } a mis à jour sa collection de coloris. Vous trouverez les dernières versions sur le site des modules.
webext-colorway-theme-migration-notification-button = Obtenir les coloris à jour

### en-US

## Headers used in the webextension permissions dialog,
## See https://bug1308309.bmoattachments.org/attachment.cgi?id=8814612
## for an example of the full dialog.
## Note: This string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $extension (String): replaced with the localized name of the extension.

## Headers used in the webextension permissions dialog, inside the content.

##

## Strings for data collection permissions in the permission prompt.

## Headers used in the webextension permissions dialog for synthetic add-ons.
## The part of the string describing what privileges the extension gives should be consistent
## with the value of webext-site-perms-description-gated-perms-{sitePermission}.
## Note, this string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $hostname (String): the hostname of the site the add-on is being installed from.

##

## Headers used in the webextension permissions dialog.
## Note: This string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $extension (String): replaced with the localized name of the extension being installed.
##   $hostname (String): will be replaced by the DNS host name for which a webextension enables permissions.

## These should remain in sync with permissions.NAME.label in sitePermissions.properties

## Colorway theme migration
