# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-webauthn-page-title = Informacje o WebAuthn
about-webauthn-info-section-title = Informacje o urządzeniu
about-webauthn-info-subsection-title = Informacje o uwierzytelniaczu
about-webauthn-options-subsection-title = Opcje uwierzytelniacza
about-webauthn-pin-section-title = Zarządzanie kodem PIN
about-webauthn-credential-management-section-title = Zarządzaj danymi uwierzytelniającymi
about-webauthn-pin-required-section-title = Wymagany PIN
about-webauthn-confirm-deletion-section-title = Potwierdź usunięcie
about-webauthn-bio-enrollment-section-title = Rejestracje biometryczne
about-webauthn-text-connect-device = Podłącz klucz bezpieczeństwa.
about-webauthn-text-select-device = Wybierz klucz bezpieczeństwa, dotykając urządzenia.
about-webauthn-text-non-ctap2-device = Nie można zarządzać opcjami, ponieważ klucz bezpieczeństwa nie obsługuje CTAP2.
about-webauthn-text-not-available = Niedostępne na tej platformie.
about-webauthn-bio-enrollment-list-subsection-title = Rejestracje:
about-webauthn-add-bio-enrollment-section-title = Dodaj nową rejestrację
about-webauthn-results-success = Powodzenie.
about-webauthn-results-general-error = Błąd.
about-webauthn-results-pin-invalid-error =
    { $retriesLeft ->
        [0] Błąd: niepoprawny PIN. Spróbuj ponownie.
        [one] Błąd: niepoprawny PIN. Spróbuj ponownie. Pozostała jedna próba.
        [few] Błąd: niepoprawny PIN. Spróbuj ponownie. Pozostały { $retriesLeft } próby.
       *[many] Błąd: niepoprawny PIN. Spróbuj ponownie. Pozostało { $retriesLeft } prób.
    }
