# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logins-page-title-name = Mots de passe
about-logins-login-filter2 =
    .placeholder = Rechercher des mots de passe
    .key = F
create-login-button =
    .title = Ajouter un mot de passe
fxaccounts-sign-in-text = Retrouvez vos mots de passe sur vos autres appareils
fxaccounts-sign-in-sync-button = Se connecter pour synchroniser
fxaccounts-avatar-button =
    .title = Gérer le compte
menu =
    .title = Ouvrir le menu
about-logins-menu-menuitem-import-from-another-browser = Importer depuis un autre navigateur…
about-logins-menu-menuitem-import-from-a-file = Importer depuis un fichier…
about-logins-menu-menuitem-export-logins2 = Exporter les mots de passe…
about-logins-menu-menuitem-remove-all-logins2 = Supprimer tous les mots de passe…
menu-menuitem-preferences =
    { PLATFORM() ->
        [windows] Options
       *[other] Préférences
    }
about-logins-menu-menuitem-help = Aide
login-list =
    .aria-label = Identifiants correspondant à la recherche
login-list-count2 =
    { $count ->
        [one] { $count } mot de passe
       *[other] { $count } mots de passe
    }
login-list-filtered-count2 =
    { $total ->
        [one] { $count } sur { $total } mot de passe
       *[other] { $count } sur { $total } mots de passe
    }
login-list-sort-label-text = Trier par :
login-list-name-option = Nom (A-Z)
login-list-name-reverse-option = Nom (Z-A)
login-list-username-option = Nom d’utilisateur (A-Z)
login-list-username-reverse-option = Nom d’utilisateur (Z-A)
about-logins-login-list-alerts-option = Alertes
login-list-last-changed-option = Dernière modification
login-list-last-used-option = Dernière utilisation
login-list-intro-title2 = Aucun mot de passe enregistré
login-list-intro-description = Lorsque vous enregistrez un mot de passe dans { -brand-product-name }, il apparaît ici.
about-logins-login-list-empty-search-title2 = Aucun mot de passe trouvé
about-logins-login-list-empty-search-description = Aucun résultat ne correspond à votre recherche.
login-list-item-title-new-login2 = Ajouter un mot de passe
login-list-item-subtitle-missing-username = (aucun nom d’utilisateur)
about-logins-list-item-breach-icon =
    .title = Site touché par une fuite de données
about-logins-list-item-vulnerable-password-icon =
    .title = Mot de passe vulnérable
about-logins-list-section-breach = Sites touchés par une fuite
about-logins-list-section-vulnerable = Mots de passe vulnérables
about-logins-list-section-nothing = Aucune alerte
about-logins-list-section-today = Aujourd’hui
about-logins-list-section-yesterday = Hier
about-logins-list-section-week = 7 derniers jours
about-logins-login-intro-heading-message = Conservez vos mots de passe en lieu sûr
login-intro-description2 = Tous les mots de passe enregistrés dans { -brand-product-name } sont chiffrés. De plus, nous surveillons les fuites de données et vous avertissons si vous êtes concerné. <a data-l10n-name="breach-alert-link">En savoir plus</a>
login-intro-instructions-fxa2 = Créez un compte ou connectez-vous sur l’appareil où vos identifiants sont enregistrés.
login-intro-instructions-fxa-settings = Allez dans Paramètres > Synchronisation > Activer la synchronisation… Cochez la case Identifiants et mots de passe.
login-intro-instructions-fxa-passwords-help = Consultez l’<a data-l10n-name="passwords-help-link">assistance sur les mots de passe</a> pour plus d’aide.
about-logins-intro-import3 = Sélectionnez le bouton plus ci-dessus pour ajouter un mot de passe. Vous pouvez aussi <a data-l10n-name="import-browser-link">importer des mots de passe depuis un autre navigateur</a> ou <a data-l10n-name="import-file-link">depuis un fichier</a>.
about-logins-login-item-new-login-title = Ajouter un mot de passe
login-item-edit-button = Modifier
about-logins-login-item-remove-button = Supprimer
login-item-origin-label = Adresse du site web
about-logins-origin-tooltip2 = Saisissez l’adresse complète et vérifiez qu’elle correspond exactement à la page de connexion.
about-logins-edit-password-tooltip = Vérifiez que vous enregistrez le mot de passe actuel de ce site. Le modifier ici ne le change pas sur { $webTitle }.
about-logins-add-password-tooltip = Vérifiez que vous enregistrez le mot de passe actuel de ce site.
login-item-username-label = Nom d’utilisateur
about-logins-login-item-username =
    .placeholder = (aucun nom d’utilisateur)
