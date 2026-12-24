# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

addons-page-title = Administrador de complementos
search-header =
    .placeholder = Buscar en addons.mozilla.org
    .searchbuttonlabel = Buscar
list-empty-get-extensions-message = Obtén extensiones y temas en <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-get-dictionaries-message = Obtén diccionarios en <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-get-language-packs-message = Obtén paquetes de idioma en <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-installed =
    .value = No tienes instalado ningún complemento de este tipo
list-empty-available-updates =
    .value = No se han encontrado actualizaciones
list-empty-recent-updates =
    .value = No has actualizado ningún complemento recientemente
list-empty-find-updates =
    .label = Buscar actualizaciones
list-empty-button =
    .label = Más información sobre los complementos
help-button = Ayuda sobre complementos
sidebar-help-button-title =
    .title = Ayuda sobre complementos
addons-settings-button = Ajustes de { -brand-short-name }
sidebar-settings-button-title =
    .title = Ajustes de { -brand-short-name }
show-unsigned-extensions-button =
    .label = No se han podido verificar algunas extensiones
show-all-extensions-button =
    .label = Mostrar todas las extensiones
detail-version =
    .label = Versión
detail-last-updated =
    .label = Última actualización
addon-detail-description-expand = Mostrar más
addon-detail-description-collapse = Mostrar menos
detail-contributions-description = El desarrollador de este complemento te pide que apoyes su desarrollo continuado con una pequeña contribución.
detail-contributions-button = Contribuir
    .title = Contribuir al desarrollo de este complemento
    .accesskey = C
detail-update-type =
    .value = Actualizaciones automáticas
detail-update-default =
    .label = Predeterminado
    .tooltiptext = Instalar actualizaciones automáticamente solo si es lo predeterminado
detail-update-automatic =
    .label = Sí
    .tooltiptext = Instalar actualizaciones automáticamente
detail-update-manual =
    .label = No
    .tooltiptext = No instalar actualizaciones automáticamente
detail-private-browsing-label = Ejecutar en ventanas privadas
detail-private-disallowed-label = No permitido en ventanas privadas
detail-private-disallowed-description2 = Esta extensión no se ejecuta en la navegación privada. <a data-l10n-name="learn-more">Más información</a>
detail-private-required-label = Requiere acceso a las ventanas privadas
detail-private-required-description2 = Esta extensión tiene acceso a tus actividades en línea en la navegación privada. <a data-l10n-name="learn-more">Más información</a>
detail-private-browsing-on =
    .label = Permitir
    .tooltiptext = Activar en la navegación privada
detail-private-browsing-off =
    .label = No permitir
    .tooltiptext = Desactivar en la navegación privada
detail-home =
    .label = Página de inicio
detail-home-value =
    .value = { detail-home.label }
detail-repository =
    .label = Perfil del complemento
detail-repository-value =
    .value = { detail-repository.label }
detail-check-for-updates =
    .label = Buscar actualizaciones
    .accesskey = B
    .tooltiptext = Buscar actualizaciones de este complemento
detail-show-preferences =
    .label =
        { PLATFORM() ->
            [windows] Opciones
           *[other] Preferencias
        }
    .accesskey =
        { PLATFORM() ->
            [windows] O
           *[other] P
        }
    .tooltiptext =
        { PLATFORM() ->
            [windows] Cambiar las opciones de este complemento
           *[other] Cambiar las preferencias de este complemento
        }
detail-rating =
    .value = Valoración
addon-restart-now =
    .label = Reiniciar ahora
disabled-unsigned-heading =
    .value = Se han desactivado algunos complementos
disabled-unsigned-description =
    Los siguientes complementos no se han verificado para su uso en { -brand-short-name }. Puedes
    <label data-l10n-name="find-addons">buscar sustitutos</label> o pedir al desarrollador que los verifique.
disabled-unsigned-learn-more = Más información sobre nuestro trabajo para ayudarte a estar seguro en línea.
disabled-unsigned-devinfo =
    Los desarrolladores interesados en verificar sus complementos pueden continuar leyendo nuestro
    <label data-l10n-name="learn-more">manual</label>.
plugin-deprecation-description = ¿Echa algo en falta? Algunos plugins ya no son compatibles con { -brand-short-name }. <label data-l10n-name="learn-more">Más información.</label>
legacy-warning-show-legacy = Mostrar extensiones antiguas
legacy-extensions =
    .value = Extensiones antiguas
