# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

tabbrowser-empty-tab-title = Nový panel
tabbrowser-empty-private-tab-title = Nový anonymní panel
tabbrowser-menuitem-close-tab =
    .label = Zavřít panel
tabbrowser-menuitem-close =
    .label = Zavřít
tabbrowser-close-tabs-button =
    .tooltiptext =
        { $tabCount ->
            [1] Zavřít panel
           *[other] Zavřít panely ({ $tabCount })
        }
tabbrowser-mute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Vypnout zvuk panelu ({ $shortcut })
            [few] Vypnout zvuk { $tabCount } panelů ({ $shortcut })
           *[other] Vypnout zvuk { $tabCount } panelů ({ $shortcut })
        }
tabbrowser-unmute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Zapnout zvuk panelu ({ $shortcut })
            [few] Zapnout zvuk { $tabCount } panelů ({ $shortcut })
           *[other] Zapnout zvuk { $tabCount } panelů ({ $shortcut })
        }
tabbrowser-mute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Vypnout zvuk panelu
            [few] Vypnout zvuk { $tabCount } panelů
           *[other] Vypnout zvuk { $tabCount } panelů
        }
tabbrowser-unmute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Zapnout zvuk panelu
            [few] Zapnout zvuk { $tabCount } panelů
           *[other] Zapnout zvuk { $tabCount } panelů
        }
tabbrowser-unblock-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Přehrát v panelu
            [few] Přehrát ve { $tabCount } panelech
           *[other] Přehrát v { $tabCount } panelech
        }
tabbrowser-unmute-tab-audio-aria-label =
    .aria-label = Zapnout zvuk panelu
tabbrowser-mute-tab-audio-aria-label =
    .aria-label = Vypnout zvuk panelu
tabbrowser-unblock-tab-audio-aria-label =
    .aria-label = Přehrát v panelu
tabbrowser-confirm-close-tabs-title = Zavřít panely ({ $tabCount })?
tabbrowser-confirm-close-tabs-button = Zavřít panely
tabbrowser-ask-close-tabs-checkbox = Ptát se před zavřením více panelů
tabbrowser-confirm-close-windows-title = Zavřít okna ({ $windowCount })?
tabbrowser-confirm-close-windows-button = Zavřít a ukončit
tabbrowser-confirm-close-tabs-with-key-title = Zavřít okno a ukončit { -brand-short-name }?
tabbrowser-confirm-close-tabs-with-key-button = Ukončit { -brand-short-name }
tabbrowser-ask-close-tabs-with-key-checkbox = Ptát se před ukončením pomocí { $quitKey }
tabbrowser-confirm-close-warn-shortcut-title = Ukončit { -brand-short-name }, nebo zavřít aktuální panel?
tabbrowser-confirm-close-windows-warn-shortcut-button = Ukončit { -brand-short-name }
tabbrowser-confirm-close-tab-only-button = Zavřít aktuální panel
tabbrowser-confirm-open-multiple-tabs-title = Potvrdit otevření
tabbrowser-confirm-open-multiple-tabs-message = Chystáte se otevřít { $tabCount } panelů. To může { -brand-short-name } při načítání stránek zpomalit. Pokračovat?
tabbrowser-confirm-open-multiple-tabs-button = Otevřít panely
tabbrowser-confirm-open-multiple-tabs-checkbox = Varovat, pokud by otevření mnoha panelů mohlo { -brand-short-name } zpomalit
tabbrowser-confirm-caretbrowsing-title = Prohlížení s kurzorem
tabbrowser-confirm-caretbrowsing-message = Klávesa F7 zapíná a vypíná prohlížení s kurzorem. Tato funkce umístí do webových stránek pohyblivý kurzor, takže můžete text vybírat klávesnicí. Chcete prohlížení s kurzorem zapnout?
tabbrowser-confirm-caretbrowsing-checkbox = Tento dialog už nezobrazovat.
tabbrowser-confirm-close-all-duplicate-tabs-title = Zavřít duplicitní panely?
tabbrowser-confirm-close-all-duplicate-tabs-text = Duplicitní panely v tomto okně se zavřou. Naposledy aktivní panel zůstane otevřený.
tabbrowser-confirm-close-all-duplicate-tabs-button-closetabs = Zavřít panely
tabbrowser-allow-dialogs-to-get-focus =
    .label = Povolit podobným oznámením z { $domain } přepnout na jejich panel
