# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webauthn-pin-invalid-long-prompt =
    { $retriesLeft ->
        [one] Nesprávný PIN. Zbývá vám { $retriesLeft } pokus, poté trvale ztratíte přístup k přihlašovacím údajům v tomto zařízení.
        [few] Nesprávný PIN. Zbývají vám { $retriesLeft } pokusy, poté trvale ztratíte přístup k přihlašovacím údajům v tomto zařízení.
       *[other] Nesprávný PIN. Zbývá vám { $retriesLeft } pokusů, poté trvale ztratíte přístup k přihlašovacím údajům v tomto zařízení.
    }
webauthn-pin-invalid-short-prompt = Nesprávný PIN. Zkuste to znovu.
webauthn-pin-required-prompt = Zadejte prosím PIN svého zařízení.
webauthn-select-sign-result-unknown-account = Neznámý účet
webauthn-a-passkey-label = Použít přístupový klíč
webauthn-another-passkey-label = Použít jiný přístupový klíč
webauthn-specific-passkey-label = Přístupový klíč pro { $domain }
webauthn-uv-invalid-long-prompt =
    { $retriesLeft ->
        [one] Ověření uživatele selhalo. Zbývá vám { $retriesLeft } pokus. Zkuste to znovu.
        [few] Ověření uživatele selhalo. Zbývají vám { $retriesLeft } pokusy. Zkuste to znovu.
       *[other] Ověření uživatele selhalo. Zbývá vám { $retriesLeft } pokusů. Zkuste to znovu.
    }
webauthn-uv-invalid-short-prompt = Ověření uživatele selhalo. Zkuste to znovu.
webauthn-user-presence-prompt = Chcete-li pokračovat na { $hostname }, dotkněte se svého bezpečnostního klíče.
webauthn-register-direct-prompt = { $hostname } požaduje rozšířené informace o vašem bezpečnostním klíči, což může ovlivnit vaše soukromí.
webauthn-register-direct-prompt-hint = { -brand-short-name } je pro vás může anonymizovat, ale server může tento klíč odmítnout. Pokud ho odmítne, můžete to zkusit znovu.
webauthn-select-sign-result-prompt = Pro { $hostname } bylo nalezeno více účtů. Vyberte, který chcete použít, nebo akci zrušte.
webauthn-select-device-prompt = Pro { $hostname } bylo nalezeno více zařízení. Vyberte prosím jedno.
webauthn-device-blocked-prompt = Ověření uživatele na { $hostname } selhalo. Nezbývají žádné pokusy a vaše zařízení bylo zablokováno, protože byl příliš mnohokrát zadán nesprávný PIN. Zařízení je potřeba resetovat.
webauthn-pin-auth-blocked-prompt = Ověření uživatele na { $hostname } selhalo. Došlo k příliš mnoha neúspěšným pokusům za sebou a ověření PINem bylo dočasně zablokováno. Zařízení je potřeba restartovat odpojením a opětovným připojením.
webauthn-pin-not-set-prompt = Ověření uživatele na { $hostname } selhalo. Možná je potřeba v zařízení nastavit PIN.
webauthn-uv-blocked-prompt = Ověření uživatele na { $hostname } selhalo. Došlo k příliš mnoha neúspěšným pokusům a vestavěná metoda ověření uživatele byla zablokována.
webauthn-already-registered-prompt = Toto zařízení už je zaregistrované. Zkuste jiné zařízení.
webauthn-cancel = Zrušit
    .accesskey = r
webauthn-allow = Povolit
    .accesskey = P
webauthn-block = Zablokovat
    .accesskey = b
webauthn-continue = Pokračovat
    .accesskey = k
webauthn-related-origin-create-header = { $origin } chce vytvořit přístupový klíč pro { $rpId }.
webauthn-related-origin-use-header = { $origin } chce použít přístupový klíč pro { $rpId }.

### en-US

## WebAuthn prompts
