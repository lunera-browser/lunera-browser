# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-webauthn-page-title = O WebAuthn
about-webauthn-info-section-title = Informace o zařízení
about-webauthn-info-subsection-title = Informace o autentizátoru
about-webauthn-options-subsection-title = Volby autentizátoru
about-webauthn-pin-section-title = Správa PINu
about-webauthn-credential-management-section-title = Správa přihlašovacích údajů
about-webauthn-pin-required-section-title = Je vyžadován PIN
about-webauthn-confirm-deletion-section-title = Potvrzení smazání
about-webauthn-bio-enrollment-section-title = Biometrické záznamy
about-webauthn-text-connect-device = Připojte prosím bezpečnostní klíč.
about-webauthn-text-select-device = Vyberte požadovaný bezpečnostní klíč tím, že se zařízení dotknete.
about-webauthn-text-non-ctap2-device = Volby nelze spravovat, protože váš bezpečnostní klíč nepodporuje CTAP2.
about-webauthn-text-not-available = Na této platformě není dostupné.
about-webauthn-bio-enrollment-list-subsection-title = Záznamy:
about-webauthn-add-bio-enrollment-section-title = Přidat nový záznam
about-webauthn-results-success = Úspěch!
about-webauthn-results-general-error = Chyba!
about-webauthn-results-pin-invalid-error =
    { $retriesLeft ->
        [0] Chyba: Nesprávný PIN. Zkuste to znovu.
        [one] Chyba: Nesprávný PIN. Zkuste to znovu. Zbývá vám jeden pokus.
        [few] Chyba: Nesprávný PIN. Zkuste to znovu. Zbývají vám { $retriesLeft } pokusy.
       *[other] Chyba: Nesprávný PIN. Zkuste to znovu. Zbývá vám { $retriesLeft } pokusů.
    }
about-webauthn-results-pin-blocked-error = Chyba: Nezbývají žádné pokusy a vaše zařízení bylo zablokováno, protože byl příliš mnohokrát zadán nesprávný PIN. Zařízení je potřeba resetovat.
about-webauthn-results-pin-not-set-error = Chyba: PIN není nastaven. Tato operace vyžaduje ochranu PINem.
about-webauthn-results-pin-too-short-error = Chyba: Zadaný PIN je příliš krátký.
about-webauthn-results-pin-too-long-error = Chyba: Zadaný PIN je příliš dlouhý.
about-webauthn-results-pin-auth-blocked-error = Chyba: Došlo k příliš mnoha neúspěšným pokusům za sebou a ověření PINem bylo dočasně zablokováno. Zařízení je potřeba restartovat odpojením a opětovným připojením.
about-webauthn-results-cancelled-by-user-error = Chyba: Operaci zrušil uživatel.
about-webauthn-new-pin-label = Nový PIN:
about-webauthn-repeat-pin-label = Nový PIN znovu:
about-webauthn-current-pin-label = Současný PIN:
about-webauthn-pin-required-label = Zadejte prosím svůj PIN:
about-webauthn-credential-list-subsection-title = Přihlašovací údaje:
about-webauthn-enrollment-name-label = Název záznamu (volitelné):
about-webauthn-enrollment-list-empty = V zařízení nebyly nalezeny žádné záznamy.
about-webauthn-credential-list-empty = V zařízení nebyly nalezeny žádné přihlašovací údaje.
about-webauthn-confirm-deletion-label = Chystáte se smazat:
about-webauthn-current-set-pin-button = Nastavit PIN
about-webauthn-current-change-pin-button = Změnit PIN
about-webauthn-list-credentials-button = Vypsat přihlašovací údaje
about-webauthn-list-bio-enrollments-button = Vypsat záznamy
about-webauthn-add-bio-enrollment-button = Přidat záznam
about-webauthn-cancel-button = Zrušit
about-webauthn-delete-button = Smazat
about-webauthn-start-enrollment-button = Zahájit záznam
about-webauthn-update-button = Aktualizovat
about-webauthn-auth-option-uv = Ověření uživatele
about-webauthn-auth-option-up = Přítomnost uživatele
about-webauthn-auth-option-clientpin = PIN klienta
about-webauthn-auth-option-rk = Rezidentní klíč
about-webauthn-auth-option-plat = Zařízení platformy
about-webauthn-auth-option-pinuvauthtoken = Oprávnění příkazů (pinUvAuthToken)
about-webauthn-auth-option-nomcgapermissionswithclientpin = Žádná oprávnění MakeCredential / GetAssertion s PINem klienta
about-webauthn-auth-option-largeblobs = Velké objekty blob
about-webauthn-auth-option-ep = Podniková atestace
about-webauthn-auth-option-bioenroll = Biometrický záznam
about-webauthn-auth-option-userverificationmgmtpreview = Prototyp biometrického záznamu (FIDO_2_1_PRE)
about-webauthn-auth-option-uvbioenroll = Oprávnění k biometrickému záznamu
about-webauthn-auth-option-authnrcfg = Konfigurace autentizátoru
about-webauthn-auth-option-uvacfg = Oprávnění ke konfiguraci autentizátoru
about-webauthn-auth-option-credmgmt = Správa přihlašovacích údajů
about-webauthn-auth-option-credentialmgmtpreview = Prototyp správy přihlašovacích údajů
about-webauthn-auth-option-setminpinlength = Nastavení minimální délky PINu
about-webauthn-auth-option-makecreduvnotrqd = MakeCredential bez ověření uživatele
about-webauthn-auth-option-alwaysuv = Vždy vyžadovat ověření uživatele
about-webauthn-auth-option-true = Ano
about-webauthn-auth-option-false = Ne
about-webauthn-auth-option-null = Nepodporováno
about-webauthn-auth-info-vendor-prototype-config-commands = Konfigurační příkazy prototypu dodavatele
about-webauthn-auth-info-remaining-discoverable-credentials = Zbývající zjistitelné přihlašovací údaje
about-webauthn-auth-info-certifications = Certifikace
about-webauthn-auth-info-uv-modality = Způsob ověření uživatele
about-webauthn-auth-info-preferred-platform-uv-attempts = Preferovaný počet pokusů o ověření uživatele platformou
about-webauthn-auth-info-max-rpids-for-set-min-pin-length = Max. počet ID spoléhajících stran pro nastavení minimální délky PINu
about-webauthn-auth-info-max-cred-blob-length = Max. délka objektu blob přihlašovacích údajů
about-webauthn-auth-info-firmware-version = Verze firmwaru
about-webauthn-auth-info-min-pin-length = Minimální délka PINu
about-webauthn-auth-info-force-pin-change = Vynutit změnu PINu
about-webauthn-auth-info-max-ser-large-blob-array = Max. velikost pole velkých objektů blob
about-webauthn-auth-info-algorithms = Algoritmy
about-webauthn-auth-info-transports = Způsoby přenosu
about-webauthn-auth-info-max-credential-id-length = Max. délka ID přihlašovacího údaje
about-webauthn-auth-info-max-credential-count-in-list = Max. počet přihlašovacích údajů v seznamu
about-webauthn-auth-info-pin-protocols = Protokoly PIN
about-webauthn-auth-info-max-msg-size = Max. velikost zprávy
about-webauthn-auth-info-extensions = Rozšíření
about-webauthn-auth-info-versions = Verze
about-webauthn-auth-info-true = Ano
about-webauthn-auth-info-false = Ne
about-webauthn-auth-info-null = Nepodporováno
about-webauthn-samples-still-needed =
    { $repeatCount ->
        [one] Je potřeba ještě { $repeatCount } vzorek.
        [few] Jsou potřeba ještě { $repeatCount } vzorky.
       *[other] Je potřeba ještě { $repeatCount } vzorků.
    }
