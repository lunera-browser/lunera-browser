# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

firefox-relay-mask-generation-failed = { -relay-brand-name } kon geen nieuw masker genereren. HTTP-foutcode: { $status }.
firefox-relay-get-reusable-masks-failed = { -relay-brand-name } kon geen herbruikbare maskers vinden. HTTP-foutcode: { $status }.
firefox-relay-must-login-to-account = Meld je aan bij je account om je { -relay-brand-name }-e-mailmaskers te gebruiken.
firefox-relay-get-unlimited-masks =
    .label = Maskers beheren
    .accesskey = M
firefox-relay-reuse-masks-header =
    { $count ->
       *[other] Je hebt alle { $count } gratis e-mailmaskers gebruikt
    }
firefox-relay-reuse-masks-description-v2 = Je kunt er een opnieuw gebruiken of alle maskers bekijken om een ander te kiezen.
firefox-relay-reuse-masks-select-label = Selecteer een recent masker
firefox-relay-see-all-masks =
    .label = Alle maskers bekijken
    .accesskey = A
firefox-relay-dismiss =
    .label = Sluiten
    .accesskey = S
firefox-relay-opt-in-title-1 = Bescherm je e-mailadres:
firefox-relay-opt-in-subtitle-1 = { -relay-brand-name }-e-mailmasker gebruiken
firefox-relay-use-mask-title-1 = Een e-mailmasker gebruiken
firefox-relay-use-mask-title = { -relay-brand-name }-e-mailmasker gebruiken
firefox-relay-opt-in-title-b = Ontvang een gratis e-mailmasker
firefox-relay-opt-in-subtitle-b = Bescherm je inbox tegen spam
firefox-relay-opt-in-confirmation-enable-button =
    .label = E-mailmasker gebruiken
    .accesskey = g
firefox-relay-opt-in-confirmation-disable =
    .label = Niet meer tonen
    .accesskey = m
firefox-relay-opt-in-confirmation-postpone =
    .label = Niet nu
    .accesskey = N
firefox-relay-and-fxa-opt-in-confirmation-disable =
    .label = Niet meer tonen
    .accesskey = m
firefox-relay-and-fxa-opt-in-confirmation-postpone =
    .label = Niet nu
    .accesskey = N
firefox-relay-and-fxa-popup-notification-header-with-domain = Ontvang een gratis e-mailmasker
firefox-relay-and-fxa-popup-notification-first-sentence = Bescherm je inbox tegen spam met een gratis <label data-l10n-name="firefox-relay-learn-more-url">{ -relay-brand-name }-e-mailmasker</label> dat je echte adres verbergt. E-mails van <label data-l10n-name="firefox-fxa-and-relay-offer-domain">deze website</label> komen nog steeds in je inbox, maar met je e-mailadres verborgen.
firefox-relay-offer-why-to-use-relay-1 = Bescherm je inbox tegen spam met een gratis <label data-l10n-name="firefox-relay-learn-more-url">{ -relay-brand-name }-e-mailmasker</label> dat je echte adres verbergt. E-mails van <label data-l10n-name="firefox-fxa-and-relay-offer-domain">deze website</label> komen nog steeds in je inbox, maar met je e-mailadres verborgen.
firefox-relay-and-fxa-popup-notification-second-sentence-with-domain-and-value-prop = Registreer je eerst of meld je aan bij je account om een e-mailmasker te gebruiken.
firefox-relay-and-fxa-opt-in-confirmation-enable-button-with-domain-and-value-prop =
    .label = Volgende
    .accesskey = V

### en-US

## Error messages for failed HTTP web requests.
## https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status#client_error_responses
## Variables:
##   $status (Number) - HTTP status code, for example 403

##

## The "with-domain" variation of the Relay offer popup

## The "with-domain-and-value-prop" variation of the Relay offer popup
