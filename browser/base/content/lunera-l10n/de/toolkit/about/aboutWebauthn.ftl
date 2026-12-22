# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-webauthn-page-title = Über WebAuthn
about-webauthn-info-section-title = Geräteinformationen
about-webauthn-info-subsection-title = Authentifikator-Informationen
about-webauthn-options-subsection-title = Authentifikator-Optionen
about-webauthn-pin-section-title = PIN-Verwaltung
about-webauthn-credential-management-section-title = Zugangsdaten verwalten
about-webauthn-pin-required-section-title = PIN erforderlich
about-webauthn-confirm-deletion-section-title = Löschen bestätigen
about-webauthn-bio-enrollment-section-title = Biometrische Registrierungen
about-webauthn-text-connect-device = Bitte schließen Sie einen Sicherheitsschlüssel an.
about-webauthn-text-select-device = Bitte wählen Sie den gewünschten Sicherheitsschlüssel, indem Sie das Gerät berühren.
about-webauthn-text-non-ctap2-device = Die Optionen können nicht verwaltet werden, da Ihr Sicherheitsschlüssel CTAP2 nicht unterstützt.
about-webauthn-text-not-available = Auf dieser Plattform nicht verfügbar.
about-webauthn-bio-enrollment-list-subsection-title = Registrierungen:
about-webauthn-add-bio-enrollment-section-title = Neue Registrierung hinzufügen
about-webauthn-results-success = Erfolgreich
about-webauthn-results-general-error = Fehler
about-webauthn-results-pin-invalid-error =
    { $retriesLeft ->
        [0] Fehler: Falsche PIN. Versuchen Sie es erneut.
        [one] Fehler: Falsche PIN. Versuchen Sie es erneut. Sie haben noch einen Versuch.
       *[other] Fehler: Falsche PIN. Versuchen Sie es erneut. Sie haben noch { $retriesLeft } Versuche.
    }
