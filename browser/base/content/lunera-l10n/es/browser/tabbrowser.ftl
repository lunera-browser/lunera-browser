# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

tabbrowser-empty-tab-title = Nueva pestaña
tabbrowser-empty-private-tab-title = Nueva pestaña de incógnito
tabbrowser-menuitem-close-tab =
    .label = Cerrar pestaña
tabbrowser-menuitem-close =
    .label = Cerrar
tabbrowser-close-tabs-button =
    .tooltiptext =
        { $tabCount ->
            [1] Cerrar pestaña
           *[other] Cerrar { $tabCount } pestañas
        }
tabbrowser-mute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Silenciar pestaña ({ $shortcut })
           *[other] Silenciar { $tabCount } pestañas ({ $shortcut })
        }
tabbrowser-unmute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Activar sonido de la pestaña ({ $shortcut })
           *[other] Activar sonido de { $tabCount } pestañas ({ $shortcut })
        }
tabbrowser-mute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Silenciar pestaña
           *[other] Silenciar { $tabCount } pestañas
        }
tabbrowser-unmute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Activar sonido de la pestaña
           *[other] Activar sonido de { $tabCount } pestañas
        }
tabbrowser-unblock-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Reproducir pestaña
           *[other] Reproducir { $tabCount } pestañas
        }
tabbrowser-unmute-tab-audio-aria-label =
    .aria-label = Activar sonido de la pestaña
tabbrowser-mute-tab-audio-aria-label =
    .aria-label = Silenciar pestaña
tabbrowser-unblock-tab-audio-aria-label =
    .aria-label = Reproducir pestaña
tabbrowser-confirm-close-tabs-title = ¿Cerrar { $tabCount } pestañas?
tabbrowser-confirm-close-tabs-button = Cerrar pestañas
tabbrowser-ask-close-tabs-checkbox = Preguntar antes de cerrar varias pestañas
tabbrowser-confirm-close-windows-title = ¿Cerrar { $windowCount } ventanas?
tabbrowser-confirm-close-windows-button = Cerrar y salir
tabbrowser-confirm-close-tabs-with-key-title = ¿Cerrar la ventana y salir de { -brand-short-name }?
tabbrowser-confirm-close-tabs-with-key-button = Salir de { -brand-short-name }
tabbrowser-ask-close-tabs-with-key-checkbox = Preguntar antes de salir con { $quitKey }
tabbrowser-confirm-close-warn-shortcut-title = ¿Salir de { -brand-short-name } o cerrar la pestaña actual?
tabbrowser-confirm-close-windows-warn-shortcut-button = Salir de { -brand-short-name }
tabbrowser-confirm-close-tab-only-button = Cerrar pestaña actual
tabbrowser-confirm-open-multiple-tabs-title = Confirmar apertura
tabbrowser-confirm-open-multiple-tabs-message = Va a abrir { $tabCount } pestañas. Esto puede ralentizar { -brand-short-name } mientras se cargan las páginas. ¿Continuar?
tabbrowser-confirm-open-multiple-tabs-button = Abrir pestañas
tabbrowser-confirm-open-multiple-tabs-checkbox = Avisar cuando abrir muchas pestañas pueda ralentizar { -brand-short-name }
tabbrowser-confirm-caretbrowsing-title = Navegación con cursor
tabbrowser-confirm-caretbrowsing-message = Al pulsar F7 se activa o desactiva la navegación con cursor. Esta función coloca un cursor móvil en las páginas web para seleccionar texto con el teclado. ¿Quiere activar la navegación con cursor?
tabbrowser-confirm-caretbrowsing-checkbox = No volver a mostrar este diálogo.
tabbrowser-confirm-close-all-duplicate-tabs-title = ¿Cerrar pestañas duplicadas?
tabbrowser-confirm-close-all-duplicate-tabs-text = Se cerrarán las pestañas duplicadas de esta ventana. La última pestaña activa seguirá abierta.
tabbrowser-confirm-close-all-duplicate-tabs-button-closetabs = Cerrar pestañas
tabbrowser-allow-dialogs-to-get-focus =
    .label = Permitir que las notificaciones como esta de { $domain } le lleven a su pestaña
