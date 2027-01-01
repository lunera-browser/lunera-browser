# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

migration-wizard-selection-header = Browsergegevens importeren
migration-wizard-selection-list = Selecteer de gegevens die je wilt importeren.
migration-wizard-migrator-display-name-file-password-csv = Wachtwoorden uit CSV-bestand
migration-wizard-migrator-display-name-file-bookmarks = Bladwijzers uit HTML-bestand
migration-imported-safari-reading-list = Leeslijst (geïmporteerd)
migration-imported-edge-reading-list = Leeslijst (geïmporteerd)
migration-no-permissions-message = { -brand-short-name } heeft geen toegang tot profielen van andere browsers die op dit apparaat zijn geïnstalleerd.
migration-no-permissions-instructions = Geef { -brand-short-name } toegang tot de profielmap om door te gaan met het importeren van gegevens uit een andere browser.
migration-no-permissions-instructions-step1 = Selecteer ‘Doorgaan’
migration-no-permissions-instructions-step2 = Navigeer in de bestandskiezer naar <code>{ $permissionsPath }</code> en kies ‘Selecteren’
migration-all-available-data-label = Alle beschikbare gegevens importeren
migration-no-selected-data-label = Geen gegevens geselecteerd om te importeren
migration-selected-data-label = Geselecteerde gegevens importeren
migration-select-all-option-label = Alles selecteren
migration-bookmarks-option-label = Bladwijzers
migration-favorites-option-label = Favorieten
migration-passwords-option-label = Opgeslagen wachtwoorden
migration-history-option-label = Surfgeschiedenis
migration-extensions-option-label = Extensies
migration-form-autofill-option-label = Gegevens voor automatisch invullen
migration-payment-methods-option-label = Betaalmethoden
migration-session-option-label = Vensters en tabbladen
migration-otherdata-option-label = Overige gegevens
migration-passwords-from-file-progress-header = Wachtwoordenbestand importeren
migration-passwords-from-file-success-header = Wachtwoorden geïmporteerd
migration-passwords-from-file = Bestand controleren op wachtwoorden
migration-passwords-new = Nieuwe wachtwoorden
migration-passwords-updated = Bestaande wachtwoorden
migration-passwords-from-file-no-valid-data = Het bestand bevat geen geldige wachtwoordgegevens. Kies een ander bestand.
migration-passwords-from-file-picker-title = Wachtwoordenbestand importeren
migration-passwords-from-file-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-document
       *[other] CSV-bestand
    }
migration-passwords-from-file-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV-document
       *[other] TSV-bestand
    }
migration-wizard-progress-success-new-passwords =
    { $newEntries ->
        [one] { $newEntries } toegevoegd
       *[other] { $newEntries } toegevoegd
    }
migration-wizard-progress-success-updated-passwords =
    { $updatedEntries ->
        [one] { $updatedEntries } bijgewerkt
       *[other] { $updatedEntries } bijgewerkt
    }
migration-bookmarks-from-file-picker-title = Bladwijzerbestand importeren
migration-bookmarks-from-file-progress-header = Bladwijzers importeren
migration-bookmarks-from-file = Bladwijzers
migration-bookmarks-from-file-success-header = Bladwijzers geïmporteerd
migration-bookmarks-from-file-no-valid-data = Het bestand bevat geen bladwijzergegevens. Kies een ander bestand.
migration-bookmarks-from-file-html-filter-title =
    { PLATFORM() ->
        [macos] HTML-document
       *[other] HTML-bestand
    }
migration-bookmarks-from-file-json-filter-title = JSON-bestand
migration-wizard-progress-success-new-bookmarks =
    { $newEntries ->
        [one] { $newEntries } bladwijzer
       *[other] { $newEntries } bladwijzers
    }
migration-import-button-label = Importeren
migration-choose-to-import-from-file-button-label = Importeren uit bestand
migration-import-from-file-button-label = Bestand selecteren
migration-cancel-button-label = Annuleren
migration-done-button-label = Gereed
migration-continue-button-label = Doorgaan
migration-wizard-import-browser-no-browsers = { -brand-short-name } heeft geen programma’s gevonden met bladwijzers, geschiedenis of wachtwoorden.
migration-wizard-import-browser-no-resources = Er is een fout opgetreden. { -brand-short-name } vindt geen gegevens om uit dat browserprofiel te importeren.
migration-list-bookmark-label = bladwijzers
migration-list-favorites-label = favorieten
migration-list-password-label = wachtwoorden
migration-list-history-label = geschiedenis
migration-list-extensions-label = extensies
migration-list-autofill-label = gegevens voor automatisch invullen
migration-list-payment-methods-label = betaalmethoden
migration-wizard-progress-header = Gegevens importeren
migration-wizard-progress-done-header = Gegevens geïmporteerd
migration-wizard-progress-done-with-warnings-header = Importeren van gegevens voltooid
migration-wizard-progress-icon-in-progress =
    .aria-label = Importeren…
