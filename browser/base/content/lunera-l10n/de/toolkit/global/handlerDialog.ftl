# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

permission-dialog-description = Dieser Website erlauben, den { $scheme }-Link zu öffnen?
permission-dialog-description-file = Dieser Datei erlauben, den { $scheme }-Link zu öffnen?
permission-dialog-description-host = { $host } erlauben, den { $scheme }-Link zu öffnen?
permission-dialog-description-extension = Der Erweiterung { $extension } erlauben, den { $scheme }-Link zu öffnen?
permission-dialog-description-app = Dieser Website erlauben, den { $scheme }-Link mit { $appName } zu öffnen?
permission-dialog-description-host-app = { $host } erlauben, den { $scheme }-Link mit { $appName } zu öffnen?
permission-dialog-description-file-app = Dieser Datei erlauben, den { $scheme }-Link mit { $appName } zu öffnen?
permission-dialog-description-extension-app = Der Erweiterung { $extension } erlauben, den { $scheme }-Link mit { $appName } zu öffnen?
permission-dialog-description-system-app = Den { $scheme }-Link mit { $appName } öffnen?
permission-dialog-description-system-noapp = Den { $scheme }-Link öffnen?
wallet-custom-scheme-warning-heading =
    .heading = Dieser Website erlauben, Ihre digitale Brieftasche zu öffnen?
wallet-custom-scheme-warning-host-app = Durch das Öffnen eines <strong>{ $scheme }</strong>-Links kann <strong>{ $host }</strong> Ihre echte Identität über <strong>{ $appName }</strong> anfordern. Fahren Sie nur fort, wenn Sie dieser Website vertrauen.
wallet-custom-scheme-warning-app = Durch das Öffnen eines <strong>{ $scheme }</strong>-Links kann diese Website Ihre echte Identität über <strong>{ $appName }</strong> anfordern. Fahren Sie nur fort, wenn Sie dieser Website vertrauen.
wallet-custom-scheme-warning-host = Durch das Öffnen eines <strong>{ $scheme }</strong>-Links kann <strong>{ $host }</strong> Ihre echte Identität aus Ihrer digitalen Brieftasche anfordern. Fahren Sie nur fort, wenn Sie dieser Website vertrauen.
wallet-custom-scheme-warning = Durch das Öffnen eines <strong>{ $scheme }</strong>-Links kann diese Website Ihre echte Identität aus Ihrer digitalen Brieftasche anfordern. Fahren Sie nur fort, wenn Sie dieser Website vertrauen.
permission-dialog-remember = <strong>{ $host }</strong> immer erlauben, <strong>{ $scheme }</strong>-Links zu öffnen
permission-dialog-remember-file = Dieser Datei immer erlauben, <strong>{ $scheme }</strong>-Links zu öffnen
permission-dialog-remember-extension = Dieser Erweiterung immer erlauben, <strong>{ $scheme }</strong>-Links zu öffnen
permission-dialog-btn-open-link =
    .label = Link öffnen
    .accessKey = f
permission-dialog-btn-choose-app =
    .label = Anwendung auswählen
    .accessKey = A
permission-dialog-unset-description = Sie müssen eine Anwendung auswählen.
permission-dialog-set-change-app-link = Andere Anwendung auswählen
chooser-window =
    .title = Anwendung auswählen
    .style = min-width: 26em; min-height: 26em;
chooser-dialog =
    .buttonlabelaccept = Link öffnen
    .buttonaccesskeyaccept = f
chooser-dialog-description = Wählen Sie eine Anwendung zum Öffnen des { $scheme }-Links.
chooser-dialog-remember = Immer diese Anwendung zum Öffnen von <strong>{ $scheme }</strong>-Links verwenden
chooser-dialog-remember-extra =
    { PLATFORM() ->
        [windows] Dies kann in den Einstellungen von { -brand-short-name } geändert werden.
       *[other] Dies kann in den Einstellungen von { -brand-short-name } geändert werden.
    }
choose-other-app-description = Andere Anwendung auswählen
choose-app-btn =
    .label = Auswählen…
    .accessKey = A
choose-other-app-window-title = Andere Anwendung…
choose-dialog-privatebrowsing-disabled = In Inkognito-Fenstern deaktiviert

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
