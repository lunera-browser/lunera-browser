# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logins-page-title-name = Passwörter
about-logins-login-filter2 =
    .placeholder = Passwörter suchen
    .key = F
create-login-button =
    .title = Passwort hinzufügen
fxaccounts-sign-in-text = Passwörter auf anderen Geräten verwenden
fxaccounts-sign-in-sync-button = Zum Synchronisieren anmelden
fxaccounts-avatar-button =
    .title = Konto verwalten
menu =
    .title = Menü öffnen
about-logins-menu-menuitem-import-from-another-browser = Aus anderem Browser importieren…
about-logins-menu-menuitem-import-from-a-file = Aus Datei importieren…
about-logins-menu-menuitem-export-logins2 = Passwörter exportieren…
about-logins-menu-menuitem-remove-all-logins2 = Alle Passwörter entfernen…
menu-menuitem-preferences =
    { PLATFORM() ->
        [windows] Einstellungen
       *[other] Einstellungen
    }
about-logins-menu-menuitem-help = Hilfe
login-list =
    .aria-label = Zugangsdaten, die der Suchanfrage entsprechen
login-list-count2 =
    { $count ->
        [one] { $count } Passwort
       *[other] { $count } Passwörter
    }
login-list-filtered-count2 =
    { $total ->
        [one] { $count } von { $total } Passwort
       *[other] { $count } von { $total } Passwörtern
    }
login-list-sort-label-text = Sortieren nach:
login-list-name-option = Name (A-Z)
login-list-name-reverse-option = Name (Z-A)
login-list-username-option = Benutzername (A-Z)
login-list-username-reverse-option = Benutzername (Z-A)
about-logins-login-list-alerts-option = Warnungen
login-list-last-changed-option = Zuletzt geändert
login-list-last-used-option = Zuletzt verwendet
login-list-intro-title2 = Keine Passwörter gespeichert
login-list-intro-description = Wenn Sie ein Passwort in { -brand-product-name } speichern, wird es hier angezeigt.
about-logins-login-list-empty-search-title2 = Keine Passwörter gefunden
about-logins-login-list-empty-search-description = Keine Ergebnisse entsprechen Ihrer Suche.
login-list-item-title-new-login2 = Passwort hinzufügen
login-list-item-subtitle-missing-username = (kein Benutzername)
about-logins-list-item-breach-icon =
    .title = Website mit Datenleck
about-logins-list-item-vulnerable-password-icon =
    .title = Gefährdetes Passwort
about-logins-list-section-breach = Websites mit Datenleck
about-logins-list-section-vulnerable = Gefährdete Passwörter
about-logins-list-section-nothing = Keine Warnung
about-logins-list-section-today = Heute
about-logins-list-section-yesterday = Gestern
about-logins-list-section-week = Letzte 7 Tage
about-logins-login-intro-heading-message = Passwörter an einem sicheren Ort speichern
login-intro-description2 = Alle in { -brand-product-name } gespeicherten Passwörter werden verschlüsselt. Zusätzlich wird auf Datenlecks geachtet und Sie werden gewarnt, falls Sie betroffen sind. <a data-l10n-name="breach-alert-link">Weitere Informationen</a>
login-intro-instructions-fxa2 = Erstellen Sie ein Konto oder melden Sie sich an, und zwar auf dem Gerät, auf dem Ihre Zugangsdaten gespeichert sind.
login-intro-instructions-fxa-settings = Öffnen Sie Einstellungen > Synchronisation > Synchronisation aktivieren… und wählen Sie das Kontrollkästchen „Zugangsdaten und Passwörter“ aus.
login-intro-instructions-fxa-passwords-help = Weitere Hilfe erhalten Sie in der <a data-l10n-name="passwords-help-link">Hilfe zu Passwörtern</a>.
about-logins-intro-import3 = Klicken Sie oben auf das Plus-Symbol, um ein Passwort hinzuzufügen. Sie können auch <a data-l10n-name="import-browser-link">Passwörter aus einem anderen Browser</a> oder <a data-l10n-name="import-file-link">aus einer Datei</a> importieren.
about-logins-login-item-new-login-title = Passwort hinzufügen
login-item-edit-button = Bearbeiten
about-logins-login-item-remove-button = Entfernen
login-item-origin-label = Adresse der Website
about-logins-origin-tooltip2 = Geben Sie die vollständige Adresse ein und achten Sie darauf, dass sie genau mit der Adresse übereinstimmt, unter der Sie sich anmelden.
about-logins-edit-password-tooltip = Achten Sie darauf, dass Sie Ihr aktuelles Passwort für diese Website speichern. Eine Änderung hier ändert das Passwort nicht bei { $webTitle }.
about-logins-add-password-tooltip = Achten Sie darauf, dass Sie Ihr aktuelles Passwort für diese Website speichern.
login-item-username-label = Benutzername
about-logins-login-item-username =
    .placeholder = (kein Benutzername)
