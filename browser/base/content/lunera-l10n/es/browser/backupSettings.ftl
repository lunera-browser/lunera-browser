# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

backup-folder-name = Restaurar { -brand-product-name }
backup-file-name = { -brand-product-name }Copia
settings-data-backup-header2 =
    .label = Copia de seguridad
    .description = Proteja automáticamente sus marcadores, historial y otros datos.
settings-data-backup-toggle = Administrar copia de seguridad
settings-data-backup-toggle-on2 =
    .label = Activar copia de seguridad
settings-data-backup-toggle-off2 =
    .label = Desactivar copia de seguridad
settings-data-backup-trigger-button = Hacer copia ahora
settings-data-backup-in-progress-button = Copia en curso…
settings-data-backup-in-progress-message =
    .message = Copia de seguridad en curso…
settings-data-backup-last-backup-date = Última copia: { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-scheduled-backups-on2 =
    .label = La copia de seguridad está ACTIVADA
settings-data-backup-scheduled-backups-off2 =
    .label = La copia de seguridad está DESACTIVADA
settings-data-backup-last-backup-location2 =
    .label = Ubicación de la copia
settings-data-backup-last-backup-location-show-in-folder = Mostrar en carpeta
settings-data-backup-last-backup-location-edit = Editar…
settings-data-create-backup-error = Error al crear la copia de seguridad el { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-last-backup-filename = Nombre del archivo: { $fileName }
settings-data-backup-restore-scheduled-on =
    .label = Restaurar sus datos
    .description = Recupere sus datos de { -brand-product-name } de la última copia de seguridad.
settings-data-backup-restore-scheduled-off =
    .label = Restaurar sus datos
    .description = Use una copia de seguridad de { -brand-product-name } de otro dispositivo para restaurar sus datos.
settings-sensitive-data =
    .label = Datos confidenciales
settings-sensitive-data-encryption-description = Haga copia de sus contraseñas y métodos de pago, y proteja todos sus datos con cifrado.
settings-data-toggle-encryption-label2 =
    .label = Incluir sus datos confidenciales
    .description = Haga copia de sus contraseñas y métodos de pago, y proteja todos sus datos con cifrado.
settings-data-toggle-encryption-support-link = Saber más
settings-data-change-password2 =
    .label = Cambiar contraseña
turn-on-scheduled-backups-header = Activar copia de seguridad
turn-on-scheduled-backups-description = { -brand-short-name } creará una instantánea de sus datos cada 24 horas. Podrá restaurarla si hay algún problema o si consigue un dispositivo nuevo.
turn-on-scheduled-backups-support-link = ¿Qué se va a copiar?
turn-on-scheduled-backups-location-label = Ubicación
turn-on-scheduled-backups-location-default-folder =
    .value = { $recommendedFolder } (recomendada)
turn-on-scheduled-backups-location-choose-button =
    { PLATFORM() ->
        [macos] Elegir…
       *[other] Examinar…
    }
turn-on-scheduled-backups-encryption-label = Incluir sus datos confidenciales
turn-on-scheduled-backups-encryption-create-password-label = Contraseña
turn-on-scheduled-backups-encryption-repeat-password-label = Repetir contraseña
turn-on-scheduled-backups-cancel-button = Cancelar
turn-on-scheduled-backups-confirm-button = Activar copia de seguridad
turn-on-scheduled-backups-error-file-system = Ha habido un problema con la carpeta de copia seleccionada. Elija otra carpeta e inténtelo de nuevo.
backup-error-file-system = Ha habido un problema con la carpeta de copia seleccionada al hacer la copia de seguridad de { -brand-short-name }.
turn-off-scheduled-backups-header = ¿Desactivar la copia de seguridad?
turn-off-scheduled-backups-description = También se eliminarán todos los datos de la copia. No se puede deshacer.
turn-off-scheduled-backups-support-link = Saber más
turn-off-scheduled-backups-cancel-button = Cancelar
turn-off-scheduled-backups-confirm-button = Desactivar y eliminar la copia
restore-from-backup-header = Restaurar sus datos
restore-from-backup-support-link1 = ¿Qué se va a restaurar?
restore-from-backup-filepicker-label = Archivo de copia
restore-from-backup-filepicker-title = Elegir archivo de copia:
restore-from-backup-file-choose-button =
    { PLATFORM() ->
        [macos] Elegir…
       *[other] Examinar…
    }
restore-from-backup-password-label = Contraseña
restore-from-backup-password-description = Desbloquea su copia cifrada.
restore-from-backup-cancel-button = Cancelar
restore-from-backup-confirm-button = Restaurar y reiniciar
restore-from-backup-restoring-button = Restaurando…
restore-from-backup-type-group-label =
    .label = ¿Reemplazar el perfil actual?
restore-from-backup-type-replace =
    .label = Reemplazar todos los datos con esta copia
restore-from-backup-type-add =
    .label = Conservar los datos y crear un perfil nuevo
restore-from-backup-profiles-disabled-message = Se reemplazarán todos sus datos actuales de { -brand-short-name } por los de la copia de seguridad.
backup-service-error-incorrect-password = Contraseña incorrecta. <a data-l10n-name="incorrect-password-support-link">¿Sigue teniendo problemas?</a>
backup-service-error-corrupt-file =
    .heading = Este archivo no funciona
    .message = Ha habido un problema con su archivo de copia. Elija otro archivo e inténtelo de nuevo.
backup-service-error-unsupported-version =
    .heading = Este archivo no funciona
    .message = El archivo elegido no es compatible con esta versión de { -brand-short-name }. Elija otro archivo e inténtelo de nuevo.
backup-service-error-unsupported-application =
    .heading = Este archivo no funciona
    .message = El archivo elegido no se creó con { -brand-short-name }. Elija otro archivo e inténtelo de nuevo.
backup-service-error-recovery-failed =
    .heading = { -brand-short-name } no ha podido restaurar
    .message = Reinicie { -brand-short-name } e intente restaurar la copia de nuevo.
backup-service-error-went-wrong2 =
    .heading = Ha habido un problema al hacer la copia de seguridad.
    .message = Inténtelo de nuevo en unos minutos.
enable-backup-encryption-header = Incluir sus datos confidenciales
enable-backup-encryption-support-link = Saber más
enable-backup-encryption-create-password-label = Contraseña
enable-backup-encryption-repeat-password-label = Repetir contraseña
enable-backup-encryption-cancel-button = Cancelar
enable-backup-encryption-confirm-button = Guardar
change-backup-encryption-header = Cambiar la contraseña de la copia
password-rules-header = Requisitos de la contraseña
password-rules-length-description = Al menos 8 caracteres
password-rules-email-description = Que no sea su dirección de correo
password-rules-disclaimer = Protéjase: no reutilice contraseñas. Vea más consejos para <a data-l10n-name="password-support-link">crear contraseñas seguras</a>.
password-validity-has-email = No puede ser una dirección de correo
password-validity-do-not-match = Las contraseñas no coinciden
password-rules-a11y-success =
    .alt = Correcto
password-rules-a11y-warning =
    .alt = Advertencia
disable-backup-encryption-header = Quitar la protección con contraseña
disable-backup-encryption-description2 = Sus contraseñas y métodos de pago guardados tampoco se incluirán en la copia.
disable-backup-encryption-support-link = ¿Qué se va a copiar?
disable-backup-encryption-cancel-button = Cancelar
disable-backup-encryption-confirm-button = Quitar contraseña
backup-error-password-requirements = Su contraseña no cumple los requisitos. Pruebe con otra.
backup-error-retry = Algo ha salido mal. Inténtelo de nuevo.
backup-file-header = { -brand-short-name } está listo para restaurarse
backup-file-title = Restaurar { -brand-short-name }
backup-file-intro = Vuelva a navegar y recupere todos sus marcadores, historial y otros datos. <a data-l10n-name="backup-file-support-link">Saber más</a>
backup-file-path-label = Archivo de copia:
backup-file-encryption-state-label = Cifrado:
backup-file-encryption-state-value-encrypted = Sí
backup-file-creation-device-label = Dispositivo:
backup-file-creation-date-label = Creado:
backup-file-how-to-restore-header = Cómo restaurar:
backup-file-moz-browser-restore-step-1 = Abra el menú de la aplicación ☰ y vaya a Ajustes > Sync
backup-file-moz-browser-restore-step-2-1 = Haga clic en “Restaurar sus datos” y seleccione este archivo
backup-file-moz-browser-restore-step-3 = Reinicie { -brand-short-name } cuando se le pida
backup-file-other-browser-restore-step-1 = Descargue e instale { -brand-short-name }
backup-file-download-moz-browser-button = Descargar
backup-file-other-browser-restore-step-2 = Inicie { -brand-short-name }, abra el menú de la aplicación ☰ y vaya a Ajustes > Sync
backup-file-other-browser-restore-step-3-1 = Haga clic en “Restaurar sus datos” y seleccione este archivo
backup-file-other-browser-restore-step-4 = Reinicie { -brand-short-name } cuando se le pida
other-backup-files-founds =
    { $numberOfOtherBackupsFound ->
        [one] <b>Nota:</b> se ha encontrado { $numberOfOtherBackupsFound } archivo de copia más
       *[other] <b>Nota:</b> se han encontrado { $numberOfOtherBackupsFound } archivos de copia más
    }
backup-file-creation-metadata2 = <b>{ $profileName }</b>, creada el { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } en { $machineName }
backup-restored-profile-name = Restaurado desde { $deviceName } el { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } a las { DATETIME($date, hour: "2-digit", minute: "2-digit") }
backup-file-restore-file-validation-error = Este archivo no funciona. Pruebe a elegir otro. <a data-l10n-name="restore-problems">¿Sigue teniendo problemas?</a>
restore-from-backup-filepicker-input =
    .placeholder = Ningún archivo seleccionado

### en-US

## These strings are displayed in a modal when users want to turn on scheduled backups.

## These strings are displayed in a modal when users want to turn off scheduled backups.

## These strings are displayed in a modal when users want restore from a backup.

## These strings are displayed in a small error message bar in the settings
## menu if there was an error when trying to restore a backed up profile

## These strings are displayed in a modal when users want to enable encryption or change the password for an existing backup.

## These strings are displayed in a tooltip showing what requirements are met while creating a password.

## These strings are only used for assistive technologies, like screen readers, in the password requirements tooltip.

## These strings are displayed in a modal when users want to disable encryption for an existing backup.

## These strings are used to tell users when errors occur when using
## the backup system

## These strings are inserted into the generated single-file backup archive.
## The single-file backup archive is a specially-crafted, static HTML file
## that is placed within a user specified directory (the Documents folder by
## default) within a folder labelled with the "backup-folder-name" string.

backup-file-encryption-state-value-not-encrypted = No

# Variables:
#   $date (Datetime) - The date the backup was created
backup-file-creation-date-value = { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }

## These strings are used in the about:restore and about:welcome pages
## These pages guide the user on browser startup to help them restore a backup
## if they have one on their file system.