migration-wizard-progress-icon-completed =
    .aria-label = Voltooid
migration-safari-password-import-header = Wachtwoorden uit de andere browser importeren
migration-safari-password-import-post-sequoia-step1 = Open de <a data-l10n-name="macos-passwords-app">app Wachtwoorden</a> op je Mac
migration-safari-password-import-post-sequoia-step2 = Kies in de menubalk bovenaan het scherm Archief > Exporteer alle wachtwoorden naar bestand…
migration-safari-password-import-post-sequoia-step3 = Sla het bestand op
migration-safari-password-import-post-sequoia-step4 = Selecteer het opgeslagen bestand
migration-safari-password-import-steps-header = Zo importeer je wachtwoorden:
migration-safari-password-import-step1 = Open in de andere browser het menu met de naam van de browser en ga naar Voorkeuren > Wachtwoorden
migration-safari-password-import-step2 = Selecteer de knop <img data-l10n-name="safari-icon-3dots"/> en kies ‘Exporteer alle wachtwoorden’
migration-safari-password-import-step3 = Sla het wachtwoordenbestand op
migration-safari-password-import-step4 = Gebruik ‘Bestand selecteren’ hieronder om het opgeslagen wachtwoordenbestand te kiezen
migration-chrome-windows-password-import-header = Wachtwoorden uit de andere browser importeren
migration-chrome-windows-password-import-steps-header = In de andere browser:
migration-chrome-windows-password-import-step1 = Open het hoofdmenu <img data-l10n-name="chrome-icon-3dots"/> en ga naar Wachtwoorden en automatisch invullen > Wachtwoordbeheer.
migration-chrome-windows-password-import-step2 = Selecteer ‘Instellingen’ in het menu.
migration-chrome-windows-password-import-step3 = Kies ‘Bestand downloaden’ en sla het op je apparaat op.
migration-chrome-windows-password-import-step4 = Kom hier terug en kies ‘Bestand selecteren’ om het importeren te voltooien.
migration-manual-password-import-skip-button = Overslaan
migration-manual-password-import-cancel-button = Annuleren
migration-manual-password-import-select-button = Bestand selecteren
migration-wizard-progress-success-bookmarks =
    { $quantity ->
        [one] { $quantity } bladwijzer
       *[other] { $quantity } bladwijzers
    }
migration-wizard-progress-success-favorites =
    { $quantity ->
        [one] { $quantity } favoriet
       *[other] { $quantity } favorieten
    }
migration-wizard-progress-success-extensions =
    { $quantity ->
        [one] { $quantity } extensie
       *[other] { $quantity } extensies
    }
migration-wizard-progress-partial-success-extensions = { $matched } van { $quantity } extensies
migration-wizard-progress-extensions-support-link = Ontdek hoe { -brand-product-name } extensies koppelt
migration-wizard-progress-no-matched-extensions = Geen overeenkomende extensies
migration-wizard-progress-extensions-addons-link = Extensies voor { -brand-short-name } bekijken
migration-wizard-progress-success-passwords =
    { $quantity ->
        [one] { $quantity } wachtwoord
       *[other] { $quantity } wachtwoorden
    }
migration-wizard-progress-success-history =
    { $maxAgeInDays ->
        [one] Van de afgelopen dag
       *[other] Van de afgelopen { $maxAgeInDays } dagen
    }
migration-wizard-progress-success-formdata = Formuliergeschiedenis
migration-wizard-progress-success-payment-methods =
    { $quantity ->
        [one] { $quantity } betaalmethode
       *[other] { $quantity } betaalmethoden
    }
migration-wizard-safari-permissions-sub-header = Zo importeer je bladwijzers en surfgeschiedenis:
migration-wizard-safari-instructions-continue = Selecteer ‘Doorgaan’
migration-wizard-safari-instructions-folder = Selecteer de map van de andere browser in de lijst en kies ‘Open’

### en-US

