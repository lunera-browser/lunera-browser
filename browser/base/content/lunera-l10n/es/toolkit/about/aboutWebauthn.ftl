# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-webauthn-page-title = Acerca de WebAuthn
about-webauthn-info-section-title = Información del dispositivo
about-webauthn-info-subsection-title = Información del autenticador
about-webauthn-options-subsection-title = Opciones del autenticador
about-webauthn-pin-section-title = Gestión del PIN
about-webauthn-credential-management-section-title = Gestionar credenciales
about-webauthn-pin-required-section-title = Se requiere PIN
about-webauthn-confirm-deletion-section-title = Confirmar eliminación
about-webauthn-bio-enrollment-section-title = Registros biométricos
about-webauthn-text-connect-device = Conecta una llave de seguridad.
about-webauthn-text-select-device = Toca el dispositivo de la llave de seguridad que quieras seleccionar.
about-webauthn-text-non-ctap2-device = No se pueden gestionar las opciones porque tu llave de seguridad no admite CTAP2.
about-webauthn-text-not-available = No disponible en esta plataforma.
about-webauthn-bio-enrollment-list-subsection-title = Registros:
about-webauthn-add-bio-enrollment-section-title = Añadir nuevo registro
about-webauthn-results-success = Correcto.
about-webauthn-results-general-error = Error.
about-webauthn-results-pin-invalid-error =
    { $retriesLeft ->
        [0] Error: PIN incorrecto. Inténtalo de nuevo.
        [one] Error: PIN incorrecto. Inténtalo de nuevo. Te queda un intento.
       *[other] Error: PIN incorrecto. Inténtalo de nuevo. Te quedan { $retriesLeft } intentos.
    }
