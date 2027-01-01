# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webext-perms-header2 = { $extension } を追加
webext-perms-list-intro-unsigned = この未検証の拡張機能は、プライバシーを危険にさらしたり、端末に被害を与えたりするおそれがあります。提供元を信頼できる場合のみ追加してください。
webext-perms-sideload-header = { $extension } が追加されました
webext-perms-optional-perms-header2 = { $extension } が追加の権限を要求しています
webext-perms-header-required-perms = 必要な権限:
webext-perms-header-optional-settings = 任意の設定:
webext-perms-header-update-required-perms = 新たに必要な権限:
webext-perms-header-optional-required-perms = 新しい権限:
webext-perms-header-data-collection-perms = 必須のデータ収集:
webext-perms-header-data-collection-is-none = データ収集:
webext-perms-header-update-data-collection-perms = 新たに必須となるデータ収集:
webext-perms-header-optional-data-collection-perms = 新しいデータ収集:
webext-perms-add =
    .label = 追加
    .accesskey = A
webext-perms-cancel =
    .label = キャンセル
    .accesskey = C
webext-perms-sideload-text = コンピューター上の別のプログラムが、ブラウザーに影響を与える可能性があるアドオンをインストールしました。このアドオンが要求する権限を確認して、「有効にする」か「キャンセル」(無効のままにする) を選択してください。
webext-perms-sideload-text-no-perms = コンピューター上の別のプログラムが、ブラウザーに影響を与える可能性があるアドオンをインストールしました。「有効にする」か「キャンセル」(無効のままにする) を選択してください。
webext-perms-sideload-enable =
    .label = 有効にする
    .accesskey = E
webext-perms-sideload-cancel =
    .label = キャンセル
    .accesskey = C
webext-perms-update-text2 = { $extension } が更新されました。更新版をインストールするには、新しい権限を承認する必要があります。「キャンセル」を選択すると、現在のバージョンの拡張機能が維持されます。
webext-perms-update-accept =
    .label = 更新
    .accesskey = U
webext-perms-optional-perms-list-intro = 次の操作を求めています:
webext-perms-optional-perms-allow =
    .label = 許可
    .accesskey = A
webext-perms-optional-perms-deny =
    .label = 拒否
    .accesskey = D
webext-perms-host-description-all-urls = すべてのウェブサイトのデータへのアクセス
webext-perms-host-description-file-urls = コンピューター上のローカルファイルへのアクセス
webext-perms-host-description-wildcard = { $domain } ドメインのサイトのデータへのアクセス
webext-perms-host-description-one-site = { $domain } のデータへのアクセス
webext-perms-host-description-one-domain = { $domain } ドメインのサイトのデータへのアクセス
webext-perms-host-description-multiple-domains =
    { $domainCount ->
       *[other] { $domainCount } 個のドメインのサイトのデータへのアクセス
    }
webext-perms-description-data-none = 開発者によると、この拡張機能はデータ収集を必要としません。
webext-perms-description-data-some = 開発者によると、この拡張機能は次のデータを収集します: { $permissions }
webext-perms-description-data-some-update = 開発者によると、この拡張機能は次のデータを収集します: { $permissions }
webext-perms-description-data-some-optional = 開発者によると、この拡張機能は次のデータの収集を求めています: { $permissions }
webext-perms-update-text-with-data-collection = { $extension } の更新には新しい設定が必要です
webext-perms-update-list-intro-with-data-collection = キャンセルすると現在のバージョンと設定が維持されます。更新すると新しいバージョンを入手して、変更を承認します。
webext-perms-optional-text-with-data-collection = { $extension } が追加の設定を要求しています
webext-perms-optional-text-with-data-collection-only = { $extension } が追加のデータ収集を要求しています
webext-site-perms-header-with-gated-perms-midi = このアドオンは、{ $hostname } に MIDI 機器へのアクセスを許可します。
webext-site-perms-header-with-gated-perms-midi-sysex = このアドオンは、{ $hostname } に MIDI 機器へのアクセス (SysEx 対応) を許可します。
webext-site-perms-header-with-gated-perms-serial = このアドオンは、{ $hostname } にシリアル機器へのアクセスを許可します。
webext-site-perms-description-gated-perms-midi =
    通常はシンセサイザーなどの接続して使う機器ですが、コンピューターに内蔵されている場合もあります。
    
    ウェブサイトは通常、MIDI 機器へのアクセスを許可されていません。不適切に使用すると、損害が生じたりセキュリティが損なわれたりするおそれがあります。
webext-site-perms-description-gated-perms-webserial =
    マイクロコントローラーや 3D プリンターなど、USB、シリアルポート、Bluetooth で接続する機器です。
    
    ウェブサイトがアクセスできる機器は、あなたが選択できます。
    
    ウェブサイトは通常、シリアル機器へのアクセスを許可されていません。不適切に使用すると、損害が生じたりセキュリティが損なわれたりするおそれがあります。
webext-site-perms-header-with-perms = { $extension } を追加しますか? この拡張機能は { $hostname } に次の機能を許可します:
webext-site-perms-header-unsigned-with-perms = { $extension } を追加しますか? この拡張機能は未検証です。悪意のある拡張機能は、個人情報を盗んだり、コンピューターに被害を与えたりするおそれがあります。提供元を信頼できる場合のみ追加してください。この拡張機能は { $hostname } に次の機能を許可します:
webext-site-perms-midi = MIDI 機器へのアクセス
webext-site-perms-midi-sysex = SysEx 対応の MIDI 機器へのアクセス
webext-site-perms-serial = シリアル機器へのアクセス
webext-colorway-theme-migration-notification-message = <b>カラーテーマは削除されました。</b> { -brand-shorter-name } のカラーテーマコレクションが更新されました。最新版はアドオンサイトで入手できます。
webext-colorway-theme-migration-notification-button = 最新のカラーテーマを入手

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