login-item-copy-username-button-text = Copier
login-item-copied-username-button-text = Copié
login-item-password-label = Mot de passe
login-item-password-reveal-checkbox =
    .aria-label = Afficher le mot de passe
login-item-password-conceal-checkbox =
    .aria-label = Masquer le mot de passe
login-item-copy-password-button-text = Copier
login-item-copied-password-button-text = Copié
about-logins-login-item-save-changes-button = Enregistrer
login-item-save-new-button = Enregistrer
login-item-cancel-button = Annuler
login-item-timeline-action-created = Création
login-item-timeline-action-updated = Mise à jour
login-item-timeline-action-used = Utilisation
about-logins-os-auth-dialog-caption = { -brand-full-name }
about-logins-os-auth-dialog-message =
    { PLATFORM() ->
        [macos] modifier les paramètres des mots de passe
       *[other] { -brand-short-name } tente de modifier les paramètres des mots de passe. Utilisez l’authentification de votre appareil pour l’autoriser.
    }
about-logins-edit-login-os-auth-dialog-message2-win = Pour modifier votre mot de passe, saisissez vos identifiants de connexion Windows. Cela contribue à protéger la sécurité de vos comptes.
about-logins-edit-login-os-auth-dialog-message2-macosx = modifier le mot de passe enregistré
about-logins-reveal-password-os-auth-dialog-message-win = Pour afficher votre mot de passe, saisissez vos identifiants de connexion Windows. Cela contribue à protéger la sécurité de vos comptes.
about-logins-reveal-password-os-auth-dialog-message-macosx = afficher le mot de passe enregistré
about-logins-copy-password-os-auth-dialog-message-win = Pour copier votre mot de passe, saisissez vos identifiants de connexion Windows. Cela contribue à protéger la sécurité de vos comptes.
about-logins-copy-password-os-auth-dialog-message-macosx = copier le mot de passe enregistré
about-logins-export-password-os-auth-dialog-message2-win = Pour exporter vos mots de passe, saisissez vos identifiants de connexion Windows. Cela contribue à protéger la sécurité de vos comptes.
about-logins-export-password-os-auth-dialog-message2-macosx = exporter les mots de passe enregistrés
about-logins-primary-password-notification-message = Veuillez saisir votre mot de passe principal pour voir les identifiants et mots de passe enregistrés
master-password-reload-button =
    .label = Se connecter
    .accesskey = S
confirmation-dialog-cancel-button = Annuler
confirmation-dialog-dismiss-button =
    .title = Annuler
about-logins-confirm-delete-dialog-title = Supprimer le mot de passe ?
about-logins-confirm-delete-dialog-message = Cette action est irréversible.
about-logins-confirm-remove-dialog-confirm-button = Supprimer
about-logins-confirm-remove-all-dialog-confirm-button-label =
    { $count ->
        [1] Supprimer
       *[other] Tout supprimer
    }
about-logins-confirm-remove-all-dialog-checkbox-label2 =
    { $count ->
        [1] Oui, supprimer le mot de passe
       *[other] Oui, supprimer les mots de passe
    }
about-logins-confirm-remove-all-dialog-title2 =
    { $count ->
        [one] Supprimer { $count } mot de passe ?
       *[other] Supprimer les { $count } mots de passe ?
    }
