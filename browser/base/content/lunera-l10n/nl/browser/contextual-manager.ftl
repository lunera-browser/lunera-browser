# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

contextual-manager-filter-input =
    .placeholder = Wachtwoorden zoeken
    .key = F
    .aria-label = Wachtwoorden zoeken
contextual-manager-menu-more-options-button =
    .title = Meer opties
contextual-manager-more-options-popup =
    .aria-label = Meer opties
contextual-manager-passwords-title = Wachtwoorden
contextual-manager-passwords-command-create = Wachtwoord toevoegen
contextual-manager-passwords-command-import-from-browser = Importeren uit een andere browser…
contextual-manager-passwords-command-import = Importeren uit een bestand…
contextual-manager-passwords-command-export = Wachtwoorden exporteren
contextual-manager-passwords-command-remove-all = Alle wachtwoorden verwijderen
contextual-manager-passwords-command-options = Opties
contextual-manager-passwords-command-help = Help
contextual-manager-passwords-export-os-auth-dialog-message-win = Voer je Windows-aanmeldgegevens in om je wachtwoorden te exporteren. Dit helpt de beveiliging van je accounts te beschermen.
contextual-manager-passwords-export-os-auth-dialog-message-macosx = opgeslagen wachtwoorden exporteren
contextual-manager-passwords-reveal-password-os-auth-dialog-message-win = Voer je Windows-aanmeldgegevens in om je wachtwoord te bekijken. Dit helpt de beveiliging van je accounts te beschermen.
contextual-manager-passwords-reveal-password-os-auth-dialog-message-macosx = het opgeslagen wachtwoord tonen
contextual-manager-passwords-edit-password-os-auth-dialog-message-win = Voer je Windows-aanmeldgegevens in om je wachtwoord te bewerken. Dit helpt de beveiliging van je accounts te beschermen.
contextual-manager-passwords-edit-password-os-auth-dialog-message-macosx = het opgeslagen wachtwoord bewerken
contextual-manager-passwords-copy-password-os-auth-dialog-message-win = Voer je Windows-aanmeldgegevens in om je wachtwoord te kopiëren. Dit helpt de beveiliging van je accounts te beschermen.
contextual-manager-passwords-copy-password-os-auth-dialog-message-macosx = het opgeslagen wachtwoord kopiëren
contextual-manager-passwords-import-file-picker-title = Wachtwoorden importeren
contextual-manager-passwords-import-file-picker-import-button = Importeren
contextual-manager-passwords-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-document
       *[other] CSV-bestand
    }
contextual-manager-passwords-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV-document
       *[other] TSV-bestand
    }
contextual-manager-passwords-import-success-heading =
    .heading = Wachtwoorden geïmporteerd
contextual-manager-passwords-import-success-message-2 = Nieuw: { $added }, bijgewerkt: { $modified }, duplicaten: { $no_change }, fouten: { $error }
contextual-manager-passwords-import-detailed-report = Gedetailleerd rapport bekijken
contextual-manager-passwords-import-success-button = Gereed
contextual-manager-passwords-import-error-heading-and-message =
    .heading = Kan wachtwoorden niet importeren
    .message = Zorg dat je bestand een kolom voor websites, gebruikersnamen en wachtwoorden bevat.
contextual-manager-passwords-import-error-button-try-again = Opnieuw proberen
contextual-manager-passwords-import-error-button-cancel = Annuleren
contextual-manager-passwords-import-learn-more = Meer info over wachtwoorden importeren
contextual-manager-passwords-export-success-heading =
    .heading = Wachtwoorden geëxporteerd
contextual-manager-passwords-export-success-button = Gereed
contextual-manager-export-passwords-dialog-title = Wachtwoorden naar bestand exporteren?
contextual-manager-export-passwords-dialog-message = Na het exporteren raden we aan het bestand te verwijderen, zodat anderen die dit apparaat gebruiken je wachtwoorden niet kunnen zien.
contextual-manager-export-passwords-dialog-confirm-button = Doorgaan met exporteren
contextual-manager-passwords-export-file-picker-title = Wachtwoorden exporteren uit { -brand-short-name }
contextual-manager-passwords-export-file-picker-default-filename = wachtwoorden
contextual-manager-passwords-export-file-picker-export-button = Exporteren
contextual-manager-passwords-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-document
       *[other] CSV-bestand
    }
contextual-manager-passwords-remove-all-title =
    { $total ->
        [1] Wachtwoord verwijderen?
       *[other] Alle { $total } wachtwoorden verwijderen?
    }
