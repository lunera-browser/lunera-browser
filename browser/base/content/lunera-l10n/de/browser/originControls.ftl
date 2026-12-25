# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

origin-controls-no-access =
    .label = Erweiterung kann keine Daten lesen und ändern
origin-controls-quarantined-status =
    .label = Erweiterung auf eingeschränkten Websites nicht erlaubt
origin-controls-quarantined-allow =
    .label = Auf eingeschränkten Websites erlauben
origin-controls-options =
    .label = Erweiterung kann Daten lesen und ändern:
origin-controls-option-all-domains =
    .label = Auf allen Websites
origin-controls-option-when-clicked =
    .label = Nur beim Anklicken
origin-controls-option-always-on =
    .label = Auf { $domain } immer erlauben
origin-controls-state-no-access = Kann auf dieser Website keine Daten lesen und ändern
origin-controls-state-quarantined = Auf dieser Website von { -vendor-short-name } nicht erlaubt
origin-controls-state-always-on = Kann auf dieser Website immer Daten lesen und ändern
origin-controls-state-when-clicked = Berechtigung zum Lesen und Ändern von Daten erforderlich
origin-controls-state-hover-run-visit-only = Nur für diesen Besuch ausführen
origin-controls-state-runnable-hover-open = Erweiterung öffnen
origin-controls-state-runnable-hover-run = Erweiterung ausführen
origin-controls-state-temporary-access = Kann bei diesem Besuch Daten lesen und ändern
origin-controls-toolbar-button-permission-needed =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        Berechtigung erforderlich
origin-controls-toolbar-button-quarantined =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        Auf dieser Website von { -vendor-short-name } nicht erlaubt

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
