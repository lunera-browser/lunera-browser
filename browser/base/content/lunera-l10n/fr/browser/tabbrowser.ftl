# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

tabbrowser-empty-tab-title = Nouvel onglet
tabbrowser-empty-private-tab-title = Nouvel onglet privé
tabbrowser-menuitem-close-tab =
    .label = Fermer l’onglet
tabbrowser-menuitem-close =
    .label = Fermer
tabbrowser-close-tabs-button =
    .tooltiptext =
        { $tabCount ->
            [1] Fermer l’onglet
           *[other] Fermer { $tabCount } onglets
        }
tabbrowser-mute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Couper le son de l’onglet ({ $shortcut })
           *[other] Couper le son de { $tabCount } onglets ({ $shortcut })
        }
tabbrowser-unmute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Réactiver le son de l’onglet ({ $shortcut })
           *[other] Réactiver le son de { $tabCount } onglets ({ $shortcut })
        }
tabbrowser-mute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Couper le son de l’onglet
           *[other] Couper le son de { $tabCount } onglets
        }
tabbrowser-unmute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [one] Réactiver le son de l’onglet
           *[other] Réactiver le son de { $tabCount } onglets
        }
tabbrowser-unblock-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [one] Lire l’onglet
           *[other] Lire { $tabCount } onglets
        }
tabbrowser-unmute-tab-audio-aria-label =
    .aria-label = Réactiver le son de l’onglet
tabbrowser-mute-tab-audio-aria-label =
    .aria-label = Couper le son de l’onglet
tabbrowser-unblock-tab-audio-aria-label =
    .aria-label = Lire l’onglet
tabbrowser-confirm-close-tabs-title = Fermer { $tabCount } onglets ?
tabbrowser-confirm-close-tabs-button = Fermer les onglets
tabbrowser-ask-close-tabs-checkbox = Demander avant de fermer plusieurs onglets
tabbrowser-confirm-close-windows-title = Fermer { $windowCount } fenêtres ?
tabbrowser-confirm-close-windows-button = Fermer et quitter
tabbrowser-confirm-close-tabs-with-key-title = Fermer la fenêtre et quitter { -brand-short-name } ?
tabbrowser-confirm-close-tabs-with-key-button = Quitter { -brand-short-name }
tabbrowser-ask-close-tabs-with-key-checkbox = Demander avant de quitter avec { $quitKey }
tabbrowser-confirm-close-warn-shortcut-title = Quitter { -brand-short-name } ou fermer l’onglet courant ?
tabbrowser-confirm-close-windows-warn-shortcut-button = Quitter { -brand-short-name }
tabbrowser-confirm-close-tab-only-button = Fermer l’onglet courant
tabbrowser-confirm-open-multiple-tabs-title = Confirmer l’ouverture
tabbrowser-confirm-open-multiple-tabs-message = Vous allez ouvrir { $tabCount } onglets. Cela peut ralentir { -brand-short-name } pendant le chargement des pages. Continuer ?
tabbrowser-confirm-open-multiple-tabs-button = Ouvrir les onglets
tabbrowser-confirm-open-multiple-tabs-checkbox = Avertir lorsque l’ouverture de nombreux onglets peut ralentir { -brand-short-name }
tabbrowser-confirm-caretbrowsing-title = Navigation au curseur
tabbrowser-confirm-caretbrowsing-message = La touche F7 active ou désactive la navigation au curseur. Cette fonction place un curseur mobile dans les pages web pour sélectionner du texte au clavier. Voulez-vous activer la navigation au curseur ?
tabbrowser-confirm-caretbrowsing-checkbox = Ne plus afficher cette boîte de dialogue.
tabbrowser-confirm-close-all-duplicate-tabs-title = Fermer les onglets en double ?
tabbrowser-confirm-close-all-duplicate-tabs-text = Les onglets en double de cette fenêtre seront fermés. Le dernier onglet actif restera ouvert.
tabbrowser-confirm-close-all-duplicate-tabs-button-closetabs = Fermer les onglets
tabbrowser-allow-dialogs-to-get-focus =
    .label = Autoriser ce type de notification de { $domain } à afficher son onglet
