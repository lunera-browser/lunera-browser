# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webauthn-pin-invalid-long-prompt =
    { $retriesLeft ->
        [one] Onjuiste PIN. U hebt nog { $retriesLeft } poging voordat u definitief de toegang tot de aanmeldgegevens op dit apparaat verliest.
       *[other] Onjuiste PIN. U hebt nog { $retriesLeft } pogingen voordat u definitief de toegang tot de aanmeldgegevens op dit apparaat verliest.
    }
webauthn-pin-invalid-short-prompt = Onjuiste PIN. Probeer het opnieuw.
webauthn-pin-required-prompt = Voer de PIN van uw apparaat in.
webauthn-select-sign-result-unknown-account = Onbekend account
webauthn-a-passkey-label = Een passkey gebruiken
webauthn-another-passkey-label = Een andere passkey gebruiken
webauthn-specific-passkey-label = Passkey voor { $domain }
webauthn-uv-invalid-long-prompt =
    { $retriesLeft ->
        [one] Gebruikersverificatie mislukt. U hebt nog { $retriesLeft } poging. Probeer het opnieuw.
       *[other] Gebruikersverificatie mislukt. U hebt nog { $retriesLeft } pogingen. Probeer het opnieuw.
    }
webauthn-uv-invalid-short-prompt = Gebruikersverificatie mislukt. Probeer het opnieuw.
webauthn-user-presence-prompt = Raak uw beveiligingssleutel aan om door te gaan met { $hostname }.
webauthn-register-direct-prompt = { $hostname } vraagt uitgebreide informatie over uw beveiligingssleutel, wat uw privacy kan beïnvloeden.
webauthn-register-direct-prompt-hint = { -brand-short-name } kan dit voor u anonimiseren, maar de website kan deze sleutel dan weigeren. Bij weigering kunt u het opnieuw proberen.
webauthn-select-sign-result-prompt = Meerdere accounts gevonden voor { $hostname }. Selecteer welk account u wilt gebruiken of annuleer.
webauthn-select-device-prompt = Meerdere apparaten gevonden voor { $hostname }. Selecteer er een.
webauthn-device-blocked-prompt = Gebruikersverificatie mislukt op { $hostname }. Er zijn geen pogingen meer over en uw apparaat is vergrendeld, omdat te vaak een verkeerde PIN is ingevoerd. Het apparaat moet worden gereset.
webauthn-pin-auth-blocked-prompt = Gebruikersverificatie mislukt op { $hostname }. Er waren te veel mislukte pogingen achter elkaar en PIN-authenticatie is tijdelijk geblokkeerd. Uw apparaat moet opnieuw worden gestart (loskoppelen en weer aansluiten).
webauthn-pin-not-set-prompt = Gebruikersverificatie mislukt op { $hostname }. Mogelijk moet u een PIN op uw apparaat instellen.
webauthn-uv-blocked-prompt = Gebruikersverificatie mislukt op { $hostname }. Er waren te veel mislukte pogingen en de ingebouwde methode voor gebruikersverificatie is geblokkeerd.
webauthn-already-registered-prompt = Dit apparaat is al geregistreerd. Probeer een ander apparaat.
webauthn-cancel = Annuleren
    .accesskey = A
webauthn-allow = Toestaan
    .accesskey = T
webauthn-block = Blokkeren
    .accesskey = B
webauthn-continue = Doorgaan
    .accesskey = D
webauthn-related-origin-create-header = { $origin } wil een passkey aanmaken voor { $rpId }.
webauthn-related-origin-use-header = { $origin } wil een passkey voor { $rpId } gebruiken.

### en-US

## WebAuthn prompts
