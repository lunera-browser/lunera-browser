# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

cert-error-intro = { $hostname } usa un certificado de seguridad no válido.
cert-error-mitm-intro = Los sitios web demuestran su identidad mediante certificados, que emiten las autoridades de certificación.
cert-error-mitm-mozilla = { -brand-short-name } cuenta con el respaldo de Mozilla, una organización sin ánimo de lucro que administra un almacén de autoridades de certificación (CA) totalmente abierto. El almacén de CA ayuda a garantizar que las autoridades de certificación sigan las mejores prácticas para la seguridad de los usuarios.
cert-error-mitm-connection = { -brand-short-name } usa el almacén de CA de Mozilla para verificar que una conexión es segura, en lugar de los certificados que proporciona el sistema operativo del usuario. Por tanto, si un antivirus o una red intercepta una conexión con un certificado de seguridad emitido por una CA que no está en el almacén de CA de Mozilla, la conexión se considera no segura.
cert-error-trust-unknown-issuer-intro = Alguien podría estar intentando suplantar el sitio y no deberías continuar.
cert-error-trust-unknown-issuer = Los sitios web demuestran su identidad mediante certificados. { -brand-short-name } no confía en { $hostname } porque el emisor de su certificado es desconocido, el certificado está autofirmado o el servidor no envía los certificados intermedios correctos.
cert-error-trust-cert-invalid = El certificado no es de confianza porque lo ha emitido un certificado de CA no válido.
cert-error-trust-untrusted-issuer = El certificado no es de confianza porque el certificado del emisor no es de confianza.
cert-error-trust-signature-algorithm-disabled = El certificado no es de confianza porque se firmó con un algoritmo de firma que se ha desactivado por no ser seguro.
cert-error-trust-expired-issuer = El certificado no es de confianza porque el certificado del emisor ha caducado.
cert-error-trust-self-signed = El certificado no es de confianza porque está autofirmado.
cert-error-trust-certificate-transparency = { -brand-short-name } no confía en { $hostname } porque no ha podido demostrar que cumple los requisitos públicos de transparencia de certificados.
cert-error-revoked-certificate = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } se ha revocado y ya no es de confianza.
cert-error-bad-signature = { -brand-short-name } ha bloqueado tu visita a este sitio porque la firma del certificado proporcionado para { $hostname } no es válida.
cert-error-key-pinning-failure = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } usa una clave pública distinta de la esperada.
cert-error-bad-der = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } no está codificado correctamente.
cert-error-cert-not-in-name-space = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } no cumple las restricciones de nombres de un certificado que lo emitió.
cert-error-inadequate-cert-type = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } no puede ser usado por un servidor web.
cert-error-path-len-constraint-invalid = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } tiene demasiados certificados intermedios en la ruta hasta el certificado raíz.
cert-error-invalid-key = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } tiene una clave no válida. Lo más probable es que sea demasiado pequeña para ser segura.
cert-error-unknown-critical-extension = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } contiene una extensión crítica no compatible.
cert-error-extension-value-invalid = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } contiene una extensión no válida.
cert-error-untrusted-issuer = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } lo ha emitido una autoridad de certificación que ya no es de confianza.
cert-error-untrusted-cert = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } está marcado como no fiable.
cert-error-invalid-integer-encoding = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } contiene una codificación de un número entero no válida. Las causas habituales son números de serie negativos, módulos RSA negativos y codificaciones más largas de lo necesario.
cert-error-unsupported-keyalg = { -brand-short-name } ha bloqueado tu visita a este sitio porque el certificado proporcionado para { $hostname } tiene un tipo de clave no compatible.
cert-error-issuer-no-longer-trusted = { -brand-short-name } ha bloqueado tu visita a este sitio porque la autoridad de certificación que emitió el certificado proporcionado para { $hostname } ya no es de confianza.
cert-error-signature-algorithm-mismatch = { -brand-short-name } ha bloqueado tu visita a este sitio porque el algoritmo de firma del certificado proporcionado para { $hostname } no coincide con su campo de algoritmo de firma.
cert-error-untrusted-default = El certificado no procede de una fuente de confianza.
cert-error-domain-mismatch = Los sitios web demuestran su identidad mediante certificados. { -brand-short-name } no confía en este sitio porque usa un certificado que no es válido para { $hostname }.
cert-error-domain-mismatch-single = Los sitios web demuestran su identidad mediante certificados. { -brand-short-name } no confía en este sitio porque usa un certificado que no es válido para { $hostname }. El certificado solo es válido para <a data-l10n-name="domain-mismatch-link">{ $alt-name }</a>.
cert-error-domain-mismatch-single-nolink = Los sitios web demuestran su identidad mediante certificados. { -brand-short-name } no confía en este sitio porque usa un certificado que no es válido para { $hostname }. El certificado solo es válido para { $alt-name }.
cert-error-domain-mismatch-multiple = Los sitios web demuestran su identidad mediante certificados. { -brand-short-name } no confía en este sitio porque usa un certificado que no es válido para { $hostname }. El certificado solo es válido para los siguientes nombres: { $subject-alt-names }
cert-error-expired-now = Los sitios web demuestran su identidad mediante certificados, que son válidos durante un periodo determinado. El certificado de { $hostname } caducó el { $not-after-local-time }.
cert-error-not-yet-valid-now = Los sitios web demuestran su identidad mediante certificados, que son válidos durante un periodo determinado. El certificado de { $hostname } no será válido hasta el { $not-before-local-time }.
cert-error-code-prefix = Código de error: { $error }
cert-error-code-prefix-link = Código de error: <a data-l10n-name="error-code-link">{ $error }</a>
cert-error-ssl-connection-error = Se ha producido un error durante una conexión con { $hostname }. { $errorMessage }
cert-error-old-tls-version = Puede que este sitio web no sea compatible con el protocolo TLS 1.2, que es la versión mínima que admite { -brand-short-name }.
cert-error-details-hsts-label = HTTP Strict Transport Security: { $hasHSTS }
cert-error-details-key-pinning-label = HTTP Public Key Pinning: { $hasHPKP }
cert-error-details-cert-chain-label = Cadena de certificados:
csp-xfo-blocked-long-desc = Para proteger tu seguridad, { $hostname } no permite que { -brand-short-name } muestre la página si otro sitio la ha incrustado. Para ver esta página, debes abrirla en una ventana nueva.
connectionFailure-title = No se puede conectar
deniedPortAccess-title = Esta dirección está restringida
dnsNotFound-title = Mmm. Tenemos problemas para encontrar ese sitio.
internet-connection-offline-title = Parece que hay un problema con tu conexión a Internet.
fileNotFound-title = Archivo no encontrado
fileAccessDenied-title = Se ha denegado el acceso al archivo
generic-title = Vaya.
captivePortal-title = Iniciar sesión en la red
malformedURI-title = Mmm. Esa dirección no parece correcta.
netInterrupt-title = Se ha interrumpido la conexión
notCached-title = Documento caducado
netOffline-title = Modo sin conexión
contentEncodingError-title = Error de codificación de contenido
unsafeContentType-title = Tipo de archivo no seguro
netReset-title = Se ha restablecido la conexión
netTimeout-title = Se ha agotado el tiempo de conexión
httpErrorPage-title = Parece que hay un problema con este sitio
serverError-title = Parece que hay un problema con este sitio
unknownProtocolFound-title = No se ha entendido la dirección
proxyConnectFailure-title = El servidor proxy está rechazando las conexiones
proxyResolveFailure-title = No se encuentra el servidor proxy
redirectLoop-title = La página no está redirigiendo correctamente
unknownSocketType-title = Respuesta inesperada del servidor
nssFailure2-title = Ha fallado la conexión segura
csp-xfo-error-title = { -brand-short-name } no puede abrir esta página
corruptedContentErrorv2-title = Error de contenido dañado
sslv3Used-title = No se puede conectar de forma segura
inadequateSecurityError-title = Tu conexión no es segura
blockedByPolicy-title = Página bloqueada
clockSkewError-title = El reloj de tu equipo está mal
networkProtocolError-title = Error de protocolo de red
nssBadCert-title = Advertencia: posible riesgo de seguridad
nssBadCert-sts-title = No se ha conectado: posible problema de seguridad
certerror-mitm-title = Un programa impide que { -brand-short-name } se conecte de forma segura a este sitio
fp-certerror-page-title = Advertencia: riesgo de seguridad
fp-certerror-body-title = Ten cuidado. Algo no va bien.
fp-certerror-why-site-dangerous = ¿Por qué parece peligroso el sitio?
fp-certerror-what-can-you-do = ¿Qué puedes hacer?
fp-certerror-advanced-title = Avanzado
fp-certerror-advanced-button = Avanzado
fp-certerror-hide-advanced-button = Ocultar avanzado
fp-certerror-override-exception-button-2 = Continuar a { $hostname } (arriesgado)
    .accesskey = C
