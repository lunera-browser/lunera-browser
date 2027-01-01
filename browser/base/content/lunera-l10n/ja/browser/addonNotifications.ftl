# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xpinstall-prompt = このサイトがコンピューターにソフトウェアをインストールするよう求めようとしましたが、{ -brand-short-name } がブロックしました。
xpinstall-prompt-header = { $host } にアドオンのインストールを許可しますか？
xpinstall-prompt-message = { $host } からアドオンをインストールしようとしています。続ける前に、このサイトが信頼できることを確認してください。
xpinstall-prompt-header-unknown = 不明なサイトにアドオンのインストールを許可しますか？
xpinstall-prompt-message-unknown = 不明なサイトからアドオンをインストールしようとしています。続ける前に、このサイトが信頼できることを確認してください。
xpinstall-prompt-dont-allow =
    .label = 許可しない
    .accesskey = D
xpinstall-prompt-never-allow =
    .label = 常に許可しない
    .accesskey = N
xpinstall-prompt-never-allow-and-report =
    .label = 不審なサイトを報告
    .accesskey = R
xpinstall-prompt-install =
    .label = インストールを続ける
    .accesskey = C
site-permission-install-first-prompt-midi-header = このサイトは MIDI (Musical Instrument Digital Interface) 機器へのアクセスを求めています。アドオンをインストールすると機器へのアクセスが有効になります。
site-permission-install-first-prompt-midi-message = このアクセスが安全であるとは限りません。このサイトを信頼できる場合のみ続けてください。
site-permission-install-first-prompt-serial-header = このサイトはシリアル機器へのアクセスを求めています。アドオンをインストールすると機器へのアクセスが有効になります。
site-permission-install-first-prompt-serial-message = このアクセスが安全であるとは限りません。このサイトを信頼できる場合のみ続けてください。
xpinstall-disabled-by-policy = ソフトウェアのインストールは組織によって無効にされています。
xpinstall-disabled = ソフトウェアのインストールは現在無効になっています。「有効にする」をクリックしてから、もう一度試してください。
xpinstall-disabled-button =
    .label = 有効にする
    .accesskey = n
addon-installation-blocked-by-policy = { $addonName } ({ $addonId }) は組織によってブロックされています。
addon-install-domain-blocked-by-policy = このサイトがコンピューターにソフトウェアをインストールするよう求めようとしましたが、組織によってブロックされました。
addon-install-full-screen-blocked = 全画面表示中や全画面表示に切り替える直前は、アドオンをインストールできません。
webext-perms-sideload-menu-item = { $addonName } が { -brand-short-name } に追加されました
webext-perms-update-menu-item = { $addonName } に新しい権限が必要です
webext-imported-addons = { -brand-short-name } にインポートした拡張機能のインストールを完了してください
addon-removal-title = { $name } を削除しますか？
addon-removal-button = 削除
addon-removal-abuse-report-checkbox = この拡張機能を { -vendor-short-name } に通報する
addon-mlmodel-removal-body = このモデルを使う機能や拡張機能を使用すると、モデルは再び追加されます。
addon-downloading-and-verifying =
    { $addonCount ->
        [1] アドオンをダウンロードして検証しています…
       *[other] { $addonCount } 個のアドオンをダウンロードして検証しています…
    }
addon-download-verifying = 検証中
addon-install-cancel-button =
    .label = キャンセル
    .accesskey = C
addon-install-accept-button =
    .label = 追加
    .accesskey = A
addon-confirm-install-message =
    { $addonCount ->
        [1] このサイトが { -brand-short-name } にアドオンをインストールしようとしています:
       *[other] このサイトが { -brand-short-name } に { $addonCount } 個のアドオンをインストールしようとしています:
    }
addon-confirm-install-unsigned-message =
    { $addonCount ->
        [1] 注意: このサイトが { -brand-short-name } に未検証のアドオンをインストールしようとしています。自己責任で続けてください。
       *[other] 注意: このサイトが { -brand-short-name } に { $addonCount } 個の未検証のアドオンをインストールしようとしています。自己責任で続けてください。
    }
addon-confirm-install-some-unsigned-message =
    { $addonCount ->
       *[other] 注意: このサイトが { -brand-short-name } に { $addonCount } 個のアドオンをインストールしようとしています。一部は未検証です。自己責任で続けてください。
    }
addon-install-error-network-failure = 接続に失敗したため、アドオンをダウンロードできませんでした。
addon-install-error-incorrect-hash = { -brand-short-name } が想定していたアドオンと一致しないため、アドオンをインストールできませんでした。
addon-install-error-corrupt-file = このサイトからダウンロードしたアドオンは壊れているようなので、インストールできませんでした。
addon-install-error-file-access = { -brand-short-name } が必要なファイルを変更できないため、{ $addonName } をインストールできませんでした。
addon-install-error-not-signed = このサイトが未検証のアドオンをインストールしようとしましたが、{ -brand-short-name } がブロックしました。
addon-install-error-invalid-domain = アドオン { $addonName } はこの場所からインストールできません。
addon-install-error-no-addon-name-file-access = { -brand-short-name } が必要なファイルを変更できないため、アドオンをインストールできませんでした。
addon-local-install-error-network-failure = ファイルシステムのエラーにより、このアドオンをインストールできませんでした。
addon-local-install-error-incorrect-hash = { -brand-short-name } が想定していたアドオンと一致しないため、このアドオンをインストールできませんでした。
addon-local-install-error-corrupt-file = このアドオンは壊れているようなので、インストールできませんでした。
addon-local-install-error-file-access = { -brand-short-name } が必要なファイルを変更できないため、{ $addonName } をインストールできませんでした。
addon-local-install-error-not-signed = このアドオンは検証されていないため、インストールできませんでした。
addon-local-install-no-addon-name-error-file-access = { -brand-short-name } が必要なファイルを変更できないため、アドオンをインストールできませんでした。
addon-install-error-incompatible = { -brand-short-name } { $appVersion } と互換性がないため、{ $addonName } をインストールできませんでした。
addon-install-error-hard-blocked = { $addonName } はアドオンのポリシーに違反しているため、{ -brand-short-name } にインストールできません。
addon-install-error-soft-blocked2 = { $addonName } は制限されているため、{ -brand-short-name } にインストールできません。
addon-install-error-admin-install-only = { $addonName } はユーザー自身ではインストールできません。エンタープライズポリシーを使う組織のみがインストールできます。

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
