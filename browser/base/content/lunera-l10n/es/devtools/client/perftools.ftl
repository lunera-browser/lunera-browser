# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

perftools-intro-title = Ajustes del perfilador
perftools-intro-description =
    Las grabaciones abren profiler.firefox.com en una pestaña nueva. Todos los datos
    se guardan localmente, pero puedes optar por subirlos para compartirlos.
perftools-heading-settings = Todos los ajustes
perftools-heading-buffer = Ajustes del búfer
perftools-heading-features = Funciones
perftools-heading-features-default = Funciones (se recomienda activarlas de forma predeterminada)
perftools-heading-features-disabled = Funciones desactivadas
perftools-heading-features-experimental = Experimentales
perftools-heading-threads = Hilos
perftools-heading-threads-jvm = Hilos de la JVM
perftools-heading-local-build = Compilación local
perftools-description-intro =
    Las grabaciones abren <a>profiler.firefox.com</a> en una pestaña nueva. Todos los datos
    se guardan localmente, pero puedes optar por subirlos para compartirlos.
perftools-description-local-build =
    Si estás perfilando una compilación que has creado tú en este
    equipo, añade el objdir de la compilación a la lista siguiente para
    poder usarlo al buscar información de símbolos.
perftools-pick-local-build-directory = Elegir directorio de compilación
perftools-range-interval-label = Intervalo de muestreo:
perftools-range-entries-label = Tamaño del búfer:
perftools-custom-threads-label = Añadir hilos personalizados por nombre:
perftools-devtools-interval-label = Intervalo:
perftools-devtools-threads-label = Hilos:
perftools-devtools-settings-label = Ajustes
perftools-status-recording-stopped-by-another-tool = Otra herramienta ha detenido la grabación.
perftools-status-restart-required = Debes reiniciar el navegador para activar esta función.
perftools-request-to-stop-profiler = Deteniendo grabación
perftools-request-to-get-profile-and-stop-profiler = Capturando perfil
perftools-button-start-recording = Iniciar grabación
perftools-button-capture-recording = Capturar grabación
perftools-button-cancel-recording = Cancelar grabación
perftools-button-save-settings = Guardar ajustes y volver
perftools-button-restart = Reiniciar
perftools-button-add-directory = Añadir un directorio
perftools-button-remove-directory = Eliminar seleccionados
perftools-button-edit-settings = Editar ajustes…
perftools-menu-more-actions-button =
    .title = Más acciones
perftools-menu-more-actions-restart-with-profiling = Reiniciar { -brand-shorter-name } con perfilado de inicio activado
perftools-menu-more-actions-copy-for-startup = Copiar variables de entorno para perfilar el inicio
perftools-menu-more-actions-copy-for-perf-tests = Copiar parámetros para pruebas de rendimiento
perftools-thread-gecko-main =
    .title = Los procesos principales tanto del proceso padre como de los procesos de contenido
perftools-thread-compositor =
    .title = Compone los distintos elementos dibujados en la página
perftools-thread-dom-worker =
    .title = Gestiona tanto los Web Workers como los Service Workers
perftools-thread-renderer =
    .title = Cuando WebRender está activado, el hilo que ejecuta las llamadas de OpenGL
perftools-thread-render-backend =
    .title = El hilo RenderBackend de WebRender
perftools-thread-timer =
    .title = El hilo que gestiona los temporizadores (setTimeout, setInterval, nsITimer)
perftools-thread-style-thread =
    .title = El cálculo de estilos se divide en varios hilos
pref-thread-stream-trans =
    .title = Transporte de flujos de red
perftools-thread-socket-thread =
    .title = El hilo en el que el código de red ejecuta las llamadas de socket bloqueantes
perftools-thread-img-decoder =
    .title = Hilos de decodificación de imágenes
perftools-thread-dns-resolver =
    .title = La resolución DNS se realiza en este hilo
perftools-thread-task-controller =
    .title = Hilos del grupo de TaskController
perftools-thread-jvm-gecko =
    .title = El hilo principal de la JVM de Gecko
perftools-thread-jvm-nimbus =
    .title = Los hilos principales del SDK de experimentos Nimbus
perftools-thread-jvm-default-dispatcher =
    .title = El dispatcher Default de la biblioteca de corrutinas de Kotlin
perftools-thread-jvm-glean =
    .title = Los hilos principales del SDK de telemetría Glean
perftools-thread-jvm-arch-disk-io =
    .title = El dispatcher IO de la biblioteca de corrutinas de Kotlin
