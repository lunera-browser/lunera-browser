# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

contextual-manager-filter-input =
    .placeholder = Passwörter suchen
    .key = F
    .aria-label = Passwörter suchen
contextual-manager-menu-more-options-button =
    .title = Weitere Optionen
contextual-manager-more-options-popup =
    .aria-label = Weitere Optionen
contextual-manager-passwords-title = Passwörter
contextual-manager-passwords-command-create = Passwort hinzufügen
contextual-manager-passwords-command-import-from-browser = Aus anderem Browser importieren…
contextual-manager-passwords-command-import = Aus Datei importieren…
contextual-manager-passwords-command-export = Passwörter exportieren
contextual-manager-passwords-command-remove-all = Alle Passwörter entfernen
contextual-manager-passwords-command-options = Einstellungen
contextual-manager-passwords-command-help = Hilfe
contextual-manager-passwords-export-os-auth-dialog-message-win = Geben Sie Ihre Windows-Zugangsdaten ein, um Ihre Passwörter zu exportieren. Dies trägt zur Sicherheit Ihrer Konten bei.
contextual-manager-passwords-export-os-auth-dialog-message-macosx = gespeicherte Passwörter zu exportieren
contextual-manager-passwords-reveal-password-os-auth-dialog-message-win = Geben Sie Ihre Windows-Zugangsdaten ein, um Ihr Passwort anzuzeigen. Dies trägt zur Sicherheit Ihrer Konten bei.
contextual-manager-passwords-reveal-password-os-auth-dialog-message-macosx = das gespeicherte Passwort anzuzeigen
contextual-manager-passwords-edit-password-os-auth-dialog-message-win = Geben Sie Ihre Windows-Zugangsdaten ein, um Ihr Passwort zu bearbeiten. Dies trägt zur Sicherheit Ihrer Konten bei.
contextual-manager-passwords-edit-password-os-auth-dialog-message-macosx = das gespeicherte Passwort zu bearbeiten
contextual-manager-passwords-copy-password-os-auth-dialog-message-win = Geben Sie Ihre Windows-Zugangsdaten ein, um Ihr Passwort zu kopieren. Dies trägt zur Sicherheit Ihrer Konten bei.
contextual-manager-passwords-copy-password-os-auth-dialog-message-macosx = das gespeicherte Passwort zu kopieren
contextual-manager-passwords-import-file-picker-title = Passwörter importieren
contextual-manager-passwords-import-file-picker-import-button = Importieren
contextual-manager-passwords-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-Dokument
       *[other] CSV-Datei
    }
contextual-manager-passwords-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV-Dokument
       *[other] TSV-Datei
    }
contextual-manager-passwords-import-success-heading =
    .heading = Passwörter importiert
contextual-manager-passwords-import-success-message-2 = Neu: { $added }, Aktualisiert: { $modified }, Duplikate: { $no_change }, Fehler: { $error }
contextual-manager-passwords-import-detailed-report = Detaillierten Bericht anzeigen
contextual-manager-passwords-import-success-button = Fertig
contextual-manager-passwords-import-error-heading-and-message =
    .heading = Passwörter konnten nicht importiert werden
    .message = Stellen Sie sicher, dass Ihre Datei Spalten für Websites, Benutzernamen und Passwörter enthält.
contextual-manager-passwords-import-error-button-try-again = Erneut versuchen
contextual-manager-passwords-import-error-button-cancel = Abbrechen
contextual-manager-passwords-import-learn-more = Weitere Informationen zum Importieren von Passwörtern
contextual-manager-passwords-export-success-heading =
    .heading = Passwörter exportiert
contextual-manager-passwords-export-success-button = Fertig
contextual-manager-export-passwords-dialog-title = Passwörter in Datei exportieren?
contextual-manager-export-passwords-dialog-message = Löschen Sie die Datei nach der Verwendung, damit andere Benutzer dieses Geräts Ihre Passwörter nicht sehen können.
contextual-manager-export-passwords-dialog-confirm-button = Export fortsetzen
contextual-manager-passwords-export-file-picker-title = Passwörter aus { -brand-short-name } exportieren
contextual-manager-passwords-export-file-picker-default-filename = passwoerter
contextual-manager-passwords-export-file-picker-export-button = Exportieren
contextual-manager-passwords-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-Dokument
       *[other] CSV-Datei
    }
contextual-manager-passwords-remove-all-title =
    { $total ->
        [1] Passwort entfernen?
       *[other] Alle { $total } Passwörter entfernen?
    }