about-logins-confirm-remove-all-dialog-message2 =
    { $count ->
        [1] Le mot de passe enregistré dans { -brand-short-name } et les alertes de fuite seront supprimés. Cette action est irréversible.
       *[other] Les mots de passe enregistrés dans { -brand-short-name } et les alertes de fuite seront supprimés. Cette action est irréversible.
    }
about-logins-confirm-remove-all-sync-dialog-title2 =
    { $count ->
        [one] Supprimer { $count } mot de passe de tous les appareils ?
       *[other] Supprimer les { $count } mots de passe de tous les appareils ?
    }
about-logins-confirm-remove-all-sync-dialog-message3 =
    { $count ->
        [1] Le mot de passe enregistré dans { -brand-short-name } sera supprimé de tous vos appareils synchronisés. Les alertes de fuite affichées ici seront aussi supprimées. Cette action est irréversible.
       *[other] Tous les mots de passe enregistrés dans { -brand-short-name } seront supprimés de tous vos appareils synchronisés. Les alertes de fuite affichées ici seront aussi supprimées. Cette action est irréversible.
    }
about-logins-confirm-export-dialog-title2 = À propos de l’exportation des mots de passe
about-logins-confirm-export-dialog-message2 =
    Lors de l’exportation, vos mots de passe sont enregistrés dans un fichier au texte lisible.
    Après utilisation, nous vous recommandons de supprimer ce fichier pour que les autres personnes utilisant cet appareil ne puissent pas voir vos mots de passe.
about-logins-confirm-export-dialog-confirm-button2 = Poursuivre l’exportation
about-logins-alert-import-message = Voir le résumé détaillé de l’importation
confirm-discard-changes-dialog-title = Abandonner les modifications non enregistrées ?
confirm-discard-changes-dialog-message = Toutes les modifications non enregistrées seront perdues.
confirm-discard-changes-dialog-confirm-button = Abandonner
about-logins-breach-alert-title = Fuite de données sur le site
breach-alert-text = Des mots de passe ont fuité ou ont été volés sur ce site depuis la dernière mise à jour de vos identifiants. Changez de mot de passe pour protéger votre compte.
about-logins-breach-alert-date = Cette fuite a eu lieu le { DATETIME($date, day: "numeric", month: "long", year: "numeric") }
about-logins-breach-alert-link = Aller sur { $hostname }
about-logins-vulnerable-alert-title = Mot de passe vulnérable
about-logins-vulnerable-alert-text2 = Ce mot de passe a été utilisé sur un autre compte probablement touché par une fuite de données. Réutiliser des identifiants met tous vos comptes en danger. Changez ce mot de passe.
about-logins-vulnerable-alert-link = Aller sur { $hostname }
about-logins-vulnerable-alert-learn-more-link = En savoir plus
about-logins-error-message-duplicate-login-with-link = Une entrée avec ce nom d’utilisateur existe déjà pour { $loginTitle }. <a data-l10n-name="duplicate-link">Aller à l’entrée existante ?</a>
about-logins-error-message-default = Une erreur s’est produite lors de l’enregistrement de ce mot de passe.
about-logins-export-file-picker-title2 = Exporter les mots de passe de { -brand-short-name }
about-logins-export-file-picker-default-filename2 = mots-de-passe.csv
about-logins-export-file-picker-export-button = Exporter
about-logins-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Document CSV
       *[other] Fichier CSV
    }
about-logins-import-file-picker-title2 = Importer des mots de passe dans { -brand-short-name }
about-logins-import-file-picker-import-button = Importer
about-logins-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Document CSV
       *[other] Fichier CSV
    }
about-logins-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] Document TSV
       *[other] Fichier TSV
    }
