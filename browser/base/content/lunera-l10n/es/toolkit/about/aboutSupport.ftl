# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

page-title = Información para solucionar problemas
page-subtitle =
    Esta página contiene información técnica que puede resultar útil al intentar
    resolver un problema. Si busca respuestas a preguntas frecuentes sobre
    { -brand-short-name }, visite nuestro <a data-l10n-name="support-link">sitio web de asistencia</a>.
crashes-title = Informes de fallos
crashes-id = ID del informe
crashes-send-date = Enviado
crashes-all-reports = Todos los informes de fallos
crashes-no-config = Esta aplicación no se ha configurado para mostrar informes de fallos.
support-addons-title = Complementos
support-addons-name = Nombre
support-addons-type = Tipo
support-addons-enabled = Activado
support-addons-version = Versión
support-addons-location-name = Ubicación
legacy-user-stylesheets-title = Hojas de estilos de usuario heredadas
legacy-user-stylesheets-enabled = Activas
legacy-user-stylesheets-stylesheet-types = Hojas de estilos
legacy-user-stylesheets-no-stylesheets-found = No se han encontrado hojas de estilos
security-software-title = Software de seguridad
security-software-type = Tipo
security-software-name = Nombre
security-software-antispyware = Antiespía
security-software-firewall = Cortafuegos
processes-title = Procesos remotos
processes-type = Tipo
processes-count = Cantidad
app-basics-title = Información básica de la aplicación
app-basics-name = Nombre
app-basics-version = Versión
app-basics-build-id = ID de compilación
app-basics-distribution-id = ID de distribución
app-basics-update-channel = Canal de actualización
app-basics-update-dir =
    { PLATFORM() ->
        [linux] Directorio de actualizaciones
       *[other] Carpeta de actualizaciones
    }
app-basics-update-history = Historial de actualizaciones
app-basics-show-update-history = Mostrar historial de actualizaciones
app-basics-binary = Binario de la aplicación
app-basics-profile-dir =
    { PLATFORM() ->
        [linux] Directorio del perfil
       *[other] Carpeta del perfil
    }
app-basics-build-config = Configuración de compilación
app-basics-user-agent = Agente de usuario
app-basics-os = SO
app-basics-os-theme = Tema del SO
app-basics-rosetta = Traducido por Rosetta
app-basics-memory-use = Uso de memoria
app-basics-performance = Rendimiento
app-basics-service-workers = Service Workers registrados
app-basics-third-party = Módulos de terceros
app-basics-profiles = Perfiles
app-basics-launcher-process-status = Proceso de inicio
app-basics-multi-process-support = Ventanas multiproceso
app-basics-fission-support = Ventanas con Fission
app-basics-remote-processes-count = Procesos remotos
app-basics-enterprise-policies = Políticas empresariales
app-basics-location-service-key-google = Clave del servicio de ubicación de Google
app-basics-safebrowsing-key-google = Clave de Google Safebrowsing
app-basics-key-mozilla = Clave del servicio de ubicación de Mozilla
app-basics-safe-mode = Modo seguro
app-basics-memory-size = Tamaño de memoria (RAM)
app-basics-disk-available = Espacio disponible en disco
app-basics-pointing-devices = Dispositivos señaladores
show-dir-label =
    { PLATFORM() ->
        [macos] Mostrar en Finder
        [windows] Abrir carpeta
       *[other] Abrir directorio
    }
