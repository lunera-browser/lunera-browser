# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

permission-dialog-description = Deze website toestaan de { $scheme }-koppeling te openen?
permission-dialog-description-file = Dit bestand toestaan de { $scheme }-koppeling te openen?
permission-dialog-description-host = { $host } toestaan de { $scheme }-koppeling te openen?
permission-dialog-description-extension = De extensie { $extension } toestaan de { $scheme }-koppeling te openen?
permission-dialog-description-app = Deze website toestaan de { $scheme }-koppeling met { $appName } te openen?
permission-dialog-description-host-app = { $host } toestaan de { $scheme }-koppeling met { $appName } te openen?
permission-dialog-description-file-app = Dit bestand toestaan de { $scheme }-koppeling met { $appName } te openen?
permission-dialog-description-extension-app = De extensie { $extension } toestaan de { $scheme }-koppeling met { $appName } te openen?
permission-dialog-description-system-app = De { $scheme }-koppeling met { $appName } openen?
permission-dialog-description-system-noapp = De { $scheme }-koppeling openen?
wallet-custom-scheme-warning-heading =
    .heading = Deze website toestaan je digitale portemonnee te openen?
wallet-custom-scheme-warning-host-app = Door een <strong>{ $scheme }</strong>-koppeling te openen kan <strong>{ $host }</strong> je echte identiteit opvragen bij <strong>{ $appName }</strong>. Ga alleen door als je deze website vertrouwt.
wallet-custom-scheme-warning-app = Door een <strong>{ $scheme }</strong>-koppeling te openen kan deze website je echte identiteit opvragen bij <strong>{ $appName }</strong>. Ga alleen door als je deze website vertrouwt.
wallet-custom-scheme-warning-host = Door een <strong>{ $scheme }</strong>-koppeling te openen kan <strong>{ $host }</strong> je echte identiteit opvragen uit je digitale portemonnee. Ga alleen door als je deze website vertrouwt.
wallet-custom-scheme-warning = Door een <strong>{ $scheme }</strong>-koppeling te openen kan deze website je echte identiteit opvragen uit je digitale portemonnee. Ga alleen door als je deze website vertrouwt.
permission-dialog-remember = <strong>{ $host }</strong> altijd toestaan <strong>{ $scheme }</strong>-koppelingen te openen
permission-dialog-remember-file = Dit bestand altijd toestaan <strong>{ $scheme }</strong>-koppelingen te openen
permission-dialog-remember-extension = Deze extensie altijd toestaan <strong>{ $scheme }</strong>-koppelingen te openen
permission-dialog-btn-open-link =
    .label = Koppeling openen
    .accessKey = K
permission-dialog-btn-choose-app =
    .label = Toepassing kiezen
    .accessKey = T
permission-dialog-unset-description = Je moet een toepassing kiezen.
permission-dialog-set-change-app-link = Een andere toepassing kiezen.
chooser-window =
    .title = Toepassing kiezen
    .style = min-width: 26em; min-height: 26em;
chooser-dialog =
    .buttonlabelaccept = Koppeling openen
    .buttonaccesskeyaccept = K
chooser-dialog-description = Kies een toepassing om de { $scheme }-koppeling te openen.
chooser-dialog-remember = Altijd deze toepassing gebruiken om <strong>{ $scheme }</strong>-koppelingen te openen
chooser-dialog-remember-extra =
    { PLATFORM() ->
        [windows] Dit kan worden gewijzigd in de opties van { -brand-short-name }.
       *[other] Dit kan worden gewijzigd in de voorkeuren van { -brand-short-name }.
    }
choose-other-app-description = Andere toepassing kiezen
choose-app-btn =
    .label = Kiezen…
    .accessKey = K
choose-other-app-window-title = Andere toepassing…
choose-dialog-privatebrowsing-disabled = Uitgeschakeld in privévensters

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