tabbrowser-customizemode-tab-title = Personalizar { -brand-short-name }
tabbrowser-context-mute-tab =
    .label = Silenciar pestaña
tabbrowser-context-mute-tab2 =
    .label = Silenciar
tabbrowser-context-unmute-tab =
    .label = Reactivar sonido
tabbrowser-context-unmute-tab2 =
    .label = Reactivar sonido
tabbrowser-context-mute-selected-tabs =
    .label = Silenciar pestañas
tabbrowser-context-unmute-selected-tabs =
    .label = Reactivar sonido
tabbrowser-tab-audio-playing-description = Reproduciendo audio
tabbrowser-ctrl-tab-list-all-tabs =
    .label =
        { $tabCount ->
           *[other] Listar las { $tabCount } pestañas
        }
tabbrowser-manager-mute-tab =
    .tooltiptext = Silenciar pestaña
tabbrowser-manager-unmute-tab =
    .tooltiptext = Activar sonido de la pestaña
tabbrowser-manager-close-tab =
    .tooltiptext = Cerrar pestaña
tabbrowser-manager-closed-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — Cerrada
tabbrowser-manager-current-window-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — Ventana actual
tab-groups-list-title = Carpetas
tab-group-name-default = Carpeta sin nombre
tab-group-editor-title-create = Crear carpeta
tab-group-editor-title-edit = Editar carpeta
tab-group-editor-name-label = Nombre
tab-group-editor-name-field =
    .placeholder = Ejemplo: Compras
tab-group-editor-cancel =
    .label = Cancelar
tab-group-editor-color-selector =
    .aria-label = Color de la carpeta
tab-group-editor-color-selector2-blue = Azul
    .title = Azul
tab-group-editor-color-selector2-purple = Morado
    .title = Morado
tab-group-editor-color-selector2-cyan = Cian
    .title = Cian
tab-group-editor-color-selector2-orange = Naranja
    .title = Naranja
tab-group-editor-color-selector2-yellow = Amarillo
    .title = Amarillo
tab-group-editor-color-selector2-pink = Rosa
    .title = Rosa
tab-group-editor-color-selector2-green = Verde
    .title = Verde
tab-group-editor-color-selector2-gray = Gris
    .title = Gris
tab-group-editor-color-selector2-red = Rojo
    .title = Rojo
tab-group-menu-closed-tab-group =
    .label = { $tabGroupName }
    .title = { $tabGroupName } — Cerrada
tab-group-description = { $tabGroupName } — Carpeta
tab-group-label-tooltip-collapsed = { $tabGroupName } — Contraída
tab-group-label-tooltip-expanded = { $tabGroupName } — Expandida
tab-group-preview-name =
    .aria-label = Pestañas de una carpeta contraída
tab-group-preview-open-description = Lista de pestañas abierta
tab-group-preview-closed-description = Lista de pestañas cerrada
tab-context-unnamed-group =
    .label = Carpeta sin nombre
tab-group-overflow-count-tooltip =
    { $tabCount ->
        [one] { $tabCount } pestaña más
       *[other] { $tabCount } pestañas más
    }
tab-context-move-tab-to-new-group =
    .label =
        { $tabCount ->
            [1] Añadir pestaña a carpeta nueva
           *[other] Añadir pestañas a carpeta nueva
        }
tab-context-move-tab-to-group =
    .label =
        { $tabCount ->
            [1] Añadir pestaña a carpeta
           *[other] Añadir pestañas a carpeta
        }
tab-context-move-split-view-to-new-group =
    .label =
        { $splitViewCount ->
            [1] Añadir vista dividida a nueva carpeta
           *[other] Añadir vistas divididas a nueva carpeta
        }
    .accesskey = c