environment-variables-title = Variables de entorno
environment-variables-name = Nombre
environment-variables-value = Valor
modified-key-prefs-title = Preferencias importantes modificadas
modified-prefs-name = Nombre
modified-prefs-value = Valor
user-js-title = Preferencias de user.js
user-js-description = La carpeta de su perfil contiene un <a data-l10n-name="user-js-link">archivo user.js</a>, que incluye preferencias que no ha creado { -brand-short-name }.
locked-key-prefs-title = Preferencias importantes bloqueadas
locked-prefs-name = Nombre
locked-prefs-value = Valor
graphics-title = Gráficos
graphics-features-title = Funciones
graphics-diagnostics-title = Diagnósticos
graphics-failure-log-title = Registro de fallos
graphics-gpu1-title = GPU n.º 1
graphics-gpu2-title = GPU n.º 2
graphics-decision-log-title = Registro de decisiones
graphics-crash-guards-title = Funciones desactivadas por la protección contra fallos
graphics-workarounds-title = Soluciones alternativas
graphics-device-pixel-ratios = Proporciones de píxeles de dispositivo de las ventanas
graphics-window-protocol = Protocolo de ventanas
graphics-desktop-environment = Entorno de escritorio
place-database-title = Base de datos Places
place-database-stats = Estadísticas
place-database-stats-show = Mostrar estadísticas
place-database-stats-hide = Ocultar estadísticas
place-database-stats-entity = Entidad
place-database-stats-count = Cantidad
place-database-stats-size-kib = Tamaño (KiB)
place-database-stats-size-perc = Tamaño (%)
place-database-stats-efficiency-perc = Eficiencia (%)
place-database-stats-sequentiality-perc = Secuencialidad (%)
place-database-integrity = Integridad
place-database-verify-integrity = Verificar integridad
place-database-last-idle-maintenance-data = Fecha del último mantenimiento en inactividad
place-database-last-vacuum-date = Fecha de la última compactación
place-database-last-integrity-corruption-date = Fecha de la última corrupción de integridad
a11y-title = Accesibilidad
a11y-activated = Activada
a11y-force-disabled = Impedir accesibilidad
a11y-handler-used = Se ha usado el manejador accesible
a11y-instantiator = Instanciador de accesibilidad
library-version-title = Versiones de bibliotecas
copy-text-to-clipboard-label = Copiar texto al portapapeles
copy-raw-data-to-clipboard-label = Copiar datos sin procesar al portapapeles
sandbox-title = Aislamiento de procesos
sandbox-sys-call-log-title = Llamadas al sistema rechazadas
sandbox-sys-call-age = Hace (segundos)
sandbox-sys-call-proc-type = Tipo de proceso
sandbox-sys-call-number = Llamada al sistema
sandbox-sys-call-args = Argumentos
troubleshoot-mode-title = Diagnosticar problemas
restart-in-troubleshoot-mode-label = Modo de resolución de problemas…
clear-startup-cache-title = Pruebe a borrar la caché de inicio
clear-startup-cache-label = Borrar caché de inicio…
startup-cache-dialog-title2 = ¿Reiniciar { -brand-short-name } para borrar la caché de inicio?
startup-cache-dialog-body2 = Esto no cambiará sus ajustes ni eliminará extensiones.
restart-button-label = Reiniciar
audio-backend = Backend de audio
max-audio-channels = Canales máximos
sample-rate = Frecuencia de muestreo preferida
roundtrip-latency = Latencia de ida y vuelta (desviación estándar)
media-title = Multimedia
media-output-devices-title = Dispositivos de salida
media-input-devices-title = Dispositivos de entrada
media-device-name = Nombre
media-device-group = Grupo
media-device-vendor = Proveedor
media-device-state = Estado
media-device-preferred = Preferido
media-device-format = Formato
media-device-channels = Canales
media-device-rate = Frecuencia
media-device-latency = Latencia
media-capabilities-title = Capacidades multimedia
media-codec-support-info = Información de compatibilidad de códecs
media-capabilities-enumerate = Enumerar base de datos
media-codec-support-sw-decoding = Descodificación por software
media-codec-support-hw-decoding = Descodificación por hardware
media-codec-support-sw-encoding = Codificación por software
media-codec-support-hw-encoding = Codificación por hardware
media-codec-support-codec-name = Nombre del códec
media-codec-support-supported = Compatible
media-codec-support-unsupported = No compatible
media-codec-support-error = Información de compatibilidad de códecs no disponible. Reproduzca un archivo multimedia e inténtelo de nuevo.
media-codec-support-lack-of-extension = Instalar extensión
media-content-decryption-modules-title = Información de módulos de descifrado de contenido
media-key-system-name = Nombre del sistema de claves
media-video-robustness = Robustez de vídeo
media-audio-robustness = Robustez de audio
media-cdm-capabilities = Capacidades
media-cdm-clear-lead = Inicio sin cifrar (Clear Lead)
intl-title = Internacionalización y localización
intl-app-title = Ajustes de la aplicación
intl-locales-requested = Configuraciones regionales solicitadas
intl-locales-available = Configuraciones regionales disponibles
intl-locales-supported = Configuraciones regionales de la aplicación
intl-locales-default = Configuración regional predeterminada
intl-os-title = Sistema operativo
intl-os-prefs-system-locales = Configuraciones regionales del sistema
intl-regional-prefs = Preferencias regionales
remote-debugging-title = Depuración remota (protocolo Chromium)
remote-debugging-accepting-connections = Aceptando conexiones
report-crash-for-days =
    { $days ->
        [one] Informes de fallos del último día ({ $days })
       *[other] Informes de fallos de los últimos { $days } días
    }
crashes-time-minutes =
    { $minutes ->
        [one] hace { $minutes } minuto
       *[other] hace { $minutes } minutos
    }
crashes-time-hours =
    { $hours ->
        [one] hace { $hours } hora
       *[other] hace { $hours } horas
    }
crashes-time-days =
    { $days ->
        [one] hace { $days } día
       *[other] hace { $days } días
    }
pending-reports =
    { $reports ->
        [one] Todos los informes de fallos (incluido { $reports } fallo pendiente en el intervalo indicado)
       *[other] Todos los informes de fallos (incluidos { $reports } fallos pendientes en el intervalo indicado)
    }