login-item-copy-username-button-text = Kopieren
login-item-copied-username-button-text = Kopiert
login-item-password-label = Passwort
login-item-password-reveal-checkbox =
    .aria-label = Passwort anzeigen
login-item-password-conceal-checkbox =
    .aria-label = Passwort verbergen
login-item-copy-password-button-text = Kopieren
login-item-copied-password-button-text = Kopiert
about-logins-login-item-save-changes-button = Speichern
login-item-save-new-button = Speichern
login-item-cancel-button = Abbrechen
login-item-timeline-action-created = Erstellt
login-item-timeline-action-updated = Aktualisiert
login-item-timeline-action-used = Verwendet
about-logins-os-auth-dialog-message =
    { PLATFORM() ->
        [macos] die Einstellungen für Passwörter zu ändern
       *[other] { -brand-short-name } versucht, die Einstellungen für Passwörter zu ändern. Melden Sie sich mit den Zugangsdaten Ihres Geräts an, um dies zu erlauben.
    }
about-logins-edit-login-os-auth-dialog-message2-win = Geben Sie Ihre Windows-Zugangsdaten ein, um Ihr Passwort zu bearbeiten. Dies trägt zur Sicherheit Ihrer Konten bei.
about-logins-edit-login-os-auth-dialog-message2-macosx = das gespeicherte Passwort zu bearbeiten
about-logins-reveal-password-os-auth-dialog-message-win = Geben Sie Ihre Windows-Zugangsdaten ein, um Ihr Passwort anzuzeigen. Dies trägt zur Sicherheit Ihrer Konten bei.
about-logins-reveal-password-os-auth-dialog-message-macosx = das gespeicherte Passwort anzuzeigen
about-logins-copy-password-os-auth-dialog-message-win = Geben Sie Ihre Windows-Zugangsdaten ein, um Ihr Passwort zu kopieren. Dies trägt zur Sicherheit Ihrer Konten bei.
about-logins-copy-password-os-auth-dialog-message-macosx = das gespeicherte Passwort zu kopieren
about-logins-export-password-os-auth-dialog-message2-win = Geben Sie Ihre Windows-Zugangsdaten ein, um Ihre Passwörter zu exportieren. Dies trägt zur Sicherheit Ihrer Konten bei.
about-logins-export-password-os-auth-dialog-message2-macosx = gespeicherte Passwörter zu exportieren
about-logins-primary-password-notification-message = Bitte geben Sie Ihr Hauptpasswort ein, um gespeicherte Zugangsdaten und Passwörter anzuzeigen
master-password-reload-button =
    .label = Anmelden
    .accesskey = A
confirmation-dialog-cancel-button = Abbrechen
confirmation-dialog-dismiss-button =
    .title = Abbrechen
about-logins-confirm-delete-dialog-title = Passwort entfernen?
about-logins-confirm-delete-dialog-message = Diese Aktion kann nicht rückgängig gemacht werden.
about-logins-confirm-remove-dialog-confirm-button = Entfernen
about-logins-confirm-remove-all-dialog-confirm-button-label =
    { $count ->
        [1] Entfernen
       *[other] Alle entfernen
    }
