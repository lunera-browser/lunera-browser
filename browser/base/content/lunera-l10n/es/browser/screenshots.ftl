# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

screenshot-toolbar-button =
    .label = Captura de pantalla
    .tooltiptext = Hacer una captura de pantalla ({ $shortcut })
screenshots-instructions = Arrastra o haz clic en la página para seleccionar una zona. Pulsa ESC para cancelar.
screenshots-cancel-button = Cancelar
screenshots-save-visible-button = Guardar parte visible
screenshots-save-page-button = Guardar página completa
screenshots-notification-link-copied-title = Enlace copiado
screenshots-notification-link-copied-details = El enlace a tu captura se ha copiado al portapapeles. Pulsa { screenshots-meta-key }-V para pegarlo.
screenshots-notification-image-copied-title = Captura copiada
screenshots-notification-image-copied-details = Tu captura se ha copiado al portapapeles. Pulsa { screenshots-meta-key }-V para pegarla.
screenshots-too-large-error-title = Tu captura de pantalla se ha recortado porque era demasiado grande
screenshots-too-large-error-details = Prueba a seleccionar una zona de menos de 32 700 píxeles en su lado más largo o de 124 900 000 píxeles de área total.
screenshots-component-retry-button =
    .title = Repetir captura
    .aria-label = Repetir captura
screenshots-component-cancel-button =
    .title =
        { PLATFORM() ->
            [macos] Cancelar (esc)
           *[other] Cancelar (Esc)
        }
    .aria-label = Cancelar
screenshots-component-copy-button-2 = Copiar
    .title = Copiar ({ $shortcut })
    .aria-label = Copiar
screenshots-component-download-button-2 = Descargar
    .title = Descargar ({ $shortcut })
    .aria-label = Descargar
screenshots-overlay-preview-face-label =
    .aria-label = Seleccionar esta zona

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
