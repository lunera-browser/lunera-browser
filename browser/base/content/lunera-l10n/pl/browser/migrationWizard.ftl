# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

migration-wizard-selection-header = Import danych przeglądarki
migration-wizard-selection-list = Wybierz dane do zaimportowania.
migration-wizard-migrator-display-name-file-password-csv = Hasła z pliku CSV
migration-wizard-migrator-display-name-file-bookmarks = Zakładki z pliku HTML
migration-imported-safari-reading-list = Lista do przeczytania (zaimportowana)
migration-imported-edge-reading-list = Lista do przeczytania (z importu)
migration-no-permissions-message = { -brand-short-name } nie ma dostępu do profili innych przeglądarek zainstalowanych na tym urządzeniu.
migration-no-permissions-instructions = Aby kontynuować import danych z innej przeglądarki, przyznaj programowi { -brand-short-name } dostęp do katalogu jej profilu.
migration-no-permissions-instructions-step1 = Kliknij „Kontynuuj”
migration-no-permissions-instructions-step2 = W oknie wyboru plików przejdź do <code>{ $permissionsPath }</code> i kliknij „Wybierz”
migration-all-available-data-label = Importuj wszystkie dostępne dane
migration-no-selected-data-label = Nie wybrano danych do importu
migration-selected-data-label = Importuj wybrane dane
migration-select-all-option-label = Zaznacz wszystko
migration-bookmarks-option-label = Zakładki
migration-favorites-option-label = Ulubione
migration-passwords-option-label = Zachowane hasła
migration-history-option-label = Historia przeglądania
migration-extensions-option-label = Rozszerzenia
migration-form-autofill-option-label = Dane autouzupełniania formularzy
migration-payment-methods-option-label = Metody płatności
migration-cookies-option-label = Ciasteczka
migration-session-option-label = Okna i karty
migration-otherdata-option-label = Inne dane
migration-passwords-from-file-progress-header = Import pliku z hasłami
migration-passwords-from-file-success-header = Pomyślnie zaimportowano hasła
migration-passwords-from-file = Wyszukiwanie haseł w pliku
migration-passwords-new = Nowe hasła
migration-passwords-updated = Istniejące hasła
migration-passwords-from-file-no-valid-data = Plik nie zawiera prawidłowych danych haseł. Wybierz inny plik.
migration-passwords-from-file-picker-title = Import pliku z hasłami
migration-passwords-from-file-csv-filter-title =
    { PLATFORM() ->
        [macos] Dokument CSV
       *[other] Plik CSV
    }
migration-passwords-from-file-tsv-filter-title =
    { PLATFORM() ->
        [macos] Dokument TSV
       *[other] Plik TSV
    }
migration-wizard-progress-success-new-passwords =
    { $newEntries ->
        [one] Dodano { $newEntries }
        [few] Dodano { $newEntries }
       *[many] Dodano { $newEntries }
    }
migration-wizard-progress-success-updated-passwords =
    { $updatedEntries ->
        [one] Zaktualizowano { $updatedEntries }
        [few] Zaktualizowano { $updatedEntries }
       *[many] Zaktualizowano { $updatedEntries }
    }
migration-bookmarks-from-file-picker-title = Import pliku z zakładkami
migration-bookmarks-from-file-progress-header = Importowanie zakładek
migration-bookmarks-from-file = Zakładki
migration-bookmarks-from-file-success-header = Pomyślnie zaimportowano zakładki
migration-bookmarks-from-file-no-valid-data = Plik nie zawiera żadnych zakładek. Wybierz inny plik.
migration-bookmarks-from-file-html-filter-title =
    { PLATFORM() ->
        [macos] Dokument HTML
       *[other] Plik HTML
    }
migration-bookmarks-from-file-json-filter-title = Plik JSON
migration-wizard-progress-success-new-bookmarks =
    { $newEntries ->
        [one] { $newEntries } zakładka
        [few] { $newEntries } zakładki
       *[many] { $newEntries } zakładek
    }
migration-import-button-label = Importuj
migration-choose-to-import-from-file-button-label = Importuj z pliku
migration-import-from-file-button-label = Wybierz plik
migration-cancel-button-label = Anuluj
migration-done-button-label = Gotowe
migration-continue-button-label = Kontynuuj
migration-wizard-import-browser-no-browsers = { -brand-short-name } nie znalazł żadnych programów zawierających zakładki, historię lub hasła.
migration-wizard-import-browser-no-resources = Wystąpił błąd. { -brand-short-name } nie może znaleźć w tym profilu przeglądarki żadnych danych do zaimportowania.
migration-list-bookmark-label = zakładki
migration-list-favorites-label = ulubione
migration-list-password-label = hasła
migration-list-history-label = historia
migration-list-extensions-label = rozszerzenia
migration-list-autofill-label = dane autouzupełniania
migration-list-payment-methods-label = metody płatności
migration-wizard-progress-header = Importowanie danych
migration-wizard-progress-done-header = Pomyślnie zaimportowano dane
migration-wizard-progress-done-with-warnings-header = Ukończono import danych
migration-wizard-progress-icon-in-progress =
    .aria-label = Importowanie…