legacy-extensions-description = Estas extensiones no cumplen los estándares actuales de { -brand-short-name }, por lo que se han desactivado. <label data-l10n-name="legacy-learn-more">Más información sobre los cambios en los complementos</label>
private-browsing-description2 =
    { -brand-short-name } está cambiando el funcionamiento de las extensiones en la navegación privada. Las extensiones nuevas que añadas a
    { -brand-short-name } no se ejecutarán de forma predeterminada en las ventanas privadas. A menos que lo permitas en los ajustes, la
    extensión no funcionará en la navegación privada ni tendrá acceso a tus actividades en línea
    en ese modo. Hemos hecho este cambio para que tu navegación privada lo siga siendo.
    <label data-l10n-name="private-browsing-learn-more">Cómo administrar los ajustes de las extensiones</label>
aboutaddons-sidebar =
    .heading = Complementos
addon-category-discover = Recomendaciones
addon-category-discover-title =
    .title = Recomendaciones
addon-category-extension = Extensiones
addon-category-extension-title =
    .title = Extensiones
addon-category-theme = Temas
addon-category-theme-title =
    .title = Temas
addon-category-dictionary = Diccionarios
addon-category-dictionary-title =
    .title = Diccionarios
addon-category-locale = Idiomas
addon-category-locale-title =
    .title = Idiomas
addon-category-available-updates = Actualizaciones disponibles
addon-category-available-updates-title =
    .title = Actualizaciones disponibles
addon-category-recent-updates = Actualizaciones recientes
addon-category-recent-updates-title =
    .title = Actualizaciones recientes
addon-category-sitepermission = Permisos de sitios
addon-category-sitepermission-title =
    .title = Permisos de sitios
addon-sitepermission-host = Permisos de sitios para { $host }
extensions-warning-safe-mode3 =
    .message = El modo de solución de problemas ha desactivado todos los complementos.
extensions-warning-check-compatibility2 =
    .message = La comprobación de compatibilidad de complementos está desactivada. Puede que tengas complementos incompatibles.
extensions-warning-check-compatibility-button = Activar
    .title = Activar la comprobación de compatibilidad de complementos
extensions-warning-update-security2 =
    .message = La comprobación de seguridad de las actualizaciones de complementos está desactivada. Las actualizaciones podrían comprometer tu seguridad.
extensions-warning-update-security-button = Activar
    .title = Activar la comprobación de seguridad de las actualizaciones de complementos
extensions-warning-imported-addons2 =
    .message = Finaliza la instalación de las extensiones importadas a { -brand-short-name }.
extensions-warning-imported-addons-button = Instalar extensiones
addon-updates-check-for-updates = Buscar actualizaciones
    .accesskey = B
addon-updates-view-updates = Ver actualizaciones recientes
    .accesskey = V
addon-updates-update-addons-automatically = Actualizar complementos automáticamente
    .accesskey = A
addon-updates-reset-updates-to-automatic = Restablecer todos los complementos a actualización automática
    .accesskey = R
addon-updates-reset-updates-to-manual = Restablecer todos los complementos a actualización manual
    .accesskey = R
addon-updates-updating = Actualizando complementos
addon-updates-installed = Tus complementos se han actualizado.
addon-updates-none-found = No se han encontrado actualizaciones
addon-updates-manual-updates-found = Ver actualizaciones disponibles
addon-install-from-file = Instalar complemento desde archivo…
    .accesskey = I
addon-install-or-update-from-file = Instalar o actualizar complemento desde archivo…
    .accesskey = I
addon-install-from-file-dialog-title = Selecciona el complemento que instalar
addon-install-from-file-filter-name = Complementos
addon-open-about-debugging = Depurar complementos
    .accesskey = D
addon-manage-extensions-shortcuts = Administrar atajos de extensiones
    .accesskey = j
shortcuts-no-addons = No tienes ninguna extensión activada.
shortcuts-no-commands = Las siguientes extensiones no tienen atajos:
shortcuts-input =
    .placeholder = Teclea un atajo
shortcuts-remove-button =
    .aria-label = Eliminar atajo
shortcuts-browserAction2 = Activar botón de la barra de herramientas
shortcuts-pageAction = Activar acción de página
shortcuts-sidebarAction = Mostrar u ocultar la barra lateral
shortcuts-modifier-mac = Incluye Ctrl, Alt o ⌘
shortcuts-modifier-other = Incluye Ctrl o Alt
shortcuts-invalid = Combinación no válida
shortcuts-letter = Teclea una letra
shortcuts-system = No se puede sustituir un atajo de { -brand-short-name }
shortcuts-duplicate = Atajo duplicado
shortcuts-duplicate-warning-message2 =
    .message = { $shortcut } se usa como atajo en más de un caso. Los atajos duplicados pueden causar un comportamiento inesperado.
