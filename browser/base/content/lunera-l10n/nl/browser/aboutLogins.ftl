# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logins-page-title-name = Wachtwoorden
about-logins-login-filter2 =
    .placeholder = Wachtwoorden zoeken
    .key = F
create-login-button =
    .title = Wachtwoord toevoegen
fxaccounts-sign-in-text = Gebruik je wachtwoorden op je andere apparaten
fxaccounts-sign-in-sync-button = Aanmelden om te synchroniseren
fxaccounts-avatar-button =
    .title = Account beheren
menu =
    .title = Menu openen
about-logins-menu-menuitem-import-from-another-browser = Importeren uit een andere browser…
about-logins-menu-menuitem-import-from-a-file = Importeren uit een bestand…
about-logins-menu-menuitem-export-logins2 = Wachtwoorden exporteren…
about-logins-menu-menuitem-remove-all-logins2 = Alle wachtwoorden verwijderen…
menu-menuitem-preferences =
    { PLATFORM() ->
        [windows] Opties
       *[other] Voorkeuren
    }
about-logins-menu-menuitem-help = Help
login-list =
    .aria-label = Aanmeldingen die overeenkomen met de zoekopdracht
login-list-count2 =
    { $count ->
        [one] { $count } wachtwoord
       *[other] { $count } wachtwoorden
    }
login-list-filtered-count2 =
    { $total ->
        [one] { $count } van { $total } wachtwoord
       *[other] { $count } van { $total } wachtwoorden
    }
login-list-sort-label-text = Sorteren op:
login-list-name-option = Naam (A-Z)
login-list-name-reverse-option = Naam (Z-A)
login-list-username-option = Gebruikersnaam (A-Z)
login-list-username-reverse-option = Gebruikersnaam (Z-A)
about-logins-login-list-alerts-option = Waarschuwingen
login-list-last-changed-option = Laatst gewijzigd
login-list-last-used-option = Laatst gebruikt
login-list-intro-title2 = Geen wachtwoorden opgeslagen
login-list-intro-description = Als je een wachtwoord opslaat in { -brand-product-name }, verschijnt het hier.
about-logins-login-list-empty-search-title2 = Geen wachtwoorden gevonden
about-logins-login-list-empty-search-description = Er zijn geen resultaten voor je zoekopdracht.
login-list-item-title-new-login2 = Wachtwoord toevoegen
login-list-item-subtitle-missing-username = (geen gebruikersnaam)
about-logins-list-item-breach-icon =
    .title = Website met datalek
about-logins-list-item-vulnerable-password-icon =
    .title = Kwetsbaar wachtwoord
about-logins-list-section-breach = Websites met datalek
about-logins-list-section-vulnerable = Kwetsbare wachtwoorden
about-logins-list-section-nothing = Geen waarschuwing
about-logins-list-section-today = Vandaag
about-logins-list-section-yesterday = Gisteren
about-logins-list-section-week = Afgelopen 7 dagen
about-logins-login-intro-heading-message = Bewaar je wachtwoorden op een veilige plek
login-intro-description2 = Alle wachtwoorden die je in { -brand-product-name } opslaat, zijn versleuteld. Bovendien letten we op datalekken en waarschuwen we je als je getroffen bent. <a data-l10n-name="breach-alert-link">Meer info</a>
login-intro-instructions-fxa2 = Maak een account aan of meld je aan op het apparaat waarop je aanmeldingen zijn opgeslagen.
login-intro-instructions-fxa-settings = Ga naar Instellingen > Sync > Synchronisatie inschakelen… Vink het vakje Aanmeldingen en wachtwoorden aan.
login-intro-instructions-fxa-passwords-help = Ga naar <a data-l10n-name="passwords-help-link">ondersteuning voor wachtwoorden</a> voor meer hulp.
about-logins-intro-import3 = Selecteer de plusknop hierboven om nu een wachtwoord toe te voegen. Je kunt ook <a data-l10n-name="import-browser-link">wachtwoorden uit een andere browser importeren</a> of <a data-l10n-name="import-file-link">uit een bestand</a>.
about-logins-login-item-new-login-title = Wachtwoord toevoegen
login-item-edit-button = Bewerken
about-logins-login-item-remove-button = Verwijderen
login-item-origin-label = Websiteadres
about-logins-origin-tooltip2 = Voer het volledige adres in en zorg dat het precies overeenkomt met waar je je aanmeldt.
about-logins-edit-password-tooltip = Zorg dat je je huidige wachtwoord voor deze website opslaat. Als je het wachtwoord hier wijzigt, wordt het niet bij { $webTitle } gewijzigd.
about-logins-add-password-tooltip = Zorg dat je je huidige wachtwoord voor deze website opslaat.
login-item-username-label = Gebruikersnaam
about-logins-login-item-username =
    .placeholder = (geen gebruikersnaam)