about-webauthn-results-pin-blocked-error = Błąd: nie ma już kolejnych prób i urządzenie zostało zablokowane, ponieważ zbyt wiele razy podano błędny PIN. Urządzenie należy zresetować.
about-webauthn-results-pin-not-set-error = Błąd: nie ustawiono kodu PIN. Ta operacja wymaga ochrony kodem PIN.
about-webauthn-results-pin-too-short-error = Błąd: podany PIN jest za krótki.
about-webauthn-results-pin-too-long-error = Błąd: podany PIN jest za długi.
about-webauthn-results-pin-auth-blocked-error = Błąd: zbyt wiele nieudanych prób z rzędu i uwierzytelnianie kodem PIN zostało tymczasowo zablokowane. Odłącz urządzenie i podłącz je ponownie.
about-webauthn-results-cancelled-by-user-error = Błąd: operacja została anulowana przez użytkownika.
about-webauthn-new-pin-label = Nowy PIN:
about-webauthn-repeat-pin-label = Powtórz nowy PIN:
about-webauthn-current-pin-label = Obecny PIN:
about-webauthn-pin-required-label = Wpisz swój PIN:
about-webauthn-credential-list-subsection-title = Dane uwierzytelniające:
about-webauthn-enrollment-name-label = Nazwa rejestracji (opcjonalnie):
about-webauthn-enrollment-list-empty = Na urządzeniu nie znaleziono rejestracji.
about-webauthn-credential-list-empty = Na urządzeniu nie znaleziono danych uwierzytelniających.
about-webauthn-confirm-deletion-label = Zamierzasz usunąć:
about-webauthn-current-set-pin-button = Ustaw PIN
about-webauthn-current-change-pin-button = Zmień PIN
about-webauthn-list-credentials-button = Wyświetl dane uwierzytelniające
about-webauthn-list-bio-enrollments-button = Wyświetl rejestracje
about-webauthn-add-bio-enrollment-button = Dodaj rejestrację
about-webauthn-cancel-button = Anuluj
about-webauthn-delete-button = Usuń
about-webauthn-start-enrollment-button = Rozpocznij rejestrację
about-webauthn-update-button = Zaktualizuj
about-webauthn-auth-option-uv = Weryfikacja użytkownika
about-webauthn-auth-option-up = Obecność użytkownika
about-webauthn-auth-option-clientpin = PIN klienta
about-webauthn-auth-option-rk = Klucz rezydentny
about-webauthn-auth-option-plat = Urządzenie platformy
about-webauthn-auth-option-pinuvauthtoken = Uprawnienia poleceń (pinUvAuthToken)
about-webauthn-auth-option-nomcgapermissionswithclientpin = Brak uprawnień MakeCredential / GetAssertion z PIN-em klienta
about-webauthn-auth-option-largeblobs = Duże obiekty blob
about-webauthn-auth-option-ep = Poświadczenie dla przedsiębiorstw
about-webauthn-auth-option-bioenroll = Rejestracja biometryczna
about-webauthn-auth-option-userverificationmgmtpreview = Prototyp rejestracji biometrycznej (FIDO_2_1_PRE)
about-webauthn-auth-option-uvbioenroll = Uprawnienie do rejestracji biometrycznej
about-webauthn-auth-option-authnrcfg = Konfiguracja uwierzytelniacza
about-webauthn-auth-option-uvacfg = Uprawnienie do konfiguracji uwierzytelniacza
about-webauthn-auth-option-credmgmt = Zarządzanie danymi uwierzytelniającymi
about-webauthn-auth-option-credentialmgmtpreview = Prototyp zarządzania danymi uwierzytelniającymi
about-webauthn-auth-option-setminpinlength = Ustawianie minimalnej długości kodu PIN
about-webauthn-auth-option-makecreduvnotrqd = MakeCredential bez weryfikacji użytkownika
about-webauthn-auth-option-alwaysuv = Zawsze wymagaj weryfikacji użytkownika
about-webauthn-auth-option-null = Nieobsługiwane
about-webauthn-auth-info-vendor-prototype-config-commands = Prototypowe polecenia konfiguracji dostawcy
about-webauthn-auth-info-remaining-discoverable-credentials = Pozostałe wykrywalne dane uwierzytelniające
about-webauthn-auth-info-certifications = Certyfikacje
about-webauthn-auth-info-uv-modality = Sposób weryfikacji użytkownika
about-webauthn-auth-info-preferred-platform-uv-attempts = Preferowana liczba prób weryfikacji użytkownika przez platformę
about-webauthn-auth-info-max-rpids-for-set-min-pin-length = Maks. liczba identyfikatorów stron ufających przy ustawianiu minimalnej długości PIN-u
about-webauthn-auth-info-max-cred-blob-length = Maks. długość obiektu blob danych uwierzytelniających
about-webauthn-auth-info-firmware-version = Wersja oprogramowania układowego
about-webauthn-auth-info-min-pin-length = Minimalna długość kodu PIN
about-webauthn-auth-info-force-pin-change = Wymuszona zmiana kodu PIN
about-webauthn-auth-info-max-ser-large-blob-array = Maks. rozmiar tablicy dużych obiektów blob
about-webauthn-auth-info-algorithms = Algorytmy
about-webauthn-auth-info-transports = Transporty
about-webauthn-auth-info-max-credential-id-length = Maks. długość identyfikatora danych uwierzytelniających
about-webauthn-auth-info-max-credential-count-in-list = Maks. liczba danych uwierzytelniających na liście
about-webauthn-auth-info-pin-protocols = Protokoły PIN
about-webauthn-auth-info-max-msg-size = Maks. rozmiar wiadomości
about-webauthn-auth-info-extensions = Rozszerzenia
about-webauthn-auth-info-versions = Wersje
about-webauthn-auth-info-null = Nieobsługiwane
about-webauthn-samples-still-needed =
    { $repeatCount ->
        [one] Potrzebna jeszcze { $repeatCount } próbka.
        [few] Potrzebne jeszcze { $repeatCount } próbki.
       *[many] Potrzeba jeszcze { $repeatCount } próbek.
    }
about-webauthn-ctap2-enroll-feedback-good = Próbka była dobra.
about-webauthn-ctap2-enroll-feedback-too-high = Próbka była za wysoko.
about-webauthn-ctap2-enroll-feedback-too-low = Próbka była za nisko.
about-webauthn-ctap2-enroll-feedback-too-left = Próbka była za bardzo z lewej.
about-webauthn-ctap2-enroll-feedback-too-right = Próbka była za bardzo z prawej.
about-webauthn-ctap2-enroll-feedback-too-fast = Próbkę pobrano za szybko.
about-webauthn-ctap2-enroll-feedback-too-slow = Próbkę pobrano za wolno.
about-webauthn-ctap2-enroll-feedback-poor-quality = Próbka była słabej jakości.
about-webauthn-ctap2-enroll-feedback-too-skewed = Próbka była zbyt zniekształcona.
about-webauthn-ctap2-enroll-feedback-too-short = Próbka była za krótka.
about-webauthn-ctap2-enroll-feedback-merge-failure = Nie udało się połączyć próbki.
about-webauthn-ctap2-enroll-feedback-exists = Próbka już istnieje.
about-webauthn-ctap2-enroll-feedback-no-user-activity = Brak aktywności użytkownika.
about-webauthn-ctap2-enroll-feedback-no-user-presence-transition = Użytkownik nie ukończył pobierania próbki zgodnie z oczekiwaniami.
about-webauthn-ctap2-enroll-feedback-other = Błąd próbki.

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
