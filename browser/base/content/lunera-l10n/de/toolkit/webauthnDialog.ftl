# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webauthn-pin-invalid-long-prompt =
    { $retriesLeft ->
        [one] Falsche PIN. Du hast noch { $retriesLeft } Versuch, bevor du den Zugriff auf die Zugangsdaten auf diesem Gerät dauerhaft verlierst.
       *[other] Falsche PIN. Du hast noch { $retriesLeft } Versuche, bevor du den Zugriff auf die Zugangsdaten auf diesem Gerät dauerhaft verlierst.
    }
webauthn-pin-invalid-short-prompt = Falsche PIN. Versuche es erneut.
webauthn-pin-required-prompt = Bitte gib die PIN für dein Gerät ein.
webauthn-select-sign-result-unknown-account = Unbekanntes Konto
webauthn-a-passkey-label = Passkey verwenden
webauthn-another-passkey-label = Anderen Passkey verwenden
webauthn-specific-passkey-label = Passkey für { $domain }
webauthn-uv-invalid-long-prompt =
    { $retriesLeft ->
        [one] Benutzerverifizierung fehlgeschlagen. Du hast noch { $retriesLeft } Versuch. Versuche es erneut.
       *[other] Benutzerverifizierung fehlgeschlagen. Du hast noch { $retriesLeft } Versuche. Versuche es erneut.
    }
webauthn-uv-invalid-short-prompt = Benutzerverifizierung fehlgeschlagen. Versuche es erneut.
webauthn-user-presence-prompt = Berühre deinen Sicherheitsschlüssel, um mit { $hostname } fortzufahren.
webauthn-register-direct-prompt = { $hostname } fordert erweiterte Informationen über deinen Sicherheitsschlüssel an, was deine Privatsphäre beeinträchtigen kann.
webauthn-register-direct-prompt-hint = { -brand-short-name } kann diese Informationen für dich anonymisieren, aber die Website lehnt diesen Schlüssel dann möglicherweise ab. In diesem Fall kannst du es erneut versuchen.
webauthn-select-sign-result-prompt = Mehrere Konten für { $hostname } gefunden. Wähle das gewünschte aus oder brich ab.
webauthn-select-device-prompt = Mehrere Geräte für { $hostname } gefunden. Bitte wähle eines aus.
webauthn-device-blocked-prompt = Benutzerverifizierung bei { $hostname } fehlgeschlagen. Es sind keine Versuche mehr übrig und dein Gerät wurde gesperrt, da zu oft die falsche PIN eingegeben wurde. Das Gerät muss zurückgesetzt werden.
webauthn-pin-auth-blocked-prompt = Benutzerverifizierung bei { $hostname } fehlgeschlagen. Es gab zu viele fehlgeschlagene Versuche in Folge und die PIN-Authentifizierung wurde vorübergehend gesperrt. Dein Gerät muss neu gestartet werden (abziehen und wieder einstecken).
webauthn-pin-not-set-prompt = Benutzerverifizierung bei { $hostname } fehlgeschlagen. Möglicherweise musst du eine PIN auf deinem Gerät festlegen.
webauthn-uv-blocked-prompt = Benutzerverifizierung bei { $hostname } fehlgeschlagen. Es gab zu viele fehlgeschlagene Versuche und die integrierte Methode zur Benutzerverifizierung wurde gesperrt.
webauthn-already-registered-prompt = Dieses Gerät ist bereits registriert. Versuche es mit einem anderen Gerät.
webauthn-cancel = Abbrechen
    .accesskey = A
webauthn-allow = Erlauben
    .accesskey = E
webauthn-block = Blockieren
    .accesskey = B
webauthn-continue = Fortfahren
    .accesskey = F
webauthn-related-origin-create-header = { $origin } möchte einen Passkey für { $rpId } erstellen.
webauthn-related-origin-use-header = { $origin } möchte einen Passkey für { $rpId } verwenden.

### en-US

## WebAuthn prompts
