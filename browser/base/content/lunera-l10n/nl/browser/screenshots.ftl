# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

screenshot-toolbar-button =
    .label = Schermafbeelding
    .tooltiptext = Een schermafbeelding maken ({ $shortcut })
screenshots-instructions = Sleep of klik op de pagina om een gebied te selecteren. Druk op Esc om te annuleren.
screenshots-cancel-button = Annuleren
screenshots-save-visible-button = Zichtbare deel opslaan
screenshots-save-page-button = Hele pagina opslaan
screenshots-notification-link-copied-title = Koppeling gekopieerd
screenshots-notification-link-copied-details = De koppeling naar je opname is naar het klembord gekopieerd. Druk op { screenshots-meta-key }-V om te plakken.
screenshots-notification-image-copied-title = Opname gekopieerd
screenshots-notification-image-copied-details = Je opname is naar het klembord gekopieerd. Druk op { screenshots-meta-key }-V om te plakken.
screenshots-too-large-error-title = Je schermafbeelding is bijgesneden omdat deze te groot was
screenshots-too-large-error-details = Selecteer een gebied met een langste zijde van minder dan 32.700 pixels of een totale oppervlakte van minder dan 124.900.000 pixels.
screenshots-component-retry-button =
    .title = Schermafbeelding opnieuw maken
    .aria-label = Schermafbeelding opnieuw maken
screenshots-component-cancel-button =
    .title =
        { PLATFORM() ->
            [macos] Annuleren (esc)
           *[other] Annuleren (Esc)
        }
    .aria-label = Annuleren
screenshots-component-copy-button-2 = Kopiëren
    .title = Kopiëren ({ $shortcut })
    .aria-label = Kopiëren
screenshots-component-download-button-2 = Downloaden
    .title = Downloaden ({ $shortcut })
    .aria-label = Downloaden
screenshots-overlay-preview-face-label =
    .aria-label = Dit gebied selecteren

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
