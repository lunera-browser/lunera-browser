# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certmgr-title =
    .title = Administrador de certificados
certmgr-tab-mine =
    .label = Tus certificados
certmgr-tab-remembered =
    .label = Decisiones de autenticación
certmgr-tab-people =
    .label = Personas
certmgr-tab-servers =
    .label = Servidores
certmgr-tab-ca =
    .label = Autoridades
certmgr-mine = Tienes certificados de estas organizaciones que te identifican
certmgr-remembered = Estos certificados se usan para identificarte ante los sitios web
certmgr-people = Tienes certificados guardados que identifican a estas personas
certmgr-server = Estas entradas identifican excepciones de errores de certificados de servidor
certmgr-ca = Tienes certificados guardados que identifican a estas autoridades certificadoras
certmgr-edit-ca-cert2 =
    .title = Editar la configuración de confianza del certificado de CA
    .style = min-width: 48em;
certmgr-edit-cert-edit-trust = Editar la configuración de confianza:
certmgr-edit-cert-trust-ssl =
    .label = Este certificado puede identificar sitios web.
certmgr-edit-cert-trust-email =
    .label = Este certificado puede identificar usuarios de correo.
certmgr-delete-cert2 =
    .title = Eliminar certificado
    .style = min-width: 48em; min-height: 24em;
certmgr-cert-name =
    .label = Nombre del certificado
certmgr-cert-server =
    .label = Servidor
certmgr-token-name =
    .label = Dispositivo de seguridad
certmgr-begins-label =
    .label = Válido desde
certmgr-expires-label =
    .label = Caduca el
certmgr-email =
    .label = Dirección de correo electrónico
certmgr-serial =
    .label = Número de serie
certmgr-fingerprint-sha-256 =
    .label = Huella SHA-256
certmgr-view =
    .label = Ver…
    .accesskey = V
certmgr-edit =
    .label = Editar confianza…
    .accesskey = E
certmgr-export =
    .label = Exportar…
    .accesskey = x
certmgr-delete =
    .label = Eliminar…
    .accesskey = m
certmgr-delete-builtin =
    .label = Eliminar o retirar confianza…
    .accesskey = m
certmgr-backup =
    .label = Copia de seguridad…
    .accesskey = C
certmgr-backup-all =
    .label = Copia de todo…
    .accesskey = t
certmgr-restore =
    .label = Importar…
    .accesskey = I
certmgr-add-exception =
    .label = Añadir excepción…
    .accesskey = A
exception-mgr =
    .title = Añadir excepción de seguridad
exception-mgr-extra-button =
    .label = Confirmar excepción de seguridad
    .accesskey = C
exception-mgr-supplemental-warning = Los bancos, tiendas y otros sitios públicos legítimos no te pedirán que hagas esto.
exception-mgr-cert-location-url =
    .value = Dirección:
exception-mgr-cert-location-download =
    .label = Obtener certificado
    .accesskey = O
exception-mgr-cert-status-view-cert =
    .label = Ver…
    .accesskey = V
exception-mgr-permanent =
    .label = Guardar esta excepción de forma permanente
    .accesskey = p
pk11-bad-password = La contraseña introducida no es correcta.
pkcs12-decode-err = No se ha podido descodificar el archivo. No está en formato PKCS #12, está dañado o la contraseña introducida no es correcta.
pkcs12-unknown-err-restore = No se ha podido restaurar el archivo PKCS #12 por motivos desconocidos.
pkcs12-unknown-err-backup = No se ha podido crear el archivo de copia de seguridad PKCS #12 por motivos desconocidos.
pkcs12-unknown-err = La operación PKCS #12 ha fallado por motivos desconocidos.
pkcs12-info-no-smartcard-backup = No es posible hacer copias de seguridad de certificados de un dispositivo de seguridad físico, como una tarjeta inteligente.
pkcs12-dup-data = El certificado y la clave privada ya existen en el dispositivo de seguridad.
choose-p12-backup-file-dialog = Nombre del archivo de copia de seguridad
file-browse-pkcs12-spec = Archivos PKCS12
choose-p12-restore-file-dialog = Archivo de certificado que importar
file-browse-certificate-spec = Archivos de certificado
import-ca-certs-prompt = Selecciona el archivo que contiene los certificados de CA que quieres importar
import-email-cert-prompt = Selecciona el archivo que contiene el certificado de correo de otra persona que quieres importar
edit-trust-ca = El certificado «{ $certName }» representa a una autoridad certificadora.
delete-user-cert-title =
    .title = Eliminar tus certificados
