# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

tabbrowser-empty-tab-title = Neuer Tab
tabbrowser-empty-private-tab-title = Neuer Inkognito-Tab
tabbrowser-menuitem-close-tab =
    .label = Tab schließen
tabbrowser-menuitem-close =
    .label = Schließen
tabbrowser-close-tabs-button =
    .tooltiptext =
        { $tabCount ->
            [1] Tab schließen
           *[other] { $tabCount } Tabs schließen
        }
tabbrowser-mute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Tab stummschalten ({ $shortcut })
           *[other] { $tabCount } Tabs stummschalten ({ $shortcut })
        }
tabbrowser-unmute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Stummschaltung für Tab aufheben ({ $shortcut })
           *[other] Stummschaltung für { $tabCount } Tabs aufheben ({ $shortcut })
        }
tabbrowser-mute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Tab stummschalten
           *[other] { $tabCount } Tabs stummschalten
        }
tabbrowser-unmute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Stummschaltung für Tab aufheben
           *[other] Stummschaltung für { $tabCount } Tabs aufheben
        }
tabbrowser-unblock-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Wiedergabe in Tab starten
           *[other] Wiedergabe in { $tabCount } Tabs starten
        }
tabbrowser-unmute-tab-audio-aria-label =
    .aria-label = Stummschaltung für Tab aufheben
tabbrowser-mute-tab-audio-aria-label =
    .aria-label = Tab stummschalten
tabbrowser-unblock-tab-audio-aria-label =
    .aria-label = Wiedergabe in Tab starten
tabbrowser-confirm-close-tabs-title = { $tabCount } Tabs schließen?
tabbrowser-confirm-close-tabs-button = Tabs schließen
tabbrowser-ask-close-tabs-checkbox = Vor dem Schließen mehrerer Tabs fragen
tabbrowser-confirm-close-windows-title = { $windowCount } Fenster schließen?
tabbrowser-confirm-close-windows-button = Schließen und beenden
tabbrowser-confirm-close-tabs-with-key-title = Fenster schließen und { -brand-short-name } beenden?
tabbrowser-confirm-close-tabs-with-key-button = { -brand-short-name } beenden
tabbrowser-ask-close-tabs-with-key-checkbox = Vor dem Beenden mit { $quitKey } fragen
tabbrowser-confirm-close-warn-shortcut-title = { -brand-short-name } beenden oder aktuellen Tab schließen?
tabbrowser-confirm-close-windows-warn-shortcut-button = { -brand-short-name } beenden
tabbrowser-confirm-close-tab-only-button = Aktuellen Tab schließen
tabbrowser-confirm-open-multiple-tabs-title = Öffnen bestätigen
tabbrowser-confirm-open-multiple-tabs-message = Es werden { $tabCount } Tabs geöffnet. Das kann { -brand-short-name } beim Laden der Seiten verlangsamen. Fortfahren?
tabbrowser-confirm-open-multiple-tabs-button = Tabs öffnen
tabbrowser-confirm-open-multiple-tabs-checkbox = Warnen, wenn das Öffnen vieler Tabs { -brand-short-name } verlangsamen könnte
tabbrowser-confirm-caretbrowsing-title = Textcursor-Navigation
tabbrowser-confirm-caretbrowsing-message = F7 schaltet die Textcursor-Navigation ein oder aus. Diese Funktion platziert einen beweglichen Cursor in Webseiten, mit dem Sie Text per Tastatur auswählen können. Möchten Sie die Textcursor-Navigation einschalten?
tabbrowser-confirm-caretbrowsing-checkbox = Diesen Dialog nicht mehr anzeigen.
tabbrowser-confirm-close-all-duplicate-tabs-title = Doppelte Tabs schließen?
tabbrowser-confirm-close-all-duplicate-tabs-text = Doppelte Tabs in diesem Fenster werden geschlossen. Der zuletzt aktive Tab bleibt offen.
tabbrowser-confirm-close-all-duplicate-tabs-button-closetabs = Tabs schließen
tabbrowser-allow-dialogs-to-get-focus =
    .label = Benachrichtigungen wie dieser von { $domain } erlauben, zum jeweiligen Tab zu wechseln
