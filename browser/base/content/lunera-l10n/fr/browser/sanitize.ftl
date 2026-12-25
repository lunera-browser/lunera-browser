# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

sanitize-prefs2 =
    .title = Paramètres d’effacement de l’historique
    .style = min-width: 34em
sanitize-dialog-title2 =
    .title = Effacer les données de navigation et les cookies
    .style = min-width: 34em
sanitize-dialog-title =
    .title = Effacer l’historique récent
    .style = min-width: 34em
sanitize-dialog-title-everything =
    .title = Effacer tout l’historique
    .style = min-width: 34em
clear-data-settings-label = À la fermeture, { -brand-short-name } doit effacer automatiquement
sanitize-on-shutdown-description = Effacer automatiquement tous les éléments cochés à la fermeture de { -brand-short-name }.
clear-time-duration-prefix =
    .value = Intervalle à effacer :{ " " }
    .accesskey = I
clear-time-duration-prefix2 =
    .value = Quand :
    .accesskey = Q
clear-time-duration-value-last-hour =
    .label = Dernière heure
clear-time-duration-value-last-2-hours =
    .label = Deux dernières heures
clear-time-duration-value-last-4-hours =
    .label = Quatre dernières heures
clear-time-duration-value-since-midnight =
    .label = Depuis { $midnightTime }
clear-time-duration-value-today =
    .label = Aujourd’hui
clear-time-duration-value-everything =
    .label = Tout
history-section-label = Historique
item-history-and-downloads =
    .label = Historique de navigation et des téléchargements
    .accesskey = H
item-history-and-downloads-description2 = Efface l’historique des sites et des téléchargements
item-cookies =
    .label = Cookies
    .accesskey = C
item-cookies-site-data-with-size =
    .label = Cookies et données de sites ({ $amount } { $unit })
    .accesskey = e
item-cookies-site-data =
    .label = Cookies et données de sites
    .accesskey = e
item-cookies-site-data-description = Peut vous déconnecter de sites ou vider vos paniers d’achat
item-active-logins =
    .label = Connexions actives
    .accesskey = x
item-cache =
    .label = Cache
    .accesskey = a
item-cached-content-with-size =
    .label = Fichiers et pages temporaires en cache ({ $amount } { $unit })
    .accesskey = F
item-cached-content =
    .label = Fichiers et pages temporaires en cache
    .accesskey = F
item-cached-content-description = Efface les éléments qui accélèrent le chargement des sites
item-form-search-history =
    .label = Historique des formulaires et des recherches
    .accesskey = r
item-site-prefs =
    .label = Paramètres de sites
    .accesskey = s
item-formdata-prefs =
    .label = Données de formulaires enregistrées
    .accesskey = D
item-formdata-description = Efface les noms, adresses e-mail et autres éléments saisis dans les formulaires
item-site-prefs-description = Rétablit les paramètres d’origine de vos permissions et préférences de sites
data-section-label = Données
item-site-settings =
    .label = Paramètres de sites
    .accesskey = s
item-offline-apps =
    .label = Données de sites web hors connexion
    .accesskey = o
sanitize-everything-undo-warning = Cette action est irréversible.
sanitize-button-ok =
    .label = Effacer maintenant
sanitize-button-ok2 =
    .label = Effacer
sanitize-button-ok-on-shutdown =
    .label = Enregistrer les changements
sanitize-button-clearing =
    .label = Effacement
sanitize-everything-warning = Tout l’historique sera effacé.
sanitize-selected-warning = Tous les éléments sélectionnés seront effacés.
sanitize-calculating-size = Calcul…

### en-US

sanitize-prefs-style =
    .style = width: 17em

## clear-time-duration-prefix is followed by a dropdown list, with
## values localized using clear-time-duration-value-* messages.
## clear-time-duration-suffix is left empty in English, but can be
## used in other languages to change the structure of the message.
##
## This results in English:
## Time range to clear: (Last Hour, Today, etc.)

clear-time-duration-suffix =
    .value = { "" }

## These strings are used as section comments and checkboxes
## to select the items to remove

window-close =
    .key = w