contextual-manager-passwords-remove-all-confirm =
    { $total ->
        [1] Ja, Passwort entfernen
       *[other] Ja, Passwörter entfernen
    }
contextual-manager-passwords-remove-all-confirm-button =
    { $total ->
        [1] Entfernen
       *[other] Alle entfernen
    }
contextual-manager-passwords-remove-all-message =
    { $total ->
        [1] Dadurch werden Ihr in { -brand-short-name } gespeichertes Passwort sowie alle Warnungen zu Datenlecks entfernt. Diese Aktion kann nicht rückgängig gemacht werden.
       *[other] Dadurch werden die in { -brand-short-name } gespeicherten Passwörter sowie alle Warnungen zu Datenlecks entfernt. Diese Aktion kann nicht rückgängig gemacht werden.
    }
contextual-manager-passwords-remove-all-message-sync =
    { $total ->
        [1] Dadurch werden das in { -brand-short-name } gespeicherte Passwort auf allen synchronisierten Geräten sowie alle Warnungen zu Datenlecks entfernt. Diese Aktion kann nicht rückgängig gemacht werden.
       *[other] Dadurch werden alle in { -brand-short-name } gespeicherten Passwörter auf allen synchronisierten Geräten sowie alle Warnungen zu Datenlecks entfernt. Diese Aktion kann nicht rückgängig gemacht werden.
    }
contextual-manager-passwords-origin-label = Website
contextual-manager-passwords-username-label = Benutzername
    .data-after = Kopiert
contextual-manager-passwords-password-label = Passwort
    .data-after = Kopiert
contextual-manager-passwords-radiogroup-label =
    .aria-label = Passwörter filtern
contextual-manager-passwords-add-password-success-heading =
    .heading = Passwort für { $url } hinzugefügt
contextual-manager-passwords-add-password-success-button = Anzeigen
contextual-manager-passwords-password-already-exists-error-heading =
    .heading = Passwort und Benutzername für { $url } sind bereits vorhanden
contextual-manager-passwords-password-already-exists-error-button = Zum Passwort
contextual-manager-passwords-update-password-success-heading =
    .heading = Passwort gespeichert
contextual-manager-passwords-update-password-success-button = Fertig
contextual-manager-passwords-update-username-success-heading-3 =
    .heading = Benutzername gespeichert
contextual-manager-passwords-delete-password-success-heading =
    .heading =
        { $total ->
            [1] Passwort entfernt
           *[other] Passwörter entfernt
        }
contextual-manager-passwords-delete-password-success-button = Fertig
contextual-manager-passwords-radiobutton-all = Alle ({ $total })
contextual-manager-passwords-radiobutton-alerts = Warnungen ({ $total })
contextual-manager-passwords-remove-login-card-title = Passwort entfernen?
contextual-manager-passwords-remove-login-card-message = Dies kann nicht rückgängig gemacht werden.
contextual-manager-passwords-remove-login-card-back-message = Zurück
contextual-manager-passwords-remove-login-card-remove-button = Entfernen
contextual-manager-passwords-remove-login-card-cancel-button = Abbrechen
contextual-manager-passwords-alert-card =
    .aria-label = Passwortwarnungen
contextual-manager-passwords-alert-back-button =
    .label = Zurück
contextual-manager-passwords-alert-list =
    .aria-label = Liste der Warnungen
contextual-manager-passwords-breached-origin-heading-and-message =
    .heading = Passwortänderung empfohlen
    .message = Passwörter dieser Website wurden als gestohlen oder veröffentlicht gemeldet. Ändern Sie Ihr Passwort, um Ihr Konto zu schützen.
contextual-manager-passwords-breached-origin-link-message = Woher weiß { -brand-product-name } von Datenlecks?
contextual-manager-passwords-change-password-button = Passwort ändern
contextual-manager-passwords-vulnerable-password-heading-and-message =
    .heading = Passwortänderung empfohlen
    .message = Dieses Passwort ist leicht zu erraten. Ändern Sie Ihr Passwort, um Ihr Konto zu schützen.
contextual-manager-passwords-vulnerable-password-link-message = Woher weiß { -brand-product-name } von schwachen Passwörtern?
contextual-manager-passwords-no-username-heading-and-message =
    .heading = Benutzernamen hinzufügen
    .message = Fügen Sie einen hinzu, um sich schneller anzumelden.
contextual-manager-passwords-add-username-button = Benutzernamen hinzufügen
contextual-manager-passwords-create-label =
    .label = Passwort hinzufügen
