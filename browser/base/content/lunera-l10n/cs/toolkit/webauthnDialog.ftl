# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webauthn-pin-invalid-long-prompt =
    { $retriesLeft ->
        [one] Nesprávný PIN. Zbývá ti { $retriesLeft } pokus, poté trvale ztratíš přístup k přihlašovacím údajům v tomto zařízení.
        [few] Nesprávný PIN. Zbývají ti { $retriesLeft } pokusy, poté trvale ztratíš přístup k přihlašovacím údajům v tomto zařízení.
       *[other] Nesprávný PIN. Zbývá ti { $retriesLeft } pokusů, poté trvale ztratíš přístup k přihlašovacím údajům v tomto zařízení.
    }
webauthn-pin-invalid-short-prompt = Nesprávný PIN. Zkus to znovu.
webauthn-pin-required-prompt = Zadej prosím PIN svého zařízení.
webauthn-select-sign-result-unknown-account = Neznámý účet
webauthn-a-passkey-label = Použít přístupový klíč
webauthn-another-passkey-label = Použít jiný přístupový klíč
webauthn-specific-passkey-label = Přístupový klíč pro { $domain }
webauthn-uv-invalid-long-prompt =
    { $retriesLeft ->
        [one] Ověření uživatele selhalo. Zbývá ti { $retriesLeft } pokus. Zkus to znovu.
        [few] Ověření uživatele selhalo. Zbývají ti { $retriesLeft } pokusy. Zkus to znovu.
       *[other] Ověření uživatele selhalo. Zbývá ti { $retriesLeft } pokusů. Zkus to znovu.
    }
webauthn-uv-invalid-short-prompt = Ověření uživatele selhalo. Zkus to znovu.
webauthn-user-presence-prompt = Chceš-li pokračovat na { $hostname }, dotkni se svého bezpečnostního klíče.
webauthn-register-direct-prompt = { $hostname } požaduje rozšířené informace o tvém bezpečnostním klíči, což může ovlivnit tvoje soukromí.
webauthn-register-direct-prompt-hint = { -brand-short-name } je pro tebe může anonymizovat, ale server může tento klíč odmítnout. Pokud ho odmítne, můžeš to zkusit znovu.
webauthn-select-sign-result-prompt = Pro { $hostname } bylo nalezeno více účtů. Vyber, který chceš použít, nebo akci zruš.
webauthn-select-device-prompt = Pro { $hostname } bylo nalezeno více zařízení. Vyber prosím jedno.
webauthn-device-blocked-prompt = Ověření uživatele na { $hostname } selhalo. Nezbývají žádné pokusy a tvoje zařízení bylo zablokováno, protože byl příliš mnohokrát zadán nesprávný PIN. Zařízení je potřeba resetovat.
webauthn-pin-auth-blocked-prompt = Ověření uživatele na { $hostname } selhalo. Došlo k příliš mnoha neúspěšným pokusům za sebou a ověření PINem bylo dočasně zablokováno. Zařízení je potřeba restartovat odpojením a opětovným připojením.
webauthn-pin-not-set-prompt = Ověření uživatele na { $hostname } selhalo. Možná je potřeba v zařízení nastavit PIN.
webauthn-uv-blocked-prompt = Ověření uživatele na { $hostname } selhalo. Došlo k příliš mnoha neúspěšným pokusům a vestavěná metoda ověření uživatele byla zablokována.
webauthn-already-registered-prompt = Toto zařízení už je zaregistrované. Zkus jiné zařízení.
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
