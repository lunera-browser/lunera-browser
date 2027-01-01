# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

tabbrowser-empty-tab-title = Nieuw tabblad
tabbrowser-empty-private-tab-title = Nieuw privétabblad
tabbrowser-menuitem-close-tab =
    .label = Tabblad sluiten
tabbrowser-menuitem-close =
    .label = Sluiten
tabbrowser-close-tabs-button =
    .tooltiptext =
        { $tabCount ->
            [1] Tabblad sluiten
           *[other] { $tabCount } tabbladen sluiten
        }
tabbrowser-mute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Tabblad dempen ({ $shortcut })
           *[other] { $tabCount } tabbladen dempen ({ $shortcut })
        }
tabbrowser-unmute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Dempen van tabblad opheffen ({ $shortcut })
           *[other] Dempen van { $tabCount } tabbladen opheffen ({ $shortcut })
        }
tabbrowser-mute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Tabblad dempen
           *[other] { $tabCount } tabbladen dempen
        }
tabbrowser-unmute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Dempen van tabblad opheffen
           *[other] Dempen van { $tabCount } tabbladen opheffen
        }
tabbrowser-unblock-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Tabblad afspelen
           *[other] { $tabCount } tabbladen afspelen
        }
tabbrowser-unmute-tab-audio-aria-label =
    .aria-label = Dempen van tabblad opheffen
tabbrowser-mute-tab-audio-aria-label =
    .aria-label = Tabblad dempen
tabbrowser-unblock-tab-audio-aria-label =
    .aria-label = Tabblad afspelen
tabbrowser-confirm-close-tabs-title = { $tabCount } tabbladen sluiten?
tabbrowser-confirm-close-tabs-button = Tabbladen sluiten
tabbrowser-ask-close-tabs-checkbox = Vragen voordat meerdere tabbladen worden gesloten
tabbrowser-confirm-close-windows-title = { $windowCount } vensters sluiten?
tabbrowser-confirm-close-windows-button = Sluiten en afsluiten
tabbrowser-confirm-close-tabs-with-key-title = Venster sluiten en { -brand-short-name } afsluiten?
tabbrowser-confirm-close-tabs-with-key-button = { -brand-short-name } afsluiten
tabbrowser-ask-close-tabs-with-key-checkbox = Vragen voordat wordt afgesloten met { $quitKey }
tabbrowser-confirm-close-warn-shortcut-title = { -brand-short-name } afsluiten of huidig tabblad sluiten?
tabbrowser-confirm-close-windows-warn-shortcut-button = { -brand-short-name } afsluiten
tabbrowser-confirm-close-tab-only-button = Huidig tabblad sluiten
tabbrowser-confirm-open-multiple-tabs-title = Openen bevestigen
tabbrowser-confirm-open-multiple-tabs-message = Je staat op het punt { $tabCount } tabbladen te openen. Dit kan { -brand-short-name } vertragen terwijl de pagina’s laden. Doorgaan?
tabbrowser-confirm-open-multiple-tabs-button = Tabbladen openen
tabbrowser-confirm-open-multiple-tabs-checkbox = Waarschuwen wanneer het openen van veel tabbladen { -brand-short-name } kan vertragen
tabbrowser-confirm-caretbrowsing-title = Cursornavigatie
tabbrowser-confirm-caretbrowsing-message = Met F7 schakel je cursornavigatie in of uit. Deze functie plaatst een verplaatsbare cursor in webpagina’s, waarmee je tekst kunt selecteren met het toetsenbord. Wil je cursornavigatie inschakelen?
tabbrowser-confirm-caretbrowsing-checkbox = Dit dialoogvenster niet meer tonen.
tabbrowser-confirm-close-all-duplicate-tabs-title = Dubbele tabbladen sluiten?
tabbrowser-confirm-close-all-duplicate-tabs-text = Dubbele tabbladen in dit venster worden gesloten. Het laatst actieve tabblad blijft open.
tabbrowser-confirm-close-all-duplicate-tabs-button-closetabs = Tabbladen sluiten
tabbrowser-allow-dialogs-to-get-focus =
    .label = Toestaan dat meldingen als deze van { $domain } je naar hun tabblad brengen
tabbrowser-customizemode-tab-title = { -brand-short-name } aanpassen
tabbrowser-context-mute-tab =
    .label = Tabblad dempen
tabbrowser-context-mute-tab2 =
    .label = Dempen
tabbrowser-context-unmute-tab =
    .label = Dempen opheffen
tabbrowser-context-unmute-tab2 =
    .label = Dempen opheffen
tabbrowser-context-mute-selected-tabs =
    .label = Tabbladen dempen
tabbrowser-context-unmute-selected-tabs =
    .label = Dempen opheffen
tabbrowser-tab-audio-playing-description = Speelt audio af
tabbrowser-ctrl-tab-list-all-tabs =
    .label =
        { $tabCount ->
           *[other] Alle { $tabCount } tabbladen tonen
        }
tabbrowser-manager-mute-tab =
    .tooltiptext = Tabblad dempen
