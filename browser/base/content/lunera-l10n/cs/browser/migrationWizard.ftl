# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

migration-wizard-selection-header = Import dat prohlížeče
migration-wizard-selection-list = Vyber data, která chceš importovat.
migration-wizard-migrator-display-name-file-password-csv = Hesla ze souboru CSV
migration-wizard-migrator-display-name-file-bookmarks = Záložky ze souboru HTML
migration-imported-safari-reading-list = Seznam četby (importovaný)
migration-imported-edge-reading-list = Seznam četby (z importu)
migration-no-permissions-message = { -brand-short-name } nemá přístup k profilům jiných prohlížečů nainstalovaných na tomto zařízení.
migration-no-permissions-instructions = Chceš-li pokračovat v importu dat z jiného prohlížeče, povol aplikaci { -brand-short-name } přístup k jeho složce s profilem.
migration-no-permissions-instructions-step1 = Zvol „Pokračovat“
migration-no-permissions-instructions-step2 = V dialogu pro výběr souboru přejdi do <code>{ $permissionsPath }</code> a zvol „Vybrat“
migration-all-available-data-label = Importovat všechna dostupná data
migration-no-selected-data-label = K importu nejsou vybrána žádná data
migration-selected-data-label = Importovat vybraná data
migration-select-all-option-label = Vybrat vše
migration-bookmarks-option-label = Záložky
migration-favorites-option-label = Oblíbené položky
migration-passwords-option-label = Uložená hesla
migration-history-option-label = Historie prohlížení
migration-extensions-option-label = Rozšíření
migration-form-autofill-option-label = Data automatického vyplňování formulářů
migration-payment-methods-option-label = Platební metody
migration-session-option-label = Okna a panely
migration-otherdata-option-label = Ostatní data
migration-passwords-from-file-progress-header = Import souboru s hesly
migration-passwords-from-file-success-header = Hesla úspěšně importována
migration-passwords-from-file = Hledání hesel v souboru
migration-passwords-new = Nová hesla
migration-passwords-updated = Existující hesla
migration-passwords-from-file-no-valid-data = Soubor neobsahuje žádná platná data hesel. Vyber jiný soubor.
migration-passwords-from-file-picker-title = Import souboru s hesly
migration-passwords-from-file-csv-filter-title =
    { PLATFORM() ->
        [macos] Dokument CSV
       *[other] Soubor CSV
    }
migration-passwords-from-file-tsv-filter-title =
    { PLATFORM() ->
        [macos] Dokument TSV
       *[other] Soubor TSV
    }
migration-wizard-progress-success-new-passwords =
    { $newEntries ->
        [one] { $newEntries } přidáno
        [few] { $newEntries } přidána
       *[other] { $newEntries } přidáno
    }
migration-wizard-progress-success-updated-passwords =
    { $updatedEntries ->
        [one] { $updatedEntries } aktualizováno
        [few] { $updatedEntries } aktualizována
       *[other] { $updatedEntries } aktualizováno
    }
migration-bookmarks-from-file-picker-title = Import souboru se záložkami
migration-bookmarks-from-file-progress-header = Import záložek
migration-bookmarks-from-file = Záložky
migration-bookmarks-from-file-success-header = Záložky úspěšně importovány
migration-bookmarks-from-file-no-valid-data = Soubor neobsahuje žádné záložky. Vyber jiný soubor.
migration-bookmarks-from-file-html-filter-title =
    { PLATFORM() ->
        [macos] Dokument HTML
       *[other] Soubor HTML
    }
migration-bookmarks-from-file-json-filter-title = Soubor JSON
migration-wizard-progress-success-new-bookmarks =
    { $newEntries ->
        [one] { $newEntries } záložka
        [few] { $newEntries } záložky
       *[other] { $newEntries } záložek
    }
migration-import-button-label = Importovat
migration-choose-to-import-from-file-button-label = Importovat ze souboru
migration-import-from-file-button-label = Vybrat soubor
migration-cancel-button-label = Zrušit
migration-done-button-label = Hotovo
migration-continue-button-label = Pokračovat
migration-wizard-import-browser-no-browsers = { -brand-short-name } nenašel žádné programy, které by obsahovaly záložky, historii nebo hesla.
migration-wizard-import-browser-no-resources = Nastala chyba. { -brand-short-name } v tomto profilu prohlížeče nenašel žádná data k importu.
migration-list-bookmark-label = záložky
migration-list-favorites-label = oblíbené položky
migration-list-password-label = hesla
migration-list-history-label = historie
migration-list-extensions-label = rozšíření
migration-list-autofill-label = data automatického vyplňování
migration-list-payment-methods-label = platební metody
migration-wizard-progress-header = Import dat
migration-wizard-progress-done-header = Data úspěšně importována
migration-wizard-progress-done-with-warnings-header = Import dat dokončen
migration-wizard-progress-icon-in-progress =
    .aria-label = Importování…
