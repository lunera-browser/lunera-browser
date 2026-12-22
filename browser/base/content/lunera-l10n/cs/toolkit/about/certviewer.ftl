# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certificate-viewer-certificate-section-title = Certifikát
certificate-viewer-error-message = Informace o certifikátu se nepodařilo najít nebo je certifikát poškozený. Zkuste to prosím znovu.
certificate-viewer-error-title = Něco se pokazilo.
certificate-viewer-algorithm = Algoritmus
certificate-viewer-certificate-authority = Certifikační autorita
certificate-viewer-cipher-suite = Šifrovací sada
certificate-viewer-common-name = Obecný název
certificate-viewer-email-address = E-mailová adresa
certificate-viewer-tab-title = Certifikát pro { $firstCertName }
certificate-viewer-inc-country = Země registrace
certificate-viewer-country = Země
certificate-viewer-curve = Křivka
certificate-viewer-distribution-point = Distribuční bod
certificate-viewer-dns-name = Název DNS
certificate-viewer-ip-address = IP adresa
certificate-viewer-other-name = Jiný název
certificate-viewer-exponent = Exponent
certificate-viewer-key-exchange-group = Skupina pro výměnu klíčů
certificate-viewer-key-id = ID klíče
certificate-viewer-key-size = Velikost klíče
certificate-viewer-inc-locality = Obec registrace
certificate-viewer-locality = Obec
certificate-viewer-location = Umístění
certificate-viewer-log-name = Název protokolu
certificate-viewer-logid = ID protokolu
certificate-viewer-method = Metoda
certificate-viewer-modulus = Modul
certificate-viewer-name = Název
certificate-viewer-surname = Příjmení
certificate-viewer-given-name = Křestní jméno
certificate-viewer-not-after = Neplatný po
certificate-viewer-not-before = Neplatný před
certificate-viewer-organization = Organizace
certificate-viewer-organizational-unit = Organizační jednotka
certificate-viewer-policy = Zásada
certificate-viewer-protocol = Protokol
certificate-viewer-public-value = Veřejná hodnota
certificate-viewer-purposes = Účely
certificate-viewer-qualifier = Kvalifikátor
certificate-viewer-qualifiers = Kvalifikátory
certificate-viewer-required = Vyžadováno
certificate-viewer-unsupported = &lt;nepodporováno&gt;
certificate-viewer-inc-state-province = Stát/kraj registrace
certificate-viewer-state-province = Stát/kraj
certificate-viewer-serial-number = Sériové číslo
certificate-viewer-signature-algorithm = Algoritmus podpisu
certificate-viewer-signature-scheme = Schéma podpisu
certificate-viewer-timestamp = Časové razítko
certificate-viewer-value = Hodnota
certificate-viewer-version = Verze
certificate-viewer-business-category = Obchodní kategorie
certificate-viewer-subject-name = Název subjektu
certificate-viewer-issuer-name = Název vydavatele
certificate-viewer-validity = Platnost
certificate-viewer-subject-alt-names = Alternativní názvy subjektu
certificate-viewer-public-key-info = Informace o veřejném klíči
certificate-viewer-miscellaneous = Různé
certificate-viewer-fingerprints = Otisky
certificate-viewer-basic-constraints = Základní omezení
certificate-viewer-key-usages = Použití klíče
certificate-viewer-extended-key-usages = Rozšířená použití klíče
certificate-viewer-ocsp-stapling = OCSP stapling
certificate-viewer-subject-key-id = ID klíče subjektu
certificate-viewer-authority-key-id = ID klíče autority
certificate-viewer-authority-info-aia = Informace o autoritě (AIA)
certificate-viewer-certificate-policies = Zásady certifikátu
certificate-viewer-embedded-scts = Vložené SCT
certificate-viewer-crl-endpoints = Koncové body CRL
certificate-viewer-download = Stáhnout
certificate-viewer-boolean =
    { $boolean ->
        [true] Ano
       *[false] Ne
    }
certificate-viewer-download-pem = PEM (certifikát)
    .download = { $fileName }.pem
certificate-viewer-download-pem-chain = PEM (řetězec)
    .download = { $fileName }-chain.pem
certificate-viewer-critical-extension =
    .title = Toto rozšíření je označeno jako kritické, takže klienti musí certifikát odmítnout, pokud mu nerozumí.
certificate-viewer-export = Exportovat
    .download = { $fileName }.pem
certificate-viewer-unknown-group-label = (neznámé)
certificate-viewer-unknown-file-name = certifikat
certificate-viewer-tab-mine = Vaše certifikáty
certificate-viewer-tab-people = Lidé
certificate-viewer-tab-servers = Servery
certificate-viewer-tab-ca = Autority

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