login-item-copy-username-button-text = Kopiëren
login-item-copied-username-button-text = Gekopieerd
login-item-password-label = Wachtwoord
login-item-password-reveal-checkbox =
    .aria-label = Wachtwoord tonen
login-item-password-conceal-checkbox =
    .aria-label = Wachtwoord verbergen
login-item-copy-password-button-text = Kopiëren
login-item-copied-password-button-text = Gekopieerd
about-logins-login-item-save-changes-button = Opslaan
login-item-save-new-button = Opslaan
login-item-cancel-button = Annuleren
login-item-timeline-action-created = Aangemaakt
login-item-timeline-action-updated = Bijgewerkt
login-item-timeline-action-used = Gebruikt
about-logins-os-auth-dialog-message =
    { PLATFORM() ->
        [macos] de instellingen voor wachtwoorden wijzigen
       *[other] { -brand-short-name } probeert de instellingen voor wachtwoorden te wijzigen. Gebruik je apparaataanmelding om dit toe te staan.
    }
about-logins-edit-login-os-auth-dialog-message2-win = Voer je Windows-aanmeldgegevens in om je wachtwoord te bewerken. Dit helpt de beveiliging van je accounts te beschermen.
about-logins-edit-login-os-auth-dialog-message2-macosx = het opgeslagen wachtwoord bewerken
about-logins-reveal-password-os-auth-dialog-message-win = Voer je Windows-aanmeldgegevens in om je wachtwoord te bekijken. Dit helpt de beveiliging van je accounts te beschermen.
about-logins-reveal-password-os-auth-dialog-message-macosx = het opgeslagen wachtwoord tonen
about-logins-copy-password-os-auth-dialog-message-win = Voer je Windows-aanmeldgegevens in om je wachtwoord te kopiëren. Dit helpt de beveiliging van je accounts te beschermen.
about-logins-copy-password-os-auth-dialog-message-macosx = het opgeslagen wachtwoord kopiëren
about-logins-export-password-os-auth-dialog-message2-win = Voer je Windows-aanmeldgegevens in om je wachtwoorden te exporteren. Dit helpt de beveiliging van je accounts te beschermen.
about-logins-export-password-os-auth-dialog-message2-macosx = opgeslagen wachtwoorden exporteren
about-logins-primary-password-notification-message = Voer je hoofdwachtwoord in om opgeslagen aanmeldingen en wachtwoorden te bekijken
master-password-reload-button =
    .label = Aanmelden
    .accesskey = A
confirmation-dialog-cancel-button = Annuleren
confirmation-dialog-dismiss-button =
    .title = Annuleren
about-logins-confirm-delete-dialog-title = Wachtwoord verwijderen?
about-logins-confirm-delete-dialog-message = Je kunt deze actie niet ongedaan maken.
about-logins-confirm-remove-dialog-confirm-button = Verwijderen
about-logins-confirm-remove-all-dialog-confirm-button-label =
    { $count ->
        [1] Verwijderen
       *[other] Alles verwijderen
    }