shortcuts-exists = Ya lo usa { $addon }
shortcuts-card-expand-button =
    { $numberToShow ->
       *[other] Mostrar { $numberToShow } más
    }
shortcuts-card-collapse-button = Mostrar menos
header-back-button =
    .title = Volver
discopane-intro3 =
    Las extensiones y los temas te permiten personalizar { -brand-product-name }. Pueden mejorar la privacidad,
    aumentar la productividad, mejorar el contenido multimedia, cambiar el aspecto de { -brand-product-name } y
    mucho más. Estos pequeños programas suelen estar desarrollados por terceros. Esta es
    una selección que { -brand-short-name } <a data-l10n-name="learn-more-trigger">recomienda</a> por su
    seguridad, rendimiento y funcionalidad excepcionales.
discopane-notice-recommendations2 =
    .message =
        Algunas de estas recomendaciones son personalizadas. Se basan en otras
        extensiones que has instalado, en las preferencias del perfil y en estadísticas de uso.
discopane-notice-learn-more = Más información
colorway-removal-notice-message =
    .heading = Se han eliminado tus temas de colores.
    .message =
        { -brand-product-name } ha actualizado su colección de colores. Hemos eliminado
        las versiones antiguas de tu lista «Temas guardados». Consigue las nuevas en
        el sitio de complementos.
colorway-removal-notice-learn-more = Más información
colorway-removal-notice-button = Obtener temas de colores actualizados
forced-colors-theme-notice =
    .message = Los ajustes de contraste de Windows se imponen a los temas de { -brand-short-name }. Desactívalos para usar temas en { -brand-short-name }.
privacy-policy = Política de privacidad
created-by-author = de <a data-l10n-name="author">{ $author }</a>
user-count = Usuarios: { $dailyUsers }
install-extension-button = Añadir a { -brand-product-name }
install-theme-button = Instalar tema
manage-addon-button = Administrar
find-more-addons = Buscar más complementos
find-more-themes = Buscar más temas
addon-options-button =
    .aria-label = Más opciones
report-addon-button = Denunciar
remove-addon-button = Eliminar
remove-addon-disabled-button = No se puede eliminar <a data-l10n-name="link">¿Por qué?</a>
disable-addon-button = Desactivar
enable-addon-button = Activar
extension-enable-addon-button-label =
    .aria-label = Activar
preferences-addon-button =
    { PLATFORM() ->
        [windows] Opciones
       *[other] Preferencias
    }
details-addon-button = Detalles
release-notes-addon-button = Notas de la versión
permissions-addon-button = Permisos
extension-enabled-heading = Activadas
extension-disabled-heading = Desactivadas
theme-enabled-heading = Activado
theme-disabled-heading2 = Temas guardados
plugin-enabled-heading = Activados
plugin-disabled-heading = Desactivados
dictionary-enabled-heading = Activados
dictionary-disabled-heading = Desactivados
locale-enabled-heading = Activados
locale-disabled-heading = Desactivados
sitepermission-enabled-heading = Activados
sitepermission-disabled-heading = Desactivados
always-activate-button = Activar siempre
never-activate-button = No activar nunca
addon-detail-author-label = Autor
addon-detail-version-label = Versión
addon-detail-last-updated-label = Última actualización
addon-detail-homepage-label = Página de inicio
addon-detail-rating-label = Valoración
install-postponed-message2 =
    .message = Esta extensión se actualizará cuando se reinicie { -brand-short-name }.
install-postponed-button = Actualizar ahora
addon-name-disabled = { $name } (desactivado)
addon-detail-reviews-link =
    { $numberOfReviews ->
        [one] { $numberOfReviews } reseña
       *[other] { $numberOfReviews } reseñas
    }
pending-uninstall-description2 =
    .message = Se ha eliminado { $addon }.
pending-uninstall-undo-button = Deshacer
addon-detail-updates-label = Permitir actualizaciones automáticas
addon-detail-updates-radio-default = Predeterminado
addon-detail-updates-radio-on = Sí
addon-detail-updates-radio-off = No
addon-detail-update-check-label = Buscar actualizaciones
install-update-button = Actualizar
addon-detail-group-label-updates =
    .aria-label = { addon-detail-updates-label }
