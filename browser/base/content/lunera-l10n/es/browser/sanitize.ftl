# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

sanitize-prefs2 =
    .title = Ajustes para limpiar el historial
    .style = min-width: 34em
sanitize-dialog-title2 =
    .title = Limpiar datos de navegación y cookies
    .style = min-width: 34em
sanitize-dialog-title =
    .title = Limpiar el historial reciente
    .style = min-width: 34em
sanitize-dialog-title-everything =
    .title = Limpiar todo el historial
    .style = min-width: 34em
clear-data-settings-label = Al cerrarse, { -brand-short-name } debe limpiar automáticamente todo
sanitize-on-shutdown-description = Limpiar automáticamente todos los elementos marcados al cerrar { -brand-short-name }.
clear-time-duration-prefix =
    .value = Intervalo a limpiar:{ " " }
    .accesskey = I
clear-time-duration-prefix2 =
    .value = Cuándo:
    .accesskey = u
clear-time-duration-value-last-hour =
    .label = Última hora
clear-time-duration-value-last-2-hours =
    .label = Últimas dos horas
clear-time-duration-value-last-4-hours =
    .label = Últimas cuatro horas
clear-time-duration-value-since-midnight =
    .label = Desde las { $midnightTime }
clear-time-duration-value-today =
    .label = Hoy
clear-time-duration-value-everything =
    .label = Todo
history-section-label = Historial
item-history-and-downloads =
    .label = Historial de navegación y descargas
    .accesskey = H
item-history-and-downloads-description2 = Limpia el historial de sitios y de descargas
item-cookies-site-data-with-size =
    .label = Cookies y datos del sitio ({ $amount } { $unit })
    .accesskey = d
item-cookies-site-data =
    .label = Cookies y datos del sitio
    .accesskey = d
item-cookies-site-data-description = Puede cerrar tu sesión en sitios o vaciar cestas de la compra
item-active-logins =
    .label = Sesiones activas
    .accesskey = S
item-cache =
    .label = Caché
    .accesskey = a
item-cached-content-with-size =
    .label = Archivos y páginas temporales en caché ({ $amount } { $unit })
    .accesskey = p
item-cached-content =
    .label = Archivos y páginas temporales en caché
    .accesskey = p
item-cached-content-description = Limpia elementos que ayudan a que los sitios carguen más rápido
item-form-search-history =
    .label = Historial de formularios y búsquedas
    .accesskey = f
item-site-prefs =
    .label = Ajustes del sitio
    .accesskey = j
item-formdata-prefs =
    .label = Información de formularios guardada
    .accesskey = g
item-formdata-description = Limpia datos como nombres, correos y otros elementos que escribes en formularios
item-site-prefs-description = Restablece tus permisos y preferencias de sitios a los valores originales
data-section-label = Datos
item-site-settings =
    .label = Ajustes del sitio
    .accesskey = t
item-offline-apps =
    .label = Datos de sitios web sin conexión
    .accesskey = n
sanitize-everything-undo-warning = Esta acción no se puede deshacer.
sanitize-button-ok =
    .label = Limpiar ahora
sanitize-button-ok2 =
    .label = Limpiar
sanitize-button-ok-on-shutdown =
    .label = Guardar cambios
sanitize-button-clearing =
    .label = Limpiando
sanitize-everything-warning = Se limpiará todo el historial.
sanitize-selected-warning = Se limpiarán todos los elementos seleccionados.
sanitize-calculating-size = Calculando…

### en-US

sanitize-prefs-style =
    .style = width: 17em

## clear-time-duration-prefix is followed by a dropdown list, with
## values localized using clear-time-duration-value-* messages.
## clear-time-duration-suffix is left empty in English, but can be
## used in other languages to change the structure of the message.
##
## This results in English:
## Time range to clear: (Last Hour, Today, etc.)

clear-time-duration-suffix =
    .value = { "" }

## These strings are used as section comments and checkboxes
## to select the items to remove

item-cookies =
    .label = Cookies
    .accesskey = C

window-close =
    .key = w
