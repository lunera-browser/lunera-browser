# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-blocking-trackers-view-empty = No se ha detectado ninguno en este sitio
content-blocking-cookies-blocking-trackers-label = Cookies de rastreo entre sitios
content-blocking-cookies-blocking-third-party-label = Cookies de terceros
content-blocking-cookies-blocking-unvisited-label = Cookies de sitios no visitados
content-blocking-cookies-blocking-all-label = Todas las cookies
content-blocking-cookies-view-first-party-label = De este sitio
content-blocking-cookies-view-trackers-label = Cookies de rastreo entre sitios
content-blocking-cookies-view-third-party-label = Cookies de terceros
content-blocking-cookies-view-allowed-label =
    .value = Permitido
content-blocking-cookies-view-blocked-label =
    .value = Bloqueado
content-blocking-cookies-view-remove-button =
    .tooltiptext = Borrar la excepción de cookies para { $domain }
tracking-protection-icon-active = Bloqueando rastreadores de redes sociales, cookies de rastreo entre sitios y detectores de huellas digitales.
tracking-protection-icon-active-container =
    .aria-label = { tracking-protection-icon-active }
tracking-protection-icon-disabled = La protección antirrastreo mejorada está DESACTIVADA para este sitio.
tracking-protection-icon-disabled-container =
    .aria-label = { tracking-protection-icon-disabled }
tracking-protection-icon-no-trackers-detected = No se han detectado en esta página rastreadores conocidos por { -brand-short-name }.
tracking-protection-icon-no-trackers-detected-container =
    .aria-label = { tracking-protection-icon-no-trackers-detected }
protections-header = Protecciones para { $host }
protections-blocking-fingerprinters =
    .title = Detectores de huellas digitales bloqueados
protections-blocking-cryptominers =
    .title = Criptomineros bloqueados
protections-blocking-cookies-trackers =
    .title = Cookies de rastreo entre sitios bloqueadas
protections-blocking-cookies-third-party =
    .title = Cookies de terceros bloqueadas
protections-blocking-cookies-all =
    .title = Todas las cookies bloqueadas
protections-blocking-cookies-unvisited =
    .title = Cookies de sitios no visitados bloqueadas
protections-blocking-tracking-content =
    .title = Contenido de rastreo bloqueado
protections-blocking-social-media-trackers =
    .title = Rastreadores de redes sociales bloqueados
protections-not-blocking-fingerprinters =
    .title = Sin bloquear detectores de huellas digitales
protections-not-blocking-cryptominers =
    .title = Sin bloquear criptomineros
protections-not-blocking-cookies-third-party =
    .title = Sin bloquear cookies de terceros
protections-not-blocking-cookies-all =
    .title = Sin bloquear cookies
protections-not-blocking-cross-site-tracking-cookies =
    .title = Sin bloquear cookies de rastreo entre sitios
protections-not-blocking-tracking-content =
    .title = Sin bloquear contenido de rastreo
protections-not-blocking-social-media-trackers =
    .title = Sin bloquear rastreadores de redes sociales
protections-footer-blocked-tracker-counter =
    { $trackerCount ->
        [one] { $trackerCount } bloqueado
       *[other] { $trackerCount } bloqueados
    }
    .tooltiptext = Desde el { DATETIME($date, year: "numeric", month: "long", day: "numeric") }
protections-footer-blocked-tracker-counter-no-tooltip =
    { $trackerCount ->
        [one] { $trackerCount } bloqueado
       *[other] { $trackerCount } bloqueados
    }
protections-milestone =
    { $trackerCount ->
        [one] { -brand-short-name } ha bloqueado { $trackerCount } rastreador desde { DATETIME($date, year: "numeric", month: "long") }
       *[other] { -brand-short-name } ha bloqueado más de { $trackerCount } rastreadores desde { DATETIME($date, year: "numeric", month: "long") }
    }

### en-US

## Variables:
##   $host (String): the site's hostname

## Blocking and Not Blocking sub-views in the Protections Panel

## Footer and Milestones sections in the Protections Panel
## Variables:
##   $trackerCount (Number): number of trackers blocked
##   $date (Date): the date on which we started counting
