# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

fxa-toolbar-sync-syncing2 = Sincronizando…
sync-disconnect-dialog-title2 = ¿Desconectar?
sync-disconnect-dialog-body = { -brand-product-name } dejará de sincronizar tu cuenta, pero no eliminará ningún dato de navegación de este dispositivo.
sync-disconnect-dialog-button = Desconectar
fxa-signout-dialog-title2 = ¿Cerrar la sesión de tu cuenta?
fxa-signout-dialog-body = Los datos sincronizados permanecerán en tu cuenta.
fxa-signout-dialog2-button = Cerrar sesión
fxa-signout-dialog2-checkbox = Eliminar los datos de este dispositivo (contraseñas, historial, marcadores, etc.)
fxa-menu-sync-settings =
    .label = Ajustes de sincronización
fxa-menu-turn-on-sync =
    .value = Activar sincronización
fxa-menu-turn-on-sync-default = Activar sincronización
fxa-menu-connect-another-device =
    .label = Conectar otro dispositivo…
fxa-menu-send-to-device =
    .label =
        { $tabCount ->
            [1] Enviar al dispositivo
           *[other] Enviar { $tabCount } pestañas al dispositivo
        }
fxa-menu-send-to-mobile =
    .label =
        { $tabCount ->
            [1] Enviar al móvil
           *[other] Enviar { $tabCount } pestañas al móvil
        }
fxa-menu-send-to-mobile-sign-in = Inicia sesión para enviar pestañas
fxa-menu-send-to-mobile-turn-on-sync = Activa la sincronización para enviar pestañas
fxa-menu-send-to-mobile-connect-device = Conecta un dispositivo para enviar pestañas
fxa-menu-send-to-mobile-device-missing2 = ¿No ves tu dispositivo?
fxviewtabrow-send-to-mobile-not-verified = Cuenta sin verificar
fxviewtabrow-send-to-mobile-verify-account = Verifica tu cuenta
fxa-menu-send-tab-to-device-syncnotready =
    .label = Sincronizando dispositivos…
fxa-menu-send-tab-to-device-description = Envía al instante una pestaña a cualquier dispositivo en el que hayas iniciado sesión.
fxa-menu-sign-out =
    .label = Cerrar sesión…
fxa-menu-sync-description = Accede a tu web desde cualquier lugar
fxa-avatar-sign-in = Iniciar sesión
fxa-avatar-sign-up = Registrarse
fxa-avatar-tooltip =
    .tooltiptext = Inicia sesión en tu cuenta
sync-setup-verify-continue = Continuar
sync-setup-verify-title = Aviso de combinación
sync-setup-verify-heading = ¿Seguro que quieres iniciar sesión para sincronizar?
sync-setup-verify-description = Otro usuario había iniciado sesión antes para sincronizar en este equipo. Al iniciar sesión se combinarán los marcadores, contraseñas y otros ajustes de este navegador con { $email }
sync-profile-different-account-title = Límite de cuentas alcanzado para este perfil
sync-profile-different-account-header = Este perfil se sincronizó antes con otra cuenta
sync-profile-different-account-description = Para mantener tus datos organizados y seguros, cada perfil de { -brand-product-name } solo se puede sincronizar con una cuenta. Para iniciar sesión con { $acctEmail }, crea un perfil nuevo.
sync-profile-different-account-title-merge = Perfil sincronizado con otra cuenta
sync-profile-different-account-description-merge = Para mantener tus datos organizados y seguros, recomendamos crear un perfil nuevo para iniciar sesión con { $acctEmail }. Si decides seguir sincronizando en este perfil, los datos de ambas cuentas se combinarán de forma permanente en “{ $profileName }”.
sync-account-in-use-header = La cuenta ya está en uso
sync-account-in-use-header-merge = { $acctEmail } ya ha iniciado sesión en el perfil “{ $otherProfile }”
sync-account-in-use-description = Solo puedes asociar esta cuenta con un perfil en este equipo.
sync-account-already-signed-in-header = Esta cuenta tiene la sesión iniciada en otro perfil. ¿Sincronizar ambos perfiles?
sync-account-in-use-description-merge = { $acctEmail } ha iniciado sesión en el perfil “{ $otherProfile }” de este equipo. Si sincronizas el perfil “{ $currentProfile }”, se combinarán de forma permanente los datos de ambos perfiles, como contraseñas y marcadores.
sync-button-switch-profile = Cambiar a “{ $profileName }”
sync-button-create-profile = Crear un perfil nuevo
sync-button-sync-and-merge = Sincronizar y combinar datos
sync-button-sync-profile = Sincronizar “{ $profileName }”

### en-US

## The following strings are for displaying elements in the FxA send tab submenu to prompt users to sign in, enable sync, pair a device, troubleshoot device issues, or verify account.

##

## Dialog strings that we show the user when signing into Mozilla account/setting up sync

##

## Sync warning strings that support the browser profiles feature, these will be shown when the user might be merging data
