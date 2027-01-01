# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

migration-wizard-selection-header = Browserdaten importieren
migration-wizard-selection-list = Wähle die Daten aus, die importiert werden sollen.
migration-wizard-migrator-display-name-file-password-csv = Passwörter aus CSV-Datei
migration-wizard-migrator-display-name-file-bookmarks = Lesezeichen aus HTML-Datei
migration-imported-safari-reading-list = Leseliste (importiert)
migration-imported-edge-reading-list = Leseliste (importiert)
migration-no-permissions-message = { -brand-short-name } hat keinen Zugriff auf Profile anderer Browser auf diesem Gerät.
migration-no-permissions-instructions = Um Daten aus einem anderen Browser zu importieren, gewähre { -brand-short-name } Zugriff auf dessen Profilordner.
migration-no-permissions-instructions-step1 = Wähle „Weiter“
migration-no-permissions-instructions-step2 = Öffne in der Dateiauswahl <code>{ $permissionsPath }</code> und wähle „Auswählen“
migration-all-available-data-label = Alle verfügbaren Daten importieren
migration-no-selected-data-label = Keine Daten zum Importieren ausgewählt
migration-selected-data-label = Ausgewählte Daten importieren
migration-select-all-option-label = Alles auswählen
migration-bookmarks-option-label = Lesezeichen
migration-favorites-option-label = Favoriten
migration-passwords-option-label = Gespeicherte Passwörter
migration-history-option-label = Browserverlauf
migration-extensions-option-label = Erweiterungen
migration-form-autofill-option-label = Daten zum automatischen Ausfüllen
migration-payment-methods-option-label = Zahlungsmethoden
migration-session-option-label = Fenster und Tabs
migration-otherdata-option-label = Andere Daten
migration-passwords-from-file-progress-header = Passwortdatei importieren
migration-passwords-from-file-success-header = Passwörter erfolgreich importiert
migration-passwords-from-file = Datei wird auf Passwörter überprüft
migration-passwords-new = Neue Passwörter
migration-passwords-updated = Vorhandene Passwörter
migration-passwords-from-file-no-valid-data = Die Datei enthält keine gültigen Passwortdaten. Wähle eine andere Datei.
migration-passwords-from-file-picker-title = Passwortdatei importieren
migration-passwords-from-file-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV-Dokument
       *[other] CSV-Datei
    }
migration-passwords-from-file-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV-Dokument
       *[other] TSV-Datei
    }
migration-wizard-progress-success-new-passwords =
    { $newEntries ->
        [one] { $newEntries } hinzugefügt
       *[other] { $newEntries } hinzugefügt
    }
migration-wizard-progress-success-updated-passwords =
    { $updatedEntries ->
        [one] { $updatedEntries } aktualisiert
       *[other] { $updatedEntries } aktualisiert
    }
migration-bookmarks-from-file-picker-title = Lesezeichendatei importieren
migration-bookmarks-from-file-progress-header = Lesezeichen werden importiert
migration-bookmarks-from-file = Lesezeichen
migration-bookmarks-from-file-success-header = Lesezeichen erfolgreich importiert
migration-bookmarks-from-file-no-valid-data = Die Datei enthält keine Lesezeichendaten. Wähle eine andere Datei.
migration-bookmarks-from-file-html-filter-title =
    { PLATFORM() ->
        [macos] HTML-Dokument
       *[other] HTML-Datei
    }
migration-bookmarks-from-file-json-filter-title = JSON-Datei
migration-wizard-progress-success-new-bookmarks =
    { $newEntries ->
        [one] { $newEntries } Lesezeichen
       *[other] { $newEntries } Lesezeichen
    }
migration-import-button-label = Importieren
migration-choose-to-import-from-file-button-label = Aus Datei importieren
migration-import-from-file-button-label = Datei auswählen
migration-cancel-button-label = Abbrechen
migration-done-button-label = Fertig
migration-continue-button-label = Weiter
migration-wizard-import-browser-no-browsers = { -brand-short-name } konnte keine Programme finden, die Lesezeichen, Verlauf oder Passwörter enthalten.
migration-wizard-import-browser-no-resources = Es ist ein Fehler aufgetreten. { -brand-short-name } kann in diesem Browserprofil keine Daten zum Importieren finden.
migration-list-bookmark-label = Lesezeichen
migration-list-favorites-label = Favoriten
migration-list-password-label = Passwörter
migration-list-history-label = Verlauf
migration-list-extensions-label = Erweiterungen
migration-list-autofill-label = Daten zum automatischen Ausfüllen
migration-list-payment-methods-label = Zahlungsmethoden
migration-wizard-progress-header = Daten werden importiert
migration-wizard-progress-done-header = Daten erfolgreich importiert
migration-wizard-progress-done-with-warnings-header = Datenimport abgeschlossen
migration-wizard-progress-icon-in-progress =
    .aria-label = Wird importiert…