tabbrowser-manager-unmute-tab =
    .tooltiptext = Dempen van tabblad opheffen
tabbrowser-manager-close-tab =
    .tooltiptext = Tabblad sluiten
tabbrowser-manager-closed-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — Gesloten
tabbrowser-manager-current-window-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — Huidig venster
tab-groups-list-title = Tabbladmappen
tab-group-name-default = Naamloze map
tab-group-editor-title-create = Map maken
tab-group-editor-title-edit = Map bewerken
tab-group-editor-name-label = Naam
tab-group-editor-name-field =
    .placeholder = Voorbeeld: Winkelen
tab-group-editor-cancel =
    .label = Annuleren
tab-group-editor-color-selector =
    .aria-label = Kleur van map
tab-group-editor-color-selector2-blue = Blauw
    .title = Blauw
tab-group-editor-color-selector2-purple = Paars
    .title = Paars
tab-group-editor-color-selector2-cyan = Cyaan
    .title = Cyaan
tab-group-editor-color-selector2-orange = Oranje
    .title = Oranje
tab-group-editor-color-selector2-yellow = Geel
    .title = Geel
tab-group-editor-color-selector2-pink = Roze
    .title = Roze
tab-group-editor-color-selector2-green = Groen
    .title = Groen
tab-group-editor-color-selector2-gray = Grijs
    .title = Grijs
tab-group-editor-color-selector2-red = Rood
    .title = Rood
tab-group-menu-closed-tab-group =
    .label = { $tabGroupName }
    .title = { $tabGroupName } — Gesloten
tab-group-description = { $tabGroupName } — Tabbladmap
tab-group-label-tooltip-collapsed = { $tabGroupName } — Ingeklapt
tab-group-label-tooltip-expanded = { $tabGroupName } — Uitgeklapt
tab-group-preview-name =
    .aria-label = Tabbladen in een ingeklapte map
tab-group-preview-open-description = Tabbladenlijst geopend
tab-group-preview-closed-description = Tabbladenlijst gesloten
tab-context-unnamed-group =
    .label = Naamloze map
tab-group-overflow-count-tooltip =
    { $tabCount ->
        [one] Nog { $tabCount } tabblad
       *[other] Nog { $tabCount } tabbladen
    }
tab-context-move-tab-to-new-group =
    .label =
        { $tabCount ->
            [1] Tabblad aan nieuwe map toevoegen
           *[other] Tabbladen aan nieuwe map toevoegen
        }
tab-context-move-tab-to-group =
    .label =
        { $tabCount ->
            [1] Tabblad aan map toevoegen
           *[other] Tabbladen aan map toevoegen
        }
tab-context-move-split-view-to-new-group =
    .label =
        { $splitViewCount ->
            [1] Gesplitste weergave aan nieuwe map toevoegen
           *[other] Gesplitste weergaven aan nieuwe map toevoegen
        }
    .accesskey = m
tab-context-move-split-view-to-group =
    .label =
        { $splitViewCount ->
            [1] Gesplitste weergave aan map toevoegen
           *[other] Gesplitste weergaven aan map toevoegen
        }
    .accesskey = m
tab-splitview-splitter =
    .aria-label = Grootte van tabbladen in gesplitste weergave wijzigen
tab-context-move-tab-to-group-saved-groups =
    .label = Gesloten mappen
tab-group-editor-action-new-tab =
    .label = Nieuw tabblad in map
tab-group-editor-action-new-window =
    .label = Map naar nieuw venster verplaatsen
tab-group-editor-action-copy-links =
    .label =
        { $linkCount ->
            [1] Koppeling in map kopiëren
           *[other] { $linkCount } koppelingen in map kopiëren
        }
tab-group-editor-action-save =
    .label = Map opslaan en sluiten
tab-group-editor-action-ungroup =
    .label = Map opheffen
tab-group-editor-action-delete =
    .label = Map verwijderen
tab-group-editor-done =
    .label = Gereed
tab-group-editor-action-share-tab-group =
    .label = Tabbladmap delen
tab-context-reopen-tab-group =
    .label = Tabbladmap opnieuw openen
tab-context-ungroup-tab =
    .label = Uit map verwijderen
tab-groups-list-create-group-button = Nieuwe map
tab-groups-list-empty-header = Ruim je tabbladen op
tab-groups-list-empty-description = Sleep een tabblad op een ander of klik met rechts op een tabblad om te ordenen. Je mappen worden hier bewaard, zodat je ze later makkelijk terugvindt.
tab-groups-list-empty-button = Tabbladmap maken
tab-group-context-move-to-new-window =
    .label = Map naar nieuw venster verplaatsen
tab-group-context-move-to-this-window =
    .label = Map naar dit venster verplaatsen
tab-group-context-delete =
    .label = Map verwijderen
tab-group-context-open-saved-group-in-this-window =
    .label = Map in dit venster openen
tab-group-context-open-saved-group-in-new-window =
    .label = Map in nieuw venster openen
