# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-webauthn-page-title = À propos de WebAuthn
about-webauthn-info-section-title = Informations sur le périphérique
about-webauthn-info-subsection-title = Informations sur l’authentificateur
about-webauthn-options-subsection-title = Options de l’authentificateur
about-webauthn-pin-section-title = Gestion du code PIN
about-webauthn-credential-management-section-title = Gérer les identifiants
about-webauthn-pin-required-section-title = Code PIN requis
about-webauthn-confirm-deletion-section-title = Confirmer la suppression
about-webauthn-bio-enrollment-section-title = Enregistrements biométriques
about-webauthn-text-connect-device = Veuillez connecter une clé de sécurité.
about-webauthn-text-select-device = Veuillez sélectionner la clé de sécurité voulue en touchant le périphérique.
about-webauthn-text-non-ctap2-device = Impossible de gérer les options car votre clé de sécurité ne prend pas en charge CTAP2.
about-webauthn-text-not-available = Non disponible sur cette plateforme.
about-webauthn-bio-enrollment-list-subsection-title = Enregistrements :
about-webauthn-add-bio-enrollment-section-title = Ajouter un enregistrement
about-webauthn-results-success = Opération réussie.
about-webauthn-results-general-error = Erreur.
about-webauthn-results-pin-invalid-error =
    { $retriesLeft ->
        [0] Erreur : code PIN incorrect. Réessayez.
        [one] Erreur : code PIN incorrect. Réessayez. Il vous reste une tentative.
       *[other] Erreur : code PIN incorrect. Réessayez. Il vous reste { $retriesLeft } tentatives.
    }
about-webauthn-results-pin-blocked-error = Erreur : il ne reste aucune tentative et votre périphérique a été verrouillé, car un code PIN erroné a été saisi trop de fois. Le périphérique doit être réinitialisé.
about-webauthn-results-pin-not-set-error = Erreur : code PIN non défini. Cette opération nécessite une protection par code PIN.
about-webauthn-results-pin-too-short-error = Erreur : le code PIN saisi est trop court.
about-webauthn-results-pin-too-long-error = Erreur : le code PIN saisi est trop long.
about-webauthn-results-pin-auth-blocked-error = Erreur : trop de tentatives consécutives ont échoué et l’authentification par code PIN est temporairement bloquée. Votre périphérique doit être redémarré (débranchez-le puis rebranchez-le).
about-webauthn-results-cancelled-by-user-error = Erreur : l’opération a été annulée par l’utilisateur.
about-webauthn-new-pin-label = Nouveau code PIN :
about-webauthn-repeat-pin-label = Répéter le nouveau code PIN :
about-webauthn-current-pin-label = Code PIN actuel :
about-webauthn-pin-required-label = Veuillez saisir votre code PIN :
about-webauthn-credential-list-subsection-title = Identifiants :
about-webauthn-enrollment-name-label = Nom de l’enregistrement (facultatif) :
about-webauthn-enrollment-list-empty = Aucun enregistrement trouvé sur le périphérique.
about-webauthn-credential-list-empty = Aucun identifiant trouvé sur le périphérique.
about-webauthn-confirm-deletion-label = Vous allez supprimer :
about-webauthn-current-set-pin-button = Définir le code PIN
about-webauthn-current-change-pin-button = Modifier le code PIN
about-webauthn-list-credentials-button = Lister les identifiants
about-webauthn-list-bio-enrollments-button = Lister les enregistrements
about-webauthn-add-bio-enrollment-button = Ajouter un enregistrement
about-webauthn-cancel-button = Annuler
about-webauthn-delete-button = Supprimer
about-webauthn-start-enrollment-button = Commencer l’enregistrement
about-webauthn-update-button = Mettre à jour
about-webauthn-auth-option-uv = Vérification de l’utilisateur
about-webauthn-auth-option-up = Présence de l’utilisateur
about-webauthn-auth-option-clientpin = Code PIN client
about-webauthn-auth-option-rk = Clé résidente
about-webauthn-auth-option-plat = Périphérique de la plateforme
about-webauthn-auth-option-pinuvauthtoken = Autorisations de commande (pinUvAuthToken)
about-webauthn-auth-option-nomcgapermissionswithclientpin = Pas d’autorisations MakeCredential / GetAssertion avec le code PIN client
about-webauthn-auth-option-largeblobs = Blobs volumineux
about-webauthn-auth-option-ep = Attestation d’entreprise
about-webauthn-auth-option-bioenroll = Enregistrement biométrique
about-webauthn-auth-option-userverificationmgmtpreview = Prototype d’enregistrement biométrique (FIDO_2_1_PRE)
about-webauthn-auth-option-uvbioenroll = Autorisation d’enregistrement biométrique
about-webauthn-auth-option-authnrcfg = Configuration de l’authentificateur
about-webauthn-auth-option-uvacfg = Autorisation de configuration de l’authentificateur
about-webauthn-auth-option-credmgmt = Gestion des identifiants
about-webauthn-auth-option-credentialmgmtpreview = Prototype de gestion des identifiants
about-webauthn-auth-option-setminpinlength = Définir la longueur minimale du code PIN
about-webauthn-auth-option-makecreduvnotrqd = MakeCredential sans vérification de l’utilisateur
about-webauthn-auth-option-alwaysuv = Toujours exiger la vérification de l’utilisateur
about-webauthn-auth-option-null = Non pris en charge
about-webauthn-auth-info-vendor-prototype-config-commands = Commandes de configuration prototypes du fabricant
about-webauthn-auth-info-remaining-discoverable-credentials = Identifiants détectables restants
about-webauthn-auth-info-certifications = Certifications
about-webauthn-auth-info-uv-modality = Mode de vérification de l’utilisateur
about-webauthn-auth-info-preferred-platform-uv-attempts = Tentatives de vérification de l’utilisateur préférées pour la plateforme
about-webauthn-auth-info-max-rpids-for-set-min-pin-length = Nombre max. d’ID de parties de confiance pour la longueur minimale du code PIN
about-webauthn-auth-info-max-cred-blob-length = Longueur max. du blob d’identifiant
about-webauthn-auth-info-firmware-version = Version du micrologiciel
about-webauthn-auth-info-min-pin-length = Longueur minimale du code PIN
about-webauthn-auth-info-force-pin-change = Forcer le changement de code PIN
about-webauthn-auth-info-max-ser-large-blob-array = Taille max. du tableau de blobs volumineux
about-webauthn-auth-info-algorithms = Algorithmes
about-webauthn-auth-info-transports = Modes de transport
about-webauthn-auth-info-max-credential-id-length = Longueur max. de l’ID d’identifiant
about-webauthn-auth-info-max-credential-count-in-list = Nombre max. d’identifiants dans la liste
about-webauthn-auth-info-pin-protocols = Protocoles de code PIN
about-webauthn-auth-info-max-msg-size = Taille max. des messages
about-webauthn-auth-info-extensions = Extensions
about-webauthn-auth-info-versions = Versions
about-webauthn-auth-info-null = Non pris en charge
about-webauthn-samples-still-needed =
    { $repeatCount ->
        [one] Encore { $repeatCount } échantillon nécessaire.
       *[other] Encore { $repeatCount } échantillons nécessaires.
    }
