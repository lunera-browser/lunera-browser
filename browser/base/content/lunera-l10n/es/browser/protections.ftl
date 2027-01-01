# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

graph-week-summary =
    { $count ->
        [one] { -brand-short-name } ha bloqueado { $count } rastreador en la última semana
       *[other] { -brand-short-name } ha bloqueado { $count } rastreadores en la última semana
    }
graph-total-tracker-summary =
    { $count ->
        [one] <b>{ $count }</b> rastreador bloqueado desde el { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
       *[other] <b>{ $count }</b> rastreadores bloqueados desde el { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
    }
graph-private-window = { -brand-short-name } sigue bloqueando rastreadores en las ventanas privadas, pero no guarda un registro de lo bloqueado.
graph-week-summary-private-window = Rastreadores que { -brand-short-name } ha bloqueado esta semana
protection-report-webpage-title = Panel de protecciones
protection-report-page-content-title = Panel de protecciones
protection-report-page-summary = { -brand-short-name } puede proteger tu privacidad en segundo plano mientras navegas. Este es un resumen personalizado de esas protecciones, con herramientas para tomar el control de tu seguridad en línea.
protection-report-page-summary-default = { -brand-short-name } protege tu privacidad en segundo plano mientras navegas. Este es un resumen personalizado de esas protecciones, con herramientas para tomar el control de tu seguridad en línea.
protection-report-settings-link = Administrar los ajustes de privacidad y seguridad
etp-card-title-always = Protección antirrastreo mejorada: siempre activada
etp-card-title-custom-not-blocking = Protección antirrastreo mejorada: DESACTIVADA
etp-card-content-description = { -brand-short-name } impide automáticamente que las empresas te sigan en secreto por la web.
protection-report-etp-card-content-custom-not-blocking = Todas las protecciones están desactivadas. Elige qué rastreadores bloquear en los ajustes de protecciones de { -brand-short-name }.
protection-report-manage-protections = Administrar ajustes
graph-today = Hoy
graph-legend-description = Un gráfico con el número total de rastreadores de cada tipo bloqueados esta semana.
social-tab-title = Rastreadores de redes sociales
social-tab-contant = Las redes sociales colocan rastreadores en otros sitios web para seguir lo que haces, ves y miras en línea. Esto permite a las empresas de redes sociales saber de ti más de lo que compartes en tus perfiles. <a data-l10n-name="learn-more-link">Saber más</a>
cookie-tab-title = Cookies de rastreo entre sitios
cookie-tab-content = Estas cookies te siguen de un sitio a otro para recopilar datos sobre lo que haces en línea. Las colocan terceros, como anunciantes y empresas de análisis. Bloquearlas reduce el número de anuncios que te siguen. <a data-l10n-name="learn-more-link">Saber más</a>
tracker-tab-title = Contenido de rastreo
tracker-tab-description = Los sitios web pueden cargar anuncios, vídeos y otros contenidos externos con código de rastreo. Bloquearlo puede hacer que los sitios carguen más rápido, pero algunos botones, formularios y campos de inicio de sesión podrían no funcionar. <a data-l10n-name="learn-more-link">Saber más</a>
fingerprinter-tab-title = Detectores de huellas digitales
fingerprinter-tab-content = Los detectores de huellas digitales recopilan ajustes de tu navegador y equipo para crear un perfil tuyo. Con esta huella digital pueden seguirte por distintos sitios web. <a data-l10n-name="learn-more-link">Saber más</a>
cryptominer-tab-title = Criptomineros
cryptominer-tab-content = Los criptomineros usan la potencia de cálculo de tu sistema para minar dinero digital. Los scripts de criptominería agotan la batería, ralentizan el equipo y pueden aumentar la factura de la luz. <a data-l10n-name="learn-more-link">Saber más</a>
protections-close-button2 =
    .aria-label = Cerrar
    .title = Cerrar
mobile-app-title = Bloquea rastreadores publicitarios en más dispositivos
mobile-app-card-content = Usa el navegador móvil con protección integrada contra el rastreo publicitario.
mobile-app-links = Navegador { -brand-product-name } para <a data-l10n-name="android-mobile-inline-link">Android</a> e <a data-l10n-name="ios-mobile-inline-link">iOS</a>
lockwise-title = No vuelvas a olvidar una contraseña
passwords-title-logged-in = Administra tus contraseñas
passwords-header-content = { -brand-product-name } guarda tus contraseñas de forma segura en el navegador.
lockwise-header-content-logged-in = Guarda y sincroniza tus contraseñas de forma segura en todos tus dispositivos.
protection-report-passwords-save-passwords-button = Guardar contraseñas
    .title = Guardar contraseñas
protection-report-passwords-manage-passwords-button = Administrar contraseñas
    .title = Administrar contraseñas
lockwise-scanned-text-breached-logins =
    { $count ->
        [one] 1 contraseña puede haber quedado expuesta en una filtración de datos.
       *[other] { $count } contraseñas pueden haber quedado expuestas en una filtración de datos.
    }
lockwise-scanned-text-no-breached-logins =
    { $count ->
        [one] 1 contraseña guardada de forma segura.
       *[other] Tus contraseñas se guardan de forma segura.
    }
lockwise-how-it-works-link = Cómo funciona
monitor-title = Vigila las filtraciones de datos
monitor-link = Cómo funciona
monitor-header-content-no-account = Comprueba con { -monitor-brand-name } si te has visto afectado por una filtración de datos conocida y recibe alertas sobre nuevas filtraciones.
monitor-header-content-signed-in = { -monitor-brand-name } te avisa si tu información ha aparecido en una filtración de datos conocida.
monitor-sign-up-link = Suscribirse a alertas de filtraciones
    .title = Suscribirse a alertas de filtraciones en { -monitor-brand-name }
auto-scan = Analizado automáticamente hoy
monitor-emails-tooltip =
    .title = Ver las direcciones de correo vigiladas en { -monitor-brand-short-name }
monitor-breaches-tooltip =
    .title = Ver filtraciones de datos conocidas en { -monitor-brand-short-name }
monitor-passwords-tooltip =
    .title = Ver contraseñas expuestas en { -monitor-brand-short-name }
info-monitored-emails =
    { $count ->
        [one] Dirección de correo vigilada
       *[other] Direcciones de correo vigiladas
    }
info-known-breaches-found =
    { $count ->
        [one] Filtración de datos conocida ha expuesto tu información
       *[other] Filtraciones de datos conocidas han expuesto tu información
    }
info-known-breaches-resolved =
    { $count ->
        [one] Filtración de datos conocida marcada como resuelta
       *[other] Filtraciones de datos conocidas marcadas como resueltas
    }
info-exposed-passwords-found =
    { $count ->
        [one] Contraseña expuesta en todas las filtraciones
       *[other] Contraseñas expuestas en todas las filtraciones
    }
info-exposed-passwords-resolved =
    { $count ->
        [one] Contraseña expuesta en filtraciones sin resolver
       *[other] Contraseñas expuestas en filtraciones sin resolver
    }
monitor-no-breaches-title = Buenas noticias
monitor-no-breaches-description = No tienes filtraciones conocidas. Si eso cambia, te lo haremos saber.
monitor-view-report-link = Ver informe
    .title = Resolver filtraciones en { -monitor-brand-short-name }
monitor-breaches-unresolved-title = Resuelve tus filtraciones
monitor-breaches-unresolved-description = Tras revisar los detalles de las filtraciones y tomar medidas para proteger tu información, puedes marcarlas como resueltas.
monitor-manage-breaches-link = Administrar filtraciones
    .title = Administrar filtraciones en { -monitor-brand-short-name }
monitor-breaches-resolved-title = Has resuelto todas las filtraciones conocidas.
monitor-breaches-resolved-description = Si tu correo aparece en nuevas filtraciones, te lo haremos saber.
monitor-partial-breaches-title =
    { $numBreaches ->
       *[other] { $numBreachesResolved } de { $numBreaches } filtraciones marcadas como resueltas
    }
monitor-partial-breaches-percentage = { $percentageResolved } % completado
monitor-partial-breaches-motivation-title-start = Buen comienzo
monitor-partial-breaches-motivation-title-middle = Sigue así
monitor-partial-breaches-motivation-title-end = Ya casi está. Sigue así.
monitor-partial-breaches-motivation-description = Resuelve el resto de tus filtraciones en { -monitor-brand-short-name }.
monitor-resolve-breaches-link = Resolver filtraciones
    .title = Resolver filtraciones en { -monitor-brand-short-name }
bar-tooltip-social =
    .title = Rastreadores de redes sociales
    .aria-label =
        { $count ->
            [one] { $count } rastreador de redes sociales ({ $percentage } %)
           *[other] { $count } rastreadores de redes sociales ({ $percentage } %)
        }
bar-tooltip-cookie =
    .title = Cookies de rastreo entre sitios
    .aria-label =
        { $count ->
            [one] { $count } cookie de rastreo entre sitios ({ $percentage } %)
           *[other] { $count } cookies de rastreo entre sitios ({ $percentage } %)
        }
bar-tooltip-tracker =
    .title = Contenido de rastreo
    .aria-label =
        { $count ->
            [one] { $count } contenido de rastreo ({ $percentage } %)
           *[other] { $count } contenidos de rastreo ({ $percentage } %)
        }
bar-tooltip-fingerprinter =
    .title = Detectores de huellas digitales
    .aria-label =
        { $count ->
            [one] { $count } detector de huellas digitales ({ $percentage } %)
           *[other] { $count } detectores de huellas digitales ({ $percentage } %)
        }
bar-tooltip-cryptominer =
    .title = Criptomineros
    .aria-label =
        { $count ->
            [one] { $count } criptominero ({ $percentage } %)
           *[other] { $count } criptomineros ({ $percentage } %)
        }
privacy-metrics-title = Protecciones de privacidad
privacy-metrics-blocked-this-week =
    { $count ->
        [one] { $count } bloqueado esta semana
       *[other] { $count } bloqueados esta semana
    }
privacy-metrics-trackers =
    { $count ->
        [one] { $count } rastreador
       *[other] { $count } rastreadores
    }
privacy-metrics-fingerprinters =
    { $count ->
        [one] { $count } detector de huellas
       *[other] { $count } detectores de huellas
    }
privacy-metrics-cookies =
    { $count ->
        [one] { $count } cookie de rastreo
       *[other] { $count } cookies de rastreo
    }
privacy-metrics-social =
    { $count ->
        [one] { $count } rastreador social
       *[other] { $count } rastreadores sociales
    }
privacy-metrics-empty = No se ha bloqueado ningún rastreador esta semana. { -brand-short-name } te protege de las siguientes amenazas mientras navegas.
privacy-metrics-loading = Cargando estadísticas de protección…
privacy-metrics-error = No se pueden cargar las estadísticas de protección.
privacy-metrics-private-window = { -brand-short-name } sigue bloqueando rastreadores en las ventanas privadas, pero no guarda un registro de lo bloqueado.
protections-vpn-title = Lleva las protecciones de privacidad más allá del navegador
protections-vpn-header-content = Protege todo tu dispositivo con { -mozilla-vpn-brand-name }. Con un toque se cifra todo el tráfico y se oculta tu ubicación.
protections-get-vpn-link = Obtener { -mozilla-vpn-brand-name }
protections-vpn-title-subscribed = VPN: suscrito
protections-vpn-header-content-subscribed =
    { $count ->
       *[other] Usar { -mozilla-vpn-brand-name } cifra todo tu tráfico y oculta tu ubicación en hasta { $count } dispositivos. Saca el máximo partido a tu suscripción: añádela desde <a data-l10n-name="playstore-link">Google Play Store</a> o <a data-l10n-name="appstore-link">Apple App Store</a>.
    }
protections-vpn-banner-header = Protección que va más allá del navegador
protections-vpn-banner-content = Prueba { -mozilla-vpn-brand-name } sin riesgo y descubre por qué TechRadar dice que “su velocidad, sencillez y bajo precio mensual hacen que merezca la pena”.
protections-vpn-banner-link = Obtener { -mozilla-vpn-brand-name }

### en-US

## The title attribute is used to display the type of protection.
## The aria-label is spoken by screen readers to make the visual graph accessible to blind users.
##
## Variables:
##   $count (Number) - Number of specific trackers
##   $percentage (Number) - Percentage this type of tracker contributes to the whole graph

## VPN promo card and banner