contextual-manager-passwords-remove-all-confirm =
    { $total ->
        [1] Ja, wachtwoord verwijderen
       *[other] Ja, wachtwoorden verwijderen
    }
contextual-manager-passwords-remove-all-confirm-button =
    { $total ->
        [1] Verwijderen
       *[other] Alles verwijderen
    }
contextual-manager-passwords-remove-all-message =
    { $total ->
        [1] Hiermee worden je in { -brand-short-name } opgeslagen wachtwoord en eventuele datalekwaarschuwingen verwijderd. Je kunt deze actie niet ongedaan maken.
       *[other] Hiermee worden de in { -brand-short-name } opgeslagen wachtwoorden en eventuele datalekwaarschuwingen verwijderd. Je kunt deze actie niet ongedaan maken.
    }
contextual-manager-passwords-remove-all-message-sync =
    { $total ->
        [1] Hiermee worden het in { -brand-short-name } opgeslagen wachtwoord op al je gesynchroniseerde apparaten en eventuele datalekwaarschuwingen verwijderd. Je kunt deze actie niet ongedaan maken.
       *[other] Hiermee worden alle in { -brand-short-name } opgeslagen wachtwoorden op al je gesynchroniseerde apparaten en eventuele datalekwaarschuwingen verwijderd. Je kunt deze actie niet ongedaan maken.
    }
contextual-manager-passwords-username-label = Gebruikersnaam
    .data-after = Gekopieerd
contextual-manager-passwords-password-label = Wachtwoord
    .data-after = Gekopieerd
contextual-manager-passwords-radiogroup-label =
    .aria-label = Wachtwoorden filteren
contextual-manager-passwords-add-password-success-heading =
    .heading = Wachtwoord toegevoegd voor { $url }
contextual-manager-passwords-add-password-success-button = Bekijken
contextual-manager-passwords-password-already-exists-error-heading =
    .heading = Er bestaan al een wachtwoord en gebruikersnaam voor { $url }
contextual-manager-passwords-password-already-exists-error-button = Naar wachtwoord
contextual-manager-passwords-update-password-success-heading =
    .heading = Wachtwoord opgeslagen
contextual-manager-passwords-update-password-success-button = Gereed
contextual-manager-passwords-update-username-success-heading-3 =
    .heading = Gebruikersnaam opgeslagen
contextual-manager-passwords-delete-password-success-heading =
    .heading =
        { $total ->
            [1] Wachtwoord verwijderd
           *[other] Wachtwoorden verwijderd
        }
contextual-manager-passwords-delete-password-success-button = Gereed
contextual-manager-passwords-radiobutton-all = Alle ({ $total })
contextual-manager-passwords-radiobutton-alerts = Waarschuwingen ({ $total })
contextual-manager-passwords-remove-login-card-title = Wachtwoord verwijderen?
contextual-manager-passwords-remove-login-card-message = Je kunt dit niet ongedaan maken.
contextual-manager-passwords-remove-login-card-back-message = Terug
contextual-manager-passwords-remove-login-card-remove-button = Verwijderen
contextual-manager-passwords-remove-login-card-cancel-button = Annuleren
contextual-manager-passwords-alert-card =
    .aria-label = Wachtwoordwaarschuwingen
contextual-manager-passwords-alert-back-button =
    .label = Terug
contextual-manager-passwords-alert-list =
    .aria-label = Lijst met waarschuwingen
contextual-manager-passwords-breached-origin-heading-and-message =
    .heading = Wachtwoordwijziging aanbevolen
    .message = Wachtwoorden van deze website zijn als gestolen of gelekt gemeld. Wijzig je wachtwoord om je account te beschermen.
contextual-manager-passwords-breached-origin-link-message = Hoe weet { -brand-product-name } van datalekken?
contextual-manager-passwords-change-password-button = Wachtwoord wijzigen
contextual-manager-passwords-vulnerable-password-heading-and-message =
    .heading = Wachtwoordwijziging aanbevolen
    .message = Dit wachtwoord is eenvoudig te raden. Wijzig je wachtwoord om je account te beschermen.
contextual-manager-passwords-vulnerable-password-link-message = Hoe weet { -brand-product-name } van zwakke wachtwoorden?
contextual-manager-passwords-no-username-heading-and-message =
    .heading = Voeg een gebruikersnaam toe
    .message = Voeg er een toe om sneller aan te melden.
contextual-manager-passwords-add-username-button = Gebruikersnaam toevoegen
contextual-manager-passwords-create-label =
    .label = Wachtwoord toevoegen
