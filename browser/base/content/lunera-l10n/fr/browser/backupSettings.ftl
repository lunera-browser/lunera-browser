# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

backup-folder-name = Restauration de { -brand-product-name }
backup-file-name = { -brand-product-name }Sauvegarde
settings-data-backup-header2 =
    .label = Sauvegarde
    .description = Protégez automatiquement vos marque-pages, votre historique et d’autres données.
settings-data-backup-toggle = Gérer la sauvegarde
settings-data-backup-toggle-on2 =
    .label = Activer la sauvegarde
settings-data-backup-toggle-off2 =
    .label = Désactiver la sauvegarde
settings-data-backup-trigger-button = Sauvegarder maintenant
settings-data-backup-in-progress-button = Sauvegarde en cours…
settings-data-backup-in-progress-message =
    .message = Sauvegarde en cours…
settings-data-backup-last-backup-date = Dernière sauvegarde : { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-scheduled-backups-on2 =
    .label = La sauvegarde est activée
settings-data-backup-scheduled-backups-off2 =
    .label = La sauvegarde est désactivée
settings-data-backup-last-backup-location2 =
    .label = Emplacement de la sauvegarde
settings-data-backup-last-backup-location-show-in-folder = Afficher dans le dossier
settings-data-backup-last-backup-location-edit = Modifier…
settings-data-create-backup-error = Une erreur s’est produite lors de la création de la sauvegarde le { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-last-backup-filename = Nom du fichier : { $fileName }
settings-data-backup-restore-scheduled-on =
    .label = Restaurer vos données
    .description = Récupérez vos données { -brand-product-name } telles qu’à la dernière sauvegarde.
settings-data-backup-restore-scheduled-off =
    .label = Restaurer vos données
    .description = Utilisez une sauvegarde { -brand-product-name } d’un autre appareil pour restaurer vos données.
settings-sensitive-data =
    .label = Données sensibles
settings-sensitive-data-encryption-description = Sauvegardez vos mots de passe et moyens de paiement, et protégez toutes vos données grâce au chiffrement.
settings-data-toggle-encryption-label2 =
    .label = Sauvegarder vos données sensibles
    .description = Sauvegardez vos mots de passe et moyens de paiement, et protégez toutes vos données grâce au chiffrement.
settings-data-toggle-encryption-support-link = En savoir plus
settings-data-change-password2 =
    .label = Changer le mot de passe
turn-on-scheduled-backups-header = Activer la sauvegarde
turn-on-scheduled-backups-description = { -brand-short-name } créera un instantané de vos données toutes les 24 heures. Vous pourrez le restaurer en cas de problème ou sur un nouvel appareil.
turn-on-scheduled-backups-support-link = Qu’est-ce qui sera sauvegardé ?
turn-on-scheduled-backups-location-label = Emplacement
turn-on-scheduled-backups-location-default-folder =
    .value = { $recommendedFolder } (recommandé)
turn-on-scheduled-backups-location-choose-button =
    { PLATFORM() ->
        [macos] Choisir…
       *[other] Parcourir…
    }
turn-on-scheduled-backups-encryption-label = Sauvegarder vos données sensibles
turn-on-scheduled-backups-encryption-create-password-label = Mot de passe
turn-on-scheduled-backups-encryption-repeat-password-label = Répéter le mot de passe
turn-on-scheduled-backups-cancel-button = Annuler
turn-on-scheduled-backups-confirm-button = Activer la sauvegarde
turn-on-scheduled-backups-error-file-system = Le dossier de sauvegarde sélectionné pose problème. Choisissez-en un autre et réessayez.
backup-error-file-system = Le dossier de sauvegarde sélectionné a posé problème lors de la sauvegarde de { -brand-short-name }.
turn-off-scheduled-backups-header = Désactiver la sauvegarde ?
turn-off-scheduled-backups-description = Toutes vos données de sauvegarde seront aussi supprimées. Cette action est irréversible.
turn-off-scheduled-backups-support-link = En savoir plus
turn-off-scheduled-backups-cancel-button = Annuler
turn-off-scheduled-backups-confirm-button = Désactiver et supprimer la sauvegarde
restore-from-backup-header = Restaurer vos données
restore-from-backup-support-link1 = Qu’est-ce qui sera restauré ?
restore-from-backup-filepicker-label = Fichier de sauvegarde
restore-from-backup-filepicker-title = Choisir un fichier de sauvegarde :
restore-from-backup-file-choose-button =
    { PLATFORM() ->
        [macos] Choisir…
       *[other] Parcourir…
    }
restore-from-backup-password-label = Mot de passe
restore-from-backup-password-description = Il déverrouille votre sauvegarde chiffrée.
restore-from-backup-cancel-button = Annuler
restore-from-backup-confirm-button = Restaurer et redémarrer
restore-from-backup-restoring-button = Restauration…
restore-from-backup-type-group-label =
    .label = Remplacer le profil actuel ?
restore-from-backup-type-replace =
    .label = Remplacer toutes les données par cette sauvegarde
restore-from-backup-type-add =
    .label = Conserver les données et créer un nouveau profil
restore-from-backup-profiles-disabled-message = Toutes vos données { -brand-short-name } actuelles seront remplacées par votre sauvegarde.
backup-service-error-incorrect-password = Mot de passe incorrect. <a data-l10n-name="incorrect-password-support-link">Le problème persiste ?</a>
backup-service-error-corrupt-file =
    .heading = Ce fichier ne fonctionne pas
    .message = Votre fichier de sauvegarde pose problème. Choisissez un autre fichier et réessayez.
backup-service-error-unsupported-version =
    .heading = Ce fichier ne fonctionne pas
    .message = Le fichier choisi n’est pas compatible avec cette version de { -brand-short-name }. Choisissez un autre fichier et réessayez.
backup-service-error-unsupported-application =
    .heading = Ce fichier ne fonctionne pas
    .message = Le fichier choisi n’a pas été créé par { -brand-short-name }. Choisissez un autre fichier et réessayez.
backup-service-error-recovery-failed =
    .heading = { -brand-short-name } n’a pas pu restaurer
    .message = Redémarrez { -brand-short-name } et réessayez de restaurer votre sauvegarde.
backup-service-error-went-wrong2 =
    .heading = Un problème est survenu lors de la sauvegarde.
    .message = Réessayez dans quelques minutes.
enable-backup-encryption-header = Sauvegarder vos données sensibles
enable-backup-encryption-support-link = En savoir plus
enable-backup-encryption-create-password-label = Mot de passe
enable-backup-encryption-repeat-password-label = Répéter le mot de passe
enable-backup-encryption-cancel-button = Annuler
enable-backup-encryption-confirm-button = Enregistrer
change-backup-encryption-header = Changer le mot de passe de sauvegarde
password-rules-header = Exigences pour le mot de passe
password-rules-length-description = Au moins 8 caractères
password-rules-email-description = Différent de votre adresse e-mail
password-rules-disclaimer = Restez prudent : ne réutilisez pas vos mots de passe. Voir nos conseils pour <a data-l10n-name="password-support-link">créer des mots de passe robustes</a>.
password-validity-has-email = Ne peut pas être une adresse e-mail
password-validity-do-not-match = Les mots de passe ne correspondent pas
password-rules-a11y-success =
    .alt = Réussite
password-rules-a11y-warning =
    .alt = Avertissement
disable-backup-encryption-header = Retirer la protection par mot de passe
disable-backup-encryption-description2 = Vos mots de passe et moyens de paiement enregistrés ne seront également plus sauvegardés.
disable-backup-encryption-support-link = Qu’est-ce qui sera sauvegardé ?
disable-backup-encryption-cancel-button = Annuler
disable-backup-encryption-confirm-button = Retirer le mot de passe
backup-error-password-requirements = Votre mot de passe ne respecte pas les exigences. Veuillez en essayer un autre.
backup-error-retry = Une erreur s’est produite. Veuillez réessayer.
backup-file-header = { -brand-short-name } est prêt à être restauré
backup-file-title = Restaurer { -brand-short-name }
backup-file-intro = Reprenez votre navigation et récupérez vos marque-pages, votre historique et d’autres données. <a data-l10n-name="backup-file-support-link">En savoir plus</a>
backup-file-path-label = Fichier de sauvegarde :
backup-file-encryption-state-label = Chiffré :
backup-file-encryption-state-value-encrypted = Oui
backup-file-encryption-state-value-not-encrypted = Non
backup-file-creation-device-label = Appareil :
backup-file-creation-date-label = Créé le :
backup-file-creation-date-value = { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
backup-file-how-to-restore-header = Comment restaurer :
backup-file-moz-browser-restore-step-1 = Ouvrez le menu de l’application ☰ et allez dans Paramètres > Synchronisation
backup-file-moz-browser-restore-step-2-1 = Cliquez sur « Restaurer vos données » et sélectionnez ce fichier
backup-file-moz-browser-restore-step-3 = Redémarrez { -brand-short-name } lorsque cela vous est demandé
backup-file-other-browser-restore-step-1 = Téléchargez et installez { -brand-short-name }
backup-file-download-moz-browser-button = Télécharger
backup-file-other-browser-restore-step-2 = Lancez { -brand-short-name }, ouvrez le menu de l’application ☰ et allez dans Paramètres > Synchronisation
backup-file-other-browser-restore-step-3-1 = Cliquez sur « Restaurer vos données » et sélectionnez ce fichier
backup-file-other-browser-restore-step-4 = Redémarrez { -brand-short-name } lorsque cela vous est demandé
other-backup-files-founds =
    { $numberOfOtherBackupsFound ->
        [one] <b>Remarque :</b> { $numberOfOtherBackupsFound } autre fichier de sauvegarde trouvé
       *[other] <b>Remarque :</b> { $numberOfOtherBackupsFound } autres fichiers de sauvegarde trouvés
    }
backup-file-creation-metadata2 = <b>{ $profileName }</b> créé le { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } sur { $machineName }
backup-restored-profile-name = Restauré depuis { $deviceName } le { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } à { DATETIME($date, hour: "2-digit", minute: "2-digit") }
backup-file-restore-file-validation-error = Ce fichier ne fonctionne pas. Essayez-en un autre. <a data-l10n-name="restore-problems">Le problème persiste ?</a>
restore-from-backup-filepicker-input =
    .placeholder = Aucun fichier sélectionné

### en-US

## These strings are displayed in a modal when users want to turn on scheduled backups.

## These strings are displayed in a modal when users want to turn off scheduled backups.

## These strings are displayed in a modal when users want restore from a backup.

## These strings are displayed in a small error message bar in the settings
## menu if there was an error when trying to restore a backed up profile

## These strings are displayed in a modal when users want to enable encryption or change the password for an existing backup.

## These strings are displayed in a tooltip showing what requirements are met while creating a password.

## These strings are only used for assistive technologies, like screen readers, in the password requirements tooltip.

## These strings are displayed in a modal when users want to disable encryption for an existing backup.

## These strings are used to tell users when errors occur when using
## the backup system

## These strings are inserted into the generated single-file backup archive.
## The single-file backup archive is a specially-crafted, static HTML file
## that is placed within a user specified directory (the Documents folder by
## default) within a folder labelled with the "backup-folder-name" string.

## These strings are used in the about:restore and about:welcome pages
## These pages guide the user on browser startup to help them restore a backup
## if they have one on their file system.