about-logins-confirm-remove-all-dialog-checkbox-label2 =
    { $count ->
        [1] Ja, wachtwoord verwijderen
       *[other] Ja, wachtwoorden verwijderen
    }
about-logins-confirm-remove-all-dialog-title2 =
    { $count ->
        [one] { $count } wachtwoord verwijderen?
       *[other] Alle { $count } wachtwoorden verwijderen?
    }
about-logins-confirm-remove-all-dialog-message2 =
    { $count ->
        [1] Hiermee worden het in { -brand-short-name } opgeslagen wachtwoord en eventuele datalekwaarschuwingen verwijderd. Je kunt deze actie niet ongedaan maken.
       *[other] Hiermee worden de in { -brand-short-name } opgeslagen wachtwoorden en eventuele datalekwaarschuwingen verwijderd. Je kunt deze actie niet ongedaan maken.
    }
about-logins-confirm-remove-all-sync-dialog-title2 =
    { $count ->
        [one] { $count } wachtwoord van alle apparaten verwijderen?
       *[other] Alle { $count } wachtwoorden van alle apparaten verwijderen?
    }
about-logins-confirm-remove-all-sync-dialog-message3 =
    { $count ->
        [1] Hiermee wordt het in { -brand-short-name } opgeslagen wachtwoord op al je gesynchroniseerde apparaten verwijderd. Ook worden datalekwaarschuwingen die hier verschijnen verwijderd. Je kunt deze actie niet ongedaan maken.
       *[other] Hiermee worden alle in { -brand-short-name } opgeslagen wachtwoorden op al je gesynchroniseerde apparaten verwijderd. Ook worden datalekwaarschuwingen die hier verschijnen verwijderd. Je kunt deze actie niet ongedaan maken.
    }
about-logins-confirm-export-dialog-title2 = Over het exporteren van wachtwoorden
about-logins-confirm-export-dialog-message2 =
    Bij het exporteren worden je wachtwoorden opgeslagen in een bestand met leesbare tekst.
    Als je klaar bent met het bestand, raden we aan het te verwijderen, zodat anderen die dit apparaat gebruiken je wachtwoorden niet kunnen zien.
about-logins-confirm-export-dialog-confirm-button2 = Doorgaan met exporteren
about-logins-alert-import-message = Gedetailleerd importoverzicht bekijken
confirm-discard-changes-dialog-title = Niet-opgeslagen wijzigingen verwerpen?
confirm-discard-changes-dialog-message = Alle niet-opgeslagen wijzigingen gaan verloren.
confirm-discard-changes-dialog-confirm-button = Verwerpen
about-logins-breach-alert-title = Datalek bij website
breach-alert-text = Sinds je je aanmeldgegevens voor het laatst hebt bijgewerkt, zijn wachtwoorden van deze website gelekt of gestolen. Wijzig je wachtwoord om je account te beschermen.
about-logins-breach-alert-date = Dit datalek vond plaats op { DATETIME($date, day: "numeric", month: "long", year: "numeric") }
about-logins-breach-alert-link = Ga naar { $hostname }
about-logins-vulnerable-alert-title = Kwetsbaar wachtwoord
about-logins-vulnerable-alert-text2 = Dit wachtwoord is gebruikt bij een ander account dat waarschijnlijk betrokken was bij een datalek. Aanmeldgegevens hergebruiken brengt al je accounts in gevaar. Wijzig dit wachtwoord.
about-logins-vulnerable-alert-link = Ga naar { $hostname }
about-logins-vulnerable-alert-learn-more-link = Meer info
about-logins-error-message-duplicate-login-with-link = Er bestaat al een vermelding voor { $loginTitle } met die gebruikersnaam. <a data-l10n-name="duplicate-link">Naar bestaande vermelding gaan?</a>
about-logins-error-message-default = Er is een fout opgetreden bij het opslaan van dit wachtwoord.
about-logins-export-file-picker-title2 = Wachtwoorden exporteren uit { -brand-short-name }
about-logins-export-file-picker-export-button = Exporteren
about-logins-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-document
       *[other] CSV-bestand
    }