about-webauthn-ctap2-enroll-feedback-good = Vzorek byl v pořádku.
about-webauthn-ctap2-enroll-feedback-too-high = Vzorek byl příliš vysoko.
about-webauthn-ctap2-enroll-feedback-too-low = Vzorek byl příliš nízko.
about-webauthn-ctap2-enroll-feedback-too-left = Vzorek byl příliš vlevo.
about-webauthn-ctap2-enroll-feedback-too-right = Vzorek byl příliš vpravo.
about-webauthn-ctap2-enroll-feedback-too-fast = Vzorek byl příliš rychlý.
about-webauthn-ctap2-enroll-feedback-too-slow = Vzorek byl příliš pomalý.
about-webauthn-ctap2-enroll-feedback-poor-quality = Vzorek měl špatnou kvalitu.
about-webauthn-ctap2-enroll-feedback-too-skewed = Vzorek byl příliš zkreslený.
about-webauthn-ctap2-enroll-feedback-too-short = Vzorek byl příliš krátký.
about-webauthn-ctap2-enroll-feedback-merge-failure = Vzorek se nepodařilo sloučit.
about-webauthn-ctap2-enroll-feedback-exists = Vzorek již existuje.
about-webauthn-ctap2-enroll-feedback-no-user-activity = Žádná aktivita uživatele.
about-webauthn-ctap2-enroll-feedback-no-user-presence-transition = Uživatel nedokončil snímání očekávaným způsobem.
about-webauthn-ctap2-enroll-feedback-other = Chyba vzorku.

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

## Authenticator info fields
## Info fields correspond to the CTAP2 authenticatorGetInfo field member name and definitions found in https://fidoalliance.org/specs/fido-v2.1-ps-20210615/fido-client-to-authenticator-protocol-v2.1-ps-20210615.html#authenticatorGetInfo

# AAGUID should not be translated.
about-webauthn-auth-info-aaguid = AAGUID

## Bio enrollment sample feedbacks

## Scan (e.g. of fingerprint) was off-center (e.g. too high, too left, etc.).

##