tabbrowser-customizemode-tab-title = Přizpůsobení aplikace { -brand-short-name }
tabbrowser-context-mute-tab =
    .label = Ztlumit panel
tabbrowser-context-mute-tab2 =
    .label = Ztlumit
tabbrowser-context-unmute-tab =
    .label = Zrušit ztlumení
tabbrowser-context-unmute-tab2 =
    .label = Zrušit ztlumení
tabbrowser-context-mute-selected-tabs =
    .label = Ztlumit panely
tabbrowser-context-unmute-selected-tabs =
    .label = Zrušit ztlumení
tabbrowser-tab-audio-playing-description = Přehrává zvuk
tabbrowser-ctrl-tab-list-all-tabs =
    .label =
        { $tabCount ->
            [few] Zobrazit všechny { $tabCount } panely
           *[other] Zobrazit všech { $tabCount } panelů
        }
tabbrowser-manager-mute-tab =
    .tooltiptext = Vypnout zvuk panelu
tabbrowser-manager-unmute-tab =
    .tooltiptext = Zapnout zvuk panelu
tabbrowser-manager-close-tab =
    .tooltiptext = Zavřít panel
tabbrowser-manager-closed-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — zavřená
tabbrowser-manager-current-window-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — aktuální okno
tab-groups-list-title = Složky
tab-group-name-default = Nepojmenovaná složka
tab-group-editor-title-create = Vytvořit složku
tab-group-editor-title-edit = Upravit složku
tab-group-editor-name-label = Název
tab-group-editor-name-field =
    .placeholder = Příklad: Nákupy
tab-group-editor-cancel =
    .label = Zrušit
tab-group-editor-color-selector =
    .aria-label = Barva složky
tab-group-editor-color-selector2-blue = Modrá
    .title = Modrá
tab-group-editor-color-selector2-purple = Fialová
    .title = Fialová
tab-group-editor-color-selector2-cyan = Azurová
    .title = Azurová
tab-group-editor-color-selector2-orange = Oranžová
    .title = Oranžová
tab-group-editor-color-selector2-yellow = Žlutá
    .title = Žlutá
tab-group-editor-color-selector2-pink = Růžová
    .title = Růžová
tab-group-editor-color-selector2-green = Zelená
    .title = Zelená
tab-group-editor-color-selector2-gray = Šedá
    .title = Šedá
tab-group-editor-color-selector2-red = Červená
    .title = Červená
tab-group-menu-closed-tab-group =
    .label = { $tabGroupName }
    .title = { $tabGroupName } — zavřená
tab-group-description = { $tabGroupName } — složka
tab-group-label-tooltip-collapsed = { $tabGroupName } — sbalená
tab-group-label-tooltip-expanded = { $tabGroupName } — rozbalená
tab-group-preview-name =
    .aria-label = Panely ve sbalené složce
tab-group-preview-open-description = Seznam panelů otevřen
tab-group-preview-closed-description = Seznam panelů zavřen
tab-context-unnamed-group =
    .label = Složka bez názvu
tab-group-overflow-count-tooltip =
    { $tabCount ->
        [one] { $tabCount } další panel
        [few] { $tabCount } další panely
       *[other] { $tabCount } dalších panelů
    }
tab-context-move-tab-to-new-group =
    .label =
        { $tabCount ->
            [1] Přidat panel do nové složky
           *[other] Přidat panely do nové složky
        }
tab-context-move-tab-to-group =
    .label =
        { $tabCount ->
            [1] Přidat panel do složky
           *[other] Přidat panely do složky
        }
tab-context-move-split-view-to-new-group =
    .label =
        { $splitViewCount ->
            [1] Přidat rozdělené zobrazení do nové složky
           *[other] Přidat rozdělená zobrazení do nové složky
        }
    .accesskey = s
