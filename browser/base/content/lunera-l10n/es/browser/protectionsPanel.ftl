# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

protections-popup-footer-protection-label-strict = Estricto
    .label = Estricto
protections-popup-footer-protection-label-custom = Personalizado
    .label = Personalizado
protections-popup-footer-protection-label-standard = Estándar
    .label = Estándar
protections-panel-etp-more-info =
    .aria-label = Más información sobre la protección antirrastreo mejorada
protections-panel-etp-on-header = La protección antirrastreo mejorada está ACTIVADA para este sitio
protections-panel-etp-off-header = La protección antirrastreo mejorada está DESACTIVADA para este sitio
protections-panel-etp-toggle-on =
    .label = Protección antirrastreo mejorada
    .description = Activada para este sitio
    .aria-label = Protección antirrastreo mejorada: activada para { $host }
protections-panel-etp-toggle-off =
    .label = Protección antirrastreo mejorada
    .description = Desactivada para este sitio
    .aria-label = Protección antirrastreo mejorada: desactivada para { $host }
protections-panel-not-blocking-why-label = ¿Por qué?
protections-panel-not-blocking-why-etp-on-tooltip-label =
    .label = Bloquearlos podría estropear elementos de algunos sitios web. Sin rastreadores, puede que algunos botones, formularios y campos de inicio de sesión no funcionen.
protections-panel-not-blocking-why-etp-off-tooltip-label =
    .label = Se han cargado todos los rastreadores de este sitio porque las protecciones están desactivadas.
protections-panel-no-trackers-found = No se han detectado en esta página rastreadores conocidos por { -brand-short-name }.
protections-panel-content-blocking-tracking-protection = Contenido de rastreo
protections-panel-content-blocking-socialblock = Rastreadores de redes sociales
protections-panel-content-blocking-cryptominers-label = Criptomineros
protections-panel-content-blocking-fingerprinters-label = Detectores de huellas digitales
protections-panel-blocking-label = Bloqueados
protections-panel-not-blocking-label = Permitidos
protections-panel-not-found-label = No detectados
protections-panel-smartblock-desc-label = { -brand-short-name } bloquea el contenido de rastreo mientras estás en este sitio, salvo que tú lo permitas.
protections-panel-smartblock-blocking-toggle =
    .label = Permitir { $trackername }
smartblock-placeholder-title = Rastreadores y contenido de { $trackername } bloqueados
smartblock-placeholder-desc = Tus ajustes de { -brand-short-name } han impedido que este contenido te rastree entre sitios o se use para anuncios.
smartblock-placeholder-button-text = Permitir en { $websitehost }
smartblock-placeholder-content-header = Contenido de la incrustación bloqueada
protections-panel-settings-label = Ajustes de protección
protections-panel-protectionsdashboard-label = Panel de protecciones
protections-panel-cross-site-tracking-cookies = Estas cookies te siguen de un sitio a otro para recopilar datos sobre lo que haces en línea. Las instalan terceros, como anunciantes y empresas de análisis.
protections-panel-cryptominers = Los criptomineros usan la potencia de tu sistema para minar dinero digital. Los scripts de criptominería agotan la batería, ralentizan el equipo y pueden aumentar tu factura de electricidad.
protections-panel-fingerprinters = Los detectores de huellas digitales recopilan ajustes de tu navegador y de tu equipo para crear un perfil tuyo. Con esta huella digital pueden rastrearte por distintos sitios web.
protections-panel-tracking-content = Los sitios web pueden cargar anuncios, vídeos y otros contenidos externos con código de rastreo. Bloquear el contenido de rastreo puede hacer que los sitios carguen más rápido, pero puede que algunos botones, formularios y campos de inicio de sesión no funcionen.
protections-panel-social-media-trackers = Las redes sociales colocan rastreadores en otros sitios web para seguir lo que haces y ves en línea. Así pueden saber de ti más de lo que compartes en tus perfiles.
protections-panel-description-shim-allowed = Algunos rastreadores marcados abajo se han desbloqueado parcialmente en esta página porque has interactuado con ellos.
protections-panel-description-shim-allowed-learn-more = Saber más
protections-panel-shim-allowed-indicator =
    .tooltiptext = Rastreador desbloqueado parcialmente
protections-panel-content-blocking-manage-settings =
    .label = Administrar ajustes de protección
    .accesskey = A
protections-panel-cookie-banner-blocker-header = Bloqueador de avisos de cookies
protections-panel-cookie-banner-handling-enabled = Activado para este sitio
protections-panel-cookie-banner-handling-disabled = Desactivado para este sitio
protections-panel-cookie-banner-handling-undetected = El sitio aún no es compatible
protections-panel-cookie-banner-blocker-view-title =
    .title = Bloqueador de avisos de cookies
protections-panel-cookie-banner-blocker-view-turn-off-for-site = ¿Desactivar el bloqueador de avisos de cookies para { $host }?
protections-panel-cookie-banner-blocker-view-turn-on-for-site = ¿Activar el bloqueador de avisos de cookies para este sitio?
protections-panel-cookie-banner-view-cookie-clear-warning = { -brand-short-name } borrará las cookies de este sitio y actualizará la página. Al borrar todas las cookies, se podría cerrar tu sesión o vaciarse tu cesta de la compra.
protections-panel-cookie-banner-blocker-view-turn-on-description = Actívalo y { -brand-short-name } intentará rechazar automáticamente los avisos de cookies en este sitio.
protections-panel-cookie-banner-view-cancel-label =
    .label = Cancelar
protections-panel-cookie-banner-view-turn-off-label =
    .label = Desactivar
protections-panel-cookie-banner-view-turn-on-label =
    .label = Activar
protections-panel-report-broken-site =
    .label = Informar de un sitio que no funciona
    .title = Informar de un sitio que no funciona
cfr-protections-panel-header = Navega sin que te sigan
cfr-protections-panel-body = Tus datos son solo tuyos. { -brand-short-name } te protege de muchos de los rastreadores más comunes que siguen lo que haces en línea.
cfr-protections-panel-link-text = Saber más

### en-US

## These strings are used to define the different levels of
## Enhanced Tracking Protection.

##

## Text for the toggles shown when ETP is enabled/disabled for a given site.
## .description is transferred into a separate paragraph by the moz-toggle
## custom element code.
##   $host (String): the hostname of the site that is being displayed.

## The "Allowed" header also includes a "Why?" link that, when hovered, shows
## a tooltip explaining why these items were not blocked in the page.

##

## In the protections panel, Content Blocking category items are in three sections:
##   "Blocked" for categories being blocked in the current page,
##   "Allowed" for categories detected but not blocked in the current page, and
##   "None Detected" for categories not detected in the current page.
##   These strings are used in the header labels of each of these sections.

## Smartblock strings

##

# Cookie Banner Handling

## Protections panel info message
