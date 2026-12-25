# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certificate-viewer-certificate-section-title = Certificado
certificate-viewer-error-message = No se ha podido encontrar la información del certificado o el certificado está dañado. Inténtelo de nuevo.
certificate-viewer-error-title = Algo ha fallado.
certificate-viewer-algorithm = Algoritmo
certificate-viewer-certificate-authority = Autoridad de certificación
certificate-viewer-cipher-suite = Conjunto de cifrado
certificate-viewer-common-name = Nombre común
certificate-viewer-email-address = Dirección de correo
certificate-viewer-tab-title = Certificado de { $firstCertName }
certificate-viewer-inc-country = País de constitución
certificate-viewer-country = País
certificate-viewer-curve = Curva
certificate-viewer-distribution-point = Punto de distribución
certificate-viewer-dns-name = Nombre DNS
certificate-viewer-ip-address = Dirección IP
certificate-viewer-other-name = Otro nombre
certificate-viewer-exponent = Exponente
certificate-viewer-key-exchange-group = Grupo de intercambio de claves
certificate-viewer-key-id = ID de clave
certificate-viewer-key-size = Tamaño de clave
certificate-viewer-inc-locality = Localidad de constitución
certificate-viewer-locality = Localidad
certificate-viewer-location = Ubicación
certificate-viewer-log-name = Nombre del registro
certificate-viewer-logid = ID del registro
certificate-viewer-method = Método
certificate-viewer-modulus = Módulo
certificate-viewer-name = Nombre
certificate-viewer-surname = Apellidos
certificate-viewer-given-name = Nombre de pila
certificate-viewer-not-after = No posterior a
certificate-viewer-not-before = No anterior a
certificate-viewer-organization = Organización
certificate-viewer-organizational-unit = Unidad organizativa
certificate-viewer-policy = Directiva
certificate-viewer-protocol = Protocolo
certificate-viewer-public-value = Valor público
certificate-viewer-purposes = Finalidades
certificate-viewer-qualifier = Calificador
certificate-viewer-qualifiers = Calificadores
certificate-viewer-required = Obligatorio
certificate-viewer-unsupported = &lt;no compatible&gt;
certificate-viewer-inc-state-province = Estado/provincia de constitución
certificate-viewer-state-province = Estado/provincia
certificate-viewer-serial-number = Número de serie
certificate-viewer-signature-algorithm = Algoritmo de firma
certificate-viewer-signature-scheme = Esquema de firma
certificate-viewer-timestamp = Marca de tiempo
certificate-viewer-value = Valor
certificate-viewer-version = Versión
certificate-viewer-business-category = Categoría comercial
certificate-viewer-subject-name = Nombre del sujeto
certificate-viewer-issuer-name = Nombre del emisor
certificate-viewer-validity = Validez
certificate-viewer-subject-alt-names = Nombres alternativos del sujeto
certificate-viewer-public-key-info = Información de clave pública
certificate-viewer-miscellaneous = Varios
certificate-viewer-fingerprints = Huellas digitales
certificate-viewer-basic-constraints = Restricciones básicas
certificate-viewer-key-usages = Usos de la clave
certificate-viewer-extended-key-usages = Usos extendidos de la clave
certificate-viewer-ocsp-stapling = Grapado OCSP
certificate-viewer-subject-key-id = ID de clave del sujeto
certificate-viewer-authority-key-id = ID de clave de la autoridad
certificate-viewer-authority-info-aia = Información de la autoridad (AIA)
certificate-viewer-certificate-policies = Directivas de certificado
certificate-viewer-embedded-scts = SCT incrustados
certificate-viewer-crl-endpoints = Puntos de distribución CRL
certificate-viewer-download = Descargar
certificate-viewer-boolean =
    { $boolean ->
        [true] Sí
       *[false] No
    }
certificate-viewer-download-pem = PEM (certificado)
    .download = { $fileName }.pem
certificate-viewer-download-pem-chain = PEM (cadena)
    .download = { $fileName }-chain.pem
certificate-viewer-critical-extension =
    .title = Esta extensión se ha marcado como crítica, lo que significa que los clientes deben rechazar el certificado si no la entienden.
certificate-viewer-export = Exportar
    .download = { $fileName }.pem
certificate-viewer-unknown-group-label = (desconocido)
certificate-viewer-unknown-file-name = certificado
certificate-viewer-tab-mine = Sus certificados
certificate-viewer-tab-people = Personas
certificate-viewer-tab-servers = Servidores
certificate-viewer-tab-ca = Autoridades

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