addon-badge-private-browsing-allowed3 =
    .title = Permitido en ventanas privadas
addon-detail-private-browsing-help = Si se permite, la extensión tendrá acceso a tus actividades en línea en la navegación privada. <a data-l10n-name="learn-more">Más información</a>
addon-detail-private-browsing-allow = Permitir
addon-detail-private-browsing-disallow = No permitir
addon-detail-group-label-private-browsing =
    .aria-label = { detail-private-browsing-label }
addon-detail-quarantined-domains-label = Ejecutar en sitios con restricciones
addon-detail-quarantined-domains-help = Si se permite, la extensión tendrá acceso a los sitios restringidos por { -vendor-short-name }. Permítelo solo si confías en esta extensión.
addon-detail-quarantined-domains-allow = Permitir
addon-detail-quarantined-domains-disallow = No permitir
addon-detail-group-label-quarantined-domains =
    .aria-label = { addon-detail-quarantined-domains-label }
addon-badge-recommended4 =
    .title = { -brand-short-name } solo recomienda extensiones que cumplen los estándares de seguridad y rendimiento
addon-badge-line4 =
    .title = Extensión oficial creada por Mozilla. Cumple los estándares de seguridad y rendimiento
addon-badge-verified4 =
    .title = Esta extensión se ha revisado para comprobar que cumple los estándares de seguridad y rendimiento
available-updates-heading = Actualizaciones disponibles
recent-updates-heading = Actualizaciones recientes
release-notes-loading = Cargando…
release-notes-error = Lo sentimos, se ha producido un error al cargar las notas de la versión.
addon-permissions-heading = Permisos
addon-permissions-empty2 = Esta extensión no necesita ningún permiso.
addon-permissions-required-label = Necesarios:
addon-permissions-optional-label = Opcionales:
addon-permissions-learnmore = Más información sobre los permisos
addon-permissions-managed-by-policy = Tu organización administra algunos permisos.
recommended-extensions-heading = Extensiones recomendadas
recommended-themes-heading = Temas recomendados
addon-sitepermissions-required = Concede las siguientes capacidades a <span data-l10n-name="hostname">{ $hostname }</span>:
recommended-theme-1 = ¿Con ganas de crear? <a data-l10n-name="link">Diseña tu propio tema.</a>
extension-heading = Administrar tus extensiones
theme-heading = Administrar tus temas
plugin-heading = Administrar tus plugins
dictionary-heading = Administrar tus diccionarios
locale-heading = Administrar tus idiomas
updates-heading = Administrar tus actualizaciones
sitepermission-heading = Administrar tus permisos de sitios
discover-heading = Personaliza tu { -brand-short-name }
shortcuts-heading = Administrar atajos de extensiones
default-heading-search-label = Buscar más complementos
addons-heading-search-input =
    .placeholder = Buscar en addons.mozilla.org
addons-heading-search-button =
    .title = Buscar en addons.mozilla.org
    .aria-label = Buscar en addons.mozilla.org
addon-page-options-button =
    .title = Herramientas para todos los complementos
details-notification-incompatible2 =
    .message = { $name } no es compatible con { -brand-short-name } { $version }.
details-notification-unsigned-and-disabled2 =
    .message = No se ha podido verificar { $name } para su uso en { -brand-short-name } y se ha desactivado.
details-notification-unsigned2 =
    .message = No se ha podido verificar { $name } para su uso en { -brand-short-name }. Procede con precaución.
details-notification-hard-blocked-extension =
    .message = Esta extensión está bloqueada por infringir las políticas de Mozilla y se ha desactivado.
details-notification-hard-blocked-other =
    .message = Este complemento está bloqueado por infringir las políticas de Mozilla y se ha desactivado.
details-notification-blocked-link2 = Ver detalles
details-notification-soft-blocked-extension-disabled2 =
    .message = Esta extensión está restringida y se ha desactivado. Puedes activarla, pero podría ser arriesgado.
details-notification-soft-blocked-extension-enabled2 =
    .message = Esta extensión está restringida. Usarla puede ser arriesgado.
details-notification-soft-blocked-other-disabled2 =
    .message = Este complemento está restringido y se ha desactivado. Puedes activarlo, pero podría ser arriesgado.
details-notification-soft-blocked-other-enabled2 =
    .message = Este complemento está restringido. Usarlo puede ser arriesgado.
