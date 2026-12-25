# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

screenshot-toolbar-button =
    .label = Capture d’écran
    .tooltiptext = Effectuer une capture d’écran ({ $shortcut })
screenshots-instructions = Cliquez sur la page ou faites glisser pour sélectionner une zone. Appuyez sur Échap pour annuler.
screenshots-cancel-button = Annuler
screenshots-save-visible-button = Enregistrer la partie visible
screenshots-save-page-button = Enregistrer toute la page
screenshots-notification-link-copied-title = Lien copié
screenshots-notification-link-copied-details = Le lien vers votre capture a été copié dans le presse-papiers. Appuyez sur { screenshots-meta-key }-V pour le coller.
screenshots-notification-image-copied-title = Capture copiée
screenshots-notification-image-copied-details = Votre capture a été copiée dans le presse-papiers. Appuyez sur { screenshots-meta-key }-V pour la coller.
screenshots-too-large-error-title = Votre capture d’écran a été rognée, car elle était trop grande
screenshots-too-large-error-details = Essayez de sélectionner une zone dont le plus grand côté fait moins de 32 700 pixels ou dont la surface totale est inférieure à 124 900 000 pixels.
screenshots-component-retry-button =
    .title = Refaire la capture
    .aria-label = Refaire la capture
screenshots-component-cancel-button =
    .title =
        { PLATFORM() ->
            [macos] Annuler (échap)
           *[other] Annuler (Échap)
        }
    .aria-label = Annuler
screenshots-component-copy-button-2 = Copier
    .title = Copier ({ $shortcut })
    .aria-label = Copier
screenshots-component-download-button-2 = Télécharger
    .title = Télécharger ({ $shortcut })
    .aria-label = Télécharger
screenshots-overlay-preview-face-label =
    .aria-label = Sélectionner cette zone

### en-US

screenshot-shortcut =
  .key = S

screenshots-meta-key = {
  PLATFORM() ->
    [macos] ⌘
   *[other] Ctrl
}

## The below strings are used to capture keydown events so the strings should
## not be changed unless the keyboard layout in the locale requires it.

screenshots-component-download-key = S
screenshots-component-copy-key = C

##

# This string represents the selection size area
# "×" here represents "by" (i.e 123 by 456)
# Variables:
#   $width (Number) - The width of the selection region in pixels
#   $height (Number) - The height of the selection region in pixels
screenshots-overlay-selection-region-size-3 = { $width } × { $height }
