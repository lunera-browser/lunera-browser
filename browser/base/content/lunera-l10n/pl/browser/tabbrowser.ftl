# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

tabbrowser-empty-tab-title = Nowa karta
tabbrowser-empty-private-tab-title = Nowa karta incognito
tabbrowser-menuitem-close-tab =
    .label = Zamknij kartę
tabbrowser-menuitem-close =
    .label = Zamknij
tabbrowser-close-tabs-button =
    .tooltiptext =
        { $tabCount ->
            [1] Zamknij kartę
           *[other] Zamknij karty ({ $tabCount })
        }
tabbrowser-mute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Wycisz kartę ({ $shortcut })
            [few] Wycisz { $tabCount } karty ({ $shortcut })
            [many] Wycisz { $tabCount } kart ({ $shortcut })
           *[other] Wycisz { $tabCount } karty ({ $shortcut })
        }
tabbrowser-unmute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Wyłącz wyciszenie karty ({ $shortcut })
            [few] Wyłącz wyciszenie { $tabCount } kart ({ $shortcut })
            [many] Wyłącz wyciszenie { $tabCount } kart ({ $shortcut })
           *[other] Wyłącz wyciszenie { $tabCount } karty ({ $shortcut })
        }
tabbrowser-mute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Wycisz kartę
            [few] Wycisz { $tabCount } karty
            [many] Wycisz { $tabCount } kart
           *[other] Wycisz { $tabCount } karty
        }
tabbrowser-unmute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Wyłącz wyciszenie karty
            [few] Wyłącz wyciszenie { $tabCount } kart
            [many] Wyłącz wyciszenie { $tabCount } kart
           *[other] Wyłącz wyciszenie { $tabCount } karty
        }
tabbrowser-unblock-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Odtwarzaj w karcie
            [few] Odtwarzaj w { $tabCount } kartach
            [many] Odtwarzaj w { $tabCount } kartach
           *[other] Odtwarzaj w { $tabCount } karty
        }
tabbrowser-unmute-tab-audio-aria-label =
    .aria-label = Wyłącz wyciszenie karty
tabbrowser-mute-tab-audio-aria-label =
    .aria-label = Wycisz kartę
tabbrowser-unblock-tab-audio-aria-label =
    .aria-label = Odtwarzaj w karcie
tabbrowser-confirm-close-tabs-title = Zamknąć karty ({ $tabCount })?
tabbrowser-confirm-close-tabs-button = Zamknij karty
tabbrowser-ask-close-tabs-checkbox = Pytaj przed zamknięciem wielu kart
tabbrowser-confirm-close-windows-title = Zamknąć okna ({ $windowCount })?
tabbrowser-confirm-close-windows-button = Zamknij i zakończ
tabbrowser-confirm-close-tabs-with-key-title = Zamknąć okno i zakończyć { -brand-short-name }?
tabbrowser-confirm-close-tabs-with-key-button = Zakończ { -brand-short-name }
tabbrowser-ask-close-tabs-with-key-checkbox = Pytaj przed zakończeniem skrótem { $quitKey }
tabbrowser-confirm-close-warn-shortcut-title = Zakończyć { -brand-short-name } czy zamknąć bieżącą kartę?
tabbrowser-confirm-close-windows-warn-shortcut-button = Zakończ { -brand-short-name }
tabbrowser-confirm-close-tab-only-button = Zamknij bieżącą kartę
tabbrowser-confirm-open-multiple-tabs-title = Potwierdź otwarcie
tabbrowser-confirm-open-multiple-tabs-message = Zostanie otwartych { $tabCount } kart. Może to spowolnić { -brand-short-name } podczas wczytywania stron. Kontynuować?
tabbrowser-confirm-open-multiple-tabs-button = Otwórz karty
tabbrowser-confirm-open-multiple-tabs-checkbox = Ostrzegaj, gdy otwarcie wielu kart może spowolnić { -brand-short-name }
tabbrowser-confirm-caretbrowsing-title = Przeglądanie z użyciem kursora
tabbrowser-confirm-caretbrowsing-message = Klawisz F7 włącza i wyłącza przeglądanie z użyciem kursora. Ta funkcja umieszcza na stronach ruchomy kursor, który umożliwia zaznaczanie tekstu za pomocą klawiatury. Czy włączyć przeglądanie z użyciem kursora?
tabbrowser-confirm-caretbrowsing-checkbox = Nie pokazuj więcej tego okna.
tabbrowser-confirm-close-all-duplicate-tabs-title = Zamknąć powielone karty?
tabbrowser-confirm-close-all-duplicate-tabs-text = Powielone karty w tym oknie zostaną zamknięte. Ostatnio aktywna karta pozostanie otwarta.
tabbrowser-confirm-close-all-duplicate-tabs-button-closetabs = Zamknij karty
tabbrowser-allow-dialogs-to-get-focus =
    .label = Zezwalaj, by takie powiadomienia z { $domain } przełączały na ich kartę
