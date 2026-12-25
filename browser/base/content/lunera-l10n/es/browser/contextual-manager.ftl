# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

contextual-manager-filter-input =
    .placeholder = Buscar contraseñas
    .key = F
    .aria-label = Buscar contraseñas
contextual-manager-menu-more-options-button =
    .title = Más opciones
contextual-manager-more-options-popup =
    .aria-label = Más opciones
contextual-manager-passwords-title = Contraseñas
contextual-manager-passwords-command-create = Añadir contraseña
contextual-manager-passwords-command-import-from-browser = Importar desde otro navegador…
contextual-manager-passwords-command-import = Importar desde un archivo…
contextual-manager-passwords-command-export = Exportar contraseñas
contextual-manager-passwords-command-remove-all = Eliminar todas las contraseñas
contextual-manager-passwords-command-options = Opciones
contextual-manager-passwords-command-help = Ayuda
contextual-manager-passwords-export-os-auth-dialog-message-win = Para exportar sus contraseñas, introduzca sus credenciales de inicio de sesión de Windows. Esto ayuda a proteger la seguridad de sus cuentas.
contextual-manager-passwords-export-os-auth-dialog-message-macosx = exportar las contraseñas guardadas
contextual-manager-passwords-reveal-password-os-auth-dialog-message-win = Para ver su contraseña, introduzca sus credenciales de inicio de sesión de Windows. Esto ayuda a proteger la seguridad de sus cuentas.
contextual-manager-passwords-reveal-password-os-auth-dialog-message-macosx = mostrar la contraseña guardada
contextual-manager-passwords-edit-password-os-auth-dialog-message-win = Para editar su contraseña, introduzca sus credenciales de inicio de sesión de Windows. Esto ayuda a proteger la seguridad de sus cuentas.
contextual-manager-passwords-edit-password-os-auth-dialog-message-macosx = editar la contraseña guardada
contextual-manager-passwords-copy-password-os-auth-dialog-message-win = Para copiar su contraseña, introduzca sus credenciales de inicio de sesión de Windows. Esto ayuda a proteger la seguridad de sus cuentas.
contextual-manager-passwords-copy-password-os-auth-dialog-message-macosx = copiar la contraseña guardada
contextual-manager-passwords-import-file-picker-title = Importar contraseñas
contextual-manager-passwords-import-file-picker-import-button = Importar
contextual-manager-passwords-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Documento CSV
       *[other] Archivo CSV
    }
contextual-manager-passwords-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] Documento TSV
       *[other] Archivo TSV
    }
contextual-manager-passwords-import-success-heading =
    .heading = Contraseñas importadas
contextual-manager-passwords-import-success-message-2 = Nuevas: { $added }, actualizadas: { $modified }, duplicadas: { $no_change }, errores: { $error }
contextual-manager-passwords-import-detailed-report = Ver informe detallado
contextual-manager-passwords-import-success-button = Hecho
contextual-manager-passwords-import-error-heading-and-message =
    .heading = No se han podido importar las contraseñas
    .message = Asegúrese de que su archivo incluye columnas para sitios web, nombres de usuario y contraseñas.
contextual-manager-passwords-import-error-button-try-again = Volver a intentarlo
contextual-manager-passwords-import-error-button-cancel = Cancelar
contextual-manager-passwords-import-learn-more = Saber más sobre la importación de contraseñas
contextual-manager-passwords-export-success-heading =
    .heading = Contraseñas exportadas
contextual-manager-passwords-export-success-button = Hecho
contextual-manager-export-passwords-dialog-title = ¿Exportar contraseñas a un archivo?
contextual-manager-export-passwords-dialog-message = Después de exportar, le recomendamos eliminar el archivo para que otras personas que usen este dispositivo no puedan ver sus contraseñas.
contextual-manager-export-passwords-dialog-confirm-button = Continuar con la exportación
contextual-manager-passwords-export-file-picker-title = Exportar contraseñas de { -brand-short-name }
contextual-manager-passwords-export-file-picker-default-filename = contraseñas
contextual-manager-passwords-export-file-picker-export-button = Exportar
contextual-manager-passwords-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Documento CSV
       *[other] Archivo CSV
    }
