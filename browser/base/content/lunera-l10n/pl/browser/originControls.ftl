# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

origin-controls-no-access =
    .label = Rozszerzenie nie może odczytywać ani zmieniać danych
origin-controls-quarantined-status =
    .label = Rozszerzenie niedozwolone na witrynach z ograniczeniami
origin-controls-quarantined-allow =
    .label = Zezwól na witrynach z ograniczeniami
origin-controls-options =
    .label = Rozszerzenie może odczytywać i zmieniać dane:
origin-controls-option-all-domains =
    .label = Na wszystkich witrynach
origin-controls-option-when-clicked =
    .label = Tylko po kliknięciu
origin-controls-option-always-on =
    .label = Zawsze zezwalaj na { $domain }
origin-controls-state-no-access = Nie może odczytywać ani zmieniać danych na tej witrynie
origin-controls-state-quarantined = Niedozwolone na tej witrynie przez { -vendor-short-name }
origin-controls-state-always-on = Może zawsze odczytywać i zmieniać dane na tej witrynie
origin-controls-state-when-clicked = Potrzebne uprawnienie do odczytywania i zmieniania danych
origin-controls-state-hover-run-visit-only = Uruchom tylko podczas tej wizyty
origin-controls-state-runnable-hover-open = Otwórz rozszerzenie
origin-controls-state-runnable-hover-run = Uruchom rozszerzenie
origin-controls-state-temporary-access = Może odczytywać i zmieniać dane podczas tej wizyty
origin-controls-toolbar-button-permission-needed =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        Potrzebne uprawnienie
origin-controls-toolbar-button-quarantined =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        Niedozwolone na tej witrynie przez { -vendor-short-name }

### en-US

## These strings appear in Origin Controls for Extensions.  Currently,
## they are visible in the context menu for extension toolbar buttons,
## and are used to inform the user how the extension can access their
## data for the current website, and allow them to control it.

## These strings are used to map Origin Controls states to user-friendly
## messages. They currently appear in the unified extensions panel.

## Extension's toolbar button.
## Variables:
##   $extensionTitle (String) - Extension name or title message.

origin-controls-toolbar-button =
    .label = { $extensionTitle }
    .tooltiptext = { $extensionTitle }