about-logins-confirm-remove-all-dialog-checkbox-label2 =
    { $count ->
        [1] Ja, Passwort entfernen
       *[other] Ja, Passwörter entfernen
    }
about-logins-confirm-remove-all-dialog-title2 =
    { $count ->
        [one] { $count } Passwort entfernen?
       *[other] Alle { $count } Passwörter entfernen?
    }
about-logins-confirm-remove-all-dialog-message2 =
    { $count ->
        [1] Dadurch werden das in { -brand-short-name } gespeicherte Passwort sowie alle Warnungen zu Datenlecks entfernt. Diese Aktion kann nicht rückgängig gemacht werden.
       *[other] Dadurch werden die in { -brand-short-name } gespeicherten Passwörter sowie alle Warnungen zu Datenlecks entfernt. Diese Aktion kann nicht rückgängig gemacht werden.
    }
about-logins-confirm-remove-all-sync-dialog-title2 =
    { $count ->
        [one] { $count } Passwort von allen Geräten entfernen?
       *[other] Alle { $count } Passwörter von allen Geräten entfernen?
    }
about-logins-confirm-remove-all-sync-dialog-message3 =
    { $count ->
        [1] Dadurch wird das in { -brand-short-name } gespeicherte Passwort auf allen synchronisierten Geräten entfernt. Auch hier angezeigte Warnungen zu Datenlecks werden entfernt. Diese Aktion kann nicht rückgängig gemacht werden.
       *[other] Dadurch werden alle in { -brand-short-name } gespeicherten Passwörter auf allen synchronisierten Geräten entfernt. Auch hier angezeigte Warnungen zu Datenlecks werden entfernt. Diese Aktion kann nicht rückgängig gemacht werden.
    }
about-logins-confirm-export-dialog-title2 = Hinweis zum Exportieren von Passwörtern
about-logins-confirm-export-dialog-message2 =
    Beim Export werden Ihre Passwörter in einer Datei mit lesbarem Text gespeichert.
    Löschen Sie die Datei, wenn Sie sie nicht mehr benötigen, damit andere Benutzer dieses Geräts Ihre Passwörter nicht sehen können.
about-logins-confirm-export-dialog-confirm-button2 = Export fortsetzen
about-logins-alert-import-message = Detaillierte Import-Zusammenfassung anzeigen
confirm-discard-changes-dialog-title = Nicht gespeicherte Änderungen verwerfen?
confirm-discard-changes-dialog-message = Alle nicht gespeicherten Änderungen gehen verloren.
confirm-discard-changes-dialog-confirm-button = Verwerfen
about-logins-breach-alert-title = Datenleck bei Website
breach-alert-text = Seit der letzten Änderung Ihrer Zugangsdaten wurden Passwörter dieser Website veröffentlicht oder gestohlen. Ändern Sie Ihr Passwort, um Ihr Konto zu schützen.
about-logins-breach-alert-date = Dieses Datenleck trat am { DATETIME($date, day: "numeric", month: "long", year: "numeric") } auf
about-logins-breach-alert-link = { $hostname } öffnen
about-logins-vulnerable-alert-title = Gefährdetes Passwort
about-logins-vulnerable-alert-text2 = Dieses Passwort wurde für ein anderes Konto verwendet, das wahrscheinlich von einem Datenleck betroffen war. Die Wiederverwendung von Zugangsdaten gefährdet alle Ihre Konten. Ändern Sie dieses Passwort.
about-logins-vulnerable-alert-link = { $hostname } öffnen
about-logins-vulnerable-alert-learn-more-link = Weitere Informationen
about-logins-error-message-duplicate-login-with-link = Für { $loginTitle } existiert bereits ein Eintrag mit diesem Benutzernamen. <a data-l10n-name="duplicate-link">Vorhandenen Eintrag öffnen?</a>
about-logins-error-message-default = Beim Speichern dieses Passworts ist ein Fehler aufgetreten.
about-logins-export-file-picker-title2 = Passwörter aus { -brand-short-name } exportieren
about-logins-export-file-picker-default-filename2 = passwoerter.csv
about-logins-export-file-picker-export-button = Exportieren
about-logins-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-Dokument
       *[other] CSV-Datei
    }
