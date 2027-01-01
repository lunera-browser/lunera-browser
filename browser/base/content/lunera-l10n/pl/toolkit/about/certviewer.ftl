# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certificate-viewer-certificate-section-title = Certyfikat
certificate-viewer-error-message = Nie udało się odnaleźć informacji o certyfikacie lub certyfikat jest uszkodzony. Spróbuj ponownie.
certificate-viewer-error-title = Coś się nie powiodło.
certificate-viewer-algorithm = Algorytm
certificate-viewer-certificate-authority = Organ certyfikacji
certificate-viewer-cipher-suite = Zestaw szyfrów
certificate-viewer-common-name = Nazwa pospolita
certificate-viewer-email-address = Adres e-mail
certificate-viewer-tab-title = Certyfikat dla { $firstCertName }
certificate-viewer-inc-country = Kraj rejestracji
certificate-viewer-country = Kraj
certificate-viewer-curve = Krzywa
certificate-viewer-distribution-point = Punkt dystrybucji
certificate-viewer-dns-name = Nazwa DNS
certificate-viewer-ip-address = Adres IP
certificate-viewer-other-name = Inna nazwa
certificate-viewer-exponent = Wykładnik
certificate-viewer-key-exchange-group = Grupa wymiany kluczy
certificate-viewer-key-id = Identyfikator klucza
certificate-viewer-key-size = Rozmiar klucza
certificate-viewer-inc-locality = Miejscowość rejestracji
certificate-viewer-locality = Miejscowość
certificate-viewer-location = Położenie
certificate-viewer-log-name = Nazwa dziennika
certificate-viewer-logid = Identyfikator dziennika
certificate-viewer-method = Metoda
certificate-viewer-modulus = Moduł
certificate-viewer-name = Nazwa
certificate-viewer-surname = Nazwisko
certificate-viewer-given-name = Imię
certificate-viewer-not-after = Nieważny po
certificate-viewer-not-before = Nieważny przed
certificate-viewer-organization = Organizacja
certificate-viewer-organizational-unit = Jednostka organizacyjna
certificate-viewer-policy = Zasada
certificate-viewer-protocol = Protokół
certificate-viewer-public-value = Wartość publiczna
certificate-viewer-purposes = Przeznaczenia
certificate-viewer-qualifier = Kwalifikator
certificate-viewer-qualifiers = Kwalifikatory
certificate-viewer-required = Wymagane
certificate-viewer-unsupported = &lt;nieobsługiwane&gt;
certificate-viewer-inc-state-province = Województwo/stan rejestracji
certificate-viewer-state-province = Województwo/stan
certificate-viewer-serial-number = Numer seryjny
certificate-viewer-signature-algorithm = Algorytm podpisu
certificate-viewer-signature-scheme = Schemat podpisu
certificate-viewer-timestamp = Znacznik czasu
certificate-viewer-value = Wartość
certificate-viewer-version = Wersja
certificate-viewer-business-category = Kategoria działalności
certificate-viewer-subject-name = Nazwa podmiotu
certificate-viewer-issuer-name = Nazwa wystawcy
certificate-viewer-validity = Ważność
certificate-viewer-subject-alt-names = Alternatywne nazwy podmiotu
certificate-viewer-public-key-info = Informacje o kluczu publicznym
certificate-viewer-miscellaneous = Różne
certificate-viewer-fingerprints = Odciski
certificate-viewer-basic-constraints = Podstawowe ograniczenia
certificate-viewer-key-usages = Użycia klucza
certificate-viewer-extended-key-usages = Rozszerzone użycia klucza
certificate-viewer-ocsp-stapling = Zszywanie OCSP
certificate-viewer-subject-key-id = Identyfikator klucza podmiotu
certificate-viewer-authority-key-id = Identyfikator klucza organu
certificate-viewer-authority-info-aia = Informacje o organie (AIA)
certificate-viewer-certificate-policies = Zasady certyfikatu
certificate-viewer-embedded-scts = Osadzone SCT
certificate-viewer-crl-endpoints = Punkty końcowe CRL
certificate-viewer-download = Pobierz
certificate-viewer-boolean =
    { $boolean ->
        [true] Tak
       *[false] Nie
    }
certificate-viewer-download-pem = PEM (certyfikat)
    .download = { $fileName }.pem
certificate-viewer-download-pem-chain = PEM (łańcuch)
    .download = { $fileName }-chain.pem
certificate-viewer-critical-extension =
    .title = To rozszerzenie oznaczono jako krytyczne, co oznacza, że klienci muszą odrzucić certyfikat, jeśli go nie rozumieją.
certificate-viewer-export = Eksportuj
    .download = { $fileName }.pem
certificate-viewer-unknown-group-label = (nieznane)
certificate-viewer-unknown-file-name = certyfikat
certificate-viewer-tab-mine = Twoje certyfikaty
certificate-viewer-tab-people = Osoby
certificate-viewer-tab-servers = Serwery
certificate-viewer-tab-ca = Organy certyfikacji

### en-US

## Error messages

## Certificate information labels

certificate-viewer-id = ID

certificate-viewer-sha-1 = SHA-1
certificate-viewer-sha-256 = SHA-256

## Variables:
##   $fileName (String) - The file name to save the PEM data in, derived from the common name from the certificate being displayed.

##

## Labels for tabs displayed in stand-alone about:certificate page
