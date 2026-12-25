# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

firefox-relay-mask-generation-failed = { -relay-brand-name } no ha podido generar una máscara nueva. Código de error HTTP: { $status }.
firefox-relay-get-reusable-masks-failed = { -relay-brand-name } no ha encontrado máscaras reutilizables. Código de error HTTP: { $status }.
firefox-relay-must-login-to-account = Inicie sesión en su cuenta para usar sus máscaras de correo de { -relay-brand-name }.
firefox-relay-get-unlimited-masks =
    .label = Administrar máscaras
    .accesskey = A
firefox-relay-reuse-masks-header =
    { $count ->
        [one] Ya ha usado { $count } máscara de correo gratuita
       *[other] Ya ha usado las { $count } máscaras de correo gratuitas
    }
firefox-relay-reuse-masks-description-v2 = Puede reutilizar una o ver todas las máscaras para elegir otra.
firefox-relay-reuse-masks-select-label = Seleccione una máscara reciente
firefox-relay-see-all-masks =
    .label = Ver todas las máscaras
    .accesskey = V
firefox-relay-dismiss =
    .label = Descartar
    .accesskey = D
firefox-relay-opt-in-title-1 = Proteja su dirección de correo:
firefox-relay-opt-in-subtitle-1 = Use una máscara de correo de { -relay-brand-name }
firefox-relay-use-mask-title-1 = Usar una máscara de correo
firefox-relay-use-mask-title = Usar máscara de correo de { -relay-brand-name }
firefox-relay-opt-in-title-b = Obtenga una máscara de correo gratuita
firefox-relay-opt-in-subtitle-b = Proteja su bandeja de entrada del spam
firefox-relay-opt-in-confirmation-enable-button =
    .label = Usar máscara de correo
    .accesskey = U
firefox-relay-opt-in-confirmation-disable =
    .label = No volver a mostrar
    .accesskey = N
firefox-relay-opt-in-confirmation-postpone =
    .label = Ahora no
    .accesskey = A
firefox-relay-and-fxa-opt-in-confirmation-disable =
    .label = No volver a mostrar
    .accesskey = N
firefox-relay-and-fxa-opt-in-confirmation-postpone =
    .label = Ahora no
    .accesskey = A
firefox-relay-and-fxa-popup-notification-header-with-domain = Obtenga una máscara de correo gratuita
firefox-relay-and-fxa-popup-notification-first-sentence = Proteja su bandeja de entrada del spam con una <label data-l10n-name="firefox-relay-learn-more-url">máscara de correo de { -relay-brand-name }</label> gratuita que oculta su dirección real. Los mensajes de <label data-l10n-name="firefox-fxa-and-relay-offer-domain">este sitio</label> seguirán llegando a su bandeja de entrada, pero su dirección permanecerá oculta.
firefox-relay-offer-why-to-use-relay-1 = Proteja su bandeja de entrada del spam con una <label data-l10n-name="firefox-relay-learn-more-url">máscara de correo de { -relay-brand-name }</label> gratuita que oculta su dirección real. Los mensajes de <label data-l10n-name="firefox-fxa-and-relay-offer-domain">este sitio</label> seguirán llegando a su bandeja de entrada, pero su dirección permanecerá oculta.
firefox-relay-and-fxa-popup-notification-second-sentence-with-domain-and-value-prop = Primero, regístrese o inicie sesión en su cuenta para usar una máscara de correo.
firefox-relay-and-fxa-opt-in-confirmation-enable-button-with-domain-and-value-prop =
    .label = Siguiente
    .accesskey = S

### en-US

## Error messages for failed HTTP web requests.
## https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status#client_error_responses
## Variables:
##   $status (Number) - HTTP status code, for example 403

##

## The "with-domain" variation of the Relay offer popup

## The "with-domain-and-value-prop" variation of the Relay offer popup
