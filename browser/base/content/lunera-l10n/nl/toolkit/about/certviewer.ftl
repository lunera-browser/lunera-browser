# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certificate-viewer-certificate-section-title = Certificaat
certificate-viewer-error-message = De certificaatinformatie is niet gevonden of het certificaat is beschadigd. Probeer het opnieuw.
certificate-viewer-error-title = Er is iets misgegaan.
certificate-viewer-algorithm = Algoritme
certificate-viewer-certificate-authority = Certificaatautoriteit
certificate-viewer-cipher-suite = Versleutelingssuite
certificate-viewer-common-name = Algemene naam
certificate-viewer-email-address = E-mailadres
certificate-viewer-tab-title = Certificaat voor { $firstCertName }
certificate-viewer-inc-country = Land van vestiging
certificate-viewer-country = Land
certificate-viewer-curve = Curve
certificate-viewer-distribution-point = Distributiepunt
certificate-viewer-dns-name = DNS-naam
certificate-viewer-ip-address = IP-adres
certificate-viewer-other-name = Andere naam
certificate-viewer-key-exchange-group = Sleuteluitwisselingsgroep
certificate-viewer-key-id = Sleutel-ID
certificate-viewer-key-size = Sleutelgrootte
certificate-viewer-inc-locality = Plaats van vestiging
certificate-viewer-locality = Plaats
certificate-viewer-location = Locatie
certificate-viewer-log-name = Naam van logboek
certificate-viewer-logid = Logboek-ID
certificate-viewer-method = Methode
certificate-viewer-name = Naam
certificate-viewer-surname = Achternaam
certificate-viewer-given-name = Voornaam
certificate-viewer-not-after = Niet na
certificate-viewer-not-before = Niet vóór
certificate-viewer-organization = Organisatie
certificate-viewer-organizational-unit = Organisatie-eenheid
certificate-viewer-policy = Beleid
certificate-viewer-public-value = Openbare waarde
certificate-viewer-purposes = Doeleinden
certificate-viewer-qualifier = Kwalificatie
certificate-viewer-qualifiers = Kwalificaties
certificate-viewer-required = Vereist
certificate-viewer-unsupported = &lt;niet ondersteund&gt;
certificate-viewer-inc-state-province = Staat/provincie van vestiging
certificate-viewer-state-province = Staat/provincie
certificate-viewer-serial-number = Serienummer
certificate-viewer-signature-algorithm = Handtekeningalgoritme
certificate-viewer-signature-scheme = Handtekeningschema
certificate-viewer-timestamp = Tijdstempel
certificate-viewer-value = Waarde
certificate-viewer-version = Versie
certificate-viewer-business-category = Bedrijfscategorie
certificate-viewer-subject-name = Naam van onderwerp
certificate-viewer-issuer-name = Naam van uitgever
certificate-viewer-validity = Geldigheid
certificate-viewer-subject-alt-names = Alternatieve namen van onderwerp
certificate-viewer-public-key-info = Info over publieke sleutel
certificate-viewer-miscellaneous = Diversen
certificate-viewer-fingerprints = Vingerafdrukken
certificate-viewer-basic-constraints = Basisbeperkingen
certificate-viewer-key-usages = Sleutelgebruik
certificate-viewer-extended-key-usages = Uitgebreid sleutelgebruik
certificate-viewer-ocsp-stapling = OCSP-stapling
certificate-viewer-subject-key-id = Sleutel-ID van onderwerp
certificate-viewer-authority-key-id = Sleutel-ID van autoriteit
certificate-viewer-authority-info-aia = Autoriteitsinfo (AIA)
certificate-viewer-certificate-policies = Certificaatbeleid
certificate-viewer-embedded-scts = Ingesloten SCT’s
certificate-viewer-crl-endpoints = CRL-eindpunten
certificate-viewer-download = Downloaden
certificate-viewer-boolean =
    { $boolean ->
        [true] Ja
       *[false] Nee
    }
certificate-viewer-download-pem = PEM (certificaat)
    .download = { $fileName }.pem
certificate-viewer-download-pem-chain = PEM (keten)
    .download = { $fileName }-chain.pem
certificate-viewer-critical-extension =
    .title = Deze extensie is als kritiek gemarkeerd, wat betekent dat clients het certificaat moeten weigeren als ze haar niet begrijpen.
certificate-viewer-export = Exporteren
    .download = { $fileName }.pem
certificate-viewer-unknown-group-label = (onbekend)
certificate-viewer-unknown-file-name = certificaat
certificate-viewer-tab-mine = Uw certificaten
certificate-viewer-tab-people = Personen
certificate-viewer-tab-servers = Servers
certificate-viewer-tab-ca = Autoriteiten

### en-US

## Error messages

## Certificate information labels

certificate-viewer-exponent = Exponent
certificate-viewer-id = ID

certificate-viewer-modulus = Modulus

certificate-viewer-protocol = Protocol

certificate-viewer-sha-1 = SHA-1
certificate-viewer-sha-256 = SHA-256

## Variables:
##   $fileName (String) - The file name to save the PEM data in, derived from the common name from the certificate being displayed.

##

## Labels for tabs displayed in stand-alone about:certificate page
