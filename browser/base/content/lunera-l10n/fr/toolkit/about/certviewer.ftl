# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certificate-viewer-certificate-section-title = Certificat
certificate-viewer-error-message = Impossible de trouver les informations du certificat, ou le certificat est endommagé. Veuillez réessayer.
certificate-viewer-error-title = Un problème est survenu.
certificate-viewer-algorithm = Algorithme
certificate-viewer-certificate-authority = Autorité de certification
certificate-viewer-cipher-suite = Suite de chiffrement
certificate-viewer-common-name = Nom commun
certificate-viewer-email-address = Adresse e-mail
certificate-viewer-tab-title = Certificat pour { $firstCertName }
certificate-viewer-inc-country = Pays d’immatriculation
certificate-viewer-country = Pays
certificate-viewer-curve = Courbe
certificate-viewer-distribution-point = Point de distribution
certificate-viewer-dns-name = Nom DNS
certificate-viewer-ip-address = Adresse IP
certificate-viewer-other-name = Autre nom
certificate-viewer-exponent = Exposant
certificate-viewer-key-exchange-group = Groupe d’échange de clés
certificate-viewer-key-id = ID de la clé
certificate-viewer-key-size = Taille de la clé
certificate-viewer-inc-locality = Localité d’immatriculation
certificate-viewer-locality = Localité
certificate-viewer-location = Emplacement
certificate-viewer-log-name = Nom du journal
certificate-viewer-logid = ID du journal
certificate-viewer-method = Méthode
certificate-viewer-modulus = Module
certificate-viewer-name = Nom
certificate-viewer-surname = Nom de famille
certificate-viewer-given-name = Prénom
certificate-viewer-not-after = Pas après
certificate-viewer-not-before = Pas avant
certificate-viewer-organization = Organisation
certificate-viewer-organizational-unit = Unité organisationnelle
certificate-viewer-policy = Stratégie
certificate-viewer-protocol = Protocole
certificate-viewer-public-value = Valeur publique
certificate-viewer-purposes = Finalités
certificate-viewer-qualifier = Qualificateur
certificate-viewer-qualifiers = Qualificateurs
certificate-viewer-required = Obligatoire
certificate-viewer-unsupported = &lt;non pris en charge&gt;
certificate-viewer-inc-state-province = État/province d’immatriculation
certificate-viewer-state-province = État/province
certificate-viewer-serial-number = Numéro de série
certificate-viewer-signature-algorithm = Algorithme de signature
certificate-viewer-signature-scheme = Schéma de signature
certificate-viewer-timestamp = Horodatage
certificate-viewer-value = Valeur
certificate-viewer-business-category = Catégorie d’activité
certificate-viewer-subject-name = Nom du sujet
certificate-viewer-issuer-name = Nom de l’émetteur
certificate-viewer-validity = Validité
certificate-viewer-subject-alt-names = Autres noms du sujet
certificate-viewer-public-key-info = Informations sur la clé publique
certificate-viewer-miscellaneous = Divers
certificate-viewer-fingerprints = Empreintes numériques
certificate-viewer-basic-constraints = Contraintes de base
certificate-viewer-key-usages = Utilisations de la clé
certificate-viewer-extended-key-usages = Utilisations étendues de la clé
certificate-viewer-ocsp-stapling = Agrafage OCSP
certificate-viewer-subject-key-id = ID de clé du sujet
certificate-viewer-authority-key-id = ID de clé de l’autorité
certificate-viewer-authority-info-aia = Informations sur l’autorité (AIA)
certificate-viewer-certificate-policies = Stratégies de certificat
certificate-viewer-embedded-scts = SCT intégrés
certificate-viewer-crl-endpoints = Points de terminaison CRL
certificate-viewer-download = Télécharger
certificate-viewer-boolean =
    { $boolean ->
        [true] Oui
       *[false] Non
    }
certificate-viewer-download-pem = PEM (certificat)
    .download = { $fileName }.pem
certificate-viewer-download-pem-chain = PEM (chaîne)
    .download = { $fileName }-chain.pem
certificate-viewer-critical-extension =
    .title = Cette extension a été marquée comme critique : les clients doivent rejeter le certificat s’ils ne la comprennent pas.
certificate-viewer-export = Exporter
    .download = { $fileName }.pem
certificate-viewer-unknown-group-label = (inconnu)
certificate-viewer-unknown-file-name = certificat
certificate-viewer-tab-mine = Vos certificats
certificate-viewer-tab-people = Personnes
certificate-viewer-tab-servers = Serveurs
certificate-viewer-tab-ca = Autorités

### en-US

## Error messages

## Certificate information labels

certificate-viewer-id = ID

certificate-viewer-sha-1 = SHA-1
certificate-viewer-sha-256 = SHA-256

certificate-viewer-version = Version

## Variables:
##   $fileName (String) - The file name to save the PEM data in, derived from the common name from the certificate being displayed.

##

## Labels for tabs displayed in stand-alone about:certificate page
