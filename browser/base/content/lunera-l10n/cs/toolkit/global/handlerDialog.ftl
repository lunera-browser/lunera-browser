# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

permission-dialog-description = Povolit tomuto serveru otevřít odkaz { $scheme }?
permission-dialog-description-file = Povolit tomuto souboru otevřít odkaz { $scheme }?
permission-dialog-description-host = Povolit serveru { $host } otevřít odkaz { $scheme }?
permission-dialog-description-extension = Povolit rozšíření { $extension } otevřít odkaz { $scheme }?
permission-dialog-description-app = Povolit tomuto serveru otevřít odkaz { $scheme } v aplikaci { $appName }?
permission-dialog-description-host-app = Povolit serveru { $host } otevřít odkaz { $scheme } v aplikaci { $appName }?
permission-dialog-description-file-app = Povolit tomuto souboru otevřít odkaz { $scheme } v aplikaci { $appName }?
permission-dialog-description-extension-app = Povolit rozšíření { $extension } otevřít odkaz { $scheme } v aplikaci { $appName }?
permission-dialog-description-system-app = Otevřít odkaz { $scheme } v aplikaci { $appName }?
permission-dialog-description-system-noapp = Otevřít odkaz { $scheme }?
wallet-custom-scheme-warning-heading =
    .heading = Povolit tomuto serveru otevřít vaši digitální peněženku?
wallet-custom-scheme-warning-host-app = Otevření odkazu <strong>{ $scheme }</strong> umožní serveru <strong>{ $host }</strong> vyžádat si vaši skutečnou identitu prostřednictvím aplikace <strong>{ $appName }</strong>. Pokračujte, pouze pokud tomuto serveru důvěřujete.
wallet-custom-scheme-warning-app = Otevření odkazu <strong>{ $scheme }</strong> umožní tomuto serveru vyžádat si vaši skutečnou identitu prostřednictvím aplikace <strong>{ $appName }</strong>. Pokračujte, pouze pokud tomuto serveru důvěřujete.
wallet-custom-scheme-warning-host = Otevření odkazu <strong>{ $scheme }</strong> umožní serveru <strong>{ $host }</strong> vyžádat si vaši skutečnou identitu z vaší digitální peněženky. Pokračujte, pouze pokud tomuto serveru důvěřujete.
wallet-custom-scheme-warning = Otevření odkazu <strong>{ $scheme }</strong> umožní tomuto serveru vyžádat si vaši skutečnou identitu z vaší digitální peněženky. Pokračujte, pouze pokud tomuto serveru důvěřujete.
permission-dialog-remember = Vždy povolit serveru <strong>{ $host }</strong> otevírat odkazy <strong>{ $scheme }</strong>
permission-dialog-remember-file = Vždy povolit tomuto souboru otevírat odkazy <strong>{ $scheme }</strong>
permission-dialog-remember-extension = Vždy povolit tomuto rozšíření otevírat odkazy <strong>{ $scheme }</strong>
permission-dialog-btn-open-link =
    .label = Otevřít odkaz
    .accessKey = O
permission-dialog-btn-choose-app =
    .label = Vybrat aplikaci
    .accessKey = V
permission-dialog-unset-description = Je potřeba vybrat aplikaci.
permission-dialog-set-change-app-link = Vybrat jinou aplikaci.
chooser-window =
    .title = Výběr aplikace
    .style = min-width: 26em; min-height: 26em;
chooser-dialog =
    .buttonlabelaccept = Otevřít odkaz
    .buttonaccesskeyaccept = O
chooser-dialog-description = Vyberte aplikaci, ve které se má odkaz { $scheme } otevřít.
chooser-dialog-remember = K otevírání odkazů <strong>{ $scheme }</strong> vždy používat tuto aplikaci
chooser-dialog-remember-extra =
    { PLATFORM() ->
        [windows] Toto lze změnit v možnostech aplikace { -brand-short-name }.
       *[other] Toto lze změnit v předvolbách aplikace { -brand-short-name }.
    }
choose-other-app-description = Vyberte jinou aplikaci
choose-app-btn =
    .label = Vybrat…
    .accessKey = V
choose-other-app-window-title = Jiná aplikace…
choose-dialog-privatebrowsing-disabled = V anonymních oknech zakázáno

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
