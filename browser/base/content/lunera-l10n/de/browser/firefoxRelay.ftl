# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

firefox-relay-mask-generation-failed = { -relay-brand-name } konnte keine neue Maske erstellen. HTTP-Fehlercode: { $status }.
firefox-relay-get-reusable-masks-failed = { -relay-brand-name } konnte keine wiederverwendbaren Masken finden. HTTP-Fehlercode: { $status }.
firefox-relay-must-login-to-account = Melden Sie sich bei Ihrem Konto an, um Ihre E-Mail-Masken von { -relay-brand-name } zu verwenden.
firefox-relay-get-unlimited-masks =
    .label = Masken verwalten
    .accesskey = M
firefox-relay-reuse-masks-header =
    { $count ->
       *[other] Sie haben alle { $count } kostenlosen E-Mail-Masken verwendet
    }
firefox-relay-reuse-masks-description-v2 = Sie können eine davon wiederverwenden oder alle Masken anzeigen, um eine andere auszuwählen.
firefox-relay-reuse-masks-select-label = Kürzlich verwendete Maske auswählen
firefox-relay-see-all-masks =
    .label = Alle Masken anzeigen
    .accesskey = A
firefox-relay-dismiss =
    .label = Schließen
    .accesskey = S
firefox-relay-opt-in-title-1 = Schützen Sie Ihre E-Mail-Adresse:
firefox-relay-opt-in-subtitle-1 = E-Mail-Maske von { -relay-brand-name } verwenden
firefox-relay-use-mask-title-1 = E-Mail-Maske verwenden
firefox-relay-use-mask-title = E-Mail-Maske von { -relay-brand-name } verwenden
firefox-relay-opt-in-title-b = Kostenlose E-Mail-Maske erhalten
firefox-relay-opt-in-subtitle-b = Schützen Sie Ihr Postfach vor Spam
firefox-relay-opt-in-confirmation-enable-button =
    .label = E-Mail-Maske verwenden
    .accesskey = E
firefox-relay-opt-in-confirmation-disable =
    .label = Nicht mehr anzeigen
    .accesskey = a
firefox-relay-opt-in-confirmation-postpone =
    .label = Nicht jetzt
    .accesskey = N
firefox-relay-and-fxa-opt-in-confirmation-disable =
    .label = Nicht mehr anzeigen
    .accesskey = a
firefox-relay-and-fxa-opt-in-confirmation-postpone =
    .label = Nicht jetzt
    .accesskey = N
firefox-relay-and-fxa-popup-notification-header-with-domain = Kostenlose E-Mail-Maske erhalten
firefox-relay-and-fxa-popup-notification-first-sentence = Schützen Sie Ihr Postfach vor Spam, indem Sie Ihre echte Adresse mit einer kostenlosen <label data-l10n-name="firefox-relay-learn-more-url">E-Mail-Maske von { -relay-brand-name }</label> verbergen. E-Mails von <label data-l10n-name="firefox-fxa-and-relay-offer-domain">dieser Website</label> erreichen weiterhin Ihr Postfach, Ihre E-Mail-Adresse bleibt aber verborgen.
firefox-relay-offer-why-to-use-relay-1 = Schützen Sie Ihr Postfach vor Spam, indem Sie Ihre echte Adresse mit einer kostenlosen <label data-l10n-name="firefox-relay-learn-more-url">E-Mail-Maske von { -relay-brand-name }</label> verbergen. E-Mails von <label data-l10n-name="firefox-fxa-and-relay-offer-domain">dieser Website</label> erreichen weiterhin Ihr Postfach, Ihre E-Mail-Adresse bleibt aber verborgen.
firefox-relay-and-fxa-popup-notification-second-sentence-with-domain-and-value-prop = Registrieren Sie sich zuerst oder melden Sie sich bei Ihrem Konto an, um eine E-Mail-Maske zu verwenden.
firefox-relay-and-fxa-opt-in-confirmation-enable-button-with-domain-and-value-prop =
    .label = Weiter
    .accesskey = W

### en-US

## Error messages for failed HTTP web requests.
## https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status#client_error_responses
## Variables:
##   $status (Number) - HTTP status code, for example 403

##

## The "with-domain" variation of the Relay offer popup

## The "with-domain-and-value-prop" variation of the Relay offer popup