about-webauthn-results-pin-blocked-error = Error: no quedan intentos y el dispositivo se ha bloqueado porque se introdujo un PIN erróneo demasiadas veces. Es necesario restablecer el dispositivo.
about-webauthn-results-pin-not-set-error = Error: PIN no establecido. Esta operación requiere protección con PIN.
about-webauthn-results-pin-too-short-error = Error: el PIN indicado es demasiado corto.
about-webauthn-results-pin-too-long-error = Error: el PIN indicado es demasiado largo.
about-webauthn-results-pin-auth-blocked-error = Error: ha habido demasiados intentos fallidos seguidos y la autenticación con PIN se ha bloqueado temporalmente. Debes reiniciar el dispositivo (desconéctalo y vuelve a conectarlo).
about-webauthn-results-cancelled-by-user-error = Error: el usuario ha cancelado la operación.
about-webauthn-new-pin-label = PIN nuevo:
about-webauthn-repeat-pin-label = Repite el PIN nuevo:
about-webauthn-current-pin-label = PIN actual:
about-webauthn-pin-required-label = Introduce tu PIN:
about-webauthn-credential-list-subsection-title = Credenciales:
about-webauthn-enrollment-name-label = Nombre del registro (opcional):
about-webauthn-enrollment-list-empty = No se han encontrado registros en el dispositivo.
about-webauthn-credential-list-empty = No se han encontrado credenciales en el dispositivo.
about-webauthn-confirm-deletion-label = Estás a punto de eliminar:
about-webauthn-current-set-pin-button = Establecer PIN
about-webauthn-current-change-pin-button = Cambiar PIN
about-webauthn-list-credentials-button = Mostrar credenciales
about-webauthn-list-bio-enrollments-button = Mostrar registros
about-webauthn-add-bio-enrollment-button = Añadir registro
about-webauthn-cancel-button = Cancelar
about-webauthn-send-pin-button = Aceptar
about-webauthn-delete-button = Eliminar
about-webauthn-start-enrollment-button = Iniciar registro
about-webauthn-update-button = Actualizar
about-webauthn-auth-option-uv = Verificación del usuario
about-webauthn-auth-option-up = Presencia del usuario
about-webauthn-auth-option-clientpin = PIN de cliente
about-webauthn-auth-option-rk = Clave residente
about-webauthn-auth-option-plat = Dispositivo de plataforma
about-webauthn-auth-option-pinuvauthtoken = Permisos de órdenes (pinUvAuthToken)
about-webauthn-auth-option-nomcgapermissionswithclientpin = Sin permisos MakeCredential / GetAssertion con PIN de cliente
about-webauthn-auth-option-largeblobs = Blobs grandes
about-webauthn-auth-option-ep = Atestación empresarial
about-webauthn-auth-option-bioenroll = Registro biométrico
about-webauthn-auth-option-userverificationmgmtpreview = Prototipo de registro biométrico (FIDO_2_1_PRE)
about-webauthn-auth-option-uvbioenroll = Permiso de registro biométrico
about-webauthn-auth-option-authnrcfg = Configuración del autenticador
about-webauthn-auth-option-uvacfg = Permiso de configuración del autenticador
about-webauthn-auth-option-credmgmt = Gestión de credenciales
about-webauthn-auth-option-credentialmgmtpreview = Prototipo de gestión de credenciales
about-webauthn-auth-option-setminpinlength = Establecer longitud mínima del PIN
about-webauthn-auth-option-makecreduvnotrqd = MakeCredential sin verificación del usuario
about-webauthn-auth-option-alwaysuv = Requerir siempre verificación del usuario
about-webauthn-auth-option-null = No compatible
about-webauthn-auth-info-vendor-prototype-config-commands = Órdenes de configuración de prototipo del proveedor
about-webauthn-auth-info-remaining-discoverable-credentials = Credenciales detectables restantes
about-webauthn-auth-info-certifications = Certificaciones
about-webauthn-auth-info-uv-modality = Modalidad de verificación del usuario
about-webauthn-auth-info-preferred-platform-uv-attempts = Intentos preferidos de verificación de usuario de la plataforma
about-webauthn-auth-info-max-rpids-for-set-min-pin-length = Máx. de ID de parte confiante para longitud mínima del PIN
about-webauthn-auth-info-max-cred-blob-length = Longitud máx. del blob de credencial
about-webauthn-auth-info-firmware-version = Versión del firmware
about-webauthn-auth-info-min-pin-length = Longitud mínima del PIN
about-webauthn-auth-info-force-pin-change = Forzar cambio de PIN
about-webauthn-auth-info-max-ser-large-blob-array = Tamaño máx. de la matriz de blobs grandes
about-webauthn-auth-info-algorithms = Algoritmos
about-webauthn-auth-info-transports = Transportes
about-webauthn-auth-info-max-credential-id-length = Longitud máx. del ID de credencial
about-webauthn-auth-info-max-credential-count-in-list = Número máx. de credenciales en la lista
about-webauthn-auth-info-pin-protocols = Protocolos de PIN
about-webauthn-auth-info-max-msg-size = Tamaño máx. de mensaje
about-webauthn-auth-info-extensions = Extensiones
about-webauthn-auth-info-versions = Versiones
about-webauthn-auth-info-null = No compatible
about-webauthn-samples-still-needed =
    { $repeatCount ->
        [one] Aún falta { $repeatCount } muestra.
       *[other] Aún faltan { $repeatCount } muestras.
    }
about-webauthn-ctap2-enroll-feedback-good = La muestra es correcta.
about-webauthn-ctap2-enroll-feedback-too-high = La muestra estaba demasiado arriba.
about-webauthn-ctap2-enroll-feedback-too-low = La muestra estaba demasiado abajo.
about-webauthn-ctap2-enroll-feedback-too-left = La muestra estaba demasiado a la izquierda.
about-webauthn-ctap2-enroll-feedback-too-right = La muestra estaba demasiado a la derecha.
about-webauthn-ctap2-enroll-feedback-too-fast = La muestra fue demasiado rápida.
about-webauthn-ctap2-enroll-feedback-too-slow = La muestra fue demasiado lenta.
about-webauthn-ctap2-enroll-feedback-poor-quality = La muestra era de mala calidad.
about-webauthn-ctap2-enroll-feedback-too-skewed = La muestra estaba demasiado distorsionada.
about-webauthn-ctap2-enroll-feedback-too-short = La muestra fue demasiado corta.
about-webauthn-ctap2-enroll-feedback-merge-failure = Error al combinar la muestra.
about-webauthn-ctap2-enroll-feedback-exists = La muestra ya existe.
about-webauthn-ctap2-enroll-feedback-no-user-activity = No hubo actividad del usuario.
about-webauthn-ctap2-enroll-feedback-no-user-presence-transition = El usuario no completó la toma de muestra como se esperaba.
about-webauthn-ctap2-enroll-feedback-other = Error de muestra.

### en-US

### Localization for about:webauthn, a security token management page

## Section titles

## Info field texts

## Results label

## Labels

## Buttons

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
