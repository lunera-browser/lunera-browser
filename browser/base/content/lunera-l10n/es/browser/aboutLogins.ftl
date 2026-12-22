# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logins-page-title-name = Contraseñas
about-logins-login-filter2 =
    .placeholder = Buscar contraseñas
    .key = F
create-login-button =
    .title = Añadir contraseña
fxaccounts-sign-in-text = Tenga sus contraseñas en sus otros dispositivos
fxaccounts-sign-in-sync-button = Iniciar sesión para sincronizar
fxaccounts-avatar-button =
    .title = Administrar cuenta
menu =
    .title = Abrir menú
about-logins-menu-menuitem-import-from-another-browser = Importar desde otro navegador…
about-logins-menu-menuitem-import-from-a-file = Importar desde un archivo…
about-logins-menu-menuitem-export-logins2 = Exportar contraseñas…
about-logins-menu-menuitem-remove-all-logins2 = Eliminar todas las contraseñas…
menu-menuitem-preferences =
    { PLATFORM() ->
        [windows] Opciones
       *[other] Preferencias
    }
about-logins-menu-menuitem-help = Ayuda
login-list =
    .aria-label = Inicios de sesión que coinciden con la búsqueda
login-list-count2 =
    { $count ->
        [one] { $count } contraseña
       *[other] { $count } contraseñas
    }
login-list-filtered-count2 =
    { $total ->
        [one] { $count } de { $total } contraseña
       *[other] { $count } de { $total } contraseñas
    }
login-list-sort-label-text = Ordenar por:
login-list-name-option = Nombre (A-Z)
login-list-name-reverse-option = Nombre (Z-A)
login-list-username-option = Nombre de usuario (A-Z)
login-list-username-reverse-option = Nombre de usuario (Z-A)
about-logins-login-list-alerts-option = Alertas
login-list-last-changed-option = Última modificación
login-list-last-used-option = Último uso
login-list-intro-title2 = No hay contraseñas guardadas
login-list-intro-description = Cuando guarde una contraseña en { -brand-product-name }, aparecerá aquí.
about-logins-login-list-empty-search-title2 = No se han encontrado contraseñas
about-logins-login-list-empty-search-description = No hay resultados que coincidan con su búsqueda.
login-list-item-title-new-login2 = Añadir contraseña
login-list-item-subtitle-missing-username = (sin nombre de usuario)
about-logins-list-item-breach-icon =
    .title = Sitio web con filtración
about-logins-list-item-vulnerable-password-icon =
    .title = Contraseña vulnerable
about-logins-list-section-breach = Sitios web con filtraciones
about-logins-list-section-vulnerable = Contraseñas vulnerables
about-logins-list-section-nothing = Sin alertas
about-logins-list-section-today = Hoy
about-logins-list-section-yesterday = Ayer
about-logins-list-section-week = Últimos 7 días
about-logins-login-intro-heading-message = Guarde sus contraseñas en un lugar seguro
login-intro-description2 = Todas las contraseñas que guarda en { -brand-product-name } se cifran. Además, vigilamos las filtraciones y le avisamos si le afectan. <a data-l10n-name="breach-alert-link">Saber más</a>
login-intro-instructions-fxa2 = Cree su cuenta o inicie sesión en ella en el dispositivo donde tiene guardados sus inicios de sesión.
login-intro-instructions-fxa-settings = Vaya a Ajustes > Sync > Activar la sincronización… Marque la casilla Inicios de sesión y contraseñas.
login-intro-instructions-fxa-passwords-help = Visite la <a data-l10n-name="passwords-help-link">ayuda sobre contraseñas</a> para obtener más información.
about-logins-intro-import3 = Seleccione el botón con el signo más de arriba para añadir una contraseña ahora. También puede <a data-l10n-name="import-browser-link">importar contraseñas de otro navegador</a> o <a data-l10n-name="import-file-link">desde un archivo</a>.
about-logins-login-item-new-login-title = Añadir contraseña
login-item-edit-button = Editar
about-logins-login-item-remove-button = Eliminar
login-item-origin-label = Dirección del sitio web
about-logins-origin-tooltip2 = Escriba la dirección completa y asegúrese de que coincide exactamente con la del sitio donde inicia sesión.
about-logins-edit-password-tooltip = Asegúrese de guardar su contraseña actual de este sitio. Cambiar la contraseña aquí no la cambia en { $webTitle }.
about-logins-add-password-tooltip = Asegúrese de guardar su contraseña actual de este sitio.
login-item-username-label = Nombre de usuario
about-logins-login-item-username =
    .placeholder = (sin nombre de usuario)
