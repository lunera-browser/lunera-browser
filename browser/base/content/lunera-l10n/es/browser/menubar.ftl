# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-application-preferences =
    .label = Preferencias
menu-application-settings =
    .label = Ajustes…
menu-application-set-as-default =
    .label = Establecer { -brand-shorter-name } como navegador predeterminado
menu-application-services =
    .label = Servicios
menu-application-hide-this =
    .label = Ocultar { -brand-shorter-name }
menu-application-hide-other =
    .label = Ocultar otros
menu-application-show-all =
    .label = Mostrar todo
menu-application-touch-bar =
    .label = Personalizar Touch Bar…
menu-quit =
    .label =
        { PLATFORM() ->
            [windows] Salir
           *[other] Salir
        }
    .accesskey =
        { PLATFORM() ->
            [windows] S
           *[other] S
        }
menu-quit-mac =
    .label = Salir de { -brand-shorter-name }
menu-about =
    .label = Acerca de { -brand-shorter-name }
    .accesskey = A
menu-file =
    .label = Archivo
    .accesskey = A
menu-file-new-tab =
    .label = Nueva pestaña
    .accesskey = p
menu-file-new-container-tab =
    .label = Nueva pestaña contenedora
    .accesskey = d
menu-file-new-window =
    .label = Nueva ventana
    .accesskey = N
menu-file-new-private-window =
    .label = Nueva ventana de incógnito
    .accesskey = i
menu-file-open-location =
    .label = Abrir dirección…
menu-file-open-file =
    .label = Abrir archivo…
    .accesskey = A
menu-file-close-tab =
    .label =
        { $tabCount ->
            [1] Cerrar pestaña
           *[other] Cerrar { $tabCount } pestañas
        }
    .accesskey = C
menu-file-close-window =
    .label = Cerrar ventana
    .accesskey = v
menu-file-save-page =
    .label = Guardar página como…
    .accesskey = G
menu-file-email-link =
    .label = Enviar enlace por correo…
    .accesskey = E
menu-file-share-url =
    .label = Compartir
    .accesskey = o
menu-file-share-qrcode =
    .label = Generar código QR…
    .accesskey = Q
menu-file-share-qrcode2 =
    .label = Generar código QR
    .accesskey = Q
menu-file-print-setup =
    .label = Configurar página…
    .accesskey = f
menu-file-print =
    .label = Imprimir…
    .accesskey = I
menu-file-import-from-another-browser =
    .label = Importar desde otro navegador…
    .accesskey = m
menu-file-go-offline =
    .label = Trabajar sin conexión
    .accesskey = T
menu-edit =
    .label = Editar
    .accesskey = E
menu-edit-find-in-page =
    .label = Buscar en la página…
    .accesskey = B
menu-edit-find-again =
    .label = Buscar siguiente
    .accesskey = s
menu-edit-bidi-switch-text-direction =
    .label = Cambiar dirección del texto
    .accesskey = d
menu-view =
    .label = Ver
    .accesskey = V
menu-view-toolbars-menu =
    .label = Barras de herramientas
    .accesskey = B
menu-view-customize-toolbar2 =
    .label = Personalizar barra de herramientas…
    .accesskey = P
menu-view-sidebar =
    .label = Barra lateral
    .accesskey = l
menu-view-bookmarks =
    .label = Marcadores
menu-view-history-button =
    .label = Historial
menu-view-synced-tabs-sidebar =
    .label = Pestañas sincronizadas
menu-view-full-zoom-enlarge =
    .label = Ampliar
    .accesskey = A
menu-view-full-zoom-reduce =
    .label = Reducir
    .accesskey = R
menu-view-full-zoom-actual-size =
    .label = Tamaño real
    .accesskey = T
menu-view-full-zoom-toggle =
    .label = Ampliar solo el texto
    .accesskey = x
menu-view-page-style-menu =
    .label = Estilo de página
    .accesskey = E
menu-view-page-style-no-style =
    .label = Sin estilo
    .accesskey = S
menu-view-page-basic-style =
    .label = Estilo de página básico
    .accesskey = b
menu-view-repair-text-encoding =
    .label = Reparar codificación del texto
    .accesskey = R
menu-view-enter-full-screen =
    .label = Activar pantalla completa
    .accesskey = c
menu-view-exit-full-screen =
    .label = Salir de pantalla completa
    .accesskey = c
menu-view-full-screen =
    .label = Pantalla completa
    .accesskey = c
menu-view-enter-readerview =
    .label = Abrir vista de lectura
    .accesskey = v
menu-view-close-readerview =
    .label = Cerrar vista de lectura
    .accesskey = v
menu-view-show-all-tabs =
    .label = Mostrar todas las pestañas
    .accesskey = M
menu-view-bidi-switch-page-direction =
    .label = Cambiar dirección de la página
    .accesskey = d
