# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

screenshot-toolbar-button =
    .label = Snímek obrazovky
    .tooltiptext = Pořídit snímek obrazovky ({ $shortcut })
screenshots-instructions = Oblast vyberte tažením nebo klepnutím na stránce. Klávesou ESC výběr zrušíte.
screenshots-cancel-button = Zrušit
screenshots-save-visible-button = Uložit viditelnou část
screenshots-save-page-button = Uložit celou stránku
screenshots-notification-link-copied-title = Odkaz zkopírován
screenshots-notification-link-copied-details = Odkaz na váš snímek byl zkopírován do schránky. Vložíte ho stisknutím { screenshots-meta-key }-V.
screenshots-notification-image-copied-title = Snímek zkopírován
screenshots-notification-image-copied-details = Váš snímek byl zkopírován do schránky. Vložíte ho stisknutím { screenshots-meta-key }-V.
screenshots-too-large-error-title = Snímek obrazovky byl oříznut, protože byl příliš velký
screenshots-too-large-error-details = Zkuste vybrat oblast, jejíž delší strana je menší než 32 700 pixelů nebo celková plocha menší než 124 900 000 pixelů.
screenshots-component-retry-button =
    .title = Pořídit snímek znovu
    .aria-label = Pořídit snímek znovu
screenshots-component-cancel-button =
    .title =
        { PLATFORM() ->
            [macos] Zrušit (esc)
           *[other] Zrušit (Esc)
        }
    .aria-label = Zrušit
screenshots-component-copy-button-2 = Kopírovat
    .title = Kopírovat ({ $shortcut })
    .aria-label = Kopírovat
screenshots-component-download-button-2 = Stáhnout
    .title = Stáhnout ({ $shortcut })
    .aria-label = Stáhnout
screenshots-overlay-preview-face-label =
    .aria-label = Vybrat tuto oblast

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