perftools-thread-jvm-pool =
    .title = Hilos creados en un grupo de hilos sin nombre
perftools-record-all-registered-threads = Omitir las selecciones anteriores y grabar todos los hilos registrados
perftools-tools-threads-input-label =
    .title = Estos nombres de hilos son una lista separada por comas que se usa para activar el perfilado de los hilos. Basta con que el nombre coincida parcialmente con el del hilo para incluirlo. Se tienen en cuenta los espacios.
perftools-onboarding-message = <b>Novedad</b>: { -profiler-brand-name } ahora está integrado en las herramientas para desarrolladores. <a>Más información</a> sobre esta nueva y potente herramienta.
perftools-onboarding-close-button =
    .aria-label = Cerrar el mensaje de introducción
perftools-presets-web-developer-label = Desarrollador web
perftools-presets-web-developer-description = Preajuste recomendado para depurar la mayoría de las aplicaciones web, con poca sobrecarga.
perftools-presets-firefox-description = Preajuste recomendado para perfilar { -brand-shorter-name }.
perftools-presets-graphics-label = Gráficos
perftools-presets-graphics-description = Preajuste para investigar errores gráficos en { -brand-shorter-name }.
perftools-presets-media-label = Multimedia
perftools-presets-media-description2 = Preajuste para investigar errores de audio y vídeo en { -brand-shorter-name }.
perftools-presets-ml-label = Aprendizaje automático
perftools-presets-ml-description2 = Preajuste para investigar errores de aprendizaje automático en { -brand-shorter-name }.
perftools-presets-networking-label = Red
perftools-presets-networking-description = Preajuste para investigar errores de red en { -brand-shorter-name }.
perftools-presets-power-label = Energía
perftools-presets-power-description = Preajuste para investigar errores de consumo de energía en { -brand-shorter-name }, con poca sobrecarga.
perftools-presets-debug-label = Depuración
perftools-presets-debug-description = Preajuste para depurar en { -brand-shorter-name }. Tiene mucha sobrecarga; no lo uses para medir el rendimiento, sino para comprender el comportamiento del navegador.
perftools-presets-web-compat-label = Compatibilidad web
perftools-presets-web-compat-description = Preajuste recomendado para depurar problemas de compatibilidad en sitios web, más que para analizar el rendimiento.
perftools-presets-custom-label = Personalizado

### en-US

### These strings are used in DevTools’ performance-new panel, about:profiling, and
### the remote profiling panel. There are additional profiler strings in the appmenu.ftl
### file that are used for the profiler popup.

## All of the headings for the various sections.

##

## The controls for the interval at which the profiler samples the code.

perftools-range-interval-milliseconds = {NUMBER($interval, maxFractionalUnits: 2)} ms

## Generic memory units that can be used in various places, eg for the buffer size.

# Byte
perftools-memory-unit-b = { NUMBER($num, maxFractionalUnits: 2) } B
# Kibibyte
perftools-memory-unit-kib = { NUMBER($num, maxFractionalUnits: 2) } KiB
# Mebibyte
perftools-memory-unit-mib = { NUMBER($num, maxFractionalUnits: 2) } MiB
# Gibibyte
perftools-memory-unit-gib = { NUMBER($num, maxFractionalUnits: 2) } GiB
# Tebibyte
perftools-memory-unit-tib = { NUMBER($num, maxFractionalUnits: 2) } TiB
# Pebibyte
perftools-memory-unit-pib = { NUMBER($num, maxFractionalUnits: 2) } PiB
# Exbibyte
perftools-memory-unit-eib = { NUMBER($num, maxFractionalUnits: 2) } EiB
# Zebibyte
perftools-memory-unit-zib = { NUMBER($num, maxFractionalUnits: 2) } ZiB
# Yobibyte
perftools-memory-unit-yib = { NUMBER($num, maxFractionalUnits: 2) } YiB

##

## Various statuses that affect the current state of profiling, not typically displayed.

## These are shown briefly when the user is waiting for the profiler to respond.

##

## More actions menu

## These messages are descriptions of the threads that can be enabled for the profiler.

##

## Onboarding UI labels. These labels are displayed in the new performance panel UI, when
## devtools.performance.new-panel-onboarding preference is true.

## Profiler presets

# Presets and their l10n IDs are defined in the file
# devtools/client/performance-new/shared/background.sys.mjs
# The same labels and descriptions are also defined in appmenu.ftl.

perftools-presets-firefox-label = { -brand-shorter-name }

##