login-item-copy-username-button-text = Copiar
login-item-copied-username-button-text = Copiado
login-item-password-label = Contraseña
login-item-password-reveal-checkbox =
    .aria-label = Mostrar contraseña
login-item-password-conceal-checkbox =
    .aria-label = Ocultar contraseña
login-item-copy-password-button-text = Copiar
login-item-copied-password-button-text = Copiada
about-logins-login-item-save-changes-button = Guardar
login-item-save-new-button = Guardar
login-item-cancel-button = Cancelar
login-item-timeline-action-created = Creada
login-item-timeline-action-updated = Actualizada
login-item-timeline-action-used = Usada
about-logins-os-auth-dialog-message =
    { PLATFORM() ->
        [macos] cambiar los ajustes de contraseñas
       *[other] { -brand-short-name } está intentando cambiar los ajustes de contraseñas. Use el inicio de sesión de su dispositivo para permitirlo.
    }
about-logins-edit-login-os-auth-dialog-message2-win = Para editar su contraseña, introduzca sus credenciales de inicio de sesión de Windows. Esto ayuda a proteger la seguridad de sus cuentas.
about-logins-edit-login-os-auth-dialog-message2-macosx = editar la contraseña guardada
about-logins-reveal-password-os-auth-dialog-message-win = Para ver su contraseña, introduzca sus credenciales de inicio de sesión de Windows. Esto ayuda a proteger la seguridad de sus cuentas.
about-logins-reveal-password-os-auth-dialog-message-macosx = mostrar la contraseña guardada
about-logins-copy-password-os-auth-dialog-message-win = Para copiar su contraseña, introduzca sus credenciales de inicio de sesión de Windows. Esto ayuda a proteger la seguridad de sus cuentas.
about-logins-copy-password-os-auth-dialog-message-macosx = copiar la contraseña guardada
about-logins-export-password-os-auth-dialog-message2-win = Para exportar sus contraseñas, introduzca sus credenciales de inicio de sesión de Windows. Esto ayuda a proteger la seguridad de sus cuentas.
about-logins-export-password-os-auth-dialog-message2-macosx = exportar las contraseñas guardadas
about-logins-primary-password-notification-message = Introduzca su contraseña maestra para ver los inicios de sesión y contraseñas guardados
master-password-reload-button =
    .label = Iniciar sesión
    .accesskey = I
confirmation-dialog-cancel-button = Cancelar
confirmation-dialog-dismiss-button =
    .title = Cancelar
about-logins-confirm-delete-dialog-title = ¿Eliminar contraseña?
about-logins-confirm-delete-dialog-message = Esta acción no se puede deshacer.
about-logins-confirm-remove-dialog-confirm-button = Eliminar
about-logins-confirm-remove-all-dialog-confirm-button-label =
    { $count ->
        [1] Eliminar
       *[other] Eliminar todas
    }
about-logins-confirm-remove-all-dialog-checkbox-label2 =
    { $count ->
        [1] Sí, eliminar la contraseña
       *[other] Sí, eliminar las contraseñas
    }
about-logins-confirm-remove-all-dialog-title2 =
    { $count ->
        [one] ¿Eliminar { $count } contraseña?
       *[other] ¿Eliminar las { $count } contraseñas?
    }
about-logins-confirm-remove-all-dialog-message2 =
    { $count ->
        [1] Se eliminarán la contraseña guardada en { -brand-short-name } y las alertas de filtraciones. Esta acción no se puede deshacer.
       *[other] Se eliminarán las contraseñas guardadas en { -brand-short-name } y las alertas de filtraciones. Esta acción no se puede deshacer.
    }
