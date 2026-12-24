# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

permission-dialog-description = ¿Permitir que este sitio abra el enlace { $scheme }?
permission-dialog-description-file = ¿Permitir que este archivo abra el enlace { $scheme }?
permission-dialog-description-host = ¿Permitir que { $host } abra el enlace { $scheme }?
permission-dialog-description-extension = ¿Permitir que la extensión { $extension } abra el enlace { $scheme }?
permission-dialog-description-app = ¿Permitir que este sitio abra el enlace { $scheme } con { $appName }?
permission-dialog-description-host-app = ¿Permitir que { $host } abra el enlace { $scheme } con { $appName }?
permission-dialog-description-file-app = ¿Permitir que este archivo abra el enlace { $scheme } con { $appName }?
permission-dialog-description-extension-app = ¿Permitir que la extensión { $extension } abra el enlace { $scheme } con { $appName }?
permission-dialog-description-system-app = ¿Abrir el enlace { $scheme } con { $appName }?
permission-dialog-description-system-noapp = ¿Abrir el enlace { $scheme }?
wallet-custom-scheme-warning-heading =
    .heading = ¿Permitir que este sitio abra tu cartera digital?
wallet-custom-scheme-warning-host-app = Abrir un enlace <strong>{ $scheme }</strong> permite que <strong>{ $host }</strong> solicite tu identidad real con <strong>{ $appName }</strong>. Continúa solo si confías en este sitio.
wallet-custom-scheme-warning-app = Abrir un enlace <strong>{ $scheme }</strong> permite que este sitio solicite tu identidad real con <strong>{ $appName }</strong>. Continúa solo si confías en este sitio.
wallet-custom-scheme-warning-host = Abrir un enlace <strong>{ $scheme }</strong> permite que <strong>{ $host }</strong> solicite tu identidad real a tu cartera digital. Continúa solo si confías en este sitio.
wallet-custom-scheme-warning = Abrir un enlace <strong>{ $scheme }</strong> permite que este sitio solicite tu identidad real a tu cartera digital. Continúa solo si confías en este sitio.
permission-dialog-remember = Permitir siempre que <strong>{ $host }</strong> abra enlaces <strong>{ $scheme }</strong>
permission-dialog-remember-file = Permitir siempre que este archivo abra enlaces <strong>{ $scheme }</strong>
permission-dialog-remember-extension = Permitir siempre que esta extensión abra enlaces <strong>{ $scheme }</strong>
permission-dialog-btn-open-link =
    .label = Abrir enlace
    .accessKey = A
permission-dialog-btn-choose-app =
    .label = Elegir aplicación
    .accessKey = E
permission-dialog-unset-description = Tendrás que elegir una aplicación.
permission-dialog-set-change-app-link = Elegir otra aplicación.
chooser-window =
    .title = Elegir aplicación
    .style = min-width: 26em; min-height: 26em;
chooser-dialog =
    .buttonlabelaccept = Abrir enlace
    .buttonaccesskeyaccept = A
chooser-dialog-description = Elige una aplicación para abrir el enlace { $scheme }.
chooser-dialog-remember = Usar siempre esta aplicación para abrir enlaces <strong>{ $scheme }</strong>
chooser-dialog-remember-extra =
    { PLATFORM() ->
        [windows] Puedes cambiarlo en las opciones de { -brand-short-name }.
       *[other] Puedes cambiarlo en las preferencias de { -brand-short-name }.
    }
choose-other-app-description = Elegir otra aplicación
choose-app-btn =
    .label = Elegir…
    .accessKey = E
choose-other-app-window-title = Otra aplicación…
choose-dialog-privatebrowsing-disabled = Desactivado en ventanas privadas

### en-US

## Permission Dialog
## Variables:
##  $host (string) - The hostname that is initiating the request
##  $scheme (string) - The type of link that's being opened.
##  $appName (string) - Name of the application that will be opened.
##  $extension (string) - Name of extension that initiated the request

## Please keep the emphasis around the hostname and scheme (ie the
## `<strong>` HTML tags). Please also keep the hostname as close to the start
## of the sentence as your language's grammar allows.
## Variables:
##  $host (string) - The hostname that is initiating the request
##  $scheme (string) - The type of link that's being opened.

##

## Chooser dialog
## Variables:
##  $scheme (string) - The type of link that's being opened.