tabbrowser-customizemode-tab-title = Personnaliser { -brand-short-name }
tabbrowser-context-mute-tab =
    .label = Rendre l’onglet muet
tabbrowser-context-mute-tab2 =
    .label = Rendre muet
tabbrowser-context-unmute-tab =
    .label = Réactiver le son
tabbrowser-context-unmute-tab2 =
    .label = Réactiver le son
tabbrowser-context-mute-selected-tabs =
    .label = Rendre les onglets muets
tabbrowser-context-unmute-selected-tabs =
    .label = Réactiver le son
tabbrowser-tab-audio-playing-description = Lecture audio en cours
tabbrowser-ctrl-tab-list-all-tabs =
    .label =
        { $tabCount ->
           *[other] Lister les { $tabCount } onglets
        }
tabbrowser-manager-mute-tab =
    .tooltiptext = Couper le son de l’onglet
tabbrowser-manager-unmute-tab =
    .tooltiptext = Réactiver le son de l’onglet
tabbrowser-manager-close-tab =
    .tooltiptext = Fermer l’onglet
tabbrowser-manager-closed-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — Fermé
tabbrowser-manager-current-window-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — Fenêtre actuelle
tab-groups-list-title = Dossiers
tab-group-name-default = Dossier sans nom
tab-group-editor-title-create = Créer un dossier
tab-group-editor-title-edit = Modifier le dossier
tab-group-editor-name-label = Nom
tab-group-editor-name-field =
    .placeholder = Exemple : Achats
tab-group-editor-cancel =
    .label = Annuler
tab-group-editor-color-selector =
    .aria-label = Couleur du dossier
tab-group-editor-color-selector2-blue = Bleu
    .title = Bleu
tab-group-editor-color-selector2-purple = Violet
    .title = Violet
tab-group-editor-color-selector2-cyan = Cyan
    .title = Cyan
tab-group-editor-color-selector2-orange = Orange
    .title = Orange
tab-group-editor-color-selector2-yellow = Jaune
    .title = Jaune
tab-group-editor-color-selector2-pink = Rose
    .title = Rose
tab-group-editor-color-selector2-green = Vert
    .title = Vert
tab-group-editor-color-selector2-gray = Gris
    .title = Gris
tab-group-editor-color-selector2-red = Rouge
    .title = Rouge
tab-group-menu-closed-tab-group =
    .label = { $tabGroupName }
    .title = { $tabGroupName } — Fermé
tab-group-description = { $tabGroupName } — Dossier
tab-group-label-tooltip-collapsed = { $tabGroupName } — Replié
tab-group-label-tooltip-expanded = { $tabGroupName } — Déplié
tab-group-preview-name =
    .aria-label = Onglets d’un dossier replié
tab-group-preview-open-description = Liste des onglets ouverte
tab-group-preview-closed-description = Liste des onglets fermée
tab-context-unnamed-group =
    .label = Dossier sans nom
tab-group-overflow-count-tooltip =
    { $tabCount ->
        [one] { $tabCount } autre onglet
       *[other] { $tabCount } autres onglets
    }
tab-context-move-tab-to-new-group =
    .label =
        { $tabCount ->
            [1] Ajouter l’onglet à un nouveau dossier
           *[other] Ajouter les onglets à un nouveau dossier
        }
tab-context-move-tab-to-group =
    .label =
        { $tabCount ->
            [1] Ajouter l’onglet à un dossier
           *[other] Ajouter les onglets à un dossier
        }
tab-context-move-split-view-to-new-group =
    .label =
        { $splitViewCount ->
            [1] Ajouter la vue scindée à un nouveau dossier
           *[other] Ajouter les vues scindées à un nouveau dossier
        }
    .accesskey = v
