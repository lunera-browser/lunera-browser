# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

downloads-window =
    .title = Descargas
downloads-panel =
    .aria-label = Descargas
downloads-cmd-pause =
    .label = Pausar
downloads-cmd-resume =
    .label = Reanudar
downloads-cmd-cancel =
    .tooltiptext = Cancelar
downloads-cmd-cancel-panel =
    .aria-label = Cancelar
downloads-cmd-show-menuitem-2 =
    .label = Mostrar en carpeta
downloads-cmd-use-system-default =
    .label = Abrir con el visor del sistema
downloads-cmd-use-system-default-named =
    .label = Abrir con { $handler }
downloads-cmd-always-use-system-default =
    .label = Abrir siempre con el visor del sistema
downloads-cmd-always-use-system-default-named =
    .label = Abrir siempre con { $handler }
downloads-cmd-always-open-similar-files =
    .label = Abrir siempre archivos similares
downloads-cmd-show-button-2 =
    .tooltiptext = Mostrar en carpeta
downloads-cmd-show-panel-2 =
    .aria-label = Mostrar en carpeta
downloads-cmd-show-description-2 =
    .value = Mostrar en carpeta
downloads-cmd-retry =
    .tooltiptext = Reintentar
downloads-cmd-retry-panel =
    .aria-label = Reintentar
downloads-cmd-go-to-download-page =
    .label = Ir a la página de descarga
downloads-cmd-copy-download-link =
    .label = Copiar enlace de descarga
downloads-cmd-remove-from-history =
    .label = Eliminar del historial
downloads-cmd-clear-list =
    .label = Vaciar lista
downloads-cmd-clear-downloads =
    .label = Vaciar descargas
downloads-cmd-delete-file =
    .label = Eliminar
downloads-cmd-unblock =
    .label = Permitir descarga
downloads-cmd-remove-file =
    .tooltiptext = Eliminar archivo
downloads-cmd-remove-file-panel =
    .aria-label = Eliminar archivo
downloads-cmd-choose-unblock =
    .tooltiptext = Eliminar archivo o permitir descarga
downloads-cmd-choose-unblock-panel =
    .aria-label = Eliminar archivo o permitir descarga
downloads-cmd-choose-open =
    .tooltiptext = Abrir o eliminar archivo
downloads-cmd-choose-open-panel =
    .aria-label = Abrir o eliminar archivo
downloads-show-more-information =
    .value = Mostrar más información
downloads-open-file =
    .value = Abrir archivo
downloading-file-opens-in-hours-and-minutes-2 =
    .value = Se abrirá en { $hours } h { $minutes } min…
downloading-file-opens-in-minutes-2 =
    .value = Se abrirá en { $minutes } min…
downloading-file-opens-in-minutes-and-seconds-2 =
    .value = Se abrirá en { $minutes } min { $seconds } s…
downloading-file-opens-in-seconds-2 =
    .value = Se abrirá en { $seconds } s…
downloading-file-opens-in-some-time-2 =
    .value = Se abrirá al terminar…
downloading-file-click-to-open =
    .value = Abrir al terminar
downloads-retry-download =
    .value = Reintentar descarga
downloads-cancel-download =
    .value = Cancelar descarga
downloads-history =
    .label = Mostrar todas las descargas
downloads-details =
    .title = Detalles de la descarga
downloads-private-browsing-details =
    .title = Los archivos permanecen en su dispositivo
downloads-private-browsing-message = Cualquiera que use este dispositivo puede ver las descargas, incluso después de cerrar todas las ventanas de incógnito.
downloads-private-browsing-delete-button =
    .label = Borrar archivos automáticamente
    .accesskey = B
downloads-private-browsing-accept-button =
    .label = Entendido
    .accesskey = E
downloads-files-not-downloaded =
    { $num ->
        [one] Archivo no descargado.
       *[other] { $num } archivos no descargados.
    }
downloads-blocked-from-url = Descargas bloqueadas de { $url }.
downloads-blocked-download-detailed-info = { $url } ha intentado descargar varios archivos automáticamente. El sitio podría estar averiado o intentando guardar archivos basura en su dispositivo.
downloads-clear-downloads-button =
    .label = Vaciar descargas
    .tooltiptext = Borra las descargas completadas, canceladas y fallidas
downloads-list-empty =
    .value = No hay descargas.
downloads-panel-empty =
    .value = No hay descargas en esta sesión.
downloads-more-downloading = { $count } descargas más en curso
downloads-error-alert-title = Error de descarga
downloads-error-blocked-by = La descarga no se puede guardar porque { $extension } la ha bloqueado.
downloads-error-extension = La descarga no se puede guardar porque una extensión la ha bloqueado.
downloads-error-generic =
    La descarga no se puede guardar porque se ha producido un error desconocido.
    
    Vuelva a intentarlo.

### en-US

## The title and aria-label attributes are used by screen readers to describe
## the Downloads Panel.

##

# The style attribute has the width of the Downloads Panel expressed using
# a CSS unit. The longest labels that should fit are usually those of
# in-progress and blocked downloads.
downloads-panel-items =
  .style = width: 35em

## Displayed in the downloads context menu for files that can be opened.
## Variables:
##   $handler (String) - The name of the mime type's default file handler.
##   Example: "Notepad", "Acrobat Reader DC", "7-Zip File Manager"

##

## Displayed when the user clicked on a download in process. Indicates that the
## downloading file will be opened after certain amount of time using an app
## available in the system.
## Variables:
##   $hours (number) - Amount of hours left till the file opens.
##   $seconds (number) - Amount of seconds left till the file opens.
##   $minutes (number) - Amount of minutes till the file opens.

##

## These strings are displayed in the private browsing view of the downloads panel

## Displayed when a site attempts to automatically download many files.
## Variables:
##   $num (number) - Number of blocked downloads.
##   $url (string) - The url of the suspicious site, stripped of http, https and www prefix.

##

## Download errors