raw-data-copied = Datos sin procesar copiados al portapapeles
text-copied = Texto copiado al portapapeles
blocked-driver = Bloqueado para la versión de su controlador gráfico.
blocked-gfx-card = Bloqueado para su tarjeta gráfica por problemas de controlador sin resolver.
blocked-os-version = Bloqueado para la versión de su sistema operativo.
blocked-mismatched-version = Bloqueado porque la versión de su controlador gráfico no coincide entre el registro y la DLL.
try-newer-driver = Bloqueado para la versión de su controlador gráfico. Pruebe a actualizarlo a la versión { $driverVersion } o posterior.
clear-type-parameters = Parámetros de ClearType
compositing = Composición
support-font-determination = Información de depuración de visibilidad de fuentes
hardware-h264 = Descodificación H264 por hardware
main-thread-no-omtc = hilo principal, sin OMTC
yes = Sí
no = No
unknown = Desconocido
virtual-monitor-disp = Pantalla de monitor virtual
found = Encontrada
missing = Falta
gpu-description = Descripción
gpu-vendor-id = ID del fabricante
gpu-device-id = ID del dispositivo
gpu-subsys-id = ID del subsistema
gpu-drivers = Controladores
gpu-driver-vendor = Proveedor del controlador
gpu-driver-version = Versión del controlador
gpu-driver-date = Fecha del controlador
gpu-active = Activa
webgl1-wsiinfo = Información WSI del controlador WebGL 1
webgl1-renderer = Renderizador del controlador WebGL 1
webgl1-version = Versión del controlador WebGL 1
webgl1-driver-extensions = Extensiones del controlador WebGL 1
webgl1-extensions = Extensiones WebGL 1
webgl2-wsiinfo = Información WSI del controlador WebGL 2
webgl2-renderer = Renderizador del controlador WebGL 2
webgl2-version = Versión del controlador WebGL 2
webgl2-driver-extensions = Extensiones del controlador WebGL 2
webgl2-extensions = Extensiones WebGL 2
webgpu-default-adapter = Adaptador WebGPU predeterminado
webgpu-fallback-adapter = Adaptador WebGPU alternativo
support-blocklisted-bug = En la lista de bloqueo por problemas conocidos: <a data-l10n-name="bug-link">error { $bugNumber }</a>
unknown-failure = En la lista de bloqueo; código de fallo { $failureCode }
d3d11layers-crash-guard = Compositor D3D11
wmfvpxvideo-crash-guard = Descodificador de vídeo WMF VPX
reset-on-next-restart = Restablecer en el próximo reinicio
gpu-process-kill-button = Finalizar proceso de GPU
gpu-device-reset = Restablecimiento del dispositivo
gpu-device-reset-button = Provocar restablecimiento del dispositivo
uses-tiling = Usa mosaicos
content-uses-tiling = Usa mosaicos (contenido)
off-main-thread-paint-enabled = Dibujado fuera del hilo principal activado
off-main-thread-paint-worker-count = Número de workers de dibujado fuera del hilo principal
target-frame-rate = Frecuencia de fotogramas objetivo
min-lib-versions = Versión mínima esperada
loaded-lib-versions = Versión en uso
has-seccomp-bpf = Seccomp-BPF (filtrado de llamadas al sistema)
has-seccomp-tsync = Sincronización de hilos Seccomp
has-user-namespaces = Espacios de nombres de usuario
has-privileged-user-namespaces = Espacios de nombres de usuario para procesos privilegiados
support-user-namespaces-unavailable = { $status } — Su sistema no permite esta función. Esto puede limitar las funciones de seguridad de { -brand-short-name }.
can-sandbox-content = Aislamiento del proceso de contenido
can-sandbox-media = Aislamiento de plugins multimedia
content-sandbox-level = Nivel de aislamiento del proceso de contenido
effective-content-sandbox-level = Nivel efectivo de aislamiento del proceso de contenido
content-win32k-lockdown-state = Estado de bloqueo de Win32k en el proceso de contenido
support-sandbox-gpu-level = Nivel de aislamiento del proceso de GPU
sandbox-proc-type-content = contenido
sandbox-proc-type-file = contenido de archivo
sandbox-proc-type-media-plugin = plugin multimedia
sandbox-proc-type-data-decoder = descodificador de datos
startup-cache-title = Caché de inicio
startup-cache-disk-cache-path = Ruta de la caché en disco
startup-cache-ignore-disk-cache = Ignorar la caché en disco
startup-cache-found-disk-cache-on-init = Caché en disco encontrada al iniciar
startup-cache-wrote-to-disk-cache = Escrito en la caché en disco
launcher-process-status-0 = Activado
launcher-process-status-1 = Desactivado por un fallo
launcher-process-status-2 = Desactivado a la fuerza
launcher-process-status-unknown = Estado desconocido
fission-status-disabled-by-e10s-env = Desactivado por el entorno
fission-status-enabled-by-env = Activado por el entorno
fission-status-disabled-by-env = Desactivado por el entorno
fission-status-enabled-by-default = Activado de forma predeterminada
fission-status-disabled-by-default = Desactivado de forma predeterminada
fission-status-enabled-by-user-pref = Activado por el usuario
fission-status-disabled-by-user-pref = Desactivado por el usuario
fission-status-disabled-by-e10s-other = E10s desactivado
async-pan-zoom = Desplazamiento y zoom asíncronos
apz-none = ninguno
wheel-enabled = entrada de rueda activada
touch-enabled = entrada táctil activada
drag-enabled = arrastre de la barra de desplazamiento activado
keyboard-enabled = teclado activado
autoscroll-enabled = desplazamiento automático activado
zooming-enabled = zoom suave con dos dedos activado
wheel-warning = entrada de rueda asíncrona desactivada por una preferencia no compatible: { $preferenceKey }
touch-warning = entrada táctil asíncrona desactivada por una preferencia no compatible: { $preferenceKey }
policies-inactive = Inactivo
policies-active = Activo
policies-error = Error
support-printing-title = Impresión
support-printing-troubleshoot = Solución de problemas
support-printing-clear-settings-button = Borrar ajustes de impresión guardados
support-printing-modified-settings = Ajustes de impresión modificados
support-printing-prefs-name = Nombre
support-printing-prefs-value = Valor
support-remote-settings-title = Ajustes remotos
support-remote-settings-status = Estado
support-remote-settings-status-ok = Correcto
support-remote-settings-status-broken = No funciona
support-remote-settings-last-check = Última comprobación
support-remote-settings-local-timestamp = Marca de tiempo local
support-remote-settings-sync-history = Historial
support-remote-settings-sync-history-status = Estado
support-remote-settings-sync-history-datetime = Fecha
support-remote-settings-sync-history-infos = Información
support-remote-experiments-title = Experimentos remotos
support-remote-experiments-name = Nombre
support-remote-experiments-branch = Rama del experimento
support-remote-experiments-see-about-studies = Consulte <a data-l10n-name="support-about-studies-link">about:studies</a> para obtener más información, incluido cómo desactivar experimentos concretos o impedir que { -brand-short-name } ejecute este tipo de experimentos en el futuro.
support-remote-features-title = Funciones remotas
support-remote-features-name = Nombre
support-remote-features-status = Estado
pointing-device-mouse = Ratón
pointing-device-touchscreen = Pantalla táctil
pointing-device-pen-digitizer = Digitalizador de lápiz
pointing-device-none = No hay dispositivos señaladores
content-analysis-title = Análisis de contenido (DLP)
content-analysis-active = Activo
content-analysis-connected-to-agent = Conectado al agente
content-analysis-agent-path = Ruta del agente
content-analysis-agent-failed-signature-verification = El agente no superó la verificación de firma
content-analysis-request-count = Número de solicitudes