about-logins-confirm-remove-all-sync-dialog-title2 =
    { $count ->
        [one] ¿Eliminar { $count } contraseña de todos los dispositivos?
       *[other] ¿Eliminar las { $count } contraseñas de todos los dispositivos?
    }
about-logins-confirm-remove-all-sync-dialog-message3 =
    { $count ->
        [1] Se eliminará la contraseña guardada en { -brand-short-name } en todos sus dispositivos sincronizados. También se eliminarán las alertas de filtraciones que aparecen aquí. Esta acción no se puede deshacer.
       *[other] Se eliminarán todas las contraseñas guardadas en { -brand-short-name } en todos sus dispositivos sincronizados. También se eliminarán las alertas de filtraciones que aparecen aquí. Esta acción no se puede deshacer.
    }
about-logins-confirm-export-dialog-title2 = Nota sobre la exportación de contraseñas
about-logins-confirm-export-dialog-message2 =
    Al exportar, sus contraseñas se guardan en un archivo con texto legible.
    Cuando termine de usar el archivo, le recomendamos eliminarlo para que otras personas que usen este dispositivo no puedan ver sus contraseñas.
about-logins-confirm-export-dialog-confirm-button2 = Continuar con la exportación
about-logins-alert-import-message = Ver el resumen detallado de la importación
confirm-discard-changes-dialog-title = ¿Descartar los cambios no guardados?
confirm-discard-changes-dialog-message = Se perderán todos los cambios no guardados.
confirm-discard-changes-dialog-confirm-button = Descartar
about-logins-breach-alert-title = Filtración en el sitio web
breach-alert-text = Se han filtrado o robado contraseñas de este sitio web desde la última vez que actualizó sus datos de inicio de sesión. Cambie su contraseña para proteger su cuenta.
about-logins-breach-alert-date = Esta filtración se produjo el { DATETIME($date, day: "numeric", month: "long", year: "numeric") }
about-logins-breach-alert-link = Ir a { $hostname }
about-logins-vulnerable-alert-title = Contraseña vulnerable
about-logins-vulnerable-alert-text2 = Esta contraseña se ha usado en otra cuenta que probablemente sufrió una filtración de datos. Reutilizar credenciales pone en riesgo todas sus cuentas. Cambie esta contraseña.
about-logins-vulnerable-alert-link = Ir a { $hostname }
about-logins-vulnerable-alert-learn-more-link = Saber más
about-logins-error-message-duplicate-login-with-link = Ya existe una entrada para { $loginTitle } con ese nombre de usuario. <a data-l10n-name="duplicate-link">¿Ir a la entrada existente?</a>
about-logins-error-message-default = Se ha producido un error al intentar guardar esta contraseña.
about-logins-export-file-picker-title2 = Exportar contraseñas de { -brand-short-name }
about-logins-export-file-picker-default-filename2 = contraseñas.csv
about-logins-export-file-picker-export-button = Exportar
about-logins-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Documento CSV
       *[other] Archivo CSV
    }
about-logins-import-file-picker-title2 = Importar contraseñas a { -brand-short-name }
about-logins-import-file-picker-import-button = Importar
about-logins-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Documento CSV
       *[other] Archivo CSV
    }
about-logins-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] Documento TSV
       *[other] Archivo TSV
    }
