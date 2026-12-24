# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

permission-dialog-description = このサイトが { $scheme } リンクを開くことを許可しますか?
permission-dialog-description-file = このファイルが { $scheme } リンクを開くことを許可しますか?
permission-dialog-description-host = { $host } が { $scheme } リンクを開くことを許可しますか?
permission-dialog-description-extension = 拡張機能 { $extension } が { $scheme } リンクを開くことを許可しますか?
permission-dialog-description-app = このサイトが { $appName } で { $scheme } リンクを開くことを許可しますか?
permission-dialog-description-host-app = { $host } が { $appName } で { $scheme } リンクを開くことを許可しますか?
permission-dialog-description-file-app = このファイルが { $appName } で { $scheme } リンクを開くことを許可しますか?
permission-dialog-description-extension-app = 拡張機能 { $extension } が { $appName } で { $scheme } リンクを開くことを許可しますか?
permission-dialog-description-system-app = { $scheme } リンクを { $appName } で開きますか?
permission-dialog-description-system-noapp = { $scheme } リンクを開きますか?
wallet-custom-scheme-warning-heading =
    .heading = このサイトがデジタルウォレットを開くことを許可しますか?
wallet-custom-scheme-warning-host-app = <strong>{ $scheme }</strong> リンクを開くと、<strong>{ $host }</strong> が <strong>{ $appName }</strong> を通じてあなたの実際の身元情報を要求できるようになります。このサイトを信頼する場合のみ続行してください。
wallet-custom-scheme-warning-app = <strong>{ $scheme }</strong> リンクを開くと、このサイトが <strong>{ $appName }</strong> を通じてあなたの実際の身元情報を要求できるようになります。このサイトを信頼する場合のみ続行してください。
wallet-custom-scheme-warning-host = <strong>{ $scheme }</strong> リンクを開くと、<strong>{ $host }</strong> がデジタルウォレットからあなたの実際の身元情報を要求できるようになります。このサイトを信頼する場合のみ続行してください。
wallet-custom-scheme-warning = <strong>{ $scheme }</strong> リンクを開くと、このサイトがデジタルウォレットからあなたの実際の身元情報を要求できるようになります。このサイトを信頼する場合のみ続行してください。
permission-dialog-remember = <strong>{ $host }</strong> が <strong>{ $scheme }</strong> リンクを開くことを常に許可する
permission-dialog-remember-file = このファイルが <strong>{ $scheme }</strong> リンクを開くことを常に許可する
permission-dialog-remember-extension = この拡張機能が <strong>{ $scheme }</strong> リンクを開くことを常に許可する
permission-dialog-btn-open-link =
    .label = リンクを開く
    .accessKey = O
permission-dialog-btn-choose-app =
    .label = アプリケーションを選択
    .accessKey = A
permission-dialog-unset-description = アプリケーションを選択する必要があります。
permission-dialog-set-change-app-link = 別のアプリケーションを選択します。
chooser-window =
    .title = アプリケーションの選択
    .style = min-width: 26em; min-height: 26em;
chooser-dialog =
    .buttonlabelaccept = リンクを開く
    .buttonaccesskeyaccept = O
chooser-dialog-description = { $scheme } リンクを開くアプリケーションを選択してください。
chooser-dialog-remember = <strong>{ $scheme }</strong> リンクを常にこのアプリケーションで開く
chooser-dialog-remember-extra =
    { PLATFORM() ->
        [windows] この設定は { -brand-short-name } の設定画面で変更できます。
       *[other] この設定は { -brand-short-name } の設定画面で変更できます。
    }
choose-other-app-description = 別のアプリケーションを選択
choose-app-btn =
    .label = 選択…
    .accessKey = C
choose-other-app-window-title = 別のアプリケーション…
choose-dialog-privatebrowsing-disabled = プライベートウィンドウでは無効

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