tabbrowser-customizemode-tab-title = Dostosowywanie programu { -brand-short-name }
tabbrowser-context-mute-tab =
    .label = Wycisz kartę
tabbrowser-context-mute-tab2 =
    .label = Wycisz
tabbrowser-context-unmute-tab =
    .label = Wyłącz wyciszenie
tabbrowser-context-unmute-tab2 =
    .label = Wyłącz wyciszenie
tabbrowser-context-mute-selected-tabs =
    .label = Wycisz karty
tabbrowser-context-unmute-selected-tabs =
    .label = Wyłącz wyciszenie
tabbrowser-tab-audio-playing-description = Odtwarza dźwięk
tabbrowser-ctrl-tab-list-all-tabs =
    .label =
        { $tabCount ->
            [few] Wyświetl wszystkie { $tabCount } karty
            [many] Wyświetl wszystkie { $tabCount } kart
           *[other] Wyświetl wszystkie { $tabCount } karty
        }
tabbrowser-manager-mute-tab =
    .tooltiptext = Wycisz kartę
tabbrowser-manager-unmute-tab =
    .tooltiptext = Wyłącz wyciszenie karty
tabbrowser-manager-close-tab =
    .tooltiptext = Zamknij kartę
tabbrowser-manager-closed-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — zamknięty
tabbrowser-manager-current-window-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — bieżące okno
tab-groups-list-title = Foldery
tab-group-name-default = Folder bez nazwy
tab-group-editor-title-create = Utwórz folder
tab-group-editor-title-edit = Edytuj folder
tab-group-editor-name-label = Nazwa
tab-group-editor-name-field =
    .placeholder = Przykład: Zakupy
tab-group-editor-cancel =
    .label = Anuluj
tab-group-editor-color-selector =
    .aria-label = Kolor folderu
tab-group-editor-color-selector2-blue = Niebieski
    .title = Niebieski
tab-group-editor-color-selector2-purple = Fioletowy
    .title = Fioletowy
tab-group-editor-color-selector2-cyan = Cyjan
    .title = Cyjan
tab-group-editor-color-selector2-orange = Pomarańczowy
    .title = Pomarańczowy
tab-group-editor-color-selector2-yellow = Żółty
    .title = Żółty
tab-group-editor-color-selector2-pink = Różowy
    .title = Różowy
tab-group-editor-color-selector2-green = Zielony
    .title = Zielony
tab-group-editor-color-selector2-gray = Szary
    .title = Szary
tab-group-editor-color-selector2-red = Czerwony
    .title = Czerwony
tab-group-menu-closed-tab-group =
    .label = { $tabGroupName }
    .title = { $tabGroupName } — zamknięty
tab-group-description = { $tabGroupName } — folder
tab-group-label-tooltip-collapsed = { $tabGroupName } — zwinięty
tab-group-label-tooltip-expanded = { $tabGroupName } — rozwinięty
tab-group-preview-name =
    .aria-label = Karty w zwiniętym folderze
tab-group-preview-open-description = Lista kart otwarta
tab-group-preview-closed-description = Lista kart zamknięta
tab-context-unnamed-group =
    .label = Folder bez nazwy
tab-group-overflow-count-tooltip =
    { $tabCount ->
        [one] Jeszcze { $tabCount } karta
        [few] Jeszcze { $tabCount } karty
        [many] Jeszcze { $tabCount } kart
       *[other] Jeszcze { $tabCount } karty
    }
tab-context-move-tab-to-new-group =
    .label =
        { $tabCount ->
            [1] Dodaj kartę do nowego folderu
           *[other] Dodaj karty do nowego folderu
        }
tab-context-move-tab-to-group =
    .label =
        { $tabCount ->
            [1] Dodaj kartę do folderu
           *[other] Dodaj karty do folderu
        }