# Shown in the new migration wizard's dropdown selector for choosing the browser
# to import from. This variant is shown when the selected browser doesn't support
# user profiles, and so we only show the browser name.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
migration-wizard-selection-option-without-profile = { $sourceBrowser }

# Shown in the new migration wizard's dropdown selector for choosing the browser
# and user profile to import from. This variant is shown when the selected browser
# supports user profiles.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
#  $profileName (String): the name of the user profile to import from.
migration-wizard-selection-option-with-profile = { $sourceBrowser } — { $profileName }

# Each migrator is expected to include a display name string, and that display
# name string should have a key with "migration-wizard-migrator-display-name-"
# as a prefix followed by the unique identification key for the migrator.

migration-wizard-migrator-display-name-brave = Brave
migration-wizard-migrator-display-name-canary = Chrome Canary
migration-wizard-migrator-display-name-chrome = Chrome
migration-wizard-migrator-display-name-chrome-beta = Chrome Beta
migration-wizard-migrator-display-name-chrome-dev = Chrome Dev
migration-wizard-migrator-display-name-chromium = Chromium
migration-wizard-migrator-display-name-chromium-360se = 360 Secure Browser
migration-wizard-migrator-display-name-chromium-edge = Microsoft Edge
migration-wizard-migrator-display-name-chromium-edge-beta = Microsoft Edge Beta
migration-wizard-migrator-display-name-edge-legacy = Microsoft Edge Legacy
migration-wizard-migrator-display-name-firefox = Firefox

migration-wizard-migrator-display-name-ie = Microsoft Internet Explorer
migration-wizard-migrator-display-name-opera = Opera
migration-wizard-migrator-display-name-opera-gx = Opera GX
migration-wizard-migrator-display-name-safari = Safari
migration-wizard-migrator-display-name-vivaldi = Vivaldi

migration-source-name-ie = Internet Explorer
migration-source-name-edge = Microsoft Edge
migration-source-name-chrome = Google Chrome

## These strings are shown if the selected browser data directory is unreadable.
## In practice, this tends to only occur on Linux when Firefox
## is installed as a Snap.

## These strings will be displayed based on how many resources are selected to import

##

migration-cookies-option-label = Cookies

## These strings will be used to create a dynamic list of items that can be
## imported. The list will be created using Intl.ListFormat(), so it will
## follow each locale's rules, and the first item will be capitalized by code.
## When applicable, the resources should be in their plural form.
## For example, a possible list could be "Bookmarks, passwords and autofill data".

##

## These instructions only appear and are applicable on versions of macOS before
## Sequoia (macOS 15). They can be removed once importing on pre-Sequoia macOS
## is no longer supported.

##

## The import process identifies extensions installed in other supported
## browsers and installs the corresponding (matching) extensions compatible
## with Firefox, if available.

##

migration-wizard-migrator-display-name-chromium-edge-dev = Microsoft Edge Dev
migration-wizard-migrator-display-name-chromium-edge-canary = Microsoft Edge Canary
migration-wizard-migrator-display-name-helium = Helium
migration-wizard-migrator-display-name-yandex = Yandex Browser
migration-wizard-migrator-display-name-thorium = Thorium
migration-wizard-migrator-display-name-supermium = Supermium
migration-wizard-migrator-display-name-comet = Comet
migration-wizard-migrator-display-name-arc = Arc
migration-wizard-migrator-display-name-dia = Dia
migration-wizard-migrator-display-name-phi = Phi
migration-wizard-migrator-display-name-opera-air = Opera Air
migration-wizard-migrator-display-name-brave-beta = Brave Beta
migration-wizard-migrator-display-name-brave-nightly = Brave Nightly
migration-wizard-migrator-display-name-whale = Naver Whale
migration-wizard-migrator-display-name-coccoc = Cốc Cốc
migration-wizard-migrator-display-name-avg-secure = AVG Secure Browser
migration-wizard-migrator-display-name-ccleaner = CCleaner Browser
migration-wizard-migrator-display-name-slimjet = Slimjet
migration-wizard-migrator-display-name-iridium = Iridium
migration-wizard-migrator-display-name-avast-secure = Avast Secure Browser
migration-wizard-migrator-display-name-cent = Cent Browser
migration-wizard-migrator-display-name-mozilla-firefox = Firefox
migration-wizard-migrator-display-name-zen = Zen Browser
migration-wizard-migrator-display-name-librewolf = LibreWolf
migration-wizard-migrator-display-name-waterfox = Waterfox
migration-wizard-migrator-display-name-floorp = Floorp
