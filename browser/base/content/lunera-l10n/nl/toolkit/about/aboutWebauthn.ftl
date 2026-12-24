# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-webauthn-page-title = Over WebAuthn
about-webauthn-info-section-title = Apparaatinfo
about-webauthn-info-subsection-title = Info over authenticator
about-webauthn-options-subsection-title = Opties van authenticator
about-webauthn-pin-section-title = PIN-beheer
about-webauthn-credential-management-section-title = Aanmeldgegevens beheren
about-webauthn-pin-required-section-title = PIN vereist
about-webauthn-confirm-deletion-section-title = Verwijderen bevestigen
about-webauthn-bio-enrollment-section-title = Biometrische registraties
about-webauthn-text-connect-device = Sluit een beveiligingssleutel aan.
about-webauthn-text-select-device = Selecteer de gewenste beveiligingssleutel door het apparaat aan te raken.
about-webauthn-text-non-ctap2-device = Opties kunnen niet worden beheerd omdat je beveiligingssleutel CTAP2 niet ondersteunt.
about-webauthn-text-not-available = Niet beschikbaar op dit platform.
about-webauthn-bio-enrollment-list-subsection-title = Registraties:
about-webauthn-add-bio-enrollment-section-title = Nieuwe registratie toevoegen
about-webauthn-results-success = Gelukt.
about-webauthn-results-general-error = Fout.
about-webauthn-results-pin-invalid-error =
    { $retriesLeft ->
        [0] Fout: onjuiste PIN. Probeer het opnieuw.
        [one] Fout: onjuiste PIN. Probeer het opnieuw. Je hebt nog één poging.
       *[other] Fout: onjuiste PIN. Probeer het opnieuw. Je hebt nog { $retriesLeft } pogingen.
    }
