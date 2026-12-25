# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

downloads-window =
    .title = Téléchargements
downloads-panel =
    .aria-label = Téléchargements
downloads-cmd-pause =
    .label = Suspendre
downloads-cmd-resume =
    .label = Reprendre
downloads-cmd-cancel =
    .tooltiptext = Annuler
downloads-cmd-cancel-panel =
    .aria-label = Annuler
downloads-cmd-show-menuitem-2 =
    .label = Afficher dans le dossier
downloads-cmd-use-system-default =
    .label = Ouvrir avec l’application du système
downloads-cmd-use-system-default-named =
    .label = Ouvrir avec { $handler }
downloads-cmd-always-use-system-default =
    .label = Toujours ouvrir avec l’application du système
downloads-cmd-always-use-system-default-named =
    .label = Toujours ouvrir avec { $handler }
downloads-cmd-always-open-similar-files =
    .label = Toujours ouvrir les fichiers similaires
downloads-cmd-show-button-2 =
    .tooltiptext = Afficher dans le dossier
downloads-cmd-show-panel-2 =
    .aria-label = Afficher dans le dossier
downloads-cmd-show-description-2 =
    .value = Afficher dans le dossier
downloads-cmd-retry =
    .tooltiptext = Réessayer
downloads-cmd-retry-panel =
    .aria-label = Réessayer
downloads-cmd-go-to-download-page =
    .label = Ouvrir la page de téléchargement
downloads-cmd-copy-download-link =
    .label = Copier le lien de téléchargement
downloads-cmd-remove-from-history =
    .label = Supprimer de l’historique
downloads-cmd-clear-list =
    .label = Vider la liste
downloads-cmd-clear-downloads =
    .label = Vider les téléchargements
downloads-cmd-delete-file =
    .label = Supprimer
downloads-cmd-unblock =
    .label = Autoriser le téléchargement
downloads-cmd-remove-file =
    .tooltiptext = Supprimer le fichier
downloads-cmd-remove-file-panel =
    .aria-label = Supprimer le fichier
downloads-cmd-choose-unblock =
    .tooltiptext = Supprimer le fichier ou autoriser le téléchargement
downloads-cmd-choose-unblock-panel =
    .aria-label = Supprimer le fichier ou autoriser le téléchargement
downloads-cmd-choose-open =
    .tooltiptext = Ouvrir ou supprimer le fichier
downloads-cmd-choose-open-panel =
    .aria-label = Ouvrir ou supprimer le fichier
downloads-show-more-information =
    .value = Afficher plus d’informations
downloads-open-file =
    .value = Ouvrir le fichier
downloading-file-opens-in-hours-and-minutes-2 =
    .value = Ouverture dans { $hours } h { $minutes } min…
downloading-file-opens-in-minutes-2 =
    .value = Ouverture dans { $minutes } min…
downloading-file-opens-in-minutes-and-seconds-2 =
    .value = Ouverture dans { $minutes } min { $seconds } s…
downloading-file-opens-in-seconds-2 =
    .value = Ouverture dans { $seconds } s…
downloading-file-opens-in-some-time-2 =
    .value = Ouverture une fois terminé…
downloading-file-click-to-open =
    .value = Ouvrir une fois terminé
downloads-retry-download =
    .value = Relancer le téléchargement
downloads-cancel-download =
    .value = Annuler le téléchargement
downloads-history =
    .label = Afficher tous les téléchargements
downloads-details =
    .title = Détails du téléchargement
downloads-private-browsing-details =
    .title = Les fichiers restent sur votre appareil
downloads-private-browsing-message = Toute personne utilisant cet appareil peut voir les téléchargements, même après la fermeture de toutes les fenêtres privées.
downloads-private-browsing-delete-button =
    .label = Supprimer les fichiers automatiquement
    .accesskey = S
downloads-private-browsing-accept-button =
    .label = J’ai compris
    .accesskey = J
downloads-files-not-downloaded =
    { $num ->
        [one] Fichier non téléchargé.
       *[other] { $num } fichiers non téléchargés.
    }
downloads-blocked-from-url = Téléchargements bloqués depuis { $url }.
downloads-blocked-download-detailed-info = { $url } a tenté de télécharger automatiquement plusieurs fichiers. Le site est peut-être défaillant ou essaie d’enregistrer des fichiers indésirables sur votre appareil.
downloads-clear-downloads-button =
    .label = Vider les téléchargements
    .tooltiptext = Efface les téléchargements terminés, annulés et échoués
downloads-list-empty =
    .value = Aucun téléchargement.
downloads-panel-empty =
    .value = Aucun téléchargement pour cette session.
downloads-more-downloading = { $count } autres téléchargements en cours
downloads-error-alert-title = Erreur de téléchargement
downloads-error-blocked-by = Impossible d’enregistrer le téléchargement, car il est bloqué par { $extension }.
downloads-error-extension = Impossible d’enregistrer le téléchargement, car il est bloqué par une extension.
downloads-error-generic =
    Impossible d’enregistrer le téléchargement, car une erreur inconnue s’est produite.
    
    Veuillez réessayer.

### en-US

## The title and aria-label attributes are used by screen readers to describe
## the Downloads Panel.

##

# The style attribute has the width of the Downloads Panel expressed using
# a CSS unit. The longest labels that should fit are usually those of
# in-progress and blocked downloads.
downloads-panel-items =
  .style = width: 35em

## Displayed in the downloads context menu for files that can be opened.
## Variables:
##   $handler (String) - The name of the mime type's default file handler.
##   Example: "Notepad", "Acrobat Reader DC", "7-Zip File Manager"

##

## Displayed when the user clicked on a download in process. Indicates that the
## downloading file will be opened after certain amount of time using an app
## available in the system.
## Variables:
##   $hours (number) - Amount of hours left till the file opens.
##   $seconds (number) - Amount of seconds left till the file opens.
##   $minutes (number) - Amount of minutes till the file opens.

##

## These strings are displayed in the private browsing view of the downloads panel

## Displayed when a site attempts to automatically download many files.
## Variables:
##   $num (number) - Number of blocked downloads.
##   $url (string) - The url of the suspicious site, stripped of http, https and www prefix.

##

## Download errors