contextual-manager-passwords-update-label =
    .label = Passwort aktualisieren
contextual-manager-passwords-remove-label =
    .title = Passwort entfernen
contextual-manager-passwords-origin-tooltip = Geben Sie die genaue Adresse ein, unter der Sie sich bei dieser Website anmelden.
contextual-manager-passwords-username-tooltip = Geben Sie den Benutzernamen, die E-Mail-Adresse oder die Kontonummer ein, mit der Sie sich anmelden.
contextual-manager-passwords-password-tooltip-2 = Geben Sie das Passwort ein, mit dem Sie sich bei diesem Konto anmelden.
contextual-manager-passwords-list-label =
    .aria-label = Passwörter
contextual-manager-website-icon =
    .alt = Website-Symbol
contextual-manager-copy-icon =
    .alt = Kopieren
contextual-manager-check-icon-username =
    .alt = Kopiert
contextual-manager-check-icon-password =
    .alt = Kopiert
contextual-manager-alert-icon =
    .alt = Warnung
contextual-manager-origin-login-line =
    .aria-label = { $url } besuchen
    .title = { $url } besuchen
contextual-manager-origin-login-line-with-alert =
    .aria-label = { $url } besuchen (Warnung)
    .title = { $url } besuchen (Warnung)
contextual-manager-username-login-line =
    .aria-label = Benutzernamen { $username } kopieren
    .title = Benutzernamen { $username } kopieren
contextual-manager-username-login-line-with-alert =
    .aria-label = Benutzernamen { $username } kopieren (Warnung)
    .title = Benutzernamen { $username } kopieren (Warnung)
contextual-manager-password-login-line =
    .aria-label = Passwort kopieren
    .title = Passwort kopieren
contextual-manager-password-login-line-with-alert =
    .aria-label = Passwort kopieren (Warnung)
    .title = Passwort kopieren (Warnung)
contextual-manager-edit-login-button = Bearbeiten
    .tooltiptext = Passwort bearbeiten
contextual-manager-view-alert-heading-2 =
    .heading =
        { $count ->
            [1] Warnung anzeigen
           *[other] Warnungen anzeigen
        }
contextual-manager-view-alert-button-2 =
    .tooltiptext =
        { $count ->
            [1] Warnung überprüfen
           *[other] Warnungen überprüfen
        }
contextual-manager-show-password-button =
    .aria-label = Passwort anzeigen
    .title = Passwort anzeigen
contextual-manager-hide-password-button =
    .aria-label = Passwort verbergen
    .title = Passwort verbergen
contextual-manager-passwords-no-passwords-found-header =
    .heading = Keine Passwörter gefunden
contextual-manager-passwords-no-passwords-found-message-2 = Versuchen Sie es mit einem anderen Suchbegriff.
contextual-manager-passwords-no-passwords-header-2 = Passwörter an einem sicheren Ort speichern
contextual-manager-passwords-no-passwords-message = Alle Passwörter werden verschlüsselt. Außerdem wird auf Datenlecks geachtet und Sie werden gewarnt, falls Sie betroffen sind.
contextual-manager-passwords-no-passwords-get-started-message = Fügen Sie hier Ihre ersten Passwörter hinzu.
contextual-manager-passwords-add-manually = Manuell hinzufügen
contextual-manager-passwords-discard-changes-heading-and-message =
    .heading = Schließen ohne zu speichern?
    .message = Ihre Änderungen werden nicht gespeichert.
contextual-manager-passwords-discard-changes-close-button = Schließen
contextual-manager-passwords-discard-changes-go-back-button = Zurück
contextual-manager-passwords-remove-all-passwords-checkbox =
    { $total ->
        [1] Ja, Passwort entfernen
       *[other] Ja, Passwörter entfernen
    }
contextual-manager-primary-password-reauth-header = Geben Sie Ihr Hauptpasswort ein, um gespeicherte Passwörter anzuzeigen.
contextual-manager-primary-password-reauth-button = Hauptpasswort eingeben
contextual-manager-primary-password-learn-more-link = Weitere Informationen

### en-US

## Passwords

contextual-manager-passwords-os-auth-dialog-caption = { -brand-full-name }

## Login Form

## Password Card

## When the user has no saved passwords, we display the following messages to inform the user they can save
## their passwords safely and securely in Firefox:

## When the user cancels a login that's currently being edited, we display a message to confirm whether
## or not the user wants to discard their current edits to the login.