tabbrowser-customizemode-tab-title = { -brand-short-name } anpassen
tabbrowser-context-mute-tab =
    .label = Tab stummschalten
tabbrowser-context-mute-tab2 =
    .label = Stummschalten
tabbrowser-context-unmute-tab =
    .label = Stummschaltung aufheben
tabbrowser-context-unmute-tab2 =
    .label = Stummschaltung aufheben
tabbrowser-context-mute-selected-tabs =
    .label = Tabs stummschalten
tabbrowser-context-unmute-selected-tabs =
    .label = Stummschaltung aufheben
tabbrowser-tab-audio-playing-description = Audiowiedergabe
tabbrowser-ctrl-tab-list-all-tabs =
    .label =
        { $tabCount ->
           *[other] Alle { $tabCount } Tabs auflisten
        }
tabbrowser-manager-mute-tab =
    .tooltiptext = Tab stummschalten
tabbrowser-manager-unmute-tab =
    .tooltiptext = Stummschaltung für Tab aufheben
tabbrowser-manager-close-tab =
    .tooltiptext = Tab schließen
tabbrowser-manager-closed-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } – Geschlossen
tabbrowser-manager-current-window-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } – Aktuelles Fenster
tab-groups-list-title = Ordner
tab-group-name-default = Unbenannter Ordner
tab-group-editor-title-create = Ordner anlegen
tab-group-editor-title-edit = Ordner bearbeiten
tab-group-editor-name-label = Name
tab-group-editor-name-field =
    .placeholder = Beispiel: Einkauf
tab-group-editor-cancel =
    .label = Abbrechen
tab-group-editor-color-selector =
    .aria-label = Farbe des Ordners
tab-group-editor-color-selector2-blue = Blau
    .title = Blau
tab-group-editor-color-selector2-purple = Lila
    .title = Lila
tab-group-editor-color-selector2-cyan = Türkis
    .title = Türkis
tab-group-editor-color-selector2-orange = Orange
    .title = Orange
tab-group-editor-color-selector2-yellow = Gelb
    .title = Gelb
tab-group-editor-color-selector2-pink = Rosa
    .title = Rosa
tab-group-editor-color-selector2-green = Grün
    .title = Grün
tab-group-editor-color-selector2-gray = Grau
    .title = Grau
tab-group-editor-color-selector2-red = Rot
    .title = Rot
tab-group-menu-closed-tab-group =
    .label = { $tabGroupName }
    .title = { $tabGroupName } – Geschlossen
tab-group-description = { $tabGroupName } – Ordner
tab-group-label-tooltip-collapsed = { $tabGroupName } – Eingeklappt
tab-group-label-tooltip-expanded = { $tabGroupName } – Ausgeklappt
tab-group-preview-name =
    .aria-label = Tabs in einem eingeklappten Ordner
tab-group-preview-open-description = Tab-Liste geöffnet
tab-group-preview-closed-description = Tab-Liste geschlossen
tab-context-unnamed-group =
    .label = Unbenannter Ordner
tab-group-overflow-count-tooltip =
    { $tabCount ->
        [one] { $tabCount } weiterer Tab
       *[other] { $tabCount } weitere Tabs
    }
tab-context-move-tab-to-new-group =
    .label =
        { $tabCount ->
            [1] Tab in neuen Ordner
           *[other] Tabs in neuen Ordner
        }
tab-context-move-tab-to-group =
    .label =
        { $tabCount ->
            [1] Tab in Ordner
           *[other] Tabs in Ordner
        }
tab-context-move-split-view-to-new-group =
    .label =
        { $splitViewCount ->
            [1] Geteilte Ansicht zu neuem Ordner hinzufügen
           *[other] Geteilte Ansichten zu neuem Ordner hinzufügen
        }
    .accesskey = O