about-logins-import-dialog-title = Importation terminée
about-logins-import-dialog-items-added2 =
    { $count ->
       *[other] <span>Nouveaux mots de passe ajoutés :</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-modified2 =
    { $count ->
       *[other] <span>Entrées existantes mises à jour :</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-no-change2 =
    { $count ->
       *[other] <span>Entrées en double trouvées :</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(non importées)</span>
    }
about-logins-import-dialog-items-error =
    { $count ->
       *[other] <span>Erreurs :</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(non importées)</span>
    }
about-logins-import-dialog-done = Terminé
about-logins-import-dialog-error-title = Erreur d’importation
about-logins-import-dialog-error-conflicting-values-title = Plusieurs valeurs contradictoires pour un identifiant
about-logins-import-dialog-error-conflicting-values-description = Par exemple : plusieurs noms d’utilisateur, mots de passe, URL, etc. pour un même identifiant.
about-logins-import-dialog-error-file-format-title = Problème de format de fichier
about-logins-import-dialog-error-file-format-description = En-têtes de colonnes incorrects ou manquants. Vérifiez que le fichier contient des colonnes pour le nom d’utilisateur, le mot de passe et l’URL.
about-logins-import-dialog-error-file-permission-title = Impossible de lire le fichier
about-logins-import-dialog-error-file-permission-description = { -brand-short-name } n’a pas l’autorisation de lire le fichier. Essayez de modifier les permissions du fichier.
about-logins-import-dialog-error-unable-to-read-title = Impossible d’analyser le fichier
about-logins-import-dialog-error-unable-to-read-description = Vérifiez que vous avez sélectionné un fichier CSV ou TSV.
about-logins-import-dialog-error-no-logins-imported = Aucun identifiant n’a été importé
about-logins-import-dialog-error-learn-more = En savoir plus
about-logins-import-dialog-error-try-import-again = Réessayer l’importation…
about-logins-import-dialog-error-cancel = Annuler
about-logins-import-report-title = Résumé de l’importation
about-logins-import-report-description2 = Mots de passe importés dans { -brand-short-name }.
about-logins-import-report-row-index = Ligne { $number }
about-logins-import-report-row-description-no-change2 = Doublon : identique à une entrée existante
about-logins-import-report-row-description-modified2 = Entrée existante mise à jour
about-logins-import-report-row-description-added2 = Nouveau mot de passe ajouté
about-logins-import-report-row-description-error = Erreur : champ manquant
about-logins-import-report-row-description-error-multiple-values = Erreur : plusieurs valeurs pour { $field }
about-logins-import-report-row-description-error-missing-field = Erreur : { $field } manquant
about-logins-import-report-added2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Nouveaux mots de passe ajoutés</div>
    }
about-logins-import-report-modified2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Entrées existantes mises à jour</div>
    }
about-logins-import-report-no-change2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Entrées en double</div> <div data-l10n-name="not-imported">(non importées)</div>
    }
about-logins-import-report-error =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Erreurs</div> <div data-l10n-name="not-imported">(non importées)</div>
    }
about-logins-import-report-page-title = Rapport d’importation

### en-US

# NOTE: New strings should use the about-logins- prefix.

## The ⋯ menu that is in the top corner of the page

## Login List

## Introduction screen

## Login

login-item-origin =
  .placeholder = https://www.example.com

## The date is displayed in a timeline showing the password evolution.
## A label is displayed under the date to describe the type of change.
## (e.g. updated, created, etc.)

# Variables
#   $datetime (date) - Event date
login-item-timeline-point-date = { DATETIME($datetime, day: "numeric", month: "short", year: "numeric") }

## OS Authentication dialog

## The macOS strings are preceded by the operating system with "Firefox is trying to "
## and includes subtitle of "Enter password for the user "xxx" to allow this." These
## notes are only valid for English. Please test in your respected locale.

## Primary Password notification

## Dialogs

## Variables
##   $count (number) - Number of items

##

## Breach Alert notification

## Vulnerable Password notification

## Error Messages

## Login Export Dialog

## Login Import Dialog

##
## Variables:
##  $count (number) - The number of affected elements

##
## Variables:
##  $field (String) - The name of the field from the CSV file for example url, username or password

##
## Variables:
##  $count (number) - The number of affected elements

## Logins import report page
