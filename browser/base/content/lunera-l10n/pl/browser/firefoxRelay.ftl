# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

firefox-relay-mask-generation-failed = { -relay-brand-name } nie mógł utworzyć nowej maski. Kod błędu HTTP: { $status }.
firefox-relay-get-reusable-masks-failed = { -relay-brand-name } nie mógł znaleźć masek do ponownego użycia. Kod błędu HTTP: { $status }.
firefox-relay-must-login-to-account = Zaloguj się na konto, aby używać masek adresu e-mail { -relay-brand-name }.
firefox-relay-get-unlimited-masks =
    .label = Zarządzaj maskami
    .accesskey = m
firefox-relay-reuse-masks-header =
    { $count ->
        [one] Wykorzystano { $count } bezpłatną maskę adresu e-mail
        [few] Wykorzystano wszystkie { $count } bezpłatne maski adresu e-mail
       *[many] Wykorzystano wszystkie { $count } bezpłatnych masek adresu e-mail
    }
firefox-relay-reuse-masks-description-v2 = Można użyć jednej z nich ponownie lub wyświetlić wszystkie i wybrać inną.
firefox-relay-reuse-masks-select-label = Wybierz ostatnią maskę
firefox-relay-see-all-masks =
    .label = Zobacz wszystkie maski
    .accesskey = Z
firefox-relay-dismiss =
    .label = Odrzuć
    .accesskey = O
firefox-relay-opt-in-title-1 = Chroń swój adres e-mail:
firefox-relay-opt-in-subtitle-1 = użyj maski adresu e-mail { -relay-brand-name }
firefox-relay-use-mask-title-1 = Użyj maski adresu e-mail
firefox-relay-use-mask-title = Użyj maski adresu e-mail { -relay-brand-name }
firefox-relay-opt-in-title-b = Uzyskaj bezpłatną maskę adresu e-mail
firefox-relay-opt-in-subtitle-b = Chroń skrzynkę przed spamem
firefox-relay-opt-in-confirmation-enable-button =
    .label = Użyj maski
    .accesskey = U
firefox-relay-opt-in-confirmation-disable =
    .label = Nie pokazuj tego więcej
    .accesskey = p
firefox-relay-opt-in-confirmation-postpone =
    .label = Nie teraz
    .accesskey = N
firefox-relay-and-fxa-opt-in-confirmation-disable =
    .label = Nie pokazuj tego więcej
    .accesskey = p
firefox-relay-and-fxa-opt-in-confirmation-postpone =
    .label = Nie teraz
    .accesskey = N
firefox-relay-and-fxa-popup-notification-header-with-domain = Uzyskaj bezpłatną maskę adresu e-mail
firefox-relay-and-fxa-popup-notification-first-sentence = Chroń skrzynkę przed spamem, ukrywając prawdziwy adres za pomocą bezpłatnej <label data-l10n-name="firefox-relay-learn-more-url">maski adresu e-mail { -relay-brand-name }</label>. Wiadomości od <label data-l10n-name="firefox-fxa-and-relay-offer-domain">tej witryny</label> nadal będą trafiać do Twojej skrzynki, ale Twój adres pozostanie ukryty.
firefox-relay-offer-why-to-use-relay-1 = Chroń skrzynkę przed spamem, ukrywając prawdziwy adres za pomocą bezpłatnej <label data-l10n-name="firefox-relay-learn-more-url">maski adresu e-mail { -relay-brand-name }</label>. Wiadomości od <label data-l10n-name="firefox-fxa-and-relay-offer-domain">tej witryny</label> nadal będą trafiać do Twojej skrzynki, ale Twój adres pozostanie ukryty.
firefox-relay-and-fxa-popup-notification-second-sentence-with-domain-and-value-prop = Najpierw utwórz konto lub zaloguj się na nie, aby użyć maski adresu e-mail.
firefox-relay-and-fxa-opt-in-confirmation-enable-button-with-domain-and-value-prop =
    .label = Dalej
    .accesskey = D

### en-US

## Error messages for failed HTTP web requests.
## https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status#client_error_responses
## Variables:
##   $status (Number) - HTTP status code, for example 403

##

## The "with-domain" variation of the Relay offer popup

## The "with-domain-and-value-prop" variation of the Relay offer popup
