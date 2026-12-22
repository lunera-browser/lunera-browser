# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

backup-folder-name = { -brand-product-name } wiederherstellen
settings-data-backup-header2 =
    .label = Datensicherung
    .description = Lesezeichen, Verlauf und andere Daten automatisch schützen.
settings-data-backup-toggle = Datensicherung verwalten
settings-data-backup-toggle-on2 =
    .label = Datensicherung aktivieren
settings-data-backup-toggle-off2 =
    .label = Datensicherung deaktivieren
settings-data-backup-trigger-button = Jetzt sichern
settings-data-backup-in-progress-button = Datensicherung läuft…
settings-data-backup-in-progress-message =
    .message = Datensicherung läuft…
settings-data-backup-last-backup-date = Letzte Sicherung: { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-scheduled-backups-on2 =
    .label = Datensicherung ist EIN
settings-data-backup-scheduled-backups-off2 =
    .label = Datensicherung ist AUS
settings-data-backup-last-backup-location2 =
    .label = Speicherort der Sicherung
settings-data-backup-last-backup-location-show-in-folder = Im Ordner anzeigen
settings-data-backup-last-backup-location-edit = Bearbeiten…
settings-data-create-backup-error = Beim Erstellen der Sicherung ist ein Fehler aufgetreten: { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-last-backup-filename = Dateiname: { $fileName }
settings-data-backup-restore-scheduled-on =
    .label = Daten wiederherstellen
    .description = Stellen Sie Ihre Daten von { -brand-product-name } aus der letzten Sicherung wieder her.
settings-data-backup-restore-scheduled-off =
    .label = Daten wiederherstellen
    .description = Verwenden Sie eine Sicherung von { -brand-product-name } von einem anderen Gerät, um Ihre Daten wiederherzustellen.
settings-sensitive-data =
    .label = Sensible Daten
settings-sensitive-data-encryption-description = Sichern Sie Passwörter und Zahlungsmethoden und schützen Sie alle Daten durch Verschlüsselung.
settings-data-toggle-encryption-label2 =
    .label = Sensible Daten sichern
    .description = Sichern Sie Passwörter und Zahlungsmethoden und schützen Sie alle Daten durch Verschlüsselung.
settings-data-toggle-encryption-support-link = Weitere Informationen
settings-data-change-password2 =
    .label = Passwort ändern
turn-on-scheduled-backups-header = Datensicherung aktivieren
turn-on-scheduled-backups-description = { -brand-short-name } erstellt alle 24 Stunden eine Momentaufnahme Ihrer Daten. Sie können sie bei einem Problem oder auf einem neuen Gerät wiederherstellen.
turn-on-scheduled-backups-support-link = Was wird gesichert?
turn-on-scheduled-backups-location-label = Speicherort
turn-on-scheduled-backups-location-default-folder =
    .value = { $recommendedFolder } (empfohlen)
turn-on-scheduled-backups-location-choose-button =
    { PLATFORM() ->
        [macos] Auswählen…
       *[other] Durchsuchen…
    }
turn-on-scheduled-backups-encryption-label = Sensible Daten sichern
turn-on-scheduled-backups-encryption-create-password-label = Passwort
turn-on-scheduled-backups-encryption-repeat-password-label = Passwort wiederholen
turn-on-scheduled-backups-cancel-button = Abbrechen
turn-on-scheduled-backups-confirm-button = Datensicherung aktivieren
turn-on-scheduled-backups-error-file-system = Es gab ein Problem mit dem ausgewählten Sicherungsordner. Wählen Sie einen anderen Ordner und versuchen Sie es erneut.
backup-error-file-system = Beim Sichern von { -brand-short-name } gab es ein Problem mit dem ausgewählten Sicherungsordner.
turn-off-scheduled-backups-header = Datensicherung deaktivieren?
turn-off-scheduled-backups-description = Dadurch werden auch alle Sicherungsdaten gelöscht. Dies kann nicht rückgängig gemacht werden.
turn-off-scheduled-backups-support-link = Weitere Informationen
turn-off-scheduled-backups-cancel-button = Abbrechen
turn-off-scheduled-backups-confirm-button = Deaktivieren und Sicherung löschen
restore-from-backup-header = Daten wiederherstellen
restore-from-backup-support-link1 = Was wird wiederhergestellt?
restore-from-backup-filepicker-label = Sicherungsdatei
restore-from-backup-filepicker-title = Sicherungsdatei auswählen:
restore-from-backup-file-choose-button =
    { PLATFORM() ->
        [macos] Auswählen…
       *[other] Durchsuchen…
    }
restore-from-backup-password-label = Passwort
restore-from-backup-password-description = Damit wird Ihre verschlüsselte Sicherung entsperrt.
restore-from-backup-cancel-button = Abbrechen
restore-from-backup-confirm-button = Wiederherstellen und neu starten
restore-from-backup-restoring-button = Wird wiederhergestellt…
restore-from-backup-type-group-label =
    .label = Aktuelles Profil ersetzen?
restore-from-backup-type-replace =
    .label = Alle Daten durch diese Sicherung ersetzen
restore-from-backup-type-add =
    .label = Daten behalten und neues Profil erstellen
restore-from-backup-profiles-disabled-message = Dadurch werden alle aktuellen Daten von { -brand-short-name } durch Ihre Sicherung ersetzt.
backup-service-error-incorrect-password = Falsches Passwort. <a data-l10n-name="incorrect-password-support-link">Haben Sie weiterhin Probleme?</a>
backup-service-error-corrupt-file =
    .heading = Diese Datei funktioniert nicht
    .message = Es gab ein Problem mit Ihrer Sicherungsdatei. Wählen Sie eine andere Datei und versuchen Sie es erneut.
backup-service-error-unsupported-version =
    .heading = Diese Datei funktioniert nicht
    .message = Die ausgewählte Datei ist nicht mit dieser Version von { -brand-short-name } kompatibel. Wählen Sie eine andere Datei und versuchen Sie es erneut.
backup-service-error-unsupported-application =
    .heading = Diese Datei funktioniert nicht
    .message = Die ausgewählte Datei wurde nicht von { -brand-short-name } erstellt. Wählen Sie eine andere Datei und versuchen Sie es erneut.
backup-service-error-recovery-failed =
    .heading = { -brand-short-name } konnte nicht wiederhergestellt werden
    .message = Starten Sie { -brand-short-name } neu und versuchen Sie erneut, Ihre Sicherung wiederherzustellen.
backup-service-error-went-wrong2 =
    .heading = Beim Sichern ist ein Problem aufgetreten.
    .message = Versuchen Sie es in einigen Minuten erneut.
enable-backup-encryption-header = Sensible Daten sichern
enable-backup-encryption-support-link = Weitere Informationen
enable-backup-encryption-create-password-label = Passwort
enable-backup-encryption-repeat-password-label = Passwort wiederholen
enable-backup-encryption-cancel-button = Abbrechen
enable-backup-encryption-confirm-button = Speichern
change-backup-encryption-header = Passwort der Sicherung ändern
password-rules-header = Passwortanforderungen
password-rules-length-description = Mindestens 8 Zeichen
password-rules-email-description = Nicht Ihre E-Mail-Adresse
password-rules-disclaimer = Verwenden Sie Passwörter aus Sicherheitsgründen nicht mehrfach. Weitere Tipps zum <a data-l10n-name="password-support-link">Erstellen starker Passwörter</a>.
password-validity-has-email = Darf keine E-Mail-Adresse sein
password-validity-do-not-match = Passwörter stimmen nicht überein
password-rules-a11y-success =
    .alt = Erfolg
password-rules-a11y-warning =
    .alt = Warnung
disable-backup-encryption-header = Passwortschutz entfernen
disable-backup-encryption-description2 = Ihre gespeicherten Passwörter und Zahlungsmethoden werden dann ebenfalls nicht mehr gesichert.
disable-backup-encryption-support-link = Was wird gesichert?
disable-backup-encryption-cancel-button = Abbrechen
disable-backup-encryption-confirm-button = Passwort entfernen
backup-error-password-requirements = Ihr Passwort erfüllt die Anforderungen nicht. Bitte versuchen Sie es mit einem anderen Passwort.
backup-error-retry = Etwas ist schiefgelaufen. Bitte versuchen Sie es erneut.
backup-file-header = { -brand-short-name } kann wiederhergestellt werden
backup-file-title = { -brand-short-name } wiederherstellen
backup-file-intro = Surfen Sie weiter und stellen Sie Lesezeichen, Verlauf und andere Daten wieder her. <a data-l10n-name="backup-file-support-link">Weitere Informationen</a>
backup-file-path-label = Sicherungsdatei:
backup-file-encryption-state-label = Verschlüsselt:
backup-file-encryption-state-value-encrypted = Ja
backup-file-encryption-state-value-not-encrypted = Nein
backup-file-creation-device-label = Gerät:
backup-file-creation-date-label = Erstellt:
backup-file-how-to-restore-header = So stellen Sie die Daten wieder her:
backup-file-moz-browser-restore-step-1 = Öffnen Sie das Anwendungsmenü ☰ und gehen Sie zu Einstellungen > Synchronisation
backup-file-moz-browser-restore-step-2-1 = Klicken Sie auf „Daten wiederherstellen“ und wählen Sie diese Datei aus
backup-file-moz-browser-restore-step-3 = Starten Sie { -brand-short-name } neu, wenn Sie dazu aufgefordert werden
backup-file-other-browser-restore-step-1 = Laden Sie { -brand-short-name } herunter und installieren Sie es
backup-file-download-moz-browser-button = Herunterladen
backup-file-other-browser-restore-step-2 = Starten Sie { -brand-short-name }, öffnen Sie das Anwendungsmenü ☰ und gehen Sie zu Einstellungen > Synchronisation
backup-file-other-browser-restore-step-3-1 = Klicken Sie auf „Daten wiederherstellen“ und wählen Sie diese Datei aus
backup-file-other-browser-restore-step-4 = Starten Sie { -brand-short-name } neu, wenn Sie dazu aufgefordert werden
other-backup-files-founds =
    { $numberOfOtherBackupsFound ->
        [one] <b>Hinweis:</b> { $numberOfOtherBackupsFound } weitere Sicherungsdatei gefunden
       *[other] <b>Hinweis:</b> { $numberOfOtherBackupsFound } weitere Sicherungsdateien gefunden
    }
backup-file-creation-metadata2 = <b>{ $profileName }</b> erstellt am { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } auf { $machineName }
backup-restored-profile-name = Wiederhergestellt von { $deviceName } am { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } um { DATETIME($date, hour: "2-digit", minute: "2-digit") }
backup-file-restore-file-validation-error = Diese Datei funktioniert nicht. Wählen Sie eine andere Datei aus. <a data-l10n-name="restore-problems">Haben Sie weiterhin Probleme?</a>
restore-from-backup-filepicker-input =
    .placeholder = Keine Datei ausgewählt

### en-US

# This string is used for the generated file that will be stored within the
# backup-folder-name folder. It will have the profile name and an encoding of
# the backup date appended to it, followed by `.html`. Please only include
# characters that can be used for filenames. Invalid characters will be
# automatically stripped out or replaced with underscores.
#
# This is an example of what the final filename might look like after the
# profile name and backup date are appended to it:
#
# FirefoxBackup_default_20240606-1830.html
backup-file-name = { -brand-product-name }Backup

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