### en-US

support-addons-id = ID

security-software-antivirus = Antivirus

# Variables:
#   $value (number) - Amount of data being stored
#   $unit (string) - The unit of data being stored (e.g. MB)
app-basics-data-size = { $value } { $unit }

sandbox-sys-call-index = #

sandbox-sys-call-pid = PID
sandbox-sys-call-tid = TID

## Media titles

## Codec support table

## Media Content Decryption Modules (CDM)
## See EME Spec for more explanation for following technical terms
## https://w3c.github.io/encrypted-media/

##

## Remote Debugging
##
## The Firefox remote protocol provides low-level debugging interfaces
## used to inspect state and control execution of documents,
## browser instrumentation, user interaction simulation,
## and for subscribing to browser-internal events.
##
## See also https://firefox-source-docs.mozilla.org/remote/

remote-debugging-url = URL

##

## The verb "blocked" here refers to a graphics feature such as "Direct2D" or "OpenGL layers".

## The following strings indicate if an API key has been found.
## In some development versions, it's expected for some API keys that they are
## not found.

gpu-process-pid = GPUProcessPid
gpu-process = GPUProcess

gpu-ram = RAM

glcontext-crash-guard = OpenGL

# Variables
# $remoteWindows (integer) - Number of remote windows
# $totalWindows (integer) - Number of total windows
multi-process-windows = { $remoteWindows }/{ $totalWindows }
# Variables
# $fissionWindows (integer) - Number of remote windows
# $totalWindows (integer) - Number of total windows
fission-windows = { $fissionWindows }/{ $totalWindows }

## Variables
## $preferenceKey (string) - String ID of preference

## Strings representing the status of the Enterprise Policies engine.

## Printing section

## Remote Settings sections

## Normandy sections

## Pointing devices

## Content Analysis (DLP)
