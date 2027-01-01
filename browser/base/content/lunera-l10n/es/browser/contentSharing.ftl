# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-sharing-modal-more-tabs =
    { $count ->
        [one] +{ $count } más
       *[other] +{ $count } más
    }
content-sharing-tabs-title =
    { $count ->
        [one] { $count } pestaña
       *[other] { $count } pestañas
    }
content-sharing-modal-view-page-2 =
    .label = Vista previa de la página
content-sharing-modal-copy-link =
    .label = Copiar enlace
content-sharing-modal-generating-page =
    .label = Generando página…
content-sharing-modal-link-copied =
    .label = Enlace copiado
content-sharing-modal-sign-in-2 =
    .label = Iniciar sesión para compartir
content-sharing-modal-title-2 = Comparte estas páginas con cualquiera
content-sharing-modal-title-signed-in = Tus enlaces están listos para compartir
content-sharing-modal-description-2 = Inicia sesión para crear una página de enlaces fácil de compartir. No se puede editar ni eliminar y caduca a los 7 días.
content-sharing-modal-description-signed-in = Hemos creado una página fácil de compartir con tus enlaces. No se puede editar ni eliminar y caduca a los 7 días.
content-sharing-modal-policy = Al compartir, aceptas nuestra <a data-l10n-name="aup-link">política de uso aceptable</a>
content-sharing-modal-too-many-links-2 =
    { $count ->
        [one] Solo se incluirá { $count } enlace
       *[other] Solo se incluirán { $count } enlaces
    }
content-sharing-modal-no-shareable-links =
    .heading = No se incluye ningún enlace que se pueda compartir
    .message = Solo se pueden compartir enlaces a contenido web.
content-sharing-modal-too-many-pages =
    .heading =
        { $count ->
            [one] Has compartido { $count } página
           *[other] Has compartido { $count } páginas
        }
    .message = Vuelve a intentarlo cuando caduque una de tus páginas.
content-sharing-modal-some-invalid-links = Algunos enlaces no se pueden compartir.
content-sharing-modal-generic-error-2 =
    .heading = Algo ha salido mal
    .message = No se ha podido crear tu página compartida. Inténtalo de nuevo más tarde.

### en-US

## Variables
##   $count (number) - The number of tabs