menu-history =
    .label = Historial
    .accesskey = s
menu-history-show-all-history =
    .label = Mostrar todo el historial
menu-history-clear-recent-history =
    .label = Borrar historial reciente…
menu-history-synced-tabs =
    .label = Pestañas sincronizadas
menu-history-restore-last-session =
    .label = Restaurar sesión anterior
menu-history-hidden-tabs =
    .label = Pestañas ocultas
menu-history-undo-menu =
    .label = Pestañas cerradas recientemente
menu-history-undo-window-menu =
    .label = Ventanas cerradas recientemente
menu-history-search =
    .label = Buscar en el historial
menu-bookmarks-menu =
    .label = Marcadores
    .accesskey = M
menu-bookmarks-manage =
    .label = Administrar marcadores
menu-bookmark-tab =
    .label = Añadir pestaña actual a marcadores…
menu-edit-bookmark =
    .label = Editar este marcador…
menu-bookmarks-search =
    .label = Buscar en marcadores
menu-bookmarks-all-tabs =
    .label = Añadir todas las pestañas a marcadores…
menu-bookmarks-toolbar =
    .label = Barra de marcadores
menu-bookmarks-other =
    .label = Otros marcadores
menu-bookmarks-mobile =
    .label = Marcadores del móvil
menu-profiles-menu =
    .label = Perfiles
    .accesskey = P
menu-profiles-manage-profiles =
    .label = Administrar perfiles
menu-profiles-new-profile =
    .label = Nuevo perfil
menu-profiles-current =
    .label = { $profileName } (actual)
menu-tools =
    .label = Herramientas
    .accesskey = H
menu-tools-downloads =
    .label = Descargas
    .accesskey = D
menu-tools-extensions-and-themes =
    .label = Extensiones y temas
    .accesskey = E
menu-tools-fxa-sign-in2 =
    .label = Iniciar sesión
    .accesskey = I
menu-tools-turn-on-sync2 =
    .label = Activar sincronización…
    .accesskey = A
menu-tools-sync-now =
    .label = Sincronizar ahora
    .accesskey = S
menu-tools-fxa-re-auth =
    .label = Volver a conectar con { -brand-product-name }…
    .accesskey = V
menu-tools-browser-tools =
    .label = Herramientas del navegador
    .accesskey = H
menu-tools-task-manager =
    .label = Administrador de tareas
    .accesskey = t
menu-tools-page-source =
    .label = Código fuente de la página
    .accesskey = C
menu-tools-page-info =
    .label = Información de la página
    .accesskey = f
menu-settings =
    .label = Ajustes
    .accesskey =
        { PLATFORM() ->
            [windows] j
           *[other] j
        }
menu-tools-layout-debugger =
    .label = Depurador de diseño
    .accesskey = p
menu-window-menu =
    .label = Ventana
menu-window-bring-all-to-front =
    .label = Traer todo al frente
menu-help =
    .label = Ayuda
    .accesskey = y
menu-get-help =
    .label = Obtener ayuda
    .accesskey = O
menu-help-more-troubleshooting-info =
    .label = Más información para solucionar problemas
    .accesskey = f
menu-help-share-ideas =
    .label = Compartir ideas y opiniones…
    .accesskey = C
menu-help-enter-troubleshoot-mode2 =
    .label = Modo de resolución de problemas…
    .accesskey = M
menu-help-exit-troubleshoot-mode =
    .label = Desactivar modo de resolución de problemas
    .accesskey = M
menu-help-switch-device =
    .label = Cambiar a un nuevo dispositivo
    .accesskey = n
menu-help-report-deceptive-site =
    .label = Denunciar sitio engañoso…
    .accesskey = D
menu-help-not-deceptive =
    .label = Este sitio no es engañoso…
    .accesskey = E
menu-report-broken-site =
    .label = Informar de sitio que no funciona

### en-US

# NOTE: For English locales, strings in this file should be in APA-style Title Case.
# See https://apastyle.apa.org/style-grammar-guidelines/capitalization/title-case
#
# NOTE: For Engineers, please don't reuse these strings outside of the menubar.

## Application Menu (macOS only)

##

## File Menu

## Edit Menu

## View Menu

menu-view-full-zoom =
    .label = Zoom
    .accesskey = Z

## These should match what Safari and other Apple applications
## use on macOS.

## These menu items may use the same accesskey.

##

## History Menu

## Bookmarks Menu

## Profiles Menu

## Tools Menu

## Window Menu

## Help Menu

# NOTE: For Engineers, any additions or changes to Help menu strings should
# also be reflected in the related strings in appmenu.ftl. Those strings, by
# convention, will have the same ID as these, but prefixed with "app".
# Example: appmenu-get-help
#
# These strings are duplicated to allow for different casing depending on
# where the strings appear.
