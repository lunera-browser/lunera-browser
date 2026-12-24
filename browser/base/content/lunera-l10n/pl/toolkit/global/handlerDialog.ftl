# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

permission-dialog-description = Czy pozwolić tej witrynie otworzyć odnośnik { $scheme }?
permission-dialog-description-file = Czy pozwolić temu plikowi otworzyć odnośnik { $scheme }?
permission-dialog-description-host = Czy pozwolić witrynie { $host } otworzyć odnośnik { $scheme }?
permission-dialog-description-extension = Czy pozwolić rozszerzeniu { $extension } otworzyć odnośnik { $scheme }?
permission-dialog-description-app = Czy pozwolić tej witrynie otworzyć odnośnik { $scheme } za pomocą { $appName }?
permission-dialog-description-host-app = Czy pozwolić witrynie { $host } otworzyć odnośnik { $scheme } za pomocą { $appName }?
permission-dialog-description-file-app = Czy pozwolić temu plikowi otworzyć odnośnik { $scheme } za pomocą { $appName }?
permission-dialog-description-extension-app = Czy pozwolić rozszerzeniu { $extension } otworzyć odnośnik { $scheme } za pomocą { $appName }?
permission-dialog-description-system-app = Otworzyć odnośnik { $scheme } za pomocą { $appName }?
permission-dialog-description-system-noapp = Otworzyć odnośnik { $scheme }?
wallet-custom-scheme-warning-heading =
    .heading = Czy pozwolić tej witrynie otworzyć portfel cyfrowy?
wallet-custom-scheme-warning-host-app = Otwarcie odnośnika <strong>{ $scheme }</strong> pozwala witrynie <strong>{ $host }</strong> poprosić o prawdziwą tożsamość za pomocą <strong>{ $appName }</strong>. Kontynuuj tylko, jeśli ufasz tej witrynie.
wallet-custom-scheme-warning-app = Otwarcie odnośnika <strong>{ $scheme }</strong> pozwala tej witrynie poprosić o prawdziwą tożsamość za pomocą <strong>{ $appName }</strong>. Kontynuuj tylko, jeśli ufasz tej witrynie.
wallet-custom-scheme-warning-host = Otwarcie odnośnika <strong>{ $scheme }</strong> pozwala witrynie <strong>{ $host }</strong> poprosić o prawdziwą tożsamość z portfela cyfrowego. Kontynuuj tylko, jeśli ufasz tej witrynie.
wallet-custom-scheme-warning = Otwarcie odnośnika <strong>{ $scheme }</strong> pozwala tej witrynie poprosić o prawdziwą tożsamość z portfela cyfrowego. Kontynuuj tylko, jeśli ufasz tej witrynie.
permission-dialog-remember = Zawsze pozwalaj witrynie <strong>{ $host }</strong> otwierać odnośniki <strong>{ $scheme }</strong>
permission-dialog-remember-file = Zawsze pozwalaj temu plikowi otwierać odnośniki <strong>{ $scheme }</strong>
permission-dialog-remember-extension = Zawsze pozwalaj temu rozszerzeniu otwierać odnośniki <strong>{ $scheme }</strong>
permission-dialog-btn-open-link =
    .label = Otwórz odnośnik
    .accessKey = O
permission-dialog-btn-choose-app =
    .label = Wybierz aplikację
    .accessKey = W
permission-dialog-unset-description = Należy wybrać aplikację.
permission-dialog-set-change-app-link = Wybierz inną aplikację.
chooser-window =
    .title = Wybór aplikacji
    .style = min-width: 26em; min-height: 26em;
chooser-dialog =
    .buttonlabelaccept = Otwórz odnośnik
    .buttonaccesskeyaccept = O
chooser-dialog-description = Wybierz aplikację do otwarcia odnośnika { $scheme }.
chooser-dialog-remember = Zawsze używaj tej aplikacji do otwierania odnośników <strong>{ $scheme }</strong>
chooser-dialog-remember-extra =
    { PLATFORM() ->
        [windows] Można to zmienić w opcjach programu { -brand-short-name }.
       *[other] Można to zmienić w preferencjach programu { -brand-short-name }.
    }
choose-other-app-description = Wybierz inną aplikację
choose-app-btn =
    .label = Wybierz…
    .accessKey = W
choose-other-app-window-title = Inna aplikacja…
choose-dialog-privatebrowsing-disabled = Wyłączone w oknach prywatnych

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
