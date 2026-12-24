# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webext-perms-header2 = Añadir { $extension }
webext-perms-list-intro-unsigned = Esta extensión sin verificar podría poner en riesgo tu privacidad o comprometer tu dispositivo. Añádela solo si confías en su origen.
webext-perms-sideload-header = Se ha añadido { $extension }
webext-perms-optional-perms-header2 = { $extension } solicita permisos adicionales
webext-perms-header-required-perms = Permisos necesarios:
webext-perms-header-optional-settings = Ajustes opcionales:
webext-perms-header-update-required-perms = Nuevos permisos necesarios:
webext-perms-header-optional-required-perms = Nuevos permisos:
webext-perms-header-data-collection-perms = Recopilación de datos necesaria:
webext-perms-header-data-collection-is-none = Recopilación de datos:
webext-perms-header-update-data-collection-perms = Nueva recopilación de datos necesaria:
webext-perms-header-optional-data-collection-perms = Nueva recopilación de datos:
webext-perms-add =
    .label = Añadir
    .accesskey = A
webext-perms-cancel =
    .label = Cancelar
    .accesskey = C
webext-perms-sideload-text = Otro programa de tu equipo ha instalado un complemento que puede afectar a tu navegador. Revisa los permisos que solicita este complemento y elige Activar o Cancelar (para dejarlo desactivado).
webext-perms-sideload-text-no-perms = Otro programa de tu equipo ha instalado un complemento que puede afectar a tu navegador. Elige Activar o Cancelar (para dejarlo desactivado).
webext-perms-sideload-enable =
    .label = Activar
    .accesskey = A
webext-perms-sideload-cancel =
    .label = Cancelar
    .accesskey = C
webext-perms-update-text2 = { $extension } se ha actualizado. Debes aprobar los nuevos permisos antes de que se instale la versión actualizada. Si eliges «Cancelar», conservarás la versión actual de la extensión.
webext-perms-update-accept =
    .label = Actualizar
    .accesskey = A
webext-perms-optional-perms-list-intro = Quiere:
webext-perms-optional-perms-allow =
    .label = Permitir
    .accesskey = P
webext-perms-optional-perms-deny =
    .label = Denegar
    .accesskey = D
webext-perms-host-description-all-urls = Acceder a tus datos de todos los sitios web
webext-perms-host-description-file-urls = Acceder a archivos locales de tu equipo
webext-perms-host-description-wildcard = Acceder a tus datos de sitios del dominio { $domain }
webext-perms-host-description-one-site = Acceder a tus datos de { $domain }
webext-perms-host-description-one-domain = Acceder a tus datos de sitios en dominios de { $domain }
webext-perms-host-description-multiple-domains =
    { $domainCount ->
       *[other] Acceder a tus datos de sitios en { $domainCount } dominios
    }
webext-perms-description-data-none = El desarrollador indica que esta extensión no necesita recopilar datos.
webext-perms-description-data-some = El desarrollador indica que esta extensión recopila: { $permissions }
webext-perms-description-data-some-update = El desarrollador indica que la extensión recopilará: { $permissions }
webext-perms-description-data-some-optional = El desarrollador indica que la extensión quiere recopilar: { $permissions }
webext-perms-update-text-with-data-collection = { $extension } necesita nuevos ajustes para actualizarse
webext-perms-update-list-intro-with-data-collection = Cancela para conservar la versión y los ajustes actuales, o actualiza para obtener la nueva versión y aprobar los cambios.
webext-perms-optional-text-with-data-collection = { $extension } solicita ajustes adicionales
webext-perms-optional-text-with-data-collection-only = { $extension } solicita recopilar datos adicionales
webext-site-perms-header-with-gated-perms-midi = Este complemento da a { $hostname } acceso a tus dispositivos MIDI.
webext-site-perms-header-with-gated-perms-midi-sysex = Este complemento da a { $hostname } acceso a tus dispositivos MIDI (compatibles con SysEx).
webext-site-perms-header-with-gated-perms-serial = Este complemento da a { $hostname } acceso a tus dispositivos serie.
webext-site-perms-description-gated-perms-midi =
    Suelen ser dispositivos externos, como sintetizadores de audio, pero también pueden estar integrados en tu equipo.
    
    Normalmente, los sitios web no tienen permiso para acceder a dispositivos MIDI. Un uso indebido podría causar daños o comprometer la seguridad.
webext-site-perms-description-gated-perms-webserial =
    Son dispositivos como microcontroladores, impresoras 3D y otros que se conectan por USB, puertos serie o Bluetooth.
    
    Podrás elegir a qué dispositivos puede acceder el sitio web.
    
    Normalmente, los sitios web no tienen permiso para acceder a dispositivos serie. Un uso indebido podría causar daños o comprometer la seguridad.
webext-site-perms-header-with-perms = ¿Añadir { $extension }? Esta extensión concede las siguientes capacidades a { $hostname }:
webext-site-perms-header-unsigned-with-perms = ¿Añadir { $extension }? Esta extensión no está verificada. Las extensiones maliciosas pueden robar tu información privada o comprometer tu equipo. Añádela solo si confías en su origen. Esta extensión concede las siguientes capacidades a { $hostname }:
webext-site-perms-midi = Acceder a dispositivos MIDI
webext-site-perms-midi-sysex = Acceder a dispositivos MIDI compatibles con SysEx
webext-site-perms-serial = Acceder a dispositivos serie
webext-colorway-theme-migration-notification-message = <b>Se ha eliminado tu tema de colores.</b> { -brand-shorter-name } ha actualizado su colección de colores. Puedes encontrar las versiones más recientes en el sitio de complementos.
webext-colorway-theme-migration-notification-button = Obtener colores actualizados

### en-US

## Headers used in the webextension permissions dialog,
## See https://bug1308309.bmoattachments.org/attachment.cgi?id=8814612
## for an example of the full dialog.
## Note: This string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $extension (String): replaced with the localized name of the extension.

## Headers used in the webextension permissions dialog, inside the content.

##

## Strings for data collection permissions in the permission prompt.

## Headers used in the webextension permissions dialog for synthetic add-ons.
## The part of the string describing what privileges the extension gives should be consistent
## with the value of webext-site-perms-description-gated-perms-{sitePermission}.
## Note, this string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $hostname (String): the hostname of the site the add-on is being installed from.

##

## Headers used in the webextension permissions dialog.
## Note: This string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $extension (String): replaced with the localized name of the extension being installed.
##   $hostname (String): will be replaced by the DNS host name for which a webextension enables permissions.

## These should remain in sync with permissions.NAME.label in sitePermissions.properties

## Colorway theme migration
