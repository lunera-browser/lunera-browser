# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-copy =
    .label = Copiar
    .accesskey = C
menu-select-all =
    .label = Seleccionar todo
    .accesskey = t
general-title =
    .value = Título:
general-url =
    .value = Dirección:
general-type =
    .value = Tipo:
general-mode =
    .value = Modo de renderizado:
general-size =
    .value = Tamaño:
general-referrer =
    .value = URL de referencia:
general-modified =
    .value = Modificado:
general-encoding =
    .value = Codificación de texto:
general-meta-name =
    .label = Nombre
general-meta-content =
    .label = Contenido
media-tab =
    .label = Medios
    .accesskey = M
media-location =
    .value = Ubicación:
media-text =
    .value = Texto asociado:
media-alt-header =
    .label = Texto alternativo
media-address =
    .label = Dirección
media-type =
    .label = Tipo
media-size =
    .label = Tamaño
media-count =
    .label = Cantidad
media-dimension =
    .value = Dimensiones:
media-long-desc =
    .value = Descripción larga:
media-select-all =
    .label = Seleccionar todo
    .accesskey = e
media-save-as =
    .label = Guardar como…
    .accesskey = G
media-save-image-as =
    .label = Guardar como…
    .accesskey = u
perm-tab =
    .label = Permisos
    .accesskey = P
permissions-for =
    .value = Permisos para:
security-tab =
    .label = Seguridad
    .accesskey = S
security-view =
    .label = Ver certificado
    .accesskey = V
security-view-unknown = Desconocido
    .value = Desconocido
security-view-identity =
    .value = Identidad del sitio web
security-view-identity-owner =
    .value = Propietario:
security-view-identity-domain =
    .value = Sitio web:
security-view-identity-verifier =
    .value = Verificado por:
security-view-identity-validity =
    .value = Caduca el:
security-view-privacy =
    .value = Privacidad e historial
security-view-qwac =
    .label = Ver certificado cualificado
    .accesskey = f
security-view-privacy-history-value = ¿He visitado este sitio web antes de hoy?
security-view-privacy-sitedata-value = ¿Guarda este sitio web información en mi equipo?
security-view-privacy-clearsitedata =
    .label = Limpiar cookies y datos del sitio
    .accesskey = L
security-view-privacy-passwords-value = ¿He guardado alguna contraseña para este sitio web?
security-view-privacy-viewpasswords =
    .label = Ver contraseñas guardadas
    .accesskey = n
security-view-technical =
    .value = Detalles técnicos
help-button =
    .label = Ayuda
security-site-data-cookies = Sí, cookies y { $value } { $unit } de datos del sitio
security-site-data-only = Sí, { $value } { $unit } de datos del sitio
security-site-data-cookies-only = Sí, cookies
image-size-unknown = Desconocido
page-info-not-specified =
    .value = No especificado
not-set-alternative-text = No especificado
not-set-date = No especificado
media-img = Imagen
media-bg-img = Fondo
media-border-img = Borde
media-list-img = Viñeta
media-object = Objeto
media-embed = Incrustado
media-link = Icono
media-input = Entrada
media-video = Vídeo
saved-passwords-yes = Sí
no-page-title =
    .value = Página sin título:
general-quirks-mode =
    .value = Modo no estándar (quirks)
general-strict-mode =
    .value = Modo de cumplimiento de estándares
page-info-security-no-owner =
    .value = Este sitio web no proporciona información sobre su propietario.
media-select-folder = Seleccionar una carpeta para guardar las imágenes
media-unknown-not-cached =
    .value = Desconocido (no está en caché)
permissions-use-default =
    .label = Usar predeterminado
general-meta-tags =
    .value =
        { $tags ->
            [one] Meta (1 etiqueta)
           *[other] Meta ({ $tags } etiquetas)
        }
security-visits-number =
    { $visits ->
        [0] No
        [one] Sí, una vez
       *[other] Sí, { $visits } veces
    }
properties-general-size =
    .value =
        { $bytes ->
            [one] { $kb } KB ({ $bytes } byte)
           *[other] { $kb } KB ({ $bytes } bytes)
        }
media-animated-image-type =
    .value =
        { $frames ->
            [one] Imagen { $type } (animada, { $frames } fotograma)
           *[other] Imagen { $type } (animada, { $frames } fotogramas)
        }
media-image-type =
    .value = Imagen { $type }
media-dimensions-scaled =
    .value = { $dimx }px × { $dimy }px (escalada a { $scaledx }px × { $scaledy }px)
page-info-page =
    .title = Información de la página — { $website }
page-info-frame =
    .title = Información del marco — { $website }

### en-US

page-info-window =
    .style = width: 600px; min-height: 550px;

copy =
    .key = C

select-all =
    .key = A

close-dialog =
    .key = w

general-tab =
    .label = General
    .accesskey = G

## These strings are used to tell the user if the website is storing cookies
## and data on the users computer in the security tab of pageInfo
## Variables:
##   $value (number) - Amount of data being stored
##   $unit (string) - The unit of data being stored (Usually KB)

security-site-data-no = No

##

media-cursor = Cursor

media-audio = Audio

saved-passwords-no = No

# This string is used to display the size of an image in pixels
# Variables:
#   $dimx (number) - The horizontal size of an image
#   $dimy (number) - The vertical size of an image
media-dimensions =
    .value = { $dimx }px × { $dimy }px

# This string is used to display the size of a media
# file in kilobytes
# Variables:
#   $size (number) - The size of the media file in kilobytes
media-file-size = { $size } KB

## Variables:
##   $website (string) — The url of the website pageInfo is getting info for