tab-context-move-split-view-to-group =
    .label =
        { $splitViewCount ->
            [1] Geteilte Ansicht zu Ordner hinzufügen
           *[other] Geteilte Ansichten zu Ordner hinzufügen
        }
    .accesskey = O
tab-splitview-splitter =
    .aria-label = Größe der Tabs in geteilter Ansicht ändern
tab-context-move-tab-to-group-saved-groups =
    .label = Geschlossene Ordner
tab-group-editor-action-new-tab =
    .label = Neuer Tab im Ordner
tab-group-editor-action-new-window =
    .label = Ordner in neues Fenster verschieben
tab-group-editor-action-copy-links =
    .label =
        { $linkCount ->
            [1] Link im Ordner kopieren
           *[other] { $linkCount } Links im Ordner kopieren
        }
tab-group-editor-action-save =
    .label = Ordner speichern und schließen
tab-group-editor-action-ungroup =
    .label = Ordner auflösen
tab-group-editor-action-delete =
    .label = Ordner löschen
tab-group-editor-done =
    .label = Fertig
tab-group-editor-action-share-tab-group =
    .label = Ordner teilen
tab-context-reopen-tab-group =
    .label = Ordner wieder öffnen
tab-context-ungroup-tab =
    .label = Aus Ordner entfernen
tab-groups-list-create-group-button = Neuer Ordner
tab-groups-list-empty-header = Tabs aufräumen
tab-groups-list-empty-description = Ziehen Sie einen Tab auf einen anderen oder klicken Sie mit der rechten Maustaste auf einen Tab, um mit dem Ordnen zu beginnen. Ihre Ordner werden hier gespeichert, damit Sie sie später leicht wiederfinden.
tab-groups-list-empty-button = Ordner erstellen
tab-group-context-move-to-new-window =
    .label = Ordner in neues Fenster verschieben
tab-group-context-move-to-this-window =
    .label = Ordner in dieses Fenster verschieben
tab-group-context-delete =
    .label = Ordner löschen
tab-group-context-open-saved-group-in-this-window =
    .label = Ordner in diesem Fenster öffnen
tab-group-context-open-saved-group-in-new-window =
    .label = Ordner in neuem Fenster öffnen
tab-context-add-note =
    .label = Notiz hinzufügen
    .accesskey = i
tab-context-edit-note =
    .label = Notiz bearbeiten
    .accesskey = i
tab-context-delete-note =
    .label = Notiz löschen
    .accesskey = t
tab-note-editor-title-create = Notiz hinzufügen
tab-note-editor-title-edit = Notiz bearbeiten
tab-note-editor-text-field =
    .placeholder = Was möchten Sie sich zu diesem Tab merken?
tab-note-editor-button-cancel =
    .label = Abbrechen
    .accesskey = A
tab-note-editor-button-save =
    .label = Speichern
    .accesskey = S
tab-note-editor-button-delete =
    .title = Notiz löschen
    .aria-label = Notiz löschen
    .accesskey = N
tab-note-preview-edit-icon =
    .alt = Notiz bearbeiten
tab-note-preview-expand = Mehr anzeigen
tab-note-panel-add-note-new-badge =
    .label = Neu
tab-note-editor-character-limit =
    { $maxAllowedCharacters ->
       *[other] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } Zeichen
    }
tabbrowser-tab-label-tab-split-view-left = { $label }, Geteilte Ansicht links
tabbrowser-tab-label-tab-split-view-right = { $label }, Geteilte Ansicht rechts
tab-context-add-split-view =
    .label = Geteilte Ansicht öffnen
tab-context-open-in-split-view =
    .label = In geteilter Ansicht öffnen
tab-context-separate-split-view =
    .label = Geteilte Ansicht auflösen
tab-context-reverse-split-view =
    .label = Tabs tauschen
tab-context-badge-new = Neu
split-view-menuitem-separate-tabs =
    .label = Tabs trennen
split-view-menuitem-reverse-tabs =
    .label = Tabs tauschen
split-view-menuitem-close-both-tabs =
    .label = Beide Tabs schließen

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