tab-context-move-split-view-to-group =
    .label =
        { $splitViewCount ->
            [1] Ajouter la vue scindée à un dossier
           *[other] Ajouter les vues scindées à un dossier
        }
    .accesskey = j
tab-splitview-splitter =
    .aria-label = Redimensionner les onglets de la vue scindée
tab-context-move-tab-to-group-saved-groups =
    .label = Dossiers fermés
tab-group-editor-action-new-tab =
    .label = Nouvel onglet dans le dossier
tab-group-editor-action-new-window =
    .label = Déplacer le dossier vers une nouvelle fenêtre
tab-group-editor-action-copy-links =
    .label =
        { $linkCount ->
            [1] Copier le lien du dossier
           *[other] Copier les { $linkCount } liens du dossier
        }
tab-group-editor-action-save =
    .label = Enregistrer et fermer le dossier
tab-group-editor-action-ungroup =
    .label = Dissocier les onglets
tab-group-editor-action-delete =
    .label = Supprimer le dossier
tab-group-editor-done =
    .label = Terminé
tab-group-editor-action-share-tab-group =
    .label = Partager le dossier
tab-context-reopen-tab-group =
    .label = Rouvrir le dossier
tab-context-ungroup-tab =
    .label = Retirer du dossier
tab-groups-list-create-group-button = Nouveau dossier
tab-groups-list-empty-header = Rangez vos onglets
tab-groups-list-empty-description = Faites glisser un onglet sur un autre ou faites un clic droit sur un onglet pour commencer. Vos dossiers seront enregistrés ici pour les retrouver facilement.
tab-groups-list-empty-button = Créer un dossier
tab-group-context-move-to-new-window =
    .label = Déplacer le dossier vers une nouvelle fenêtre
tab-group-context-move-to-this-window =
    .label = Déplacer le dossier vers cette fenêtre
tab-group-context-delete =
    .label = Supprimer le dossier
tab-group-context-open-saved-group-in-this-window =
    .label = Ouvrir le dossier dans cette fenêtre
tab-group-context-open-saved-group-in-new-window =
    .label = Ouvrir le dossier dans une nouvelle fenêtre
tab-context-add-note =
    .label = Ajouter une note
    .accesskey = e
tab-context-edit-note =
    .label = Modifier la note
    .accesskey = f
tab-context-delete-note =
    .label = Supprimer la note
    .accesskey = p
tab-note-editor-title-create = Ajouter une note
tab-note-editor-title-edit = Modifier la note
tab-note-editor-text-field =
    .placeholder = Que voulez-vous retenir à propos de cet onglet ?
tab-note-editor-button-cancel =
    .label = Annuler
    .accesskey = A
tab-note-editor-button-save =
    .label = Enregistrer
    .accesskey = E
tab-note-editor-button-delete =
    .title = Supprimer la note
    .aria-label = Supprimer la note
    .accesskey = S
tab-note-preview-edit-icon =
    .alt = Modifier la note
tab-note-preview-expand = Lire la suite
tab-note-panel-add-note-new-badge =
    .label = Nouveau
tab-note-editor-character-limit =
    { $maxAllowedCharacters ->
       *[other] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } caractères
    }
tabbrowser-tab-label-tab-split-view-left = { $label }, vue scindée à gauche
tabbrowser-tab-label-tab-split-view-right = { $label }, vue scindée à droite
tab-context-add-split-view =
    .label = Ajouter une vue scindée
tab-context-open-in-split-view =
    .label = Ouvrir en vue scindée
tab-context-separate-split-view =
    .label = Séparer la vue scindée
tab-context-reverse-split-view =
    .label = Inverser les onglets
tab-context-badge-new = Nouveau
split-view-menuitem-separate-tabs =
    .label = Séparer les onglets
split-view-menuitem-reverse-tabs =
    .label = Inverser les onglets
split-view-menuitem-close-both-tabs =
    .label = Fermer les deux onglets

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
