# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logging-title = Acerca de los registros
about-logging-page-title = Administrador de registros
about-logging-current-log-file = Archivo de registro actual:
about-logging-new-log-file = Nuevo archivo de registro:
about-logging-currently-enabled-log-modules = Módulos de registro activados actualmente:
about-logging-log-tutorial =
    Consulta <a data-l10n-name="logging">Registro HTTP</a>
    para ver cómo usar esta herramienta.
about-logging-open-log-file-dir = Abrir directorio
about-logging-set-log-file = Definir archivo de registro
about-logging-set-log-modules = Definir módulos de registro
about-logging-start-logging = Iniciar registro
about-logging-stop-logging = Detener registro
about-logging-copy-as-url = Copiar ajustes actuales como URL
about-logging-url-copied = Ajustes de registro copiados al portapapeles como URL predefinida
about-logging-buttons-disabled = El registro se ha configurado mediante variables de entorno; la configuración dinámica no está disponible.
about-logging-some-elements-disabled = El registro se ha configurado mediante URL; algunas opciones no están disponibles
about-logging-info = Información:
about-logging-log-modules-selection = Selección de módulos de registro
about-logging-new-log-modules = Nuevos módulos de registro:
about-logging-logging-output-selection = Salida del registro
about-logging-logging-to-file = Registrar en un archivo
about-logging-logging-to-profiler = Registrar en { -profiler-brand-name }
about-logging-no-log-modules = Ninguno
about-logging-no-log-file = Ninguno
about-logging-logging-preset-selector-text = Preajuste de registro:
about-logging-with-profiler-stacks-checkbox = Activar trazas de pila en los mensajes de registro
about-logging-with-javascript-tracing-checkbox = Activar rastreo de JavaScript
about-logging-menu =
    .title = Opciones avanzadas
about-logging-preset-networking-label = Red
about-logging-preset-networking-description = Módulos de registro para diagnosticar problemas de red
about-logging-preset-networking-cookie-description = Módulos de registro para diagnosticar problemas de cookies
about-logging-preset-networking-websocket-description = Módulos de registro para diagnosticar problemas de WebSocket
about-logging-preset-networking-http3-description = Módulos de registro para diagnosticar problemas de HTTP/3 y QUIC
about-logging-preset-networking-http3-upload-speed-label = Velocidad de subida HTTP/3
about-logging-preset-networking-http3-upload-speed-description = Módulos de registro para diagnosticar problemas de velocidad de subida HTTP/3
about-logging-preset-media-playback-label = Reproducción multimedia
about-logging-preset-media-playback-description = Módulos de registro para diagnosticar problemas de reproducción multimedia (no de videoconferencia)
about-logging-preset-webrtc-description = Módulos de registro para diagnosticar llamadas WebRTC
about-logging-preset-webcodecs-description = Módulos de registro para diagnosticar problemas con los codificadores y decodificadores de audio y vídeo de WebCodecs y con los decodificadores de imagen
about-logging-preset-ml-label = Aprendizaje automático
about-logging-preset-ml-description = Módulos de registro para diagnosticar problemas de aprendizaje automático
about-logging-preset-web-compat-label = Compatibilidad web
about-logging-preset-web-compat-description = Módulos de registro para diagnosticar problemas de compatibilidad web
about-logging-preset-navigation = Navegación
about-logging-preset-navigation-description = Módulos de registro para diagnosticar problemas de navegación y del historial de la sesión
about-logging-preset-webgpu-description = Módulos de registro para diagnosticar problemas de WebGPU
about-logging-preset-gfx-label = Gráficos
about-logging-preset-gfx-description = Módulos de registro para diagnosticar problemas gráficos
about-logging-preset-windows-description = Módulos de registro para diagnosticar problemas específicos de Microsoft Windows
about-logging-preset-custom-label = Personalizado
about-logging-preset-custom-description = Módulos de registro seleccionados manualmente
about-logging-error = Error:
about-logging-invalid-output = Valor «{ $v }» no válido para la clave «{ $k }»
about-logging-unknown-logging-preset = Preajuste de registro «{ $v }» desconocido
about-logging-unknown-profiler-preset = Preajuste del perfilador «{ $v }» desconocido
about-logging-unknown-option = Opción de about:logging «{ $k }» desconocida
about-logging-configuration-url-ignored = URL de configuración ignorada
about-logging-file-and-profiler-override = No se puede forzar la salida a un archivo y anular las opciones del perfilador a la vez
about-logging-unknown-error = Se ha producido un error: { $errorText }
about-logging-configured-via-url = Opción configurada mediante URL
about-logging-upload-question = Se han capturado los datos del perfil. ¿Quieres guardarlos o subirlos?
about-logging-save-button = Guardar
about-logging-upload-button = Subir
about-logging-saved = Guardado en { $path }
about-logging-uploading-progress = Subiendo datos del perfil: { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
about-logging-uploaded = Subido a <a data-l10n-name="uploaded-message-url">{ $url }</a>
about-logging-share-uploaded-url = <img data-l10n-name="share-image"/> Compartir URL
about-logging-upload-error = Se ha producido un error al subir el perfil: { $errorText }
about-logging-profile-storage-error = Se ha producido un error al almacenar el perfil subido: { $errorText }
about-logging-save-error = Se ha producido un error al guardar el archivo: { $errorText }
about-logging-uploaded-profile-name = Perfil { DATETIME($date, dateStyle: "short", timeStyle: "medium") }
about-logging-uploaded-profiles-title = Perfiles subidos
about-logging-no-uploaded-profiles = Aún no se ha subido ningún perfil.
about-logging-delete-uploaded-profile = Eliminar
about-logging-view-uploaded-profile = Ver perfil
about-logging-delete-profile-confirm-title = Eliminar perfil
about-logging-delete-profile-confirm = ¿Seguro que quieres eliminar el perfil «{ $profileName }»? Esta acción no se puede deshacer.
about-logging-deleting-profile = Eliminando…

### en-US

## Logging presets

about-logging-preset-networking-cookie-label = Cookies

about-logging-preset-networking-websocket-label = WebSockets

about-logging-preset-networking-http3-label = HTTP/3

about-logging-preset-webrtc-label = WebRTC

about-logging-preset-webcodecs-label = WebCodecs

about-logging-preset-webgpu-label = WebGPU

# This is specifically "Microsoft Windows". Microsoft normally doesn't localize it, and we should follow their convention here.
about-logging-preset-windows-label = Windows

## Variables:
##   $k (String) - Variable name
##   $v (String) - Variable value

##

## The upload interface is shown only with the preference toolkit.aboutLogging.uploadProfileToCloud
## set to true. It is false by default, except on Android.

## Uploaded Profiles section
