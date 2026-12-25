# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

site-data-settings-window =
    .title = Administrar cookies y datos del sitio
site-data-settings-description = Los siguientes sitios web almacenan cookies y datos en su equipo. { -brand-short-name } conserva los datos de los sitios con almacenamiento persistente hasta que usted los elimine y borra los de los sitios sin almacenamiento persistente cuando se necesita espacio.
site-data-search-textbox =
    .placeholder = Buscar sitios web
    .accesskey = B
site-data-column-host =
    .label = Sitio
site-data-column-storage =
    .label = Almacenamiento
site-data-column-last-used =
    .label = Último uso
site-data-local-file-host = (archivo local)
site-data-remove-selected =
    .label = Eliminar seleccionados
    .accesskey = E
site-data-settings-dialog =
    .buttonlabelaccept = Guardar cambios
    .buttonaccesskeyaccept = a
site-storage-persistent =
    .value = { site-storage-usage.value } (persistente)
site-data-remove-all =
    .label = Eliminar todo
    .accesskey = t
site-data-remove-shown =
    .label = Eliminar todo lo mostrado
    .accesskey = t
site-data-removing-dialog =
    .title = { site-data-removing-header }
    .buttonlabelaccept = Eliminar
site-data-removing-header = Eliminando cookies y datos del sitio
site-data-removing-desc = Al eliminar las cookies y los datos del sitio es posible que se cierren sus sesiones en sitios web. ¿Seguro que quiere hacer los cambios?
site-data-removing-single-desc = Al eliminar las cookies y los datos del sitio es posible que se cierren sus sesiones en sitios web. ¿Seguro que quiere eliminar las cookies y los datos de <strong>{ $baseDomain }</strong>?
site-data-removing-table = Se eliminarán las cookies y los datos de los siguientes sitios web

### en-US

## Settings

site-data-column-cookies =
    .label = Cookies

# Variables:
#   $value (Number) - Value of the unit (for example: 4.6, 500)
#   $unit (String) - Name of the unit (for example: "bytes", "KB")
site-storage-usage =
    .value = { $value } { $unit }

## Removing