tab-context-move-split-view-to-group =
    .label =
        { $splitViewCount ->
            [1] Přidat rozdělené zobrazení do složky
           *[other] Přidat rozdělená zobrazení do složky
        }
    .accesskey = s
tab-splitview-splitter =
    .aria-label = Změnit velikost panelů v rozděleném zobrazení
tab-context-move-tab-to-group-saved-groups =
    .label = Zavřené složky
tab-group-editor-action-new-tab =
    .label = Nový panel ve složce
tab-group-editor-action-new-window =
    .label = Přesunout složku do nového okna
tab-group-editor-action-copy-links =
    .label =
        { $linkCount ->
            [1] Kopírovat odkaz ve složce
            [few] Kopírovat { $linkCount } odkazy ve složce
           *[other] Kopírovat { $linkCount } odkazů ve složce
        }
tab-group-editor-action-save =
    .label = Uložit a zavřít složku
tab-group-editor-action-ungroup =
    .label = Zrušit složku
tab-group-editor-action-delete =
    .label = Smazat složku
tab-group-editor-done =
    .label = Hotovo
tab-group-editor-action-share-tab-group =
    .label = Sdílet složku
tab-context-reopen-tab-group =
    .label = Znovu otevřít složku
tab-context-ungroup-tab =
    .label = Odebrat ze složky
tab-groups-list-create-group-button = Nová složka
tab-groups-list-empty-header = Udělejte si v panelech pořádek
tab-groups-list-empty-description = Přetáhněte jeden panel na druhý nebo na panel klikněte pravým tlačítkem a začněte třídit. Složky se uloží sem, abyste je později snadno našli.
tab-groups-list-empty-button = Vytvořit složku
tab-group-context-move-to-new-window =
    .label = Přesunout složku do nového okna
tab-group-context-move-to-this-window =
    .label = Přesunout složku do tohoto okna
tab-group-context-delete =
    .label = Smazat složku
tab-group-context-open-saved-group-in-this-window =
    .label = Otevřít složku v tomto okně
tab-group-context-open-saved-group-in-new-window =
    .label = Otevřít složku v novém okně
tab-context-add-note =
    .label = Přidat poznámku
    .accesskey = P
tab-context-edit-note =
    .label = Upravit poznámku
    .accesskey = U
tab-context-delete-note =
    .label = Smazat poznámku
    .accesskey = m
tab-note-editor-title-create = Přidání poznámky
tab-note-editor-title-edit = Úprava poznámky
tab-note-editor-text-field =
    .placeholder = Co si chcete o tomto panelu zapamatovat?
tab-note-editor-button-cancel =
    .label = Zrušit
    .accesskey = Z
tab-note-editor-button-save =
    .label = Uložit
    .accesskey = U
tab-note-editor-button-delete =
    .title = Smazat poznámku
    .aria-label = Smazat poznámku
    .accesskey = S
tab-note-preview-edit-icon =
    .alt = Upravit poznámku
tab-note-preview-expand = Číst dál
tab-note-panel-add-note-new-badge =
    .label = Nové
tab-note-editor-character-limit =
    { $maxAllowedCharacters ->
       *[other] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } znaků
    }
tabbrowser-tab-label-tab-split-view-left = { $label }, rozdělené zobrazení vlevo
tabbrowser-tab-label-tab-split-view-right = { $label }, rozdělené zobrazení vpravo
tab-context-add-split-view =
    .label = Přidat rozdělené zobrazení
tab-context-open-in-split-view =
    .label = Otevřít v rozděleném zobrazení
tab-context-separate-split-view =
    .label = Zrušit rozdělené zobrazení
tab-context-reverse-split-view =
    .label = Prohodit panely
tab-context-badge-new = Nové
split-view-menuitem-separate-tabs =
    .label = Oddělit panely
split-view-menuitem-reverse-tabs =
    .label = Prohodit panely
split-view-menuitem-close-both-tabs =
    .label = Zavřít oba panely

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