about-webauthn-ctap2-enroll-feedback-good = L’échantillon est correct.
about-webauthn-ctap2-enroll-feedback-too-high = L’échantillon était placé trop haut.
about-webauthn-ctap2-enroll-feedback-too-low = L’échantillon était placé trop bas.
about-webauthn-ctap2-enroll-feedback-too-left = L’échantillon était trop à gauche.
about-webauthn-ctap2-enroll-feedback-too-right = L’échantillon était trop à droite.
about-webauthn-ctap2-enroll-feedback-too-fast = L’échantillon était trop rapide.
about-webauthn-ctap2-enroll-feedback-too-slow = L’échantillon était trop lent.
about-webauthn-ctap2-enroll-feedback-poor-quality = L’échantillon était de mauvaise qualité.
about-webauthn-ctap2-enroll-feedback-too-skewed = L’échantillon était trop déformé.
about-webauthn-ctap2-enroll-feedback-too-short = L’échantillon était trop court.
about-webauthn-ctap2-enroll-feedback-merge-failure = Échec de la fusion de l’échantillon.
about-webauthn-ctap2-enroll-feedback-exists = Cet échantillon existe déjà.
about-webauthn-ctap2-enroll-feedback-no-user-activity = Aucune activité de l’utilisateur.
about-webauthn-ctap2-enroll-feedback-no-user-presence-transition = L’utilisateur n’a pas effectué l’échantillonnage comme prévu.
about-webauthn-ctap2-enroll-feedback-other = Erreur d’échantillon.

### en-US

### Localization for about:webauthn, a security token management page

## Section titles

## Info field texts

## Results label

## Labels

## Buttons

about-webauthn-send-pin-button = OK

## Authenticator options fields
## Option fields correspond to the CTAP2 option IDs and definitions found in https://fidoalliance.org/specs/fido-v2.1-ps-20210615/fido-client-to-authenticator-protocol-v2.1-ps-20210615.html#option-id

# Shows when boolean value for an option is True. True should not be translated.
about-webauthn-auth-option-true = True
# Shows when boolean value of an option is False. False should not be translated.
about-webauthn-auth-option-false = False

## Authenticator info fields
## Info fields correspond to the CTAP2 authenticatorGetInfo field member name and definitions found in https://fidoalliance.org/specs/fido-v2.1-ps-20210615/fido-client-to-authenticator-protocol-v2.1-ps-20210615.html#authenticatorGetInfo

# AAGUID should not be translated.
about-webauthn-auth-info-aaguid = AAGUID

# Shows when boolean value for an info field is True. True should not be translated.
about-webauthn-auth-info-true = True
# Shows when boolean value for an info field is False. False should not be translated.
about-webauthn-auth-info-false = False

## Bio enrollment sample feedbacks

## Scan (e.g. of fingerprint) was off-center (e.g. too high, too left, etc.).

##