about-logins-import-dialog-title = Importación completada
about-logins-import-dialog-items-added2 =
    { $count ->
        [one] <span>Nuevas contraseñas añadidas:</span> <span data-l10n-name="count">{ $count }</span>
       *[other] <span>Nuevas contraseñas añadidas:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-modified2 =
    { $count ->
        [one] <span>Entradas existentes actualizadas:</span> <span data-l10n-name="count">{ $count }</span>
       *[other] <span>Entradas existentes actualizadas:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-no-change2 =
    { $count ->
        [one] <span>Entradas duplicadas encontradas:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(no importada)</span>
       *[other] <span>Entradas duplicadas encontradas:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(no importadas)</span>
    }
about-logins-import-dialog-items-error =
    { $count ->
        [one] <span>Errores:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(no importado)</span>
       *[other] <span>Errores:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(no importados)</span>
    }
about-logins-import-dialog-done = Hecho
about-logins-import-dialog-error-title = Error de importación
about-logins-import-dialog-error-conflicting-values-title = Varios valores en conflicto para un inicio de sesión
about-logins-import-dialog-error-conflicting-values-description = Por ejemplo: varios nombres de usuario, contraseñas, URL, etc. para un mismo inicio de sesión.
about-logins-import-dialog-error-file-format-title = Problema con el formato del archivo
about-logins-import-dialog-error-file-format-description = Faltan encabezados de columna o son incorrectos. Asegúrese de que el archivo tiene columnas para el nombre de usuario, la contraseña y la URL.
about-logins-import-dialog-error-file-permission-title = No se puede leer el archivo
about-logins-import-dialog-error-file-permission-description = { -brand-short-name } no tiene permiso para leer el archivo. Pruebe a cambiar los permisos del archivo.
about-logins-import-dialog-error-unable-to-read-title = No se puede procesar el archivo
about-logins-import-dialog-error-unable-to-read-description = Asegúrese de haber seleccionado un archivo CSV o TSV.
about-logins-import-dialog-error-no-logins-imported = No se ha importado ningún inicio de sesión
about-logins-import-dialog-error-learn-more = Saber más
about-logins-import-dialog-error-try-import-again = Volver a intentar la importación…
about-logins-import-dialog-error-cancel = Cancelar
about-logins-import-report-title = Resumen de la importación
about-logins-import-report-description2 = Contraseñas importadas a { -brand-short-name }.
about-logins-import-report-row-index = Fila { $number }
about-logins-import-report-row-description-no-change2 = Duplicado: coincide exactamente con una entrada existente
about-logins-import-report-row-description-modified2 = Entrada existente actualizada
about-logins-import-report-row-description-added2 = Nueva contraseña añadida
about-logins-import-report-row-description-error = Error: falta un campo
about-logins-import-report-row-description-error-multiple-values = Error: varios valores para { $field }
about-logins-import-report-row-description-error-missing-field = Error: falta { $field }
about-logins-import-report-added2 =
    { $count ->
        [one] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Nueva contraseña añadida</div>
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Nuevas contraseñas añadidas</div>
    }
about-logins-import-report-modified2 =
    { $count ->
        [one] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Entrada existente actualizada</div>
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Entradas existentes actualizadas</div>
    }
about-logins-import-report-no-change2 =
    { $count ->
        [one] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Entrada duplicada</div> <div data-l10n-name="not-imported">(no importada)</div>
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Entradas duplicadas</div> <div data-l10n-name="not-imported">(no importadas)</div>
    }
about-logins-import-report-error =
    { $count ->
        [one] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Error</div> <div data-l10n-name="not-imported">(no importado)</div>
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Errores</div> <div data-l10n-name="not-imported">(no importados)</div>
    }
about-logins-import-report-page-title = Informe de resumen de la importación

### en-US

# NOTE: New strings should use the about-logins- prefix.

## The ⋯ menu that is in the top corner of the page

## Login List

## Introduction screen

## Login

login-item-origin =
  .placeholder = https://www.example.com

## The date is displayed in a timeline showing the password evolution.
## A label is displayed under the date to describe the type of change.
## (e.g. updated, created, etc.)

# Variables
#   $datetime (date) - Event date
login-item-timeline-point-date = { DATETIME($datetime, day: "numeric", month: "short", year: "numeric") }

## OS Authentication dialog

about-logins-os-auth-dialog-caption = { -brand-full-name }

## The macOS strings are preceded by the operating system with "Firefox is trying to "
## and includes subtitle of "Enter password for the user "xxx" to allow this." These
## notes are only valid for English. Please test in your respected locale.

## Primary Password notification

## Dialogs

## Variables
##   $count (number) - Number of items

##

## Breach Alert notification

## Vulnerable Password notification

## Error Messages

## Login Export Dialog

## Login Import Dialog

##
## Variables:
##  $count (number) - The number of affected elements

##
## Variables:
##  $field (String) - The name of the field from the CSV file for example url, username or password

##
## Variables:
##  $count (number) - The number of affected elements

## Logins import report page
