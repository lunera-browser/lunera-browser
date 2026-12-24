# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

aboutDialog-title =
    .title = Acerca de { -brand-full-name }
releaseNotes-link = Novedades
update-checkForUpdatesButton =
    .label = Buscar actualizaciones
    .accesskey = B
update-updateButton =
    .label = Reiniciar para actualizar { -brand-shorter-name }
    .accesskey = R
update-checkingForUpdates = Buscando actualizaciones…
settings-update-checking-for-updates =
    .label = Buscando actualizaciones…
settings-update-downloading-2 =
    .label = Descargando actualización — { $transfer }
aboutdialog-update-downloading = Descargando actualización — <label data-l10n-name="download-status">{ $transfer }</label>
update-applying = Aplicando actualización…
settings-update-applying =
    .label = Aplicando actualización…
update-failed = Error al actualizar. <label data-l10n-name="failed-link">Descargar la última versión</label>
update-failed-main = Error al actualizar. <a data-l10n-name="failed-link-main">Descargar la última versión</a>
update-policy-disabled = Tu organización ha desactivado las actualizaciones
settings-update-policy-disabled =
    .label = Tu organización ha desactivado las actualizaciones
update-noUpdatesFound = { -brand-short-name } está actualizado
settings-update-no-updates-found =
    .label = { -brand-short-name } está actualizado
aboutdialog-update-checking-failed = No se ha podido buscar actualizaciones.
settings-update-checking-failed =
    .label = No se ha podido buscar actualizaciones.
update-otherInstanceHandlingUpdates = Otra instancia está actualizando { -brand-short-name }
settings-update-other-instance-handling-updates =
    .label = Otra instancia está actualizando { -brand-short-name }
aboutdialog-update-manual-with-link = Actualizaciones disponibles en <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-manual-with-link = Actualizaciones disponibles en <a data-l10n-name="manual-link">{ $displayUrl }</a>
update-unsupported = No puedes realizar más actualizaciones en este sistema. <label data-l10n-name="unsupported-link">Saber más</label>
settings-update-unsupported = No puedes realizar más actualizaciones en este sistema. <a data-l10n-name="unsupported-link">Saber más</a>
update-restarting = Reiniciando…
settings-update-restarting =
    .label = Reiniciando…
update-internal-error2 = No se puede buscar actualizaciones debido a un error interno. Actualizaciones disponibles en <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-internal-error = No se puede buscar actualizaciones debido a un error interno. Actualizaciones disponibles en <a data-l10n-name="manual-link">{ $displayUrl }</a>
aboutdialog-channel-description = Actualmente estás en el canal de actualizaciones <label data-l10n-name="current-channel">{ $channel }</label>.
warningDesc-version = { -brand-short-name } es experimental y puede ser inestable.
aboutdialog-help-user = Ayuda de { -brand-product-name }
aboutdialog-submit-feedback = Enviar opinión
community-exp = <label data-l10n-name="community-exp-mozillaLink">{ -vendor-short-name }</label> es una <label data-l10n-name="community-exp-creditsLink">comunidad global</label> que trabaja unida para que la Web siga siendo abierta, pública y accesible para todos.
community-2 = { -brand-short-name } está diseñado por <label data-l10n-name="community-mozillaLink">{ -vendor-short-name }</label>, una <label data-l10n-name="community-creditsLink">comunidad global</label> que trabaja unida para que la Web siga siendo abierta, pública y accesible para todos.
helpus = ¿Quieres ayudar? <label data-l10n-name="helpus-donateLink">Haz una donación</label> o <label data-l10n-name="helpus-getInvolvedLink">participa</label>
bottomLinks-license = Información de licencia
bottom-links-terms = Términos de uso
bottom-links-privacy = Aviso de privacidad
aboutDialog-version = { $version } ({ $bits } bits)
aboutDialog-version-nightly = { $version } ({ $isodate }) ({ $bits } bits)

### en-US

## Variables:
##   $transfer (string) - Transfer progress.

##

## Variables:
##   $displayUrl (String): URL to page with download instructions. Example: www.mozilla.org/firefox/nightly/

##

# Example of resulting string: 131.0a1 (aarch64)
# Variables:
#   $version (String): version of Firefox, e.g. 66.0.1
#   $arch (String): name of the architecture (arm, aarch64, etc.)
aboutdialog-version-arch = { $version } ({ $arch })

# Example of resulting string: 131.0a1 (2024-08-27) (aarch64)
# Variables:
#   $version (String): version of Firefox for Nightly builds, e.g. 66.0a1
#   $isodate (String): date in ISO format, e.g. 2019-01-16
#   $arch (String): name of the architecture (arm, aarch64, etc.)
aboutdialog-version-arch-nightly = { $version } ({ $isodate }) ({ $arch })