about-webauthn-results-pin-blocked-error = Fout: er zijn geen pogingen meer over en je apparaat is vergrendeld, omdat te vaak een verkeerde PIN is ingevoerd. Het apparaat moet worden gereset.
about-webauthn-results-pin-not-set-error = Fout: geen PIN ingesteld. Voor deze bewerking is PIN-beveiliging nodig.
about-webauthn-results-pin-too-short-error = Fout: de opgegeven PIN is te kort.
about-webauthn-results-pin-too-long-error = Fout: de opgegeven PIN is te lang.
about-webauthn-results-pin-auth-blocked-error = Fout: er waren te veel mislukte pogingen achter elkaar en PIN-authenticatie is tijdelijk geblokkeerd. Je apparaat moet opnieuw worden gestart (loskoppelen en weer aansluiten).
about-webauthn-results-cancelled-by-user-error = Fout: de bewerking is geannuleerd door de gebruiker.
about-webauthn-new-pin-label = Nieuwe PIN:
about-webauthn-repeat-pin-label = Nieuwe PIN herhalen:
about-webauthn-current-pin-label = Huidige PIN:
about-webauthn-pin-required-label = Voer je PIN in:
about-webauthn-credential-list-subsection-title = Aanmeldgegevens:
about-webauthn-enrollment-name-label = Naam van registratie (optioneel):
about-webauthn-enrollment-list-empty = Geen registraties gevonden op het apparaat.
about-webauthn-credential-list-empty = Geen aanmeldgegevens gevonden op het apparaat.
about-webauthn-confirm-deletion-label = Je staat op het punt het volgende te verwijderen:
about-webauthn-current-set-pin-button = PIN instellen
about-webauthn-current-change-pin-button = PIN wijzigen
about-webauthn-list-credentials-button = Aanmeldgegevens tonen
about-webauthn-list-bio-enrollments-button = Registraties tonen
about-webauthn-add-bio-enrollment-button = Registratie toevoegen
about-webauthn-cancel-button = Annuleren
about-webauthn-delete-button = Verwijderen
about-webauthn-start-enrollment-button = Registratie starten
about-webauthn-update-button = Bijwerken
about-webauthn-auth-option-uv = Gebruikersverificatie
about-webauthn-auth-option-up = Aanwezigheid van gebruiker
about-webauthn-auth-option-clientpin = Client-PIN
about-webauthn-auth-option-rk = Resident key
about-webauthn-auth-option-plat = Platformapparaat
about-webauthn-auth-option-pinuvauthtoken = Opdrachtmachtigingen (pinUvAuthToken)
about-webauthn-auth-option-nomcgapermissionswithclientpin = Geen machtigingen voor MakeCredential / GetAssertion met client-PIN
about-webauthn-auth-option-largeblobs = Grote blobs
about-webauthn-auth-option-ep = Enterprise-attestatie
about-webauthn-auth-option-bioenroll = Biometrische registratie
about-webauthn-auth-option-userverificationmgmtpreview = Prototype van biometrische registratie (FIDO_2_1_PRE)
about-webauthn-auth-option-uvbioenroll = Machtiging voor biometrische registratie
about-webauthn-auth-option-authnrcfg = Configuratie van authenticator
about-webauthn-auth-option-uvacfg = Machtiging voor configuratie van authenticator
about-webauthn-auth-option-credmgmt = Beheer van aanmeldgegevens
about-webauthn-auth-option-credentialmgmtpreview = Prototype van beheer van aanmeldgegevens
about-webauthn-auth-option-setminpinlength = Minimale PIN-lengte instellen
about-webauthn-auth-option-makecreduvnotrqd = MakeCredential zonder gebruikersverificatie
about-webauthn-auth-option-alwaysuv = Altijd gebruikersverificatie vereisen
about-webauthn-auth-option-null = Niet ondersteund
about-webauthn-auth-info-vendor-prototype-config-commands = Configuratieopdrachten voor leveranciersprototype
about-webauthn-auth-info-remaining-discoverable-credentials = Resterende vindbare aanmeldgegevens
about-webauthn-auth-info-certifications = Certificeringen
about-webauthn-auth-info-uv-modality = Methode van gebruikersverificatie
about-webauthn-auth-info-preferred-platform-uv-attempts = Voorkeursaantal pogingen voor gebruikersverificatie door platform
about-webauthn-auth-info-max-rpids-for-set-min-pin-length = Max. aantal relying-party-ID’s voor instellen van minimale PIN-lengte
about-webauthn-auth-info-max-cred-blob-length = Max. lengte van aanmeldblob
about-webauthn-auth-info-firmware-version = Firmwareversie
about-webauthn-auth-info-min-pin-length = Minimale PIN-lengte
about-webauthn-auth-info-force-pin-change = PIN-wijziging afdwingen
about-webauthn-auth-info-max-ser-large-blob-array = Max. grootte van array met grote blobs
about-webauthn-auth-info-algorithms = Algoritmen
about-webauthn-auth-info-transports = Transportmethoden
about-webauthn-auth-info-max-credential-id-length = Max. lengte van aanmeld-ID
about-webauthn-auth-info-max-credential-count-in-list = Max. aantal aanmeldgegevens in lijst
about-webauthn-auth-info-pin-protocols = PIN-protocollen
about-webauthn-auth-info-max-msg-size = Max. berichtgrootte
about-webauthn-auth-info-extensions = Extensies
about-webauthn-auth-info-versions = Versies
about-webauthn-auth-info-null = Niet ondersteund
about-webauthn-samples-still-needed =
    { $repeatCount ->
        [one] Nog { $repeatCount } meting nodig.
       *[other] Nog { $repeatCount } metingen nodig.
    }
about-webauthn-ctap2-enroll-feedback-good = Meting was goed.
about-webauthn-ctap2-enroll-feedback-too-high = Meting was te hoog.
about-webauthn-ctap2-enroll-feedback-too-low = Meting was te laag.
about-webauthn-ctap2-enroll-feedback-too-left = Meting was te ver naar links.
about-webauthn-ctap2-enroll-feedback-too-right = Meting was te ver naar rechts.
about-webauthn-ctap2-enroll-feedback-too-fast = Meting was te snel.
about-webauthn-ctap2-enroll-feedback-too-slow = Meting was te langzaam.
about-webauthn-ctap2-enroll-feedback-poor-quality = Meting was van slechte kwaliteit.
about-webauthn-ctap2-enroll-feedback-too-skewed = Meting was te vervormd.
about-webauthn-ctap2-enroll-feedback-too-short = Meting was te kort.
about-webauthn-ctap2-enroll-feedback-merge-failure = Meting kon niet worden samengevoegd.
about-webauthn-ctap2-enroll-feedback-exists = Meting bestaat al.
about-webauthn-ctap2-enroll-feedback-no-user-activity = Geen activiteit van gebruiker.
about-webauthn-ctap2-enroll-feedback-no-user-presence-transition = Gebruiker heeft de meting niet zoals verwacht voltooid.
about-webauthn-ctap2-enroll-feedback-other = Fout bij meting.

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
