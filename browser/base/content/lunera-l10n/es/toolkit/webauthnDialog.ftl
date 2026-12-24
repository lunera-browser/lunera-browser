# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webauthn-pin-invalid-long-prompt =
    { $retriesLeft ->
        [one] PIN incorrecto. Te queda { $retriesLeft } intento antes de perder para siempre el acceso a las credenciales de este dispositivo.
       *[other] PIN incorrecto. Te quedan { $retriesLeft } intentos antes de perder para siempre el acceso a las credenciales de este dispositivo.
    }
webauthn-pin-invalid-short-prompt = PIN incorrecto. Inténtalo de nuevo.
webauthn-pin-required-prompt = Introduce el PIN de tu dispositivo.
webauthn-select-sign-result-unknown-account = Cuenta desconocida
webauthn-a-passkey-label = Usar una clave de acceso
webauthn-another-passkey-label = Usar otra clave de acceso
webauthn-specific-passkey-label = Clave de acceso para { $domain }
webauthn-uv-invalid-long-prompt =
    { $retriesLeft ->
        [one] Ha fallado la verificación del usuario. Te queda { $retriesLeft } intento. Inténtalo de nuevo.
       *[other] Ha fallado la verificación del usuario. Te quedan { $retriesLeft } intentos. Inténtalo de nuevo.
    }
webauthn-uv-invalid-short-prompt = Ha fallado la verificación del usuario. Inténtalo de nuevo.
webauthn-user-presence-prompt = Toca tu llave de seguridad para continuar con { $hostname }.
webauthn-register-direct-prompt = { $hostname } solicita información ampliada sobre tu llave de seguridad, lo que puede afectar a tu privacidad.
webauthn-register-direct-prompt-hint = { -brand-short-name } puede anonimizarla, pero el sitio web podría rechazar esta llave. Si la rechaza, puedes volver a intentarlo.
webauthn-select-sign-result-prompt = Hay varias cuentas para { $hostname }. Selecciona cuál usar o cancela.
webauthn-select-device-prompt = Hay varios dispositivos para { $hostname }. Selecciona uno.
webauthn-device-blocked-prompt = Ha fallado la verificación del usuario en { $hostname }. No quedan intentos y el dispositivo se ha bloqueado porque se introdujo un PIN erróneo demasiadas veces. Es necesario restablecer el dispositivo.
webauthn-pin-auth-blocked-prompt = Ha fallado la verificación del usuario en { $hostname }. Ha habido demasiados intentos fallidos seguidos y la autenticación con PIN se ha bloqueado temporalmente. Debes reiniciar el dispositivo (desconéctalo y vuelve a conectarlo).
webauthn-pin-not-set-prompt = Ha fallado la verificación del usuario en { $hostname }. Puede que debas establecer un PIN en tu dispositivo.
webauthn-uv-blocked-prompt = Ha fallado la verificación del usuario en { $hostname }. Ha habido demasiados intentos fallidos y se ha bloqueado el método de verificación integrado.
webauthn-already-registered-prompt = Este dispositivo ya está registrado. Prueba con otro.
webauthn-cancel = Cancelar
    .accesskey = c
webauthn-allow = Permitir
    .accesskey = P
webauthn-block = Bloquear
    .accesskey = B
webauthn-continue = Continuar
    .accesskey = n
webauthn-related-origin-create-header = { $origin } quiere crear una clave de acceso para { $rpId }.
webauthn-related-origin-use-header = { $origin } quiere usar una clave de acceso para { $rpId }.

### en-US

## WebAuthn prompts
