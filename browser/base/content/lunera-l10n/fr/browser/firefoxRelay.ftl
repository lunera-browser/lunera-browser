# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

firefox-relay-mask-generation-failed = { -relay-brand-name } n’a pas pu générer de nouveau masque. Code d’erreur HTTP : { $status }.
firefox-relay-get-reusable-masks-failed = { -relay-brand-name } n’a pas trouvé de masques réutilisables. Code d’erreur HTTP : { $status }.
firefox-relay-must-login-to-account = Connectez-vous à votre compte pour utiliser vos masques de messagerie { -relay-brand-name }.
firefox-relay-get-unlimited-masks =
    .label = Gérer les masques
    .accesskey = G
firefox-relay-reuse-masks-header =
    { $count ->
       *[other] Vous avez utilisé les { $count } masques de messagerie gratuits
    }
firefox-relay-reuse-masks-description-v2 = Vous pouvez en réutiliser un ou voir tous les masques pour en choisir un autre.
firefox-relay-reuse-masks-select-label = Choisissez un masque récent
firefox-relay-see-all-masks =
    .label = Voir tous les masques
    .accesskey = V
firefox-relay-dismiss =
    .label = Ignorer
    .accesskey = I
firefox-relay-opt-in-title-1 = Protégez votre adresse e-mail :
firefox-relay-opt-in-subtitle-1 = utilisez un masque { -relay-brand-name }
firefox-relay-use-mask-title-1 = Utiliser un masque de messagerie
firefox-relay-use-mask-title = Utiliser un masque de messagerie { -relay-brand-name }
firefox-relay-opt-in-title-b = Obtenez un masque de messagerie gratuit
firefox-relay-opt-in-subtitle-b = Protégez votre boîte de réception du spam
firefox-relay-opt-in-confirmation-enable-button =
    .label = Utiliser un masque
    .accesskey = U
firefox-relay-opt-in-confirmation-disable =
    .label = Ne plus afficher
    .accesskey = N
firefox-relay-opt-in-confirmation-postpone =
    .label = Plus tard
    .accesskey = P
firefox-relay-and-fxa-opt-in-confirmation-disable =
    .label = Ne plus afficher
    .accesskey = N
firefox-relay-and-fxa-opt-in-confirmation-postpone =
    .label = Plus tard
    .accesskey = P
firefox-relay-and-fxa-popup-notification-header-with-domain = Obtenez un masque de messagerie gratuit
firefox-relay-and-fxa-popup-notification-first-sentence = Protégez votre boîte de réception du spam avec un <label data-l10n-name="firefox-relay-learn-more-url">masque { -relay-brand-name }</label> gratuit qui cache votre véritable adresse. Les e-mails de <label data-l10n-name="firefox-fxa-and-relay-offer-domain">ce site</label> arriveront toujours dans votre boîte de réception, mais votre adresse restera masquée.
firefox-relay-offer-why-to-use-relay-1 = Protégez votre boîte de réception du spam avec un <label data-l10n-name="firefox-relay-learn-more-url">masque { -relay-brand-name }</label> gratuit qui cache votre véritable adresse. Les e-mails de <label data-l10n-name="firefox-fxa-and-relay-offer-domain">ce site</label> arriveront toujours dans votre boîte de réception, mais votre adresse restera masquée.
firefox-relay-and-fxa-popup-notification-second-sentence-with-domain-and-value-prop = Commencez par créer un compte ou vous connecter pour utiliser un masque de messagerie.
firefox-relay-and-fxa-opt-in-confirmation-enable-button-with-domain-and-value-prop =
    .label = Suivant
    .accesskey = S

### en-US

## Error messages for failed HTTP web requests.
## https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status#client_error_responses
## Variables:
##   $status (Number) - HTTP status code, for example 403

##

## The "with-domain" variation of the Relay offer popup

## The "with-domain-and-value-prop" variation of the Relay offer popup