tab-context-move-split-view-to-new-group =
    .label =
        { $splitViewCount ->
            [1] Dodaj widok podzielony do nowego folderu
           *[other] Dodaj widoki podzielone do nowego folderu
        }
    .accesskey = f
tab-context-move-split-view-to-group =
    .label =
        { $splitViewCount ->
            [1] Dodaj widok podzielony do folderu
           *[other] Dodaj widoki podzielone do folderu
        }
    .accesskey = f
tab-splitview-splitter =
    .aria-label = Zmień rozmiar kart widoku podzielonego
tab-context-move-tab-to-group-saved-groups =
    .label = Zamknięte foldery
tab-group-editor-action-new-tab =
    .label = Nowa karta w folderze
tab-group-editor-action-new-window =
    .label = Przenieś folder do nowego okna
tab-group-editor-action-copy-links =
    .label =
        { $linkCount ->
            [1] Kopiuj odnośnik z folderu
            [few] Kopiuj { $linkCount } odnośniki z folderu
            [many] Kopiuj { $linkCount } odnośników z folderu
           *[other] Kopiuj { $linkCount } odnośnika z folderu
        }
tab-group-editor-action-save =
    .label = Zapisz i zamknij folder
tab-group-editor-action-ungroup =
    .label = Rozgrupuj karty
tab-group-editor-action-delete =
    .label = Usuń folder
tab-group-editor-done =
    .label = Gotowe
tab-group-editor-action-share-tab-group =
    .label = Udostępnij folder
tab-context-reopen-tab-group =
    .label = Otwórz folder ponownie
tab-context-ungroup-tab =
    .label = Usuń z folderu
tab-groups-list-create-group-button = Nowy folder
tab-groups-list-empty-header = Uporządkuj karty
tab-groups-list-empty-description = Przeciągnij jedną kartę na drugą lub kliknij kartę prawym przyciskiem, aby zacząć porządkować. Foldery będą zapisywane tutaj, aby łatwo je było później znaleźć.
tab-groups-list-empty-button = Utwórz folder
tab-group-context-move-to-new-window =
    .label = Przenieś folder do nowego okna
tab-group-context-move-to-this-window =
    .label = Przenieś folder do tego okna
tab-group-context-delete =
    .label = Usuń folder
tab-group-context-open-saved-group-in-this-window =
    .label = Otwórz folder w tym oknie
tab-group-context-open-saved-group-in-new-window =
    .label = Otwórz folder w nowym oknie
tab-context-add-note =
    .label = Dodaj notatkę
    .accesskey = D
tab-context-edit-note =
    .label = Edytuj notatkę
    .accesskey = E
tab-context-delete-note =
    .label = Usuń notatkę
    .accesskey = U
tab-note-editor-title-create = Dodaj notatkę
tab-note-editor-title-edit = Edytuj notatkę
tab-note-editor-text-field =
    .placeholder = Co warto zapamiętać o tej karcie?
tab-note-editor-button-cancel =
    .label = Anuluj
    .accesskey = A
tab-note-editor-button-save =
    .label = Zapisz
    .accesskey = Z
tab-note-editor-button-delete =
    .title = Usuń notatkę
    .aria-label = Usuń notatkę
    .accesskey = U
tab-note-preview-edit-icon =
    .alt = Edytuj notatkę
tab-note-preview-expand = Czytaj więcej
tab-note-panel-add-note-new-badge =
    .label = Nowość
tab-note-editor-character-limit =
    { $maxAllowedCharacters ->
        [few] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } znaki
        [many] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } znaków
       *[other] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } znaków
    }
tabbrowser-tab-label-tab-split-view-left = { $label }, widok podzielony, po lewej
tabbrowser-tab-label-tab-split-view-right = { $label }, widok podzielony, po prawej
tab-context-add-split-view =
    .label = Dodaj widok podzielony
tab-context-open-in-split-view =
    .label = Otwórz w widoku podzielonym
tab-context-separate-split-view =
    .label = Rozdziel widok podzielony
tab-context-reverse-split-view =
    .label = Zamień karty
tab-context-badge-new = Nowość
split-view-menuitem-separate-tabs =
    .label = Rozdziel karty
split-view-menuitem-reverse-tabs =
    .label = Zamień karty
split-view-menuitem-close-both-tabs =
    .label = Zamknij obie karty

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
