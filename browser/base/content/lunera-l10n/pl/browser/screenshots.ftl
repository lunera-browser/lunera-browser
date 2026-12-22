# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

screenshot-toolbar-button =
    .label = Zrzut ekranu
    .tooltiptext = Wykonaj zrzut ekranu ({ $shortcut })
screenshots-instructions = Przeciągnij lub kliknij na stronie, aby wybrać obszar. Naciśnij ESC, aby anulować.
screenshots-cancel-button = Anuluj
screenshots-save-visible-button = Zapisz widoczne
screenshots-save-page-button = Zapisz całą stronę
screenshots-notification-link-copied-title = Skopiowano odnośnik
screenshots-notification-link-copied-details = Odnośnik do zrzutu został skopiowany do schowka. Naciśnij { screenshots-meta-key }-V, aby wkleić.
screenshots-notification-image-copied-title = Skopiowano zrzut
screenshots-notification-image-copied-details = Zrzut został skopiowany do schowka. Naciśnij { screenshots-meta-key }-V, aby wkleić.
screenshots-too-large-error-title = Zrzut ekranu przycięto, ponieważ był zbyt duży
screenshots-too-large-error-details = Spróbuj wybrać obszar o dłuższym boku poniżej 32 700 pikseli i łącznej powierzchni poniżej 124 900 000 pikseli.
screenshots-component-retry-button =
    .title = Powtórz zrzut ekranu
    .aria-label = Powtórz zrzut ekranu
screenshots-component-cancel-button =
    .title =
        { PLATFORM() ->
            [macos] Anuluj (esc)
           *[other] Anuluj (Esc)
        }
    .aria-label = Anuluj
screenshots-component-copy-button-2 = Kopiuj
    .title = Kopiuj ({ $shortcut })
    .aria-label = Kopiuj
screenshots-component-download-button-2 = Pobierz
    .title = Pobierz ({ $shortcut })
    .aria-label = Pobierz
screenshots-overlay-preview-face-label =
    .aria-label = Wybierz ten obszar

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
