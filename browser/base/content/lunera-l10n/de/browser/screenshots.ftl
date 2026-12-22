# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

screenshot-toolbar-button =
    .label = Bildschirmfoto
    .tooltiptext = Bildschirmfoto aufnehmen ({ $shortcut })
screenshots-instructions = Ziehen oder klicken Sie auf der Seite, um einen Bereich auszuwählen. Drücken Sie ESC zum Abbrechen.
screenshots-cancel-button = Abbrechen
screenshots-save-visible-button = Sichtbaren Bereich speichern
screenshots-save-page-button = Gesamte Seite speichern
screenshots-meta-key =
    { PLATFORM() ->
        [macos] ⌘
       *[other] Strg
    }
screenshots-notification-link-copied-title = Link kopiert
screenshots-notification-link-copied-details = Der Link zu Ihrem Bildschirmfoto wurde in die Zwischenablage kopiert. Drücken Sie { screenshots-meta-key }+V zum Einfügen.
screenshots-notification-image-copied-title = Bildschirmfoto kopiert
screenshots-notification-image-copied-details = Ihr Bildschirmfoto wurde in die Zwischenablage kopiert. Drücken Sie { screenshots-meta-key }+V zum Einfügen.
screenshots-too-large-error-title = Ihr Bildschirmfoto wurde zugeschnitten, da es zu groß war
screenshots-too-large-error-details = Wählen Sie einen Bereich, dessen längste Seite kürzer als 32.700 Pixel ist oder dessen Gesamtfläche unter 124.900.000 Pixeln liegt.
screenshots-component-retry-button =
    .title = Bildschirmfoto wiederholen
    .aria-label = Bildschirmfoto wiederholen
screenshots-component-cancel-button =
    .title =
        { PLATFORM() ->
            [macos] Abbrechen (esc)
           *[other] Abbrechen (Esc)
        }
    .aria-label = Abbrechen
screenshots-component-copy-button-2 = Kopieren
    .title = Kopieren ({ $shortcut })
    .aria-label = Kopieren
screenshots-component-download-button-2 = Herunterladen
    .title = Herunterladen ({ $shortcut })
    .aria-label = Herunterladen
screenshots-overlay-preview-face-label =
    .aria-label = Diesen Bereich auswählen

### en-US

screenshot-shortcut =
  .key = S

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