contextual-manager-passwords-update-label =
    .label = Wachtwoord bijwerken
contextual-manager-passwords-remove-label =
    .title = Wachtwoord verwijderen
contextual-manager-passwords-origin-tooltip = Voer het exacte adres in waar je je bij deze website aanmeldt.
contextual-manager-passwords-username-tooltip = Voer de gebruikersnaam, het e-mailadres of het accountnummer in waarmee je je aanmeldt.
contextual-manager-passwords-password-tooltip-2 = Voer het wachtwoord in om je bij dit account aan te melden.
contextual-manager-passwords-list-label =
    .aria-label = Wachtwoorden
contextual-manager-website-icon =
    .alt = Websitepictogram
contextual-manager-copy-icon =
    .alt = Kopiëren
contextual-manager-check-icon-username =
    .alt = Gekopieerd
contextual-manager-check-icon-password =
    .alt = Gekopieerd
contextual-manager-alert-icon =
    .alt = Waarschuwing
contextual-manager-origin-login-line =
    .aria-label = { $url } bezoeken
    .title = { $url } bezoeken
contextual-manager-origin-login-line-with-alert =
    .aria-label = { $url } bezoeken (waarschuwing)
    .title = { $url } bezoeken (waarschuwing)
contextual-manager-username-login-line =
    .aria-label = Gebruikersnaam { $username } kopiëren
    .title = Gebruikersnaam { $username } kopiëren
contextual-manager-username-login-line-with-alert =
    .aria-label = Gebruikersnaam { $username } kopiëren (waarschuwing)
    .title = Gebruikersnaam { $username } kopiëren (waarschuwing)
contextual-manager-password-login-line =
    .aria-label = Wachtwoord kopiëren
    .title = Wachtwoord kopiëren
contextual-manager-password-login-line-with-alert =
    .aria-label = Wachtwoord kopiëren (waarschuwing)
    .title = Wachtwoord kopiëren (waarschuwing)
contextual-manager-edit-login-button = Bewerken
    .tooltiptext = Wachtwoord bewerken
contextual-manager-view-alert-heading-2 =
    .heading =
        { $count ->
            [1] Waarschuwing bekijken
           *[other] Waarschuwingen bekijken
        }
contextual-manager-view-alert-button-2 =
    .tooltiptext =
        { $count ->
            [1] Waarschuwing nakijken
           *[other] Waarschuwingen nakijken
        }
contextual-manager-show-password-button =
    .aria-label = Wachtwoord tonen
    .title = Wachtwoord tonen
contextual-manager-hide-password-button =
    .aria-label = Wachtwoord verbergen
    .title = Wachtwoord verbergen
contextual-manager-passwords-no-passwords-found-header =
    .heading = Geen wachtwoorden gevonden
contextual-manager-passwords-no-passwords-found-message-2 = Probeer een andere term en zoek opnieuw.
contextual-manager-passwords-no-passwords-header-2 = Bewaar je wachtwoorden op een veilige plek
contextual-manager-passwords-no-passwords-message = Alle wachtwoorden zijn versleuteld en we letten op datalekken en waarschuwen je als je getroffen bent.
contextual-manager-passwords-no-passwords-get-started-message = Voeg ze hier toe om te beginnen.
contextual-manager-passwords-add-manually = Handmatig toevoegen
contextual-manager-passwords-discard-changes-heading-and-message =
    .heading = Sluiten zonder opslaan?
    .message = Je wijzigingen worden niet opgeslagen.
contextual-manager-passwords-discard-changes-close-button = Sluiten
contextual-manager-passwords-discard-changes-go-back-button = Teruggaan
contextual-manager-passwords-remove-all-passwords-checkbox =
    { $total ->
        [1] Ja, wachtwoord verwijderen
       *[other] Ja, wachtwoorden verwijderen
    }
contextual-manager-primary-password-reauth-header = Voer je hoofdwachtwoord in om je opgeslagen wachtwoorden te zien.
contextual-manager-primary-password-reauth-button = Hoofdwachtwoord invoeren
contextual-manager-primary-password-learn-more-link = Meer info

### en-US

## Passwords

contextual-manager-passwords-os-auth-dialog-caption = { -brand-full-name }

contextual-manager-passwords-origin-label = Website

## Login Form

## Password Card

## When the user has no saved passwords, we display the following messages to inform the user they can save
## their passwords safely and securely in Firefox:

## When the user cancels a login that's currently being edited, we display a message to confirm whether
## or not the user wants to discard their current edits to the login.