contextual-manager-passwords-remove-all-title =
    { $total ->
        [1] ¿Eliminar la contraseña?
       *[other] ¿Eliminar las { $total } contraseñas?
    }
contextual-manager-passwords-remove-all-confirm =
    { $total ->
        [1] Sí, eliminar la contraseña
       *[other] Sí, eliminar las contraseñas
    }
contextual-manager-passwords-remove-all-confirm-button =
    { $total ->
        [1] Eliminar
       *[other] Eliminar todas
    }
contextual-manager-passwords-remove-all-message =
    { $total ->
        [1] Se eliminarán su contraseña guardada en { -brand-short-name } y las alertas de filtraciones. Esta acción no se puede deshacer.
       *[other] Se eliminarán las contraseñas guardadas en { -brand-short-name } y las alertas de filtraciones. Esta acción no se puede deshacer.
    }
contextual-manager-passwords-remove-all-message-sync =
    { $total ->
        [1] Se eliminará la contraseña guardada en { -brand-short-name } en todos sus dispositivos sincronizados y las alertas de filtraciones. Esta acción no se puede deshacer.
       *[other] Se eliminarán todas las contraseñas guardadas en { -brand-short-name } en todos sus dispositivos sincronizados y las alertas de filtraciones. Esta acción no se puede deshacer.
    }
contextual-manager-passwords-origin-label = Sitio web
contextual-manager-passwords-username-label = Nombre de usuario
    .data-after = Copiado
contextual-manager-passwords-password-label = Contraseña
    .data-after = Copiada
contextual-manager-passwords-radiogroup-label =
    .aria-label = Filtrar contraseñas
contextual-manager-passwords-add-password-success-heading =
    .heading = Contraseña añadida para { $url }
contextual-manager-passwords-add-password-success-button = Ver
contextual-manager-passwords-password-already-exists-error-heading =
    .heading = Ya existe una contraseña y un nombre de usuario para { $url }
contextual-manager-passwords-password-already-exists-error-button = Ir a la contraseña
contextual-manager-passwords-update-password-success-heading =
    .heading = Contraseña guardada
contextual-manager-passwords-update-password-success-button = Hecho
contextual-manager-passwords-update-username-success-heading-3 =
    .heading = Nombre de usuario guardado
contextual-manager-passwords-delete-password-success-heading =
    .heading =
        { $total ->
            [1] Contraseña eliminada
           *[other] Contraseñas eliminadas
        }
contextual-manager-passwords-delete-password-success-button = Hecho
contextual-manager-passwords-radiobutton-all = Todas ({ $total })
contextual-manager-passwords-radiobutton-alerts = Alertas ({ $total })
contextual-manager-passwords-remove-login-card-title = ¿Eliminar contraseña?
contextual-manager-passwords-remove-login-card-message = No se puede deshacer.
contextual-manager-passwords-remove-login-card-back-message = Atrás
contextual-manager-passwords-remove-login-card-remove-button = Eliminar
contextual-manager-passwords-remove-login-card-cancel-button = Cancelar
contextual-manager-passwords-alert-card =
    .aria-label = Alertas de contraseñas
contextual-manager-passwords-alert-back-button =
    .label = Atrás
contextual-manager-passwords-alert-list =
    .aria-label = Lista de alertas
contextual-manager-passwords-breached-origin-heading-and-message =
    .heading = Se recomienda cambiar la contraseña
    .message = Se ha informado del robo o la filtración de contraseñas de este sitio web. Cambie su contraseña para proteger su cuenta.
contextual-manager-passwords-breached-origin-link-message = ¿Cómo sabe { -brand-product-name } lo de las filtraciones?
contextual-manager-passwords-change-password-button = Cambiar contraseña
contextual-manager-passwords-vulnerable-password-heading-and-message =
    .heading = Se recomienda cambiar la contraseña
    .message = Esta contraseña es fácil de adivinar. Cambie su contraseña para proteger su cuenta.
contextual-manager-passwords-vulnerable-password-link-message = ¿Cómo sabe { -brand-product-name } qué contraseñas son débiles?
contextual-manager-passwords-no-username-heading-and-message =
    .heading = Añada un nombre de usuario
    .message = Añada uno para iniciar sesión más rápido.
