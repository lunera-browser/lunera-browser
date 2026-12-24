# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-debugging-page-title-setup-page = Depuración - Configuración
about-debugging-page-title-runtime-page = Depuración - Entorno de ejecución / { $selectedRuntimeId }
about-debugging-this-firefox-runtime-name = Este { -brand-shorter-name }
about-debugging-sidebar-setup =
    .name = Configuración
about-debugging-sidebar-usb-enabled = USB activado
about-debugging-sidebar-usb-disabled = USB desactivado
aboutdebugging-sidebar-runtime-connection-status-connected = Conectado
aboutdebugging-sidebar-runtime-connection-status-disconnected = Desconectado
about-debugging-sidebar-no-devices = No se han detectado dispositivos
about-debugging-sidebar-item-connect-button = Conectar
about-debugging-sidebar-item-connect-button-connecting = Conectando…
about-debugging-sidebar-item-connect-button-connection-failed = Error de conexión
about-debugging-sidebar-item-connect-button-connection-not-responding = La conexión sigue pendiente, revisa los mensajes en el navegador de destino
about-debugging-sidebar-item-connect-button-connection-timeout = Se ha agotado el tiempo de conexión
about-debugging-sidebar-runtime-item-waiting-for-browser = Esperando al navegador…
about-debugging-sidebar-runtime-item-unplugged = Desenchufado
about-debugging-sidebar-support = Ayuda para depuración
about-debugging-sidebar-support-icon =
    .alt = Icono de ayuda
about-debugging-refresh-usb-devices-button = Actualizar dispositivos
about-debugging-setup-title = Configuración
about-debugging-setup-intro = Configura el método de conexión con el que quieres depurar tu dispositivo de forma remota.
about-debugging-setup-this-firefox2 = Usa <a>{ about-debugging-this-firefox-runtime-name }</a> para depurar extensiones y service workers en esta versión de { -brand-shorter-name }.
about-debugging-setup-connect-heading = Conectar un dispositivo
about-debugging-setup-usb-disabled = Al activarlo se descargarán y añadirán a { -brand-shorter-name } los componentes de depuración USB para Android necesarios.
about-debugging-setup-usb-enable-button = Activar dispositivos USB
about-debugging-setup-usb-disable-button = Desactivar dispositivos USB
about-debugging-setup-usb-updating-button = Actualizando…
about-debugging-setup-usb-status-enabled = Activado
about-debugging-setup-usb-status-disabled = Desactivado
about-debugging-setup-usb-status-updating = Actualizando…
about-debugging-setup-usb-step-enable-dev-menu2 = Activa el menú de desarrollador en tu dispositivo Android.
about-debugging-setup-usb-step-enable-debug2 = Activa la depuración USB en el menú de desarrollador de Android.
about-debugging-setup-usb-step-enable-file-transfer = Activa la transferencia de archivos y asegúrate de que el dispositivo no esté en modo solo carga.
about-debugging-setup-usb-step-enable-debug-firefox2 = Activa la depuración USB en { -brand-short-name } en el dispositivo Android.
about-debugging-setup-usb-step-plug-device = Conecta el dispositivo Android al equipo.
about-debugging-setup-usb-troubleshoot = ¿Problemas para conectar con el dispositivo USB? <a>Solucionar problemas</a>
about-debugging-setup-network =
    .title = Ubicación de red
about-debugging-setup-network-troubleshoot = ¿Problemas para conectar mediante una ubicación de red? <a>Solucionar problemas</a>
about-debugging-network-locations-add-button = Añadir
about-debugging-network-locations-remove-button = Eliminar
about-debugging-network-location-form-invalid = Host “{ $host-value }” no válido. El formato esperado es “nombredehost:número de puerto”.
about-debugging-network-location-form-duplicate = El host “{ $host-value }” ya está registrado
about-debugging-runtime-temporary-extensions =
    .name = Extensiones temporales
about-debugging-runtime-extensions =
    .name = Extensiones
about-debugging-runtime-tabs =
    .name = Pestañas
about-debugging-runtime-service-workers =
    .name = Service workers
about-debugging-runtime-shared-workers =
    .name = Workers compartidos
about-debugging-runtime-other-workers =
    .name = Otros workers
about-debugging-runtime-processes =
    .name = Procesos