about-logins-import-file-picker-title2 = Passwörter in { -brand-short-name } importieren
about-logins-import-file-picker-import-button = Importieren
about-logins-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-Dokument
       *[other] CSV-Datei
    }
about-logins-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV-Dokument
       *[other] TSV-Datei
    }
about-logins-import-dialog-title = Import abgeschlossen
about-logins-import-dialog-items-added2 =
    { $count ->
       *[other] <span>Neue Passwörter hinzugefügt:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-modified2 =
    { $count ->
       *[other] <span>Vorhandene Einträge aktualisiert:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-no-change2 =
    { $count ->
       *[other] <span>Doppelte Einträge gefunden:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(nicht importiert)</span>
    }
about-logins-import-dialog-items-error =
    { $count ->
       *[other] <span>Fehler:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(nicht importiert)</span>
    }
about-logins-import-dialog-done = Fertig
about-logins-import-dialog-error-title = Fehler beim Importieren
about-logins-import-dialog-error-conflicting-values-title = Mehrere widersprüchliche Werte für einen Eintrag
about-logins-import-dialog-error-conflicting-values-description = Zum Beispiel: mehrere Benutzernamen, Passwörter, Adressen usw. für einen Eintrag.
about-logins-import-dialog-error-file-format-title = Problem mit dem Dateiformat
about-logins-import-dialog-error-file-format-description = Falsche oder fehlende Spaltenüberschriften. Stellen Sie sicher, dass die Datei Spalten für Benutzername, Passwort und URL enthält.
about-logins-import-dialog-error-file-permission-title = Datei konnte nicht gelesen werden
about-logins-import-dialog-error-file-permission-description = { -brand-short-name } hat keine Berechtigung, die Datei zu lesen. Ändern Sie die Dateiberechtigungen und versuchen Sie es erneut.
about-logins-import-dialog-error-unable-to-read-title = Datei konnte nicht verarbeitet werden
about-logins-import-dialog-error-unable-to-read-description = Stellen Sie sicher, dass Sie eine CSV- oder TSV-Datei ausgewählt haben.
about-logins-import-dialog-error-no-logins-imported = Es wurden keine Zugangsdaten importiert
about-logins-import-dialog-error-learn-more = Weitere Informationen
about-logins-import-dialog-error-try-import-again = Import erneut versuchen…
about-logins-import-dialog-error-cancel = Abbrechen
about-logins-import-report-title = Import-Zusammenfassung
about-logins-import-report-description2 = Passwörter wurden in { -brand-short-name } importiert.
about-logins-import-report-row-index = Zeile { $number }
about-logins-import-report-row-description-no-change2 = Duplikat: Exakte Übereinstimmung mit vorhandenem Eintrag
about-logins-import-report-row-description-modified2 = Vorhandener Eintrag aktualisiert
about-logins-import-report-row-description-added2 = Neues Passwort hinzugefügt
about-logins-import-report-row-description-error = Fehler: Fehlendes Feld
about-logins-import-report-row-description-error-multiple-values = Fehler: Mehrere Werte für { $field }
about-logins-import-report-row-description-error-missing-field = Fehler: { $field } fehlt
about-logins-import-report-added2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Neue Passwörter hinzugefügt</div>
    }
about-logins-import-report-modified2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Vorhandene Einträge aktualisiert</div>
    }
about-logins-import-report-no-change2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Doppelte Einträge</div> <div data-l10n-name="not-imported">(nicht importiert)</div>
    }
about-logins-import-report-error =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Fehler</div> <div data-l10n-name="not-imported">(nicht importiert)</div>
    }
about-logins-import-report-page-title = Bericht der Import-Zusammenfassung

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

about-logins-os-auth-dialog-caption = { -brand-full-name }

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
