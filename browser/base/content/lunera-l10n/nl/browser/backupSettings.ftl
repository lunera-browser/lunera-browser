# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

backup-folder-name = { -brand-product-name } herstellen
backup-file-name = { -brand-product-name }Back-up
settings-data-backup-header2 =
    .label = Back-up
    .description = Je bladwijzers, geschiedenis en andere gegevens automatisch beschermen.
settings-data-backup-toggle = Back-up beheren
settings-data-backup-toggle-on2 =
    .label = Back-up inschakelen
settings-data-backup-toggle-off2 =
    .label = Back-up uitschakelen
settings-data-backup-trigger-button = Nu een back-up maken
settings-data-backup-in-progress-button = Back-up wordt gemaakt…
settings-data-backup-in-progress-message =
    .message = Back-up wordt gemaakt…
settings-data-backup-last-backup-date = Laatste back-up: { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-scheduled-backups-on2 =
    .label = Back-up staat AAN
settings-data-backup-scheduled-backups-off2 =
    .label = Back-up staat UIT
settings-data-backup-last-backup-location2 =
    .label = Back-uplocatie
settings-data-backup-last-backup-location-show-in-folder = In map tonen
settings-data-backup-last-backup-location-edit = Bewerken…
settings-data-create-backup-error = Er is een fout opgetreden bij het maken van je back-up op { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-last-backup-filename = Bestandsnaam: { $fileName }
settings-data-backup-restore-scheduled-on =
    .label = Je gegevens herstellen
    .description = Haal je { -brand-product-name }-gegevens terug van de laatste keer dat er een back-up van is gemaakt.
settings-data-backup-restore-scheduled-off =
    .label = Je gegevens herstellen
    .description = Gebruik een back-up van { -brand-product-name } van een ander apparaat om je gegevens te herstellen.
settings-sensitive-data =
    .label = Gevoelige gegevens
settings-sensitive-data-encryption-description = Maak een back-up van je wachtwoorden en betaalmethoden en houd al je gegevens veilig met versleuteling.
settings-data-toggle-encryption-label2 =
    .label = Een back-up van je gevoelige gegevens maken
    .description = Maak een back-up van je wachtwoorden en betaalmethoden en houd al je gegevens veilig met versleuteling.
settings-data-toggle-encryption-support-link = Meer info
settings-data-change-password2 =
    .label = Wachtwoord wijzigen
turn-on-scheduled-backups-header = Back-up inschakelen
turn-on-scheduled-backups-description = { -brand-short-name } maakt elke 24 uur een momentopname van je gegevens. Je kunt deze herstellen als er een probleem is of als je een nieuw apparaat krijgt.
turn-on-scheduled-backups-support-link = Waarvan wordt een back-up gemaakt?
turn-on-scheduled-backups-location-label = Locatie
turn-on-scheduled-backups-location-default-folder =
    .value = { $recommendedFolder } (aanbevolen)
turn-on-scheduled-backups-location-choose-button =
    { PLATFORM() ->
        [macos] Kiezen…
       *[other] Bladeren…
    }
turn-on-scheduled-backups-encryption-label = Een back-up van je gevoelige gegevens maken
turn-on-scheduled-backups-encryption-create-password-label = Wachtwoord
turn-on-scheduled-backups-encryption-repeat-password-label = Wachtwoord herhalen
turn-on-scheduled-backups-cancel-button = Annuleren
turn-on-scheduled-backups-confirm-button = Back-up inschakelen
turn-on-scheduled-backups-error-file-system = Er was een probleem met de geselecteerde back-upmap. Kies een andere map en probeer het opnieuw.
backup-error-file-system = Er was een probleem met de geselecteerde back-upmap tijdens het maken van een back-up van { -brand-short-name }.
turn-off-scheduled-backups-header = Back-up uitschakelen?
turn-off-scheduled-backups-description = Hiermee worden ook al je back-upgegevens verwijderd. Dit kan niet ongedaan worden gemaakt.
turn-off-scheduled-backups-support-link = Meer info
turn-off-scheduled-backups-cancel-button = Annuleren
turn-off-scheduled-backups-confirm-button = Uitschakelen en back-up verwijderen
restore-from-backup-header = Je gegevens herstellen
restore-from-backup-support-link1 = Wat wordt er hersteld?
restore-from-backup-filepicker-label = Back-upbestand
restore-from-backup-filepicker-title = Back-upbestand kiezen:
restore-from-backup-file-choose-button =
    { PLATFORM() ->
        [macos] Kiezen…
       *[other] Bladeren…
    }
restore-from-backup-password-label = Wachtwoord
restore-from-backup-password-description = Hiermee wordt je versleutelde back-up ontgrendeld.
restore-from-backup-cancel-button = Annuleren
restore-from-backup-confirm-button = Herstellen en herstarten
restore-from-backup-restoring-button = Herstellen…
restore-from-backup-type-group-label =
    .label = Huidig profiel vervangen?
restore-from-backup-type-replace =
    .label = Alle gegevens vervangen door deze back-up
restore-from-backup-type-add =
    .label = Gegevens behouden en nieuw profiel maken
restore-from-backup-profiles-disabled-message = Hiermee worden al je huidige gegevens van { -brand-short-name } vervangen door je back-up.
backup-service-error-incorrect-password = Onjuist wachtwoord. <a data-l10n-name="incorrect-password-support-link">Nog steeds problemen?</a>
backup-service-error-corrupt-file =
    .heading = Dit bestand werkt niet
    .message = Er was een probleem met je back-upbestand. Kies een ander bestand en probeer het opnieuw.
backup-service-error-unsupported-version =
    .heading = Dit bestand werkt niet
    .message = Het gekozen bestand is niet compatibel met deze versie van { -brand-short-name }. Kies een ander bestand en probeer het opnieuw.
backup-service-error-unsupported-application =
    .heading = Dit bestand werkt niet
    .message = Het gekozen bestand is niet door { -brand-short-name } gemaakt. Kies een ander bestand en probeer het opnieuw.
backup-service-error-recovery-failed =
    .heading = { -brand-short-name } kon niet herstellen
    .message = Herstart { -brand-short-name } en probeer je back-up opnieuw te herstellen.
backup-service-error-went-wrong2 =
    .heading = Er was een probleem bij het maken van de back-up.
    .message = Probeer het over een paar minuten opnieuw.
enable-backup-encryption-header = Een back-up van je gevoelige gegevens maken
enable-backup-encryption-support-link = Meer info
enable-backup-encryption-create-password-label = Wachtwoord
enable-backup-encryption-repeat-password-label = Wachtwoord herhalen
enable-backup-encryption-cancel-button = Annuleren
enable-backup-encryption-confirm-button = Opslaan
change-backup-encryption-header = Back-upwachtwoord wijzigen
password-rules-header = Wachtwoordvereisten
password-rules-length-description = Minstens 8 tekens
password-rules-email-description = Niet je e-mailadres
password-rules-disclaimer = Blijf veilig — gebruik wachtwoorden niet opnieuw. Bekijk meer tips om <a data-l10n-name="password-support-link">sterke wachtwoorden te maken</a>.
password-validity-has-email = Mag geen e-mailadres zijn
password-validity-do-not-match = Wachtwoorden komen niet overeen
password-rules-a11y-success =
    .alt = Gelukt
password-rules-a11y-warning =
    .alt = Waarschuwing
disable-backup-encryption-header = Wachtwoordbeveiliging verwijderen
disable-backup-encryption-description2 = Van je opgeslagen wachtwoorden en betaalmethoden wordt dan ook geen back-up meer gemaakt.
disable-backup-encryption-support-link = Waarvan wordt een back-up gemaakt?
disable-backup-encryption-cancel-button = Annuleren
disable-backup-encryption-confirm-button = Wachtwoord verwijderen
backup-error-password-requirements = Je wachtwoord voldoet niet aan de vereisten. Probeer een ander wachtwoord.
backup-error-retry = Er is iets misgegaan. Probeer het opnieuw.
backup-file-header = { -brand-short-name } kan worden hersteld
backup-file-title = { -brand-short-name } herstellen
backup-file-intro = Ga weer surfen en haal al je bladwijzers, geschiedenis en andere gegevens terug. <a data-l10n-name="backup-file-support-link">Meer info</a>
backup-file-path-label = Back-upbestand:
backup-file-encryption-state-label = Versleuteld:
backup-file-encryption-state-value-encrypted = Ja
backup-file-encryption-state-value-not-encrypted = Nee
backup-file-creation-device-label = Apparaat:
backup-file-creation-date-label = Gemaakt:
backup-file-how-to-restore-header = Zo herstel je:
backup-file-moz-browser-restore-step-1 = Open het toepassingsmenu ☰ en ga naar Instellingen > Sync
backup-file-moz-browser-restore-step-2-1 = Klik op ‘Je gegevens herstellen’ en selecteer dit bestand
backup-file-moz-browser-restore-step-3 = Herstart { -brand-short-name } wanneer daarom wordt gevraagd
backup-file-other-browser-restore-step-1 = Download en installeer { -brand-short-name }
backup-file-download-moz-browser-button = Downloaden
backup-file-other-browser-restore-step-2 = Start { -brand-short-name }, open het toepassingsmenu ☰ en ga naar Instellingen > Sync
backup-file-other-browser-restore-step-3-1 = Klik op ‘Je gegevens herstellen’ en selecteer dit bestand
backup-file-other-browser-restore-step-4 = Herstart { -brand-short-name } wanneer daarom wordt gevraagd
other-backup-files-founds =
    { $numberOfOtherBackupsFound ->
        [one] <b>Let op:</b> nog { $numberOfOtherBackupsFound } ander back-upbestand gevonden
       *[other] <b>Let op:</b> nog { $numberOfOtherBackupsFound } andere back-upbestanden gevonden
    }
backup-file-creation-metadata2 = <b>{ $profileName }</b> gemaakt op { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } op { $machineName }
backup-restored-profile-name = Hersteld van { $deviceName } op { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } om { DATETIME($date, hour: "2-digit", minute: "2-digit") }
backup-file-restore-file-validation-error = Dit bestand werkt niet. Probeer een ander bestand te kiezen. <a data-l10n-name="restore-problems">Nog steeds problemen?</a>
restore-from-backup-filepicker-input =
    .placeholder = Geen bestand geselecteerd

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

# Variables:
#   $date (Datetime) - The date the backup was created
backup-file-creation-date-value = { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }

## These strings are used in the about:restore and about:welcome pages
## These pages guide the user on browser startup to help them restore a backup
## if they have one on their file system.