about-debugging-runtime-profile-button2 = Analizar rendimiento
about-debugging-runtime-service-workers-not-compatible = La configuración de tu navegador no es compatible con los service workers. <a>Saber más</a>
about-debugging-browser-version-too-old = El navegador conectado tiene una versión antigua ({ $runtimeVersion }). La versión mínima admitida es ({ $minVersion }). Es una configuración no admitida y puede hacer que las DevTools fallen. Actualiza el navegador conectado. <a>Solucionar problemas</a>
about-debugging-browser-version-too-old-fennec = Esta versión de { -brand-short-name } no puede depurar { -brand-short-name } para Android (68). Recomendamos instalar { -brand-short-name } para Android Nightly en tu teléfono para hacer pruebas. <a>Más detalles</a>
about-debugging-browser-version-too-recent = El navegador conectado es más reciente ({ $runtimeVersion }, buildID { $runtimeID }) que tu { -brand-shorter-name } ({ $localVersion }, buildID { $localID }). Es una configuración no admitida y puede hacer que las DevTools fallen. Actualiza { -brand-short-name }. <a>Solucionar problemas</a>
about-debugging-runtime-disconnect-button = Desconectar
about-debugging-connection-prompt-enable-button = Activar aviso de conexión
about-debugging-connection-prompt-disable-button = Desactivar aviso de conexión
about-debugging-profiler-dialog-title2 = Perfilador
about-debugging-collapse-expand-debug-targets = Contraer / expandir
about-debugging-debug-target-list-empty = Todavía no hay nada.
about-debugging-debug-target-inspect-button = Inspeccionar
about-debugging-tmp-extension-install-button = Cargar complemento temporal…
about-debugging-tmp-extension-install-error = Se ha producido un error al instalar el complemento temporal.
about-debugging-tmp-extension-reload-button = Recargar
about-debugging-tmp-extension-remove-button = Eliminar
about-debugging-tmp-extension-terminate-bgscript-button = Finalizar script en segundo plano
about-debugging-tmp-extension-install-message = Selecciona el archivo manifest.json o un archivo .xpi/.zip
about-debugging-tmp-extension-temporary-id = Esta WebExtension tiene un ID temporal. <a>Saber más</a>
about-debugging-extension-manifest-url =
    .label = URL del manifiesto
about-debugging-extension-uuid =
    .label = UUID interno
about-debugging-extension-location =
    .label = Ubicación
about-debugging-extension-id =
    .label = ID de la extensión
about-debugging-extension-backgroundscript =
    .label = Script en segundo plano
about-debugging-extension-backgroundscript-status-running = En ejecución
about-debugging-extension-backgroundscript-status-stopped = Detenido
about-debugging-worker-action-push2 = Push
    .disabledTitle = El envío push a service workers está desactivado actualmente en { -brand-shorter-name } multiproceso
about-debugging-worker-action-start2 = Iniciar
    .disabledTitle = El inicio de service workers está desactivado actualmente en { -brand-shorter-name } multiproceso
about-debugging-worker-action-unregister = Anular registro
about-debugging-worker-fetch-listening =
    .label = Fetch
    .value = Escuchando eventos fetch
about-debugging-worker-fetch-not-listening =
    .label = Fetch
    .value = Sin escuchar eventos fetch
about-debugging-worker-status-running = En ejecución
about-debugging-worker-status-stopped = Detenido
about-debugging-worker-status-registering = Registrando
about-debugging-worker-scope =
    .label = Ámbito
about-debugging-worker-push-service =
    .label = Servicio push
about-debugging-worker-origin =
    .label = Origen
about-debugging-worker-inspect-action-disabled =
    .title = La inspección de service workers está desactivada actualmente en { -brand-shorter-name } multiproceso
about-debugging-zombie-tab-inspect-action-disabled =
    .title = La pestaña no está cargada del todo y no se puede inspeccionar
about-debugging-multiprocess-toolbox-name = Herramientas multiproceso
about-debugging-multiprocess-toolbox-description = Proceso principal y procesos de contenido del navegador de destino
about-debugging-message-close-icon =
    .alt = Cerrar mensaje
about-debugging-message-details-label-error = Detalles del error
about-debugging-message-details-label-warning = Detalles de la advertencia
about-debugging-message-details-label = Detalles

### en-US

### These strings are used inside the about:debugging UI.

# Page Title strings

# Sidebar strings

# Sidebar heading for selecting the currently running instance of Firefox
# .name is processed by fluent-react / SidebarFixedItem
about-debugging-sidebar-this-firefox =
  .name = { about-debugging-this-firefox-runtime-name }

# Title for runtime sidebar items that are related to a specific device (USB, WiFi).
# Variables:
#   $displayName (string) - Displayed name
#   $deviceName (string) - Name of the device
about-debugging-sidebar-runtime-item-name =
  .title = { $displayName } ({ $deviceName })
# Title for runtime sidebar items where we cannot get device information (network
# locations).
# Variables:
#   $displayName (string) - Displayed name
about-debugging-sidebar-runtime-item-name-no-device =
  .title = { $displayName }

# Setup Page strings

# USB section of the Setup page
about-debugging-setup-usb-title = USB

# Text of the label for the text input that allows users to add new network locations in
# the Connect page. A host is a hostname and a port separated by a colon, as suggested by
# the input's placeholder "localhost:6080".
about-debugging-network-locations-host-input-label = Host

# Runtime Page strings

# Displayed for runtime info in runtime pages.
# { $name } is brand name such as "Firefox Nightly"
# { $version } is version such as "64.0a1"
about-debugging-runtime-name = { $name } ({ $version })

# Debug Targets strings