delete-user-cert-confirm = ¿Seguro que quieres eliminar estos certificados?
delete-user-cert-impact = Si eliminas uno de tus certificados, ya no podrás usarlo para identificarte.
delete-ssl-override-title =
    .title = Eliminar excepción de certificado de servidor
delete-ssl-override-confirm = ¿Seguro que quieres eliminar esta excepción de servidor?
delete-ssl-override-impact = Si eliminas una excepción de servidor, se restablecen las comprobaciones de seguridad habituales para ese servidor y se le exige un certificado válido.
delete-ca-cert-title =
    .title = Eliminar o retirar la confianza en certificados de CA
delete-ca-cert-confirm = Has solicitado eliminar estos certificados de CA. En los certificados integrados se retirará toda la confianza, lo que tiene el mismo efecto. ¿Seguro que quieres eliminarlos o retirarles la confianza?
delete-ca-cert-impact = Si eliminas o retiras la confianza en el certificado de una autoridad certificadora (CA), esta aplicación dejará de confiar en los certificados emitidos por ella.
delete-email-cert-title =
    .title = Eliminar certificados de correo electrónico
delete-email-cert-confirm = ¿Seguro que quieres eliminar los certificados de correo de estas personas?
delete-email-cert-impact = Si eliminas el certificado de correo de una persona, ya no podrás enviarle correo cifrado.
cert-with-serial =
    .value = Certificado con número de serie: { $serialNumber }
send-no-client-certificate = No enviar certificado de cliente
no-cert-stored-for-override = (No guardado)
certificate-not-available = (No disponible)
permanent-override = Permanente
temporary-override = Temporal
add-exception-branded-warning = Estás a punto de anular la forma en que { -brand-short-name } identifica este sitio.
add-exception-invalid-header = Este sitio intenta identificarse con información no válida.
add-exception-domain-mismatch-short = Sitio incorrecto
add-exception-domain-mismatch-long = El certificado pertenece a otro sitio, lo que podría significar que alguien está intentando suplantar a este.
add-exception-expired-short = Información desactualizada
add-exception-expired-long = El certificado no es válido actualmente. Puede haber sido robado o haberse perdido, y alguien podría usarlo para suplantar a este sitio.
add-exception-unverified-or-bad-signature-short = Identidad desconocida
add-exception-unverified-or-bad-signature-long = El certificado no es de confianza porque no se ha comprobado que lo haya emitido una autoridad de confianza con una firma segura.
add-exception-valid-short = Certificado válido
add-exception-valid-long = Este sitio ofrece una identificación válida y verificada. No es necesario añadir una excepción.
add-exception-checking-short = Comprobando información
add-exception-checking-long = Intentando identificar este sitio…
add-exception-no-cert-short = No hay información disponible
add-exception-no-cert-long = No se ha podido obtener el estado de identificación de este sitio.
save-cert-as = Guardar certificado en archivo
cert-format-base64 = Certificado X.509 (PEM)
cert-format-base64-chain = Certificado X.509 con cadena (PEM)
cert-format-der = Certificado X.509 (DER)
cert-format-pkcs7 = Certificado X.509 (PKCS#7)
cert-format-pkcs7-chain = Certificado X.509 con cadena (PKCS#7)
write-file-failure = Error de archivo

### en-US

certmgr-cert-host =
    .label = Host

## PKCS#12 file dialogs

## Import certificate(s) file dialog

## For editing certificates trust

## For Deleting Certificates

## Used to show whether an override is temporary or permanent

## Add Security Exception dialog

## Certificate export "Save as" and error dialogs
