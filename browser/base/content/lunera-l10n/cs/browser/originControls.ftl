# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

origin-controls-no-access =
    .label = Rozšíření nemůže číst ani měnit data
origin-controls-quarantined-status =
    .label = Rozšíření není na omezených serverech povoleno
origin-controls-quarantined-allow =
    .label = Povolit na omezených serverech
origin-controls-options =
    .label = Rozšíření může číst a měnit data:
origin-controls-option-all-domains =
    .label = Na všech serverech
origin-controls-option-when-clicked =
    .label = Jen po klepnutí
origin-controls-option-always-on =
    .label = Vždy povolit na { $domain }
origin-controls-state-no-access = Nemůže číst ani měnit data na tomto serveru
origin-controls-state-quarantined = Na tomto serveru nepovoleno organizací { -vendor-short-name }
origin-controls-state-always-on = Může vždy číst a měnit data na tomto serveru
origin-controls-state-when-clicked = Ke čtení a změně dat je potřeba oprávnění
origin-controls-state-hover-run-visit-only = Spustit jen pro tuto návštěvu
origin-controls-state-runnable-hover-open = Otevřít rozšíření
origin-controls-state-runnable-hover-run = Spustit rozšíření
origin-controls-state-temporary-access = Může číst a měnit data během této návštěvy
origin-controls-toolbar-button-permission-needed =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        Vyžaduje oprávnění
origin-controls-toolbar-button-quarantined =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        Na tomto serveru nepovoleno organizací { -vendor-short-name }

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