contextual-manager-passwords-add-username-button = Añadir nombre de usuario
contextual-manager-passwords-create-label =
    .label = Añadir contraseña
contextual-manager-passwords-update-label =
    .label = Actualizar contraseña
contextual-manager-passwords-remove-label =
    .title = Eliminar contraseña
contextual-manager-passwords-origin-tooltip = Escriba la dirección exacta donde inicia sesión en este sitio.
contextual-manager-passwords-username-tooltip = Escriba el nombre de usuario, la dirección de correo o el número de cuenta que usa para iniciar sesión.
contextual-manager-passwords-password-tooltip-2 = Escriba la contraseña para iniciar sesión en esta cuenta.
contextual-manager-passwords-list-label =
    .aria-label = Contraseñas
contextual-manager-website-icon =
    .alt = Icono del sitio web
contextual-manager-copy-icon =
    .alt = Copiar
contextual-manager-check-icon-username =
    .alt = Copiado
contextual-manager-check-icon-password =
    .alt = Copiada
contextual-manager-alert-icon =
    .alt = Advertencia
contextual-manager-origin-login-line =
    .aria-label = Visitar { $url }
    .title = Visitar { $url }
contextual-manager-origin-login-line-with-alert =
    .aria-label = Visitar { $url } (advertencia)
    .title = Visitar { $url } (advertencia)
contextual-manager-username-login-line =
    .aria-label = Copiar nombre de usuario { $username }
    .title = Copiar nombre de usuario { $username }
contextual-manager-username-login-line-with-alert =
    .aria-label = Copiar nombre de usuario { $username } (advertencia)
    .title = Copiar nombre de usuario { $username } (advertencia)
contextual-manager-password-login-line =
    .aria-label = Copiar contraseña
    .title = Copiar contraseña
contextual-manager-password-login-line-with-alert =
    .aria-label = Copiar contraseña (advertencia)
    .title = Copiar contraseña (advertencia)
contextual-manager-edit-login-button = Editar
    .tooltiptext = Editar contraseña
contextual-manager-view-alert-heading-2 =
    .heading =
        { $count ->
            [1] Ver alerta
           *[other] Ver alertas
        }
contextual-manager-view-alert-button-2 =
    .tooltiptext =
        { $count ->
            [1] Revisar alerta
           *[other] Revisar alertas
        }
contextual-manager-show-password-button =
    .aria-label = Mostrar contraseña
    .title = Mostrar contraseña
contextual-manager-hide-password-button =
    .aria-label = Ocultar contraseña
    .title = Ocultar contraseña
contextual-manager-passwords-no-passwords-found-header =
    .heading = No se han encontrado contraseñas
contextual-manager-passwords-no-passwords-found-message-2 = Pruebe con otro término y busque de nuevo.
contextual-manager-passwords-no-passwords-header-2 = Guarde sus contraseñas en un lugar seguro
contextual-manager-passwords-no-passwords-message = Todas las contraseñas se cifran y vigilamos las filtraciones para avisarle si le afectan.
contextual-manager-passwords-no-passwords-get-started-message = Añádalas aquí para empezar.
contextual-manager-passwords-add-manually = Añadir manualmente
contextual-manager-passwords-discard-changes-heading-and-message =
    .heading = ¿Cerrar sin guardar?
    .message = No se guardarán sus cambios.
contextual-manager-passwords-discard-changes-close-button = Cerrar
contextual-manager-passwords-discard-changes-go-back-button = Volver
contextual-manager-passwords-remove-all-passwords-checkbox =
    { $total ->
        [1] Sí, eliminar la contraseña
       *[other] Sí, eliminar las contraseñas
    }
contextual-manager-primary-password-reauth-header = Para ver sus contraseñas guardadas, introduzca su contraseña maestra.
contextual-manager-primary-password-reauth-button = Introducir contraseña maestra
contextual-manager-primary-password-learn-more-link = Saber más

### en-US

## Passwords

contextual-manager-passwords-os-auth-dialog-caption = { -brand-full-name }

## Login Form

## Password Card

## When the user has no saved passwords, we display the following messages to inform the user they can save
## their passwords safely and securely in Firefox:

## When the user cancels a login that's currently being edited, we display a message to confirm whether
## or not the user wants to discard their current edits to the login.
