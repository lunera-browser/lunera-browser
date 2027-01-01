# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

options-select-default-tools-label = Herramientas para desarrolladores predeterminadas
options-tool-not-supported-label = * No compatible con el destino actual de las herramientas
options-select-additional-tools-label = Herramientas para desarrolladores instaladas por complementos
options-select-enabled-toolbox-buttons-label = Botones disponibles
options-select-dev-tools-theme-label = Temas
options-context-inspector = Inspector
options-show-user-agent-styles-label = Mostrar estilos del navegador
options-show-user-agent-styles-tooltip =
    .title = Al activarlo se mostrarán los estilos predeterminados que carga el navegador.
options-show-user-agent-shadow-dom-label = Mostrar Shadow DOM del navegador
options-show-user-agent-shadow-dom-tooltip =
    .title = Al activarlo se mostrarán los elementos Shadow DOM gestionados por el navegador.
options-collapse-attrs-label = Truncar atributos DOM
options-collapse-attrs-tooltip =
    .title = Truncar los atributos largos en el inspector
options-show-comments-label = Mostrar comentarios
options-show-comments-tooltip =
    .title = Mostrar los nodos de comentario en el inspector
options-inspector-draggable-properties-label = Hacer clic y arrastrar para editar valores de tamaño
options-inspector-draggable-properties-tooltip =
    .title = Hacer clic y arrastrar para editar los valores de tamaño en la vista de reglas del inspector.
options-inspector-simplified-highlighters-label = Usar resaltados más sencillos con prefers-reduced-motion
options-inspector-simplified-highlighters-tooltip =
    .title = Activa resaltados simplificados cuando prefers-reduced-motion está activado. Dibuja líneas en lugar de rectángulos rellenos alrededor de los elementos resaltados para evitar destellos.
options-inspector-rules-focus-next-on-enter-label = Pasar al siguiente campo con <kbd>Intro</kbd>
options-inspector-rules-focus-next-on-enter-tooltip =
    .title = Si está activado, al pulsar Intro mientras editas un selector, un nombre o un valor de propiedad, el foco pasará al siguiente campo.
options-default-color-unit-label = Unidad de color predeterminada
options-default-color-unit-authored = Como se escribió
options-default-color-unit-name = Nombres de colores
options-webconsole-label = Consola web
options-webconsole-split-console-label = Activar consola dividida
options-webconsole-split-console-tooltip =
    .title = Abrir la consola dividida con la tecla Escape
options-styleeditor-label = Editor de estilos
options-stylesheet-autocompletion-label = Autocompletar CSS
options-stylesheet-autocompletion-tooltip =
    .title = Autocompletar propiedades, valores y selectores CSS mientras escribes en el Editor de estilos
options-screenshot-label = Comportamiento de las capturas
options-screenshot-clipboard-only-label = Capturar solo al portapapeles
options-screenshot-clipboard-tooltip2 =
    .title = Guarda la captura directamente en el portapapeles
options-screenshot-audio-label = Reproducir sonido del obturador
options-screenshot-audio-tooltip =
    .title = Activa el sonido de cámara al hacer una captura
options-sourceeditor-label = Preferencias del editor
options-sourceeditor-detectindentation-tooltip =
    .title = Deducir la sangría a partir del contenido del código
options-sourceeditor-detectindentation-label = Detectar sangría
options-sourceeditor-autoclosebrackets-tooltip =
    .title = Insertar automáticamente los corchetes de cierre
options-sourceeditor-autoclosebrackets-label = Cerrar corchetes automáticamente
options-sourceeditor-expandtab-tooltip =
    .title = Usar espacios en lugar del carácter de tabulación
options-sourceeditor-expandtab-label = Sangrar con espacios
options-sourceeditor-tabsize-label = Tamaño de tabulación
options-sourceeditor-keybinding-label = Atajos de teclado
options-sourceeditor-keybinding-default-label = Predeterminados
options-local-mode-label = Modo local
options-local-mode-only-work-locally = El modo local solo funciona en local y se desactiva al depurar contextos remotos
options-local-mode-behavior = El modo local permite cargar archivos locales mediante una URL https sin dependencias externas. Las URL solo se pueden cargar desde pestañas con las DevTools abiertas.
options-local-mode-domain-label = Dominio personalizado:
options-local-mode-origin-input =
    .placeholder = Origen de la asignación local
