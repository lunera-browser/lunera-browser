# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xpinstall-prompt = { -brand-short-name } ha impedido que este sitio te pida instalar software en tu equipo.
xpinstall-prompt-header = ¿Permitir que { $host } instale un complemento?
xpinstall-prompt-message = Estás intentando instalar un complemento de { $host }. Asegúrate de que confías en este sitio antes de continuar.
xpinstall-prompt-header-unknown = ¿Permitir que un sitio desconocido instale un complemento?
xpinstall-prompt-message-unknown = Estás intentando instalar un complemento de un sitio desconocido. Asegúrate de que confías en este sitio antes de continuar.
xpinstall-prompt-dont-allow =
    .label = No permitir
    .accesskey = N
xpinstall-prompt-never-allow =
    .label = No permitir nunca
    .accesskey = u
xpinstall-prompt-never-allow-and-report =
    .label = Denunciar sitio sospechoso
    .accesskey = D
xpinstall-prompt-install =
    .label = Continuar con la instalación
    .accesskey = C
site-permission-install-first-prompt-midi-header = Este sitio solicita acceso a tus dispositivos MIDI (interfaz digital de instrumentos musicales). El acceso al dispositivo se puede activar instalando un complemento.
site-permission-install-first-prompt-midi-message = No se garantiza que este acceso sea seguro. Continúa solo si confías en este sitio.
site-permission-install-first-prompt-serial-header = Este sitio solicita acceso a tus dispositivos serie. El acceso al dispositivo se puede activar instalando un complemento.
site-permission-install-first-prompt-serial-message = No se garantiza que este acceso sea seguro. Continúa solo si confías en este sitio.
xpinstall-disabled-by-policy = Tu organización ha desactivado la instalación de software.
xpinstall-disabled = La instalación de software está desactivada. Pulsa Activar y vuelve a intentarlo.
xpinstall-disabled-button =
    .label = Activar
    .accesskey = A
addon-installation-blocked-by-policy = Tu organización ha bloqueado { $addonName } ({ $addonId }).
addon-install-domain-blocked-by-policy = Tu organización ha impedido que este sitio te pida instalar software en tu equipo.
addon-install-full-screen-blocked = No se permite instalar complementos en el modo de pantalla completa ni justo antes de entrar en él.
webext-perms-sideload-menu-item = { $addonName } se ha añadido a { -brand-short-name }
webext-perms-update-menu-item = { $addonName } requiere nuevos permisos
webext-imported-addons = Termina de instalar las extensiones importadas en { -brand-short-name }
addon-removal-title = ¿Eliminar { $name }?
addon-removal-button = Eliminar
addon-removal-abuse-report-checkbox = Denunciar esta extensión a { -vendor-short-name }
addon-mlmodel-removal-body = Si usas las funciones o extensiones que utilizan este modelo, se volverá a añadir.
addon-downloading-and-verifying =
    { $addonCount ->
        [1] Descargando y verificando complemento…
       *[other] Descargando y verificando { $addonCount } complementos…
    }
addon-download-verifying = Verificando
addon-install-cancel-button =
    .label = Cancelar
    .accesskey = C
addon-install-accept-button =
    .label = Añadir
    .accesskey = A
addon-confirm-install-message =
    { $addonCount ->
        [1] Este sitio quiere instalar un complemento en { -brand-short-name }:
       *[other] Este sitio quiere instalar { $addonCount } complementos en { -brand-short-name }:
    }
addon-confirm-install-unsigned-message =
    { $addonCount ->
        [1] Precaución: este sitio quiere instalar un complemento no verificado en { -brand-short-name }. Continúa bajo tu responsabilidad.
       *[other] Precaución: este sitio quiere instalar { $addonCount } complementos no verificados en { -brand-short-name }. Continúa bajo tu responsabilidad.
    }
addon-confirm-install-some-unsigned-message =
    { $addonCount ->
       *[other] Precaución: este sitio quiere instalar { $addonCount } complementos en { -brand-short-name }, algunos no verificados. Continúa bajo tu responsabilidad.
    }
addon-install-error-network-failure = No se ha podido descargar el complemento por un fallo de conexión.
addon-install-error-incorrect-hash = No se ha podido instalar el complemento porque no coincide con el que { -brand-short-name } esperaba.
addon-install-error-corrupt-file = No se ha podido instalar el complemento descargado de este sitio porque parece estar dañado.
addon-install-error-file-access = No se ha podido instalar { $addonName } porque { -brand-short-name } no puede modificar el archivo necesario.
addon-install-error-not-signed = { -brand-short-name } ha impedido que este sitio instale un complemento no verificado.
addon-install-error-invalid-domain = El complemento { $addonName } no se puede instalar desde esta ubicación.
addon-install-error-no-addon-name-file-access = No se ha podido instalar el complemento porque { -brand-short-name } no puede modificar el archivo necesario.
addon-local-install-error-network-failure = No se ha podido instalar este complemento por un error del sistema de archivos.
addon-local-install-error-incorrect-hash = No se ha podido instalar este complemento porque no coincide con el que { -brand-short-name } esperaba.
addon-local-install-error-corrupt-file = No se ha podido instalar este complemento porque parece estar dañado.
addon-local-install-error-file-access = No se ha podido instalar { $addonName } porque { -brand-short-name } no puede modificar el archivo necesario.
addon-local-install-error-not-signed = No se ha podido instalar este complemento porque no se ha verificado.
addon-local-install-no-addon-name-error-file-access = No se ha podido instalar el complemento porque { -brand-short-name } no puede modificar el archivo necesario.
addon-install-error-incompatible = No se ha podido instalar { $addonName } porque no es compatible con { -brand-short-name } { $appVersion }.
addon-install-error-hard-blocked = { $addonName } infringe las políticas de complementos y no se puede instalar en { -brand-short-name }.
addon-install-error-soft-blocked2 = { $addonName } está restringido y no se puede instalar en { -brand-short-name }.
addon-install-error-admin-install-only = No puedes instalar { $addonName } como usuario final; solo una organización puedes instalarlo mediante políticas empresariales.

### en-US

## Variables:
##   $host (String): The hostname of the site the add-on is being installed from.

##

# These messages are shown when a website invokes navigator.requestMIDIAccess.

##

## Add-on removal warning

## Variables:
##   $addonCount (Number): the number of add-ons being installed

## Add-on install errors
## Variables:
##   $addonName (String): the add-on name.