migration-wizard-progress-icon-completed =
    .aria-label = Dokončeno
migration-safari-password-import-header = Import hesel z jiného prohlížeče
migration-safari-password-import-post-sequoia-step1 = Na Macu otevři <a data-l10n-name="macos-passwords-app">aplikaci Hesla</a>
migration-safari-password-import-post-sequoia-step2 = V řádku nabídek nahoře na obrazovce zvol Soubor > Exportovat všechna hesla do souboru…
migration-safari-password-import-post-sequoia-step3 = Ulož soubor
migration-safari-password-import-post-sequoia-step4 = Vyber uložený soubor
migration-safari-password-import-steps-header = Jak importovat hesla:
migration-safari-password-import-step1 = V původním prohlížeči otevři jeho nabídku a přejdi do Předvolby > Hesla
migration-safari-password-import-step2 = Klikni na tlačítko <img data-l10n-name="safari-icon-3dots"/> a zvol „Exportovat všechna hesla“
migration-safari-password-import-step3 = Ulož soubor s hesly
migration-safari-password-import-step4 = Tlačítkem „Vybrat soubor“ níže vyber uložený soubor s hesly
migration-chrome-windows-password-import-header = Jak importovat hesla
migration-chrome-windows-password-import-steps-header = V původním prohlížeči:
migration-chrome-windows-password-import-step1 = Otevři hlavní nabídku <img data-l10n-name="chrome-icon-3dots"/> a přejdi do správce hesel.
migration-chrome-windows-password-import-step2 = V nabídce zvol „Nastavení“.
migration-chrome-windows-password-import-step3 = Zvol „Stáhnout soubor“ a ulož ho do zařízení.
migration-chrome-windows-password-import-step4 = Vrať se sem a tlačítkem „Vybrat soubor“ import dokonči.
migration-manual-password-import-skip-button = Přeskočit
migration-manual-password-import-cancel-button = Zrušit
migration-manual-password-import-select-button = Vybrat soubor
migration-wizard-progress-success-bookmarks =
    { $quantity ->
        [one] { $quantity } záložka
        [few] { $quantity } záložky
       *[other] { $quantity } záložek
    }
migration-wizard-progress-success-favorites =
    { $quantity ->
        [one] { $quantity } oblíbená položka
        [few] { $quantity } oblíbené položky
       *[other] { $quantity } oblíbených položek
    }
migration-wizard-progress-success-extensions =
    { $quantity ->
        [one] { $quantity } rozšíření
        [few] { $quantity } rozšíření
       *[other] { $quantity } rozšíření
    }
migration-wizard-progress-partial-success-extensions = { $matched } z { $quantity } rozšíření
migration-wizard-progress-extensions-support-link = Jak { -brand-product-name } páruje rozšíření
migration-wizard-progress-no-matched-extensions = Žádná odpovídající rozšíření
migration-wizard-progress-extensions-addons-link = Procházet rozšíření pro { -brand-short-name }
migration-wizard-progress-success-passwords =
    { $quantity ->
        [one] { $quantity } heslo
        [few] { $quantity } hesla
       *[other] { $quantity } hesel
    }
migration-wizard-progress-success-history =
    { $maxAgeInDays ->
        [one] Za poslední den
        [few] Za poslední { $maxAgeInDays } dny
       *[other] Za posledních { $maxAgeInDays } dní
    }
migration-wizard-progress-success-formdata = Historie formulářů
migration-wizard-progress-success-payment-methods =
    { $quantity ->
        [one] { $quantity } platební metoda
        [few] { $quantity } platební metody
       *[other] { $quantity } platebních metod
    }
migration-wizard-safari-permissions-sub-header = Jak importovat záložky a historii prohlížení:
migration-wizard-safari-instructions-continue = Zvol „Pokračovat“
migration-wizard-safari-instructions-folder = V seznamu vyber složku prohlížeče a zvol „Otevřít“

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
