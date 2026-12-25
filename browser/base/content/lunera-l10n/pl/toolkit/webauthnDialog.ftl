# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webauthn-pin-invalid-long-prompt =
    { $retriesLeft ->
        [one] Niepoprawny PIN. Pozostała { $retriesLeft } próba, zanim dostęp do danych uwierzytelniających na tym urządzeniu zostanie trwale utracony.
        [few] Niepoprawny PIN. Pozostały { $retriesLeft } próby, zanim dostęp do danych uwierzytelniających na tym urządzeniu zostanie trwale utracony.
       *[many] Niepoprawny PIN. Pozostało { $retriesLeft } prób, zanim dostęp do danych uwierzytelniających na tym urządzeniu zostanie trwale utracony.
    }
webauthn-pin-invalid-short-prompt = Niepoprawny PIN. Spróbuj ponownie.
webauthn-pin-required-prompt = Wpisz PIN urządzenia.
webauthn-select-sign-result-unknown-account = Nieznane konto
webauthn-a-passkey-label = Użyj klucza dostępu
webauthn-another-passkey-label = Użyj innego klucza dostępu
webauthn-specific-passkey-label = Klucz dostępu do { $domain }
webauthn-uv-invalid-long-prompt =
    { $retriesLeft ->
        [one] Weryfikacja użytkownika nie powiodła się. Pozostała { $retriesLeft } próba. Spróbuj ponownie.
        [few] Weryfikacja użytkownika nie powiodła się. Pozostały { $retriesLeft } próby. Spróbuj ponownie.
       *[many] Weryfikacja użytkownika nie powiodła się. Pozostało { $retriesLeft } prób. Spróbuj ponownie.
    }
webauthn-uv-invalid-short-prompt = Weryfikacja użytkownika nie powiodła się. Spróbuj ponownie.
webauthn-user-presence-prompt = Dotknij klucza bezpieczeństwa, aby kontynuować na { $hostname }.
webauthn-register-direct-prompt = { $hostname } prosi o rozszerzone informacje o kluczu bezpieczeństwa, co może wpłynąć na prywatność.
webauthn-register-direct-prompt-hint = { -brand-short-name } może je zanonimizować, ale witryna może wtedy odrzucić ten klucz. W razie odrzucenia można spróbować ponownie.
webauthn-select-sign-result-prompt = Znaleziono wiele kont dla { $hostname }. Wybierz, którego użyć, lub anuluj.
webauthn-select-device-prompt = Znaleziono wiele urządzeń dla { $hostname }. Wybierz jedno.
webauthn-device-blocked-prompt = Weryfikacja użytkownika na { $hostname } nie powiodła się. Nie ma już kolejnych prób i urządzenie zostało zablokowane, ponieważ zbyt wiele razy podano błędny PIN. Urządzenie należy zresetować.
webauthn-pin-auth-blocked-prompt = Weryfikacja użytkownika na { $hostname } nie powiodła się. Zbyt wiele nieudanych prób z rzędu i uwierzytelnianie kodem PIN zostało tymczasowo zablokowane. Odłącz urządzenie i podłącz je ponownie.
webauthn-pin-not-set-prompt = Weryfikacja użytkownika na { $hostname } nie powiodła się. Być może należy ustawić PIN na urządzeniu.
webauthn-uv-blocked-prompt = Weryfikacja użytkownika na { $hostname } nie powiodła się. Było zbyt wiele nieudanych prób i wbudowana metoda weryfikacji użytkownika została zablokowana.
webauthn-already-registered-prompt = To urządzenie jest już zarejestrowane. Spróbuj użyć innego.
webauthn-cancel = Anuluj
    .accesskey = A
webauthn-allow = Pozwól
    .accesskey = P
webauthn-block = Zablokuj
    .accesskey = Z
webauthn-continue = Kontynuuj
    .accesskey = K
webauthn-related-origin-create-header = { $origin } chce utworzyć klucz dostępu dla { $rpId }.
webauthn-related-origin-use-header = { $origin } chce użyć klucza dostępu dla { $rpId }.

### en-US

## WebAuthn prompts
