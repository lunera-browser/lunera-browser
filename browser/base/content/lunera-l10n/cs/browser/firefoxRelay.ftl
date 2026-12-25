# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

firefox-relay-mask-generation-failed = { -relay-brand-name } nedokázal vytvořit novou masku. Kód chyby HTTP: { $status }.
firefox-relay-get-reusable-masks-failed = { -relay-brand-name } nenašel masky k opakovanému použití. Kód chyby HTTP: { $status }.
firefox-relay-must-login-to-account = Chcete-li používat e-mailové masky { -relay-brand-name }, přihlaste se ke svému účtu.
firefox-relay-get-unlimited-masks =
    .label = Spravovat masky
    .accesskey = S
firefox-relay-reuse-masks-header =
    { $count ->
        [one] Využili jste { $count } bezplatnou e-mailovou masku
        [few] Využili jste všechny { $count } bezplatné e-mailové masky
       *[other] Využili jste všech { $count } bezplatných e-mailových masek
    }
firefox-relay-reuse-masks-description-v2 = Můžete některou použít znovu, nebo zobrazit všechny a vybrat jinou.
firefox-relay-reuse-masks-select-label = Vyberte nedávnou masku
firefox-relay-see-all-masks =
    .label = Zobrazit všechny masky
    .accesskey = Z
firefox-relay-dismiss =
    .label = Skrýt
    .accesskey = k
firefox-relay-opt-in-title-1 = Chraňte svou e-mailovou adresu:
firefox-relay-opt-in-subtitle-1 = použijte e-mailovou masku { -relay-brand-name }
firefox-relay-use-mask-title-1 = Použít e-mailovou masku
firefox-relay-use-mask-title = Použít e-mailovou masku { -relay-brand-name }
firefox-relay-opt-in-title-b = Získejte bezplatnou e-mailovou masku
firefox-relay-opt-in-subtitle-b = Chraňte svou schránku před spamem
firefox-relay-opt-in-confirmation-enable-button =
    .label = Použít e-mailovou masku
    .accesskey = P
firefox-relay-opt-in-confirmation-disable =
    .label = Už nezobrazovat
    .accesskey = U
firefox-relay-opt-in-confirmation-postpone =
    .label = Teď ne
    .accesskey = T
firefox-relay-and-fxa-opt-in-confirmation-disable =
    .label = Už nezobrazovat
    .accesskey = U
firefox-relay-and-fxa-opt-in-confirmation-postpone =
    .label = Teď ne
    .accesskey = T
firefox-relay-and-fxa-popup-notification-header-with-domain = Získejte bezplatnou e-mailovou masku
firefox-relay-and-fxa-popup-notification-first-sentence = Chraňte svou schránku před spamem: bezplatná <label data-l10n-name="firefox-relay-learn-more-url">e-mailová maska { -relay-brand-name }</label> skryje vaši skutečnou adresu. E-maily z <label data-l10n-name="firefox-fxa-and-relay-offer-domain">tohoto webu</label> vám budou dál chodit, ale vaše adresa zůstane skrytá.
firefox-relay-offer-why-to-use-relay-1 = Chraňte svou schránku před spamem: bezplatná <label data-l10n-name="firefox-relay-learn-more-url">e-mailová maska { -relay-brand-name }</label> skryje vaši skutečnou adresu. E-maily z <label data-l10n-name="firefox-fxa-and-relay-offer-domain">tohoto webu</label> vám budou dál chodit, ale vaše adresa zůstane skrytá.
firefox-relay-and-fxa-popup-notification-second-sentence-with-domain-and-value-prop = Nejprve si vytvořte účet nebo se přihlaste, abyste mohli používat e-mailovou masku.
firefox-relay-and-fxa-opt-in-confirmation-enable-button-with-domain-and-value-prop =
    .label = Další
    .accesskey = D

### en-US

## Error messages for failed HTTP web requests.
## https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status#client_error_responses
## Variables:
##   $status (Number) - HTTP status code, for example 403

##

## The "with-domain" variation of the Relay offer popup

## The "with-domain-and-value-prop" variation of the Relay offer popup
