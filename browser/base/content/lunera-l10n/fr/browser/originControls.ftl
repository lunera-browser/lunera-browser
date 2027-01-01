# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

origin-controls-no-access =
    .label = L’extension ne peut ni lire ni modifier les données
origin-controls-quarantined-status =
    .label = Extension non autorisée sur les sites restreints
origin-controls-quarantined-allow =
    .label = Autoriser sur les sites restreints
origin-controls-options =
    .label = L’extension peut lire et modifier les données :
origin-controls-option-all-domains =
    .label = Sur tous les sites
origin-controls-option-when-clicked =
    .label = Seulement au clic
origin-controls-option-always-on =
    .label = Toujours autoriser sur { $domain }
origin-controls-state-no-access = Ne peut ni lire ni modifier les données de ce site
origin-controls-state-quarantined = Non autorisée par { -vendor-short-name } sur ce site
origin-controls-state-always-on = Peut toujours lire et modifier les données de ce site
origin-controls-state-when-clicked = Permission requise pour lire et modifier les données
origin-controls-state-hover-run-visit-only = Exécuter pour cette visite uniquement
origin-controls-state-runnable-hover-open = Ouvrir l’extension
origin-controls-state-runnable-hover-run = Exécuter l’extension
origin-controls-state-temporary-access = Peut lire et modifier les données pour cette visite
origin-controls-toolbar-button-permission-needed =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        Permission requise
origin-controls-toolbar-button-quarantined =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        Non autorisée par { -vendor-short-name } sur ce site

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