tab-context-move-split-view-to-group =
    .label =
        { $splitViewCount ->
            [1] Añadir vista dividida a carpeta
           *[other] Añadir vistas divididas a carpeta
        }
    .accesskey = c
tab-splitview-splitter =
    .aria-label = Cambiar tamaño de la vista dividida
tab-context-move-tab-to-group-saved-groups =
    .label = Carpetas cerradas
tab-group-editor-action-new-tab =
    .label = Nueva pestaña en la carpeta
tab-group-editor-action-new-window =
    .label = Mover carpeta a una ventana nueva
tab-group-editor-action-copy-links =
    .label =
        { $linkCount ->
            [1] Copiar enlace de la carpeta
           *[other] Copiar { $linkCount } enlaces de la carpeta
        }
tab-group-editor-action-save =
    .label = Guardar y cerrar carpeta
tab-group-editor-action-ungroup =
    .label = Desagrupar pestañas
tab-group-editor-action-delete =
    .label = Eliminar carpeta
tab-group-editor-done =
    .label = Listo
tab-group-editor-action-share-tab-group =
    .label = Compartir carpeta
tab-context-reopen-tab-group =
    .label = Reabrir carpeta
tab-context-ungroup-tab =
    .label = Quitar de la carpeta
tab-groups-list-create-group-button = Nueva carpeta
tab-groups-list-empty-header = Ordene sus pestañas
tab-groups-list-empty-description = Arrastre una pestaña sobre otra o haga clic derecho en una para empezar a organizar. Guardaremos aquí sus carpetas para que las encuentre fácilmente.
tab-groups-list-empty-button = Crear una carpeta
tab-group-context-move-to-new-window =
    .label = Mover carpeta a una ventana nueva
tab-group-context-move-to-this-window =
    .label = Mover carpeta a esta ventana
tab-group-context-delete =
    .label = Eliminar carpeta
tab-group-context-open-saved-group-in-this-window =
    .label = Abrir carpeta en esta ventana
tab-group-context-open-saved-group-in-new-window =
    .label = Abrir carpeta en una ventana nueva
tab-context-add-note =
    .label = Añadir nota
    .accesskey = A
tab-context-edit-note =
    .label = Editar nota
    .accesskey = E
tab-context-delete-note =
    .label = Eliminar nota
    .accesskey = l
tab-note-editor-title-create = Añadir nota
tab-note-editor-title-edit = Editar nota
tab-note-editor-text-field =
    .placeholder = ¿Qué quiere recordar sobre esta pestaña?
tab-note-editor-button-cancel =
    .label = Cancelar
    .accesskey = C
tab-note-editor-button-save =
    .label = Guardar
    .accesskey = G
tab-note-editor-button-delete =
    .title = Eliminar nota
    .aria-label = Eliminar nota
    .accesskey = E
tab-note-preview-edit-icon =
    .alt = Editar nota
tab-note-preview-expand = Leer más
tab-note-panel-add-note-new-badge =
    .label = Nuevo
tab-note-editor-character-limit =
    { $maxAllowedCharacters ->
       *[other] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } caracteres
    }
tabbrowser-tab-label-tab-split-view-left = { $label }, vista dividida izquierda
tabbrowser-tab-label-tab-split-view-right = { $label }, vista dividida derecha
tab-context-add-split-view =
    .label = Añadir vista dividida
tab-context-open-in-split-view =
    .label = Abrir en vista dividida
tab-context-separate-split-view =
    .label = Separar vista dividida
tab-context-reverse-split-view =
    .label = Intercambiar pestañas
tab-context-badge-new = Nuevo
split-view-menuitem-separate-tabs =
    .label = Separar pestañas
split-view-menuitem-reverse-tabs =
    .label = Intercambiar pestañas
split-view-menuitem-close-both-tabs =
    .label = Cerrar ambas pestañas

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