migration-wizard-progress-icon-completed =
    .aria-label = Ukończono
migration-safari-password-import-header = Import haseł z innej przeglądarki
migration-safari-password-import-post-sequoia-step1 = Otwórz <a data-l10n-name="macos-passwords-app">aplikację Hasła</a> na komputerze Mac
migration-safari-password-import-post-sequoia-step2 = Na pasku menu u góry ekranu wybierz Plik > Eksportuj wszystkie hasła do pliku…
migration-safari-password-import-post-sequoia-step3 = Zapisz plik
migration-safari-password-import-post-sequoia-step4 = Wybierz zapisany plik
migration-safari-password-import-steps-header = Aby zaimportować hasła:
migration-safari-password-import-step1 = W przeglądarce źródłowej otwórz jej menu i przejdź do Preferencje > Hasła
migration-safari-password-import-step2 = Kliknij przycisk <img data-l10n-name="safari-icon-3dots"/> i wybierz „Eksportuj wszystkie hasła”
migration-safari-password-import-step3 = Zapisz plik z hasłami
migration-safari-password-import-step4 = Użyj poniżej przycisku „Wybierz plik”, aby wskazać zapisany plik z hasłami
migration-chrome-windows-password-import-header = Jak zaimportować hasła z innej przeglądarki
migration-chrome-windows-password-import-steps-header = W przeglądarce źródłowej:
migration-chrome-windows-password-import-step1 = Otwórz menu główne <img data-l10n-name="chrome-icon-3dots"/> i przejdź do menedżera haseł.
migration-chrome-windows-password-import-step2 = Wybierz z menu „Ustawienia”.
migration-chrome-windows-password-import-step3 = Wybierz „Pobierz plik” i zapisz go na urządzeniu.
migration-chrome-windows-password-import-step4 = Wróć tutaj i kliknij „Wybierz plik”, aby dokończyć import.
migration-manual-password-import-skip-button = Pomiń
migration-manual-password-import-cancel-button = Anuluj
migration-manual-password-import-select-button = Wybierz plik
migration-wizard-progress-success-bookmarks =
    { $quantity ->
        [one] { $quantity } zakładka
        [few] { $quantity } zakładki
       *[many] { $quantity } zakładek
    }
migration-wizard-progress-success-favorites =
    { $quantity ->
        [one] { $quantity } ulubiona strona
        [few] { $quantity } ulubione strony
       *[many] { $quantity } ulubionych stron
    }
migration-wizard-progress-success-extensions =
    { $quantity ->
        [one] { $quantity } rozszerzenie
        [few] { $quantity } rozszerzenia
       *[many] { $quantity } rozszerzeń
    }
migration-wizard-progress-partial-success-extensions = Rozszerzenia: { $matched } z { $quantity }
migration-wizard-progress-extensions-support-link = Jak { -brand-product-name } dopasowuje rozszerzenia
migration-wizard-progress-no-matched-extensions = Brak pasujących rozszerzeń
migration-wizard-progress-extensions-addons-link = Przeglądaj rozszerzenia dla { -brand-short-name }
migration-wizard-progress-success-passwords =
    { $quantity ->
        [one] { $quantity } hasło
        [few] { $quantity } hasła
       *[many] { $quantity } haseł
    }
migration-wizard-progress-success-history =
    { $maxAgeInDays ->
        [one] Z ostatniego dnia
        [few] Z ostatnich { $maxAgeInDays } dni
       *[many] Z ostatnich { $maxAgeInDays } dni
    }
migration-wizard-progress-success-formdata = Historia formularzy
migration-wizard-progress-success-payment-methods =
    { $quantity ->
        [one] { $quantity } metoda płatności
        [few] { $quantity } metody płatności
       *[many] { $quantity } metod płatności
    }
migration-wizard-safari-permissions-sub-header = Aby zaimportować zakładki i historię przeglądania:
migration-wizard-safari-instructions-continue = Kliknij „Kontynuuj”
migration-wizard-safari-instructions-folder = Zaznacz na liście katalog przeglądarki źródłowej i kliknij „Otwórz”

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