tab-context-add-note =
    .label = Notitie toevoegen
    .accesskey = o
tab-context-edit-note =
    .label = Notitie bewerken
    .accesskey = w
tab-context-delete-note =
    .label = Notitie verwijderen
    .accesskey = j
tab-note-editor-title-create = Notitie toevoegen
tab-note-editor-title-edit = Notitie bewerken
tab-note-editor-text-field =
    .placeholder = Wat wil je onthouden over dit tabblad?
tab-note-editor-button-cancel =
    .label = Annuleren
    .accesskey = A
tab-note-editor-button-save =
    .label = Opslaan
    .accesskey = O
tab-note-editor-button-delete =
    .title = Notitie verwijderen
    .aria-label = Notitie verwijderen
    .accesskey = v
tab-note-preview-edit-icon =
    .alt = Notitie bewerken
tab-note-preview-expand = Meer lezen
tab-note-panel-add-note-new-badge =
    .label = Nieuw
tab-note-editor-character-limit =
    { $maxAllowedCharacters ->
       *[other] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } tekens
    }
tabbrowser-tab-label-tab-split-view-left = { $label }, gesplitste weergave links
tabbrowser-tab-label-tab-split-view-right = { $label }, gesplitste weergave rechts
tab-context-add-split-view =
    .label = Gesplitste weergave toevoegen
tab-context-open-in-split-view =
    .label = Openen in gesplitste weergave
tab-context-separate-split-view =
    .label = Gesplitste weergave opheffen
tab-context-reverse-split-view =
    .label = Tabbladen omwisselen
tab-context-badge-new = Nieuw
split-view-menuitem-separate-tabs =
    .label = Tabbladen scheiden
split-view-menuitem-reverse-tabs =
    .label = Tabbladen omwisselen
split-view-menuitem-close-both-tabs =
    .label = Beide tabbladen sluiten

### en-US

# Displayed within the tooltip on tabs inside of a tab group.
# Variables:
#   $tabGroupName (String): the user-defined name of the current tab group.
tabbrowser-tab-tooltip-tab-group = { $tabGroupName }

# Displayed within the tooltip on tabs in a container.
# Variables:
#   $containerName (String): the name of the current container.
tabbrowser-tab-tooltip-container = { $containerName }

# Displayed within the tooltip on tabs inside of a tab group if the tab is also in a container.
# Variables:
#   $tabGroupName (String): the user-defined name of the current tab group.
#   $containerName (String): the name of the current container.
tabbrowser-tab-tooltip-tab-group-container = { $tabGroupName } — { $containerName }

## Tooltips for tab audio control
## Variables:
##   $tabCount (Number): The number of tabs that will be affected.

## Tooltips for tab audio control

## Confirmation dialog when closing a window with more than one tab open,
## or when quitting when only one window is open.

## Confirmation dialog when quitting using the menu and multiple windows are open.

## Confirmation dialog when quitting using the keyboard shortcut (Ctrl/Cmd+Q)
## Windows does not show a prompt on quit when using the keyboard shortcut by default.

## Confirmation dialog when quitting using the keyboard shortcut (Ctrl/Cmd+Q)
## and browser.warnOnQuitShortcut is true.

## Confirmation dialog when opening multiple tabs simultaneously

## Confirmation dialog for enabling caret browsing

## Confirmation dialog for closing all duplicate tabs

##

## Context menu buttons, of which only one will be visible at a time

## Ctrl-Tab dialog

## Tab manager menu buttons
## Variables:
##  $tabGroupName (String): The name of the tab group. See also tab-group-name-default, which will be
##                          used when the group's name is empty.

## Tab Groups
## Variables:
##  $tabGroupName (String): The name of the tab group. See also tab-group-name-default, which will be
##                          used when the group's name is empty.

## Variables:
##  $tabGroupName (String): The name of the tab group. Defaults to the value
##                          of tab-group-name-default.

## When collapsed, the tab group label's aria-description will indicate
## whether the hover menu is open or closed.

##

## Variables:
##  $tabCount (Number): the number of tabs that are affected by the action.
##  $splitViewCount (Number): the number of split views that are affected by the action.

# When a tab group containing the active tab is collapsed, the active tab
# remains visible. An indicator appears at the end of the group showing the
# number of remaining tabs that are hidden by the collapsed group,
# e.g. "+2" for a group with 3 total tabs.
tab-group-overflow-count = +{ $tabCount }

##

## The tab groups list provides a list of all open tab groups and saved tab
## groups in one place. When the user has no tab groups, the list instead
## recommends that the user create a tab group.

## Open/saved tab group context menu

# For right-click context menu use in the "all tabs"/"tab overflow menu" when
# right-clicking on a tab group that is currently open in one of the user's
# windows.

## Tab Notes

# TODO Bug 2023230: `tab-context-delete-note` is no longer used as of bug 2023200,
# but it seems likely to return, so this string is being left in place for now.

## Split View

## Manage Split View (icon in the address bar & three-dot menu in the footer)

##