fp-certerror-intro = { -brand-short-name } ha detectado un problema de seguridad potencialmente grave en <strong>{ $hostname }</strong>. Alguien que se haga pasar por el sitio podría intentar robar datos como información de tarjetas de crédito, contraseñas o correos.
fp-certerror-expired-into = { -brand-short-name } ha detectado un problema de seguridad en <strong>{ $hostname }</strong>. El sitio no está bien configurado o el reloj de tu dispositivo tiene una fecha u hora incorrecta.
fp-certerror-transparency-intro = Alguien que se haga pasar por <strong>{ $hostname }</strong> podría intentar robar datos como información de tarjetas de crédito, contraseñas o correos.
fp-certerror-view-certificate-link = Ver el certificado del sitio
fp-certerror-return-to-previous-page-recommended-button-2 = Volver (recomendado)
    .accesskey = V
fp-certerror-revoked-why-dangerous-body = { -brand-short-name } te advierte sobre este sitio porque el certificado proporcionado para { $hostname } se ha revocado y ya no es de confianza.
fp-certerror-revoked-what-can-you-do-body = Probablemente nada, ya que es probable que el problema sea del propio sitio. Puedes preguntar al propietario del sitio web si está trabajando para resolverlo.
fp-certerror-bad-domain-why-dangerous-body = El sitio está configurado para permitir solo conexiones seguras, pero hay un problema con su certificado. Es posible que alguien malintencionado esté intentando suplantarlo. Los sitios usan certificados emitidos por una autoridad de certificación para demostrar que son quienes dicen ser. { -brand-short-name } no confía en este sitio porque su certificado no es válido para { $hostname }. El certificado solo es válido para: { $validHosts }.
fp-certerror-bad-domain-what-can-you-do-body = Probablemente nada, ya que es probable que el problema sea del propio sitio. Los sitios usan certificados emitidos por una autoridad de certificación para demostrar que son quienes dicen ser. Pero si estás en una red corporativa, tu equipo de soporte puede tener más información. Si usas un antivirus, prueba a buscar posibles conflictos o problemas conocidos.
fp-certerror-untrusted-issuer-why-dangerous-body = { -brand-short-name } te advierte sobre este sitio porque el certificado proporcionado para { $hostname } lo ha emitido una autoridad de certificación que ya no es de confianza.
fp-certerror-untrusted-issuer-what-can-you-do-body = Probablemente nada, ya que es probable que el problema sea del propio sitio. Puedes preguntar al propietario del sitio web si está trabajando para resolverlo.
fp-certerror-unknown-issuer-why-dangerous-body = Hay un problema con el certificado del sitio. Es posible que alguien malintencionado esté intentando suplantarlo. Los sitios usan certificados emitidos por una autoridad de certificación para demostrar que son quienes dicen ser. { -brand-short-name } no confía en este sitio porque no podemos saber quién emitió el certificado, está autofirmado o el sitio no envía certificados intermedios de confianza.
fp-certerror-unknown-issuer-what-can-you-do-body = Probablemente nada, ya que es probable que el problema sea del propio sitio. Pero si estás en una red corporativa, tu equipo de soporte puede tener más información. Si usas un antivirus, puede que haya que configurarlo para que funcione con { -brand-short-name }.
fp-certerror-self-signed-why-dangerous-body = Porque hay un problema con el certificado del sitio. Los sitios usan certificados emitidos por una autoridad de certificación para demostrar que son quienes dicen ser. El certificado de este sitio está autofirmado. No lo ha emitido una autoridad de certificación reconocida, así que no confiamos en él de forma predeterminada.
fp-certerror-self-signed-what-can-you-do-body = Poca cosa. Es probable que el problema sea del propio sitio.
fp-certerror-self-signed-important-note = NOTA IMPORTANTE: si estás intentando visitar este sitio en una intranet corporativa, puede que tu personal de informática use certificados autofirmados. Ellos pueden ayudarte a comprobar su autenticidad.
fp-certerror-expired-why-dangerous-body = Los sitios usan certificados emitidos por una autoridad de certificación para demostrar que son quienes dicen ser. { -brand-short-name } no confía en este sitio porque parece que el certificado caducó el { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-not-yet-valid-why-dangerous-body = Los sitios usan certificados emitidos por una autoridad de certificación para demostrar que son quienes dicen ser. { -brand-short-name } no confía en este sitio porque parece que el certificado no será válido hasta el { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-expired-what-can-you-do-body = El reloj de tu dispositivo indica { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Si es correcto, el problema de seguridad probablemente sea del propio sitio. Si es incorrecto, puedes cambiarlo en los ajustes del sistema de tu dispositivo.
fp-cert-error-code = Código de error: { $error }
fp-datetime = { DATETIME($datetime, month: "short", year: "numeric", day: "numeric") } { DATETIME($datetime, timeStyle: "long") }
fp-certerror-transparency-why-dangerous-body = { -brand-short-name } no confía en { $hostname } porque no ha podido demostrar que cumple los requisitos públicos de transparencia de certificados.
fp-certerror-transparency-what-can-you-do-body = Probablemente nada, ya que es probable que el problema sea del propio sitio.
fp-learn-more-about-secure-connection-failures = Más información sobre los fallos de conexión segura
fp-learn-more-about-cert-issues = Más información sobre este tipo de problemas con certificados
fp-learn-more-about-time-related-errors = Más información sobre cómo resolver errores relacionados con la hora
fp-certerror-pkix-not-yet-valid-why-dangerous-body = { -brand-short-name } no confía en este sitio porque parece que el certificado proporcionado no es válido hasta las { DATETIME($date, timeStyle: "short") } del { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-pkix-not-yet-valid-what-can-you-do-body = El reloj de tu dispositivo indica { DATETIME($date, timeStyle: "short") } { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Si es correcto, el problema de seguridad probablemente sea del propio sitio. Si es incorrecto, puedes cambiarlo en los ajustes del sistema de tu dispositivo.
fp-certerror-invalid-cert-why-dangerous = El propietario de { $hostname } no lo ha configurado correctamente y no se puede crear una conexión segura.
fp-certerror-clock-skew-intro = Tu equipo cree que la fecha es { DATETIME($now, dateStyle: "medium") }, lo que impide que { -brand-short-name } se conecte de forma segura. Para visitar <strong>{ $hostname }</strong>, actualiza la fecha, la hora y la zona horaria en los ajustes del sistema y, después, recarga la página.
fp-certerror-clock-skew-what-can-you-do-body = Actualiza la fecha, la hora y la zona horaria en los ajustes del sistema. Tu equipo cree que la fecha es { DATETIME($now, dateStyle: "medium") }.

### en-US

## Variables:
##   $hostname (string) - Hostname of the website with cert error.

## Messages used for certificate error titles

## Felt Privacy V1 Strings

## Variables:
##   $hostname (String) - Hostname of the website to which the user was trying to connect.

##