migration-wizard-progress-icon-completed =
    .aria-label = Abgeschlossen
migration-safari-password-import-header = Passwörter aus dem anderen Browser importieren
migration-safari-password-import-post-sequoia-step1 = Öffne die <a data-l10n-name="macos-passwords-app">App „Passwörter“</a> auf deinem Mac
migration-safari-password-import-post-sequoia-step2 = Wähle in der Menüleiste oben auf dem Bildschirm Ablage > Alle Passwörter in Datei exportieren…
migration-safari-password-import-post-sequoia-step3 = Speichere die Datei
migration-safari-password-import-post-sequoia-step4 = Wähle die gespeicherte Datei aus
migration-safari-password-import-steps-header = So importierst du Passwörter aus dem anderen Browser:
migration-safari-password-import-step1 = Öffne im anderen Browser das Programmmenü und gehe zu Einstellungen > Passwörter
migration-safari-password-import-step2 = Klicke auf die Schaltfläche <img data-l10n-name="safari-icon-3dots"/> und wähle „Alle Passwörter exportieren“
migration-safari-password-import-step3 = Speichere die Passwortdatei
migration-safari-password-import-step4 = Wähle unten mit „Datei auswählen“ die gespeicherte Passwortdatei aus
migration-chrome-windows-password-import-header = So importierst du Passwörter aus dem anderen Browser
migration-chrome-windows-password-import-steps-header = Im anderen Browser:
migration-chrome-windows-password-import-step1 = Öffne das Hauptmenü <img data-l10n-name="chrome-icon-3dots"/> und gehe zu „Passwörter und Autofill“ > Passwortmanager.
migration-chrome-windows-password-import-step2 = Wähle im Menü „Einstellungen“.
migration-chrome-windows-password-import-step3 = Wähle „Datei herunterladen“ und speichere die Datei auf deinem Gerät.
migration-chrome-windows-password-import-step4 = Kehre hierher zurück und klicke auf „Datei auswählen“, um den Import abzuschließen.
migration-manual-password-import-skip-button = Überspringen
migration-manual-password-import-cancel-button = Abbrechen
migration-manual-password-import-select-button = Datei auswählen
migration-wizard-progress-success-bookmarks =
    { $quantity ->
        [one] { $quantity } Lesezeichen
       *[other] { $quantity } Lesezeichen
    }
migration-wizard-progress-success-favorites =
    { $quantity ->
        [one] { $quantity } Favorit
       *[other] { $quantity } Favoriten
    }
migration-wizard-progress-success-extensions =
    { $quantity ->
        [one] { $quantity } Erweiterung
       *[other] { $quantity } Erweiterungen
    }
migration-wizard-progress-partial-success-extensions = { $matched } von { $quantity } Erweiterungen
migration-wizard-progress-extensions-support-link = Wie { -brand-product-name } passende Erweiterungen findet
migration-wizard-progress-no-matched-extensions = Keine passenden Erweiterungen
migration-wizard-progress-extensions-addons-link = Erweiterungen für { -brand-short-name } durchsuchen
migration-wizard-progress-success-passwords =
    { $quantity ->
        [one] { $quantity } Passwort
       *[other] { $quantity } Passwörter
    }
migration-wizard-progress-success-history =
    { $maxAgeInDays ->
        [one] Vom letzten Tag
       *[other] Von den letzten { $maxAgeInDays } Tagen
    }
migration-wizard-progress-success-formdata = Formularverlauf
migration-wizard-progress-success-payment-methods =
    { $quantity ->
        [one] { $quantity } Zahlungsmethode
       *[other] { $quantity } Zahlungsmethoden
    }
migration-wizard-safari-permissions-sub-header = So importierst du Lesezeichen und Verlauf aus dem anderen Browser:
migration-wizard-safari-instructions-continue = Wähle „Weiter“
migration-wizard-safari-instructions-folder = Wähle in der Liste den Ordner des anderen Browsers aus und klicke auf „Öffnen“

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