about-logins-import-file-picker-title2 = Wachtwoorden importeren in { -brand-short-name }
about-logins-import-file-picker-import-button = Importeren
about-logins-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-document
       *[other] CSV-bestand
    }
about-logins-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV-document
       *[other] TSV-bestand
    }
about-logins-import-dialog-title = Importeren voltooid
about-logins-import-dialog-items-added2 =
    { $count ->
       *[other] <span>Nieuwe wachtwoorden toegevoegd:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-modified2 =
    { $count ->
       *[other] <span>Bestaande vermeldingen bijgewerkt:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-no-change2 =
    { $count ->
       *[other] <span>Dubbele vermeldingen gevonden:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(niet geïmporteerd)</span>
    }
about-logins-import-dialog-items-error =
    { $count ->
       *[other] <span>Fouten:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(niet geïmporteerd)</span>
    }
about-logins-import-dialog-done = Gereed
about-logins-import-dialog-error-title = Importfout
about-logins-import-dialog-error-conflicting-values-title = Meerdere conflicterende waarden voor één aanmelding
about-logins-import-dialog-error-conflicting-values-description = Bijvoorbeeld: meerdere gebruikersnamen, wachtwoorden, URL’s enz. voor één aanmelding.
about-logins-import-dialog-error-file-format-title = Probleem met bestandsindeling
about-logins-import-dialog-error-file-format-description = Onjuiste of ontbrekende kolomkoppen. Zorg dat het bestand kolommen voor gebruikersnaam, wachtwoord en URL bevat.
about-logins-import-dialog-error-file-permission-title = Kan bestand niet lezen
about-logins-import-dialog-error-file-permission-description = { -brand-short-name } heeft geen toestemming om het bestand te lezen. Probeer de bestandsmachtigingen te wijzigen.
about-logins-import-dialog-error-unable-to-read-title = Kan bestand niet verwerken
about-logins-import-dialog-error-unable-to-read-description = Zorg dat je een CSV- of TSV-bestand hebt geselecteerd.
about-logins-import-dialog-error-no-logins-imported = Er zijn geen aanmeldingen geïmporteerd
about-logins-import-dialog-error-learn-more = Meer info
about-logins-import-dialog-error-try-import-again = Opnieuw importeren…
about-logins-import-dialog-error-cancel = Annuleren
about-logins-import-report-title = Importoverzicht
about-logins-import-report-description2 = Wachtwoorden geïmporteerd in { -brand-short-name }.
about-logins-import-report-row-index = Rij { $number }
about-logins-import-report-row-description-no-change2 = Duplicaat: exact gelijk aan bestaande vermelding
about-logins-import-report-row-description-modified2 = Bestaande vermelding bijgewerkt
about-logins-import-report-row-description-added2 = Nieuw wachtwoord toegevoegd
about-logins-import-report-row-description-error = Fout: ontbrekend veld
about-logins-import-report-row-description-error-multiple-values = Fout: meerdere waarden voor { $field }
about-logins-import-report-row-description-error-missing-field = Fout: { $field } ontbreekt
about-logins-import-report-added2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Nieuwe wachtwoorden toegevoegd</div>
    }
about-logins-import-report-modified2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Bestaande vermeldingen bijgewerkt</div>
    }
about-logins-import-report-no-change2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Dubbele vermeldingen</div> <div data-l10n-name="not-imported">(niet geïmporteerd)</div>
    }
about-logins-import-report-error =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Fouten</div> <div data-l10n-name="not-imported">(niet geïmporteerd)</div>
    }
about-logins-import-report-page-title = Rapport importoverzicht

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

# The default file name shown in the file picker when exporting saved logins.
# This must end in .csv
about-logins-export-file-picker-default-filename2 = passwords.csv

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
