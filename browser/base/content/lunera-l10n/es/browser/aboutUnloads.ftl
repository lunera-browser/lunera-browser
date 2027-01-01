# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-unloads-page-title = Descarga de pestañas
about-unloads-intro =
    { -brand-short-name } tiene una función que descarga pestañas de la memoria
    automáticamente para evitar que la aplicación falle por falta de memoria
    cuando queda poca disponible en el sistema. La siguiente pestaña que se
    descarga se elige según varios atributos. Esta página muestra cómo
    { -brand-short-name } prioriza las pestañas y cuál se descargará cuando
    se active la descarga. Puedes activarla manualmente haciendo clic en el
    botón <em>Descargar</em> de abajo.
about-unloads-learn-more =
    Consulta <a data-l10n-name="doc-link">Descarga de pestañas</a> para saber más
    sobre la función y esta página.
about-unloads-last-updated = Última actualización: { DATETIME($date, year: "numeric", month: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric", hour12: "false") }
about-unloads-button-unload = Descargar
    .title = Descargar la pestaña con mayor prioridad
about-unloads-no-unloadable-tab = No hay pestañas que se puedan descargar.
about-unloads-column-priority = Prioridad
about-unloads-column-host = Servidor
about-unloads-column-last-accessed = Último acceso
about-unloads-column-weight = Peso base
    .title = Las pestañas se ordenan primero por este valor, que deriva de atributos especiales como reproducir sonido, WebRTC, etc.
about-unloads-column-sortweight = Peso secundario
    .title = Si está disponible, las pestañas se ordenan por este valor después del peso base. Deriva del uso de memoria de la pestaña y del número de procesos.
about-unloads-column-memory = Memoria
    .title = Uso de memoria estimado de la pestaña
about-unloads-column-processes = ID de proceso
    .title = ID de los procesos que alojan el contenido de la pestaña

### en-US

### Strings used in about:unloads, allowing users to manage the "tab unloading"
### feature.

about-unloads-last-accessed = { DATETIME($date,
        year: "numeric", month: "numeric", day: "numeric",
        hour: "numeric", minute: "numeric", second: "numeric",
        hour12: "false") }
about-unloads-memory-in-mb = { NUMBER($mem, maxFractionalUnits: 2) } MB
about-unloads-memory-in-mb-tooltip =
  .title = { NUMBER($mem, maxFractionalUnits: 2) } MB
