# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

password-quality-meter = Medidor de calidad de la contraseña
change-device-password-window =
    .title = Cambiar contraseña
change-password-token = Dispositivo de seguridad: { $tokenName }
change-password-old = Contraseña actual:
change-password-new = Contraseña nueva:
change-password-reenter = Contraseña nueva (repetir):
pippki-failed-pw-change = No se ha podido cambiar la contraseña.
pippki-incorrect-pw = No has introducido correctamente la contraseña actual. Inténtalo de nuevo.
pippki-pw-change-ok = La contraseña se ha cambiado correctamente.
pippki-pw-empty-warning = Tus contraseñas guardadas y claves privadas no estarán protegidas.
pippki-pw-erased-ok = Has eliminado tu contraseña. { pippki-pw-empty-warning }
pippki-pw-not-wanted = Advertencia: has decidido no usar una contraseña. { pippki-pw-empty-warning }
pippki-pw-change2empty-in-fips-mode = Estás en modo FIPS. FIPS requiere una contraseña que no esté vacía.
reset-primary-password-window2 =
    .title = Restablecer contraseña maestra
    .style = min-width: 40em
reset-password-button-label =
    .label = Restablecer
reset-primary-password-text = Si restableces la contraseña maestra, se olvidarán todas tus contraseñas web y de correo guardadas, tus certificados personales y tus claves privadas. ¿Seguro que quieres restablecer la contraseña maestra?
pippki-reset-password-confirmation-title = Restablecer contraseña maestra
pippki-reset-password-confirmation-message = Se ha restablecido tu contraseña maestra.
download-cert-window2 =
    .title = Descargando certificado
    .style = min-width: 46em
download-cert-message = Se te ha pedido que confíes en una nueva autoridad certificadora (CA).
download-cert-trust-ssl =
    .label = Confiar en esta CA para identificar sitios web.
download-cert-trust-email =
    .label = Confiar en esta CA para identificar usuarios de correo.
download-cert-message-desc = Antes de confiar en esta CA para cualquier fin, debes examinar su certificado y su política y procedimientos (si están disponibles).
download-cert-view-cert =
    .label = Ver
download-cert-view-text = Examinar certificado de la CA
client-auth-window =
    .title = Solicitud de identificación de usuario
client-auth-send-no-certificate =
    .label = No enviar ningún certificado
client-auth-site-identification = «{ $hostname }» ha solicitado que te identifiques con un certificado:
client-auth-cert-details = Detalles del certificado seleccionado:
client-auth-cert-details-issued-to = Emitido para: { $issuedTo }
client-auth-cert-details-serial-number = Número de serie: { $serialNumber }
client-auth-cert-details-validity-period = Válido desde { $notBefore } hasta { $notAfter }
client-auth-cert-details-key-usages = Usos de la clave: { $keyUsages }
client-auth-cert-details-email-addresses = Direcciones de correo: { $emailAddresses }
client-auth-cert-details-issued-by = Emitido por: { $issuedBy }
client-auth-cert-details-stored-on = Guardado en: { $storedOn }
client-auth-cert-remember-label = Recordar esta decisión:
client-auth-cert-remember-never =
    .label = Una vez
client-auth-cert-remember-always =
    .label = Permanentemente
client-auth-cert-remember-temporarily =
    .label = Durante esta sesión
set-password-window =
    .title = Elige una contraseña para la copia de seguridad del certificado
set-password-message = La contraseña que definas aquí protege el archivo de copia de seguridad del certificado que vas a crear. Debes definirla para continuar con la copia.
set-password-backup-pw =
    .value = Contraseña de la copia de seguridad:
set-password-repeat-backup-pw =
    .value = Contraseña de la copia de seguridad (repetir):
set-password-reminder = Importante: si olvidas la contraseña de la copia de seguridad, no podrás restaurar la copia más adelante. Anótala en un lugar seguro.
protected-auth-window =
    .title = Autenticación protegida
protected-auth-prompt = Autentícate en el dispositivo de seguridad ({ $tokenName }). La forma de hacerlo depende del dispositivo (por ejemplo, con un lector de huellas o introduciendo un código en un teclado).

### en-US

## Change Password dialog

## Reset Primary Password dialog

## Downloading cert dialog

## Client Authentication Ask dialog

## Set password (p12) dialog

## Protected authentication dialog