about-webauthn-results-pin-blocked-error = Fehler: Es sind keine Versuche mehr übrig und Ihr Gerät wurde gesperrt, da zu oft die falsche PIN eingegeben wurde. Das Gerät muss zurückgesetzt werden.
about-webauthn-results-pin-not-set-error = Fehler: Keine PIN festgelegt. Dieser Vorgang erfordert PIN-Schutz.
about-webauthn-results-pin-too-short-error = Fehler: Die eingegebene PIN ist zu kurz.
about-webauthn-results-pin-too-long-error = Fehler: Die eingegebene PIN ist zu lang.
about-webauthn-results-pin-auth-blocked-error = Fehler: Es gab zu viele fehlgeschlagene Versuche in Folge und die PIN-Authentifizierung wurde vorübergehend gesperrt. Ihr Gerät muss neu gestartet werden (abziehen und wieder einstecken).
about-webauthn-results-cancelled-by-user-error = Fehler: Der Vorgang wurde vom Benutzer abgebrochen.
about-webauthn-new-pin-label = Neue PIN:
about-webauthn-repeat-pin-label = Neue PIN wiederholen:
about-webauthn-current-pin-label = Aktuelle PIN:
about-webauthn-pin-required-label = Bitte geben Sie Ihre PIN ein:
about-webauthn-credential-list-subsection-title = Zugangsdaten:
about-webauthn-enrollment-name-label = Name der Registrierung (optional):
about-webauthn-enrollment-list-empty = Keine Registrierungen auf dem Gerät gefunden.
about-webauthn-credential-list-empty = Keine Zugangsdaten auf dem Gerät gefunden.
about-webauthn-confirm-deletion-label = Folgendes wird gelöscht:
about-webauthn-current-set-pin-button = PIN festlegen
about-webauthn-current-change-pin-button = PIN ändern
about-webauthn-list-credentials-button = Zugangsdaten auflisten
about-webauthn-list-bio-enrollments-button = Registrierungen auflisten
about-webauthn-add-bio-enrollment-button = Registrierung hinzufügen
about-webauthn-cancel-button = Abbrechen
about-webauthn-delete-button = Löschen
about-webauthn-start-enrollment-button = Registrierung starten
about-webauthn-update-button = Aktualisieren
about-webauthn-auth-option-uv = Benutzerverifizierung
about-webauthn-auth-option-up = Benutzeranwesenheit
about-webauthn-auth-option-clientpin = Client-PIN
about-webauthn-auth-option-rk = Residenter Schlüssel
about-webauthn-auth-option-plat = Plattformgerät
about-webauthn-auth-option-pinuvauthtoken = Befehlsberechtigungen (pinUvAuthToken)
about-webauthn-auth-option-nomcgapermissionswithclientpin = Keine MakeCredential-/GetAssertion-Berechtigungen mit Client-PIN
about-webauthn-auth-option-largeblobs = Große Blobs
about-webauthn-auth-option-ep = Unternehmensbescheinigung
about-webauthn-auth-option-bioenroll = Biometrische Registrierung
about-webauthn-auth-option-userverificationmgmtpreview = Prototyp der biometrischen Registrierung (FIDO_2_1_PRE)
about-webauthn-auth-option-uvbioenroll = Berechtigung zur biometrischen Registrierung
about-webauthn-auth-option-authnrcfg = Authentifikator-Konfiguration
about-webauthn-auth-option-uvacfg = Berechtigung zur Authentifikator-Konfiguration
about-webauthn-auth-option-credmgmt = Verwaltung von Zugangsdaten
about-webauthn-auth-option-credentialmgmtpreview = Prototyp der Verwaltung von Zugangsdaten
about-webauthn-auth-option-setminpinlength = PIN-Mindestlänge festlegen
about-webauthn-auth-option-makecreduvnotrqd = MakeCredential ohne Benutzerverifizierung
about-webauthn-auth-option-alwaysuv = Benutzerverifizierung immer verlangen
about-webauthn-auth-option-null = Nicht unterstützt
about-webauthn-auth-info-vendor-prototype-config-commands = Konfigurationsbefehle für Anbieter-Prototypen
about-webauthn-auth-info-remaining-discoverable-credentials = Verbleibende auffindbare Zugangsdaten
about-webauthn-auth-info-certifications = Zertifizierungen
about-webauthn-auth-info-uv-modality = Art der Benutzerverifizierung
about-webauthn-auth-info-preferred-platform-uv-attempts = Bevorzugte Anzahl der Versuche zur Benutzerverifizierung durch die Plattform
about-webauthn-auth-info-max-rpids-for-set-min-pin-length = Maximale Anzahl der Relying-Party-IDs für das Festlegen der PIN-Mindestlänge
about-webauthn-auth-info-max-cred-blob-length = Maximale Länge des Zugangsdaten-Blobs
about-webauthn-auth-info-firmware-version = Firmware-Version
about-webauthn-auth-info-min-pin-length = PIN-Mindestlänge
about-webauthn-auth-info-force-pin-change = PIN-Änderung erzwingen
about-webauthn-auth-info-max-ser-large-blob-array = Maximale Größe des Arrays großer Blobs
about-webauthn-auth-info-algorithms = Algorithmen
about-webauthn-auth-info-transports = Übertragungswege
about-webauthn-auth-info-max-credential-id-length = Maximale Länge der Zugangsdaten-ID
about-webauthn-auth-info-max-credential-count-in-list = Maximale Anzahl der Zugangsdaten in der Liste
about-webauthn-auth-info-pin-protocols = PIN-Protokolle
about-webauthn-auth-info-max-msg-size = Maximale Nachrichtengröße
about-webauthn-auth-info-extensions = Erweiterungen
about-webauthn-auth-info-versions = Versionen
about-webauthn-auth-info-null = Nicht unterstützt
about-webauthn-samples-still-needed =
    { $repeatCount ->
        [one] Noch { $repeatCount } Probe erforderlich.
       *[other] Noch { $repeatCount } Proben erforderlich.
    }
about-webauthn-ctap2-enroll-feedback-good = Die Probe war gut.
about-webauthn-ctap2-enroll-feedback-too-high = Die Probe war zu weit oben.
about-webauthn-ctap2-enroll-feedback-too-low = Die Probe war zu weit unten.
about-webauthn-ctap2-enroll-feedback-too-left = Die Probe war zu weit links.
about-webauthn-ctap2-enroll-feedback-too-right = Die Probe war zu weit rechts.
about-webauthn-ctap2-enroll-feedback-too-fast = Die Probe war zu schnell.
about-webauthn-ctap2-enroll-feedback-too-slow = Die Probe war zu langsam.
about-webauthn-ctap2-enroll-feedback-poor-quality = Die Probe war von schlechter Qualität.
about-webauthn-ctap2-enroll-feedback-too-skewed = Die Probe war zu verzerrt.
about-webauthn-ctap2-enroll-feedback-too-short = Die Probe war zu kurz.
about-webauthn-ctap2-enroll-feedback-merge-failure = Die Proben konnten nicht zusammengeführt werden.
about-webauthn-ctap2-enroll-feedback-exists = Die Probe existiert bereits.
about-webauthn-ctap2-enroll-feedback-no-user-activity = Keine Aktivität des Benutzers.
about-webauthn-ctap2-enroll-feedback-no-user-presence-transition = Der Benutzer hat die Probenahme nicht wie erwartet abgeschlossen.
about-webauthn-ctap2-enroll-feedback-other = Fehler bei der Probe.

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