details-notification-softblocked-link2 = Ver detalles
details-notification-gmp-pending2 =
    .message = { $name } se instalará en breve.
plugins-gmp-license-info = Información de licencia
plugins-gmp-privacy-info = Información de privacidad
plugins-openh264-name = Códec de vídeo OpenH264 proporcionado por Cisco Systems, Inc.
plugins-openh264-description = Mozilla instala automáticamente este plugin para cumplir la especificación WebRTC y permitir llamadas WebRTC con dispositivos que requieren el códec de vídeo H.264. Visita https://www.openh264.org/ para ver el código fuente del códec y obtener más información sobre la implementación.
plugins-widevine-name = Módulo de descifrado de contenido Widevine proporcionado por Google Inc.
plugins-widevine-description = Este plugin permite reproducir contenido multimedia cifrado según la especificación Encrypted Media Extensions. Los sitios suelen usar contenido multimedia cifrado para evitar la copia de contenido de pago. Visita https://www.w3.org/TR/encrypted-media/ para obtener más información sobre Encrypted Media Extensions.
addon-permissions-data-collection-heading = Recopilación de datos
addon-permissions-data-collection-empty = El desarrollador indica que esta extensión no necesita recopilar datos.
addon-data-collection-provided = Información proporcionada por el desarrollador de la extensión
addon-data-collection-learnmore = Más información sobre la recopilación de datos
permissions-data-addon-button = Permisos y datos
mlmodel-extension-label = Usado por la extensión { $extensionName }
mlmodel-about-inference = { -brand-short-name } lo usa en about:inference
mlmodel-link-preview = { -brand-short-name } lo usa para generar puntos clave al previsualizar enlaces
mlmodel-pdfjs = { -brand-short-name } lo usa para crear texto alternativo para las imágenes que añades a los PDF
mlmodel-smart-tab-topic-engine = { -brand-short-name } lo usa para sugerir nombres para tus carpetas
mlmodel-smart-tab-embedding-engine = { -brand-short-name } lo usa para sugerir pestañas para tus carpetas
mlmodel-formfill-engine = { -brand-short-name } lo usa para ayudar a rellenar formularios de direcciones
addon-category-mlmodel = IA en el dispositivo
addon-category-mlmodel-title =
    .title = IA en el dispositivo
mlmodel-heading = Administrar modelos de IA en el dispositivo
mlmodel-description = Algunas funciones y extensiones de { -brand-short-name } usan modelos de IA que funcionan localmente en tu dispositivo. Esto protege tu privacidad y, en muchos casos, mejora el rendimiento. <a data-l10n-name="learn-more">Más información</a>
mlmodel-remove-addon-button =
    .aria-label = Eliminar
mlmodel-addon-detail-totalsize-label = Tamaño de archivo
mlmodel-addon-detail-last-used-label = Último uso
mlmodel-addon-detail-used-by-label = Usado por
mlmodel-addon-detail-model-card = Ficha del modelo
mlmodel-addon-detail-model-card-link-label = Ver en Hugging Face

### en-US

## Variables
##   $domain - Domain name where add-ons are available (e.g. addons.mozilla.org)

##

addon-category-plugin = Plugins
addon-category-plugin-title =
    .title = Plugins

## These are global warnings

## Strings connected to add-on updates

# This menu item is a checkbox that toggles the default global behavior for
# add-on update checking.

## Specific add-ons can have custom update checking behaviors ("Manually",
## "Automatically", "Use default global behavior"). These menu items reset the
## update checking behavior for all add-ons to the default global behavior
## (which itself is either "Automatically" or "Manually", controlled by the
## extensions-updates-update-addons-automatically.label menu item).

## Status messages displayed when updating add-ons

## Add-on install/debug strings for page options menu

## Extension shortcut management

## Recommended add-ons page

## Add-on actions

## Pending uninstall message bar

## "sites with restrictions" (internally called "quarantined") are special domains
## where add-ons are normally blocked for security reasons.

## This is the tooltip text for the recommended badges for an extension in about:addons. The
## badge is a small icon displayed next to an extension when it is recommended on AMO.

##

## Page headings

## Detail notifications
## Variables:
##   $name (string) - Name of the add-on.

## Gecko Media Plugins (GMPs)

## Headings for the Permissions tab in `about:addons` when the data collection
## feature is enabled.

## Mapping Engine IDs from AI models to how that feature represented by the engine Id is described in the used by section in local model management
