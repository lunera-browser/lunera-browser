# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webauthn-pin-invalid-long-prompt =
    { $retriesLeft ->
        [one] Code PIN incorrect. Il vous reste { $retriesLeft } tentative avant de perdre définitivement l’accès aux identifiants de ce périphérique.
       *[other] Code PIN incorrect. Il vous reste { $retriesLeft } tentatives avant de perdre définitivement l’accès aux identifiants de ce périphérique.
    }
webauthn-pin-invalid-short-prompt = Code PIN incorrect. Réessayez.
webauthn-pin-required-prompt = Veuillez saisir le code PIN de votre périphérique.
webauthn-select-sign-result-unknown-account = Compte inconnu
webauthn-a-passkey-label = Utiliser une clé d’accès
webauthn-another-passkey-label = Utiliser une autre clé d’accès
webauthn-specific-passkey-label = Clé d’accès pour { $domain }
webauthn-uv-invalid-long-prompt =
    { $retriesLeft ->
        [one] Échec de la vérification de l’utilisateur. Il vous reste { $retriesLeft } tentative. Réessayez.
       *[other] Échec de la vérification de l’utilisateur. Il vous reste { $retriesLeft } tentatives. Réessayez.
    }
webauthn-uv-invalid-short-prompt = Échec de la vérification de l’utilisateur. Réessayez.
webauthn-user-presence-prompt = Touchez votre clé de sécurité pour continuer avec { $hostname }.
webauthn-register-direct-prompt = { $hostname } demande des informations détaillées sur votre clé de sécurité, ce qui peut affecter votre vie privée.
webauthn-register-direct-prompt-hint = { -brand-short-name } peut les anonymiser pour vous, mais le site web pourrait refuser cette clé. En cas de refus, vous pouvez réessayer.
webauthn-select-sign-result-prompt = Plusieurs comptes trouvés pour { $hostname }. Choisissez celui à utiliser ou annulez.
webauthn-select-device-prompt = Plusieurs périphériques trouvés pour { $hostname }. Veuillez en sélectionner un.
webauthn-device-blocked-prompt = Échec de la vérification de l’utilisateur sur { $hostname }. Il ne reste aucune tentative et votre périphérique a été verrouillé, car un code PIN erroné a été saisi trop de fois. Le périphérique doit être réinitialisé.
webauthn-pin-auth-blocked-prompt = Échec de la vérification de l’utilisateur sur { $hostname }. Trop de tentatives consécutives ont échoué et l’authentification par code PIN est temporairement bloquée. Votre périphérique doit être redémarré (débranchez-le puis rebranchez-le).
webauthn-pin-not-set-prompt = Échec de la vérification de l’utilisateur sur { $hostname }. Vous devrez peut-être définir un code PIN sur votre périphérique.
webauthn-uv-blocked-prompt = Échec de la vérification de l’utilisateur sur { $hostname }. Trop de tentatives ont échoué et la méthode intégrée de vérification de l’utilisateur a été bloquée.
webauthn-already-registered-prompt = Ce périphérique est déjà enregistré. Essayez un autre périphérique.
webauthn-cancel = Annuler
    .accesskey = n
webauthn-allow = Autoriser
    .accesskey = A
webauthn-block = Bloquer
    .accesskey = B
webauthn-continue = Continuer
    .accesskey = C
webauthn-related-origin-create-header = { $origin } souhaite créer une clé d’accès pour { $rpId }.
webauthn-related-origin-use-header = { $origin } souhaite utiliser une clé d’accès pour { $rpId }.

### en-US

## WebAuthn prompts
