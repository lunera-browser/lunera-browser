# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

site-data-settings-window =
    .title = Gérer les cookies et les données de sites
site-data-settings-description = Les sites web suivants conservent des cookies et des données sur votre ordinateur. { -brand-short-name } garde les données des sites à stockage persistant jusqu’à ce que vous les supprimiez, et supprime celles des sites à stockage non persistant quand de l’espace est nécessaire.
site-data-search-textbox =
    .placeholder = Rechercher des sites web
    .accesskey = R
site-data-column-storage =
    .label = Stockage
site-data-column-last-used =
    .label = Dernière utilisation
site-data-local-file-host = (fichier local)
site-data-remove-selected =
    .label = Supprimer la sélection
    .accesskey = S
site-data-settings-dialog =
    .buttonlabelaccept = Enregistrer les changements
    .buttonaccesskeyaccept = E
site-storage-persistent =
    .value = { site-storage-usage.value } (persistant)
site-data-remove-all =
    .label = Tout supprimer
    .accesskey = T
site-data-remove-shown =
    .label = Supprimer tous les éléments affichés
    .accesskey = e
site-data-removing-dialog =
    .title = { site-data-removing-header }
    .buttonlabelaccept = Supprimer
site-data-removing-header = Suppression des cookies et des données de sites
site-data-removing-desc = La suppression des cookies et des données de sites peut vous déconnecter de sites web. Voulez-vous vraiment effectuer ces changements ?
site-data-removing-single-desc = La suppression des cookies et des données de sites peut vous déconnecter de sites web. Voulez-vous vraiment supprimer les cookies et les données de sites de <strong>{ $baseDomain }</strong> ?
site-data-removing-table = Les cookies et les données des sites web suivants seront supprimés

### en-US

## Settings

site-data-column-host =
    .label = Site
site-data-column-cookies =
    .label = Cookies

# Variables:
#   $value (Number) - Value of the unit (for example: 4.6, 500)
#   $unit (String) - Name of the unit (for example: "bytes", "KB")
site-storage-usage =
    .value = { $value } { $unit }

## Removing