options-local-mode-origin-conflict = Este origen entra en conflicto con otra asignación existente
options-local-mode-origin-invalid = Este origen no es válido
options-local-mode-folder-label = Carpeta local:
options-local-mode-choose-folder = Examinar…
    .title = Elegir la carpeta local que sirve esta asignación
options-local-mode-choose-folder-picker-title = Elegir carpeta del modo local para: { $url }
options-local-mode-folder-invalid = Esta carpeta no existe o no es válida.
options-local-mode-toggle =
    .title = Activar o desactivar esta asignación local
options-local-mode-toggle-enable = Activar
options-local-mode-toggle-disable = Desactivar
options-local-mode-navigate-to =
    .title = Ir a la URL de esta asignación
options-local-mode-confirm-deletion = ¿Quieres eliminar la asignación «{ $mappingOrigin }»?
options-local-mode-new-mapping = Añadir una asignación local
options-context-advanced-settings = Ajustes avanzados
options-disable-http-cache-label = Desactivar caché HTTP (con las herramientas abiertas)
options-disable-http-cache-tooltip =
    .title = Al activar esta opción se desactivará la caché HTTP en todas las pestañas con las herramientas abiertas. Los Service Workers no se ven afectados.
options-disable-javascript-label-2 = Desactivar JavaScript
options-disable-javascript-tooltip =
    .title = Al activar esta opción se desactivará JavaScript en la pestaña actual. Si se cierra la pestaña o las herramientas, este ajuste se olvidará.
options-enable-chrome-label = Activar herramientas de depuración de la interfaz del navegador y de complementos
options-enable-chrome-tooltip =
    .title = Al activar esta opción podrás usar varias herramientas para desarrolladores en el contexto del navegador (en Herramientas > Desarrollador web > Herramientas del navegador) y depurar complementos desde el Administrador de complementos
options-enable-remote-label = Activar depuración remota
options-enable-remote-tooltip2 =
    .title = Al activar esta opción se podrá depurar de forma remota esta instancia del navegador
options-enable-f12-label = Usar la tecla F12 para abrir o cerrar las DevTools
options-enable-f12-tooltip =
    .title = Al activar esta opción, la tecla F12 abrirá o cerrará las herramientas DevTools
options-enable-custom-formatters-label = Activar formateadores personalizados
options-enable-custom-formatters-tooltip =
    .title = Al activar esta opción, los sitios podrán definir formateadores personalizados para objetos DOM
options-enable-service-workers-http-label = Activar Service Workers sobre HTTP (con las herramientas abiertas)
options-enable-service-workers-http-tooltip =
    .title = Al activar esta opción se habilitarán los Service Workers sobre HTTP en todas las pestañas con las herramientas abiertas.
options-source-maps-label = Activar mapas de código fuente
options-source-maps-tooltip =
    .title = Si activas esta opción, las herramientas mapearán el código fuente.
options-context-triggers-page-refresh-temporary = (solo en esta sesión, recarga la página)
options-context-triggers-page-refresh-persists = (recarga la página)
options-auto-theme-label = Automático
options-deprecation-notice = Obsoleto. Más información…

### en-US

### Localization for Developer Tools options

## Default Developer Tools section

## Inspector section

## "Default Color Unit" options for the Inspector

options-default-color-unit-hex = Hex
options-default-color-unit-hsl = HSL(A)
options-default-color-unit-rgb = RGB(A)
options-default-color-unit-hwb = HWB

## Web Console section

## Style Editor section

## Screenshot section

## Editor section

## Local Mode section

## Advanced section

# This is used to add a * marker to the label for the Options Panel tool checkbox for the
# tool which is not supported for the current toolbox target.
# Variables:
#   $toolLabel (String): The name of the tool not being supported
options-tool-not-supported-marker = { $toolLabel } *
