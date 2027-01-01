# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

serviceworker-list-aboutdebugging = Abrir <a>about:debugging</a> para ver los Service Workers de otros dominios
serviceworker-worker-unregister = Anular registro
serviceworker-worker-inspect-icon =
    .alt = Inspeccionar
serviceworker-worker-start3 = Iniciar
serviceworker-worker-updated = Actualizado <time>{ DATETIME($date, month: "long", year: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric") }</time>
serviceworker-worker-status-running = En ejecución
serviceworker-worker-status-stopped = Detenido
serviceworker-empty-intro2 = No se han encontrado Service Workers
serviceworker-empty-intro-link = Más información
serviceworker-empty-suggestions2 = Si la página actual debería tener un Service Worker, puedes buscar errores en la <a>Consola</a> o recorrer el registro del Service Worker en el <span>Depurador</span>.
serviceworker-empty-suggestions-aboutdebugging2 = Ver Service Workers de otros dominios
manifest-view-header = Manifiesto de la aplicación
manifest-empty-intro2 = No se ha detectado ningún manifiesto de aplicación web
manifest-empty-intro-link = Aprende a añadir un manifiesto
manifest-item-warnings = Errores y advertencias
manifest-item-identity = Identidad
manifest-item-presentation = Presentación
manifest-item-icons = Iconos
manifest-loading = Cargando manifiesto…
manifest-loaded-ok = Manifiesto cargado.
manifest-loaded-error = Se ha producido un error al cargar el manifiesto:
manifest-loaded-devtools-error = Error de las DevTools de { -brand-short-name }
manifest-non-existing = No se ha encontrado ningún manifiesto para inspeccionar.
manifest-json-link-data-url = El manifiesto está incrustado en una URL de datos.
manifest-icon-purpose = Finalidad: <code>{ $purpose }</code>
manifest-icon-img =
    .alt = Icono
manifest-icon-img-title = Icono con tamaños: { $sizes }
manifest-icon-img-title-no-sizes = Icono de tamaño sin especificar
sidebar-item-manifest = Manifiesto
    .alt = Icono de manifiesto
    .title = Manifiesto
sidebar-item-service-workers = Service Workers
    .alt = Icono de Service Workers
    .title = Service Workers
sidebar-item-session-history = Historial de la sesión
    .alt = Icono del historial de la sesión
    .title = Historial de la sesión
session-history-entry-info-button-title =
    .title = Mostrar datos del historial de la sesión
session-history-unavailable = Diagrama del historial de la sesión no disponible
session-history-target-unsupported = El destino no permite mostrar diagramas del historial de la sesión
icon-warning =
    .alt = Icono de advertencia
    .title = Advertencia
icon-error =
    .alt = Icono de error
    .title = Error

### en-US

### These strings are used inside the Application panel which is available
### by setting the preference `devtools-application-enabled` to true.

### The correct localization of this file might be to keep it in English, or another
### language commonly spoken among web developers. You want to make that choice consistent
### across the developer tools. A good criteria is the language in which you'd find the
### best documentation on web development on the web.

# Header for the list of Service Workers displayed in the application panel for the current page.
serviceworker-list-header = Service Workers

## Service Worker status strings: all serviceworker-worker-status-* strings are also
## defined in aboutdebugging.properties and should be synchronized with them.
