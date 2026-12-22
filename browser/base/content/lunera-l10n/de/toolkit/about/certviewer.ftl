# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certificate-viewer-certificate-section-title = Zertifikat
certificate-viewer-error-message = Die Zertifikatinformationen wurden nicht gefunden oder das Zertifikat ist beschädigt. Bitte versuchen Sie es erneut.
certificate-viewer-error-title = Etwas ist schiefgegangen.
certificate-viewer-algorithm = Algorithmus
certificate-viewer-certificate-authority = Zertifizierungsstelle
certificate-viewer-cipher-suite = Cipher-Suite
certificate-viewer-common-name = Allgemeiner Name
certificate-viewer-email-address = E-Mail-Adresse
certificate-viewer-tab-title = Zertifikat für { $firstCertName }
certificate-viewer-inc-country = Land der Eintragung
certificate-viewer-country = Land
certificate-viewer-curve = Kurve
certificate-viewer-distribution-point = Verteilungspunkt
certificate-viewer-dns-name = DNS-Name
certificate-viewer-ip-address = IP-Adresse
certificate-viewer-other-name = Anderer Name
certificate-viewer-key-exchange-group = Schlüsselaustauschgruppe
certificate-viewer-key-id = Schlüssel-ID
certificate-viewer-key-size = Schlüssellänge
certificate-viewer-inc-locality = Ort der Eintragung
certificate-viewer-locality = Ort
certificate-viewer-location = Adresse
certificate-viewer-log-name = Name des Protokolls
certificate-viewer-logid = Protokoll-ID
certificate-viewer-method = Methode
certificate-viewer-surname = Nachname
certificate-viewer-given-name = Vorname
certificate-viewer-not-after = Ende
certificate-viewer-not-before = Beginn
certificate-viewer-organization = Organisation
certificate-viewer-organizational-unit = Organisationseinheit
certificate-viewer-policy = Richtlinie
certificate-viewer-protocol = Protokoll
certificate-viewer-public-value = Öffentlicher Wert
certificate-viewer-purposes = Verwendungszwecke
certificate-viewer-qualifier = Kennzeichner
certificate-viewer-qualifiers = Kennzeichner
certificate-viewer-required = Erforderlich
certificate-viewer-unsupported = &lt;nicht unterstützt&gt;
certificate-viewer-inc-state-province = Bundesland/Provinz der Eintragung
certificate-viewer-state-province = Bundesland/Provinz
certificate-viewer-serial-number = Seriennummer
certificate-viewer-signature-algorithm = Signaturalgorithmus
certificate-viewer-signature-scheme = Signaturschema
certificate-viewer-timestamp = Zeitstempel
certificate-viewer-value = Wert
certificate-viewer-business-category = Unternehmensform
certificate-viewer-subject-name = Inhabername
certificate-viewer-issuer-name = Ausstellername
certificate-viewer-validity = Gültigkeit
certificate-viewer-subject-alt-names = Alternative Inhaberbezeichnungen
certificate-viewer-public-key-info = Informationen zum öffentlichen Schlüssel
certificate-viewer-miscellaneous = Verschiedenes
certificate-viewer-fingerprints = Fingerabdrücke
certificate-viewer-basic-constraints = Basiseinschränkungen
certificate-viewer-key-usages = Schlüsselverwendung
certificate-viewer-extended-key-usages = Erweiterte Schlüsselverwendung
certificate-viewer-ocsp-stapling = OCSP-Stapling
certificate-viewer-subject-key-id = Schlüssel-ID des Inhabers
certificate-viewer-authority-key-id = Schlüssel-ID der Zertifizierungsstelle
certificate-viewer-authority-info-aia = Informationen zur Zertifizierungsstelle (AIA)
certificate-viewer-certificate-policies = Zertifikatrichtlinien
certificate-viewer-embedded-scts = Eingebettete SCTs
certificate-viewer-crl-endpoints = CRL-Endpunkte
certificate-viewer-download = Herunterladen
certificate-viewer-boolean =
    { $boolean ->
        [true] Ja
       *[false] Nein
    }
certificate-viewer-download-pem = PEM (Zertifikat)
    .download = { $fileName }.pem
certificate-viewer-download-pem-chain = PEM (Zertifikatskette)
    .download = { $fileName }-chain.pem
certificate-viewer-critical-extension =
    .title = Diese Erweiterung wurde als kritisch markiert. Clients müssen das Zertifikat daher ablehnen, wenn sie die Erweiterung nicht verstehen.
certificate-viewer-export = Exportieren
    .download = { $fileName }.pem
certificate-viewer-unknown-group-label = (unbekannt)
certificate-viewer-unknown-file-name = zertifikat
certificate-viewer-tab-mine = Ihre Zertifikate
certificate-viewer-tab-people = Personen
certificate-viewer-tab-servers = Server
certificate-viewer-tab-ca = Zertifizierungsstellen

### en-US

## Error messages

## Certificate information labels

certificate-viewer-exponent = Exponent
certificate-viewer-id = ID

certificate-viewer-modulus = Modulus
certificate-viewer-name = Name

certificate-viewer-sha-1 = SHA-1
certificate-viewer-sha-256 = SHA-256

certificate-viewer-version = Version

## Variables:
##   $fileName (String) - The file name to save the PEM data in, derived from the common name from the certificate being displayed.

##

## Labels for tabs displayed in stand-alone about:certificate page
