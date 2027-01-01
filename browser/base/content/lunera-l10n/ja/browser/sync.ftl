# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

fxa-toolbar-sync-syncing2 = 同期中…
sync-disconnect-dialog-title2 = 接続を解除しますか?
sync-disconnect-dialog-body = { -brand-product-name } はアカウントの同期を停止しますが、この端末の閲覧データは削除されません。
sync-disconnect-dialog-button = 接続を解除
fxa-signout-dialog-title2 = アカウントからログアウトしますか?
fxa-signout-dialog-body = 同期したデータはアカウントに残ります。
fxa-signout-dialog2-button = ログアウト
fxa-signout-dialog2-checkbox = この端末からデータを削除する (パスワード、履歴、ブックマークなど)
fxa-menu-sync-settings =
    .label = 同期の設定
fxa-menu-turn-on-sync =
    .value = 同期をオンにする
fxa-menu-turn-on-sync-default = 同期をオンにする
fxa-menu-connect-another-device =
    .label = 他の端末を接続…
fxa-menu-send-to-device =
    .label =
        { $tabCount ->
            [1] 端末へ送る
           *[other] { $tabCount } 個のタブを端末へ送る
        }
fxa-menu-send-to-mobile =
    .label =
        { $tabCount ->
            [1] モバイルへ送る
           *[other] { $tabCount } 個のタブをモバイルへ送る
        }
fxa-menu-send-to-mobile-sign-in = ログインしてタブを送る
fxa-menu-send-to-mobile-turn-on-sync = 同期をオンにしてタブを送る
fxa-menu-send-to-mobile-connect-device = 端末を接続してタブを送る
fxa-menu-send-to-mobile-device-missing2 = 端末が表示されませんか?
fxviewtabrow-send-to-mobile-not-verified = アカウントが未認証です
fxviewtabrow-send-to-mobile-verify-account = アカウントを認証
fxa-menu-send-tab-to-device-syncnotready =
    .label = 端末を同期中…
fxa-menu-send-tab-to-device-description = ログインしているどの端末にもすぐにタブを送れます。
fxa-menu-sign-out =
    .label = ログアウト…
fxa-menu-sync-description = どこからでも自分のウェブにアクセス
fxa-avatar-sign-in = ログイン
fxa-avatar-sign-up = 登録
fxa-avatar-tooltip =
    .tooltiptext = アカウントにログイン
sync-setup-verify-continue = 続行
sync-setup-verify-title = 統合の警告
sync-setup-verify-heading = ログインして同期してもよろしいですか?
sync-setup-verify-description = このコンピューターでは以前、別のユーザーが同期にログインしていました。ログインすると、このブラウザーのブックマーク、パスワード、その他の設定が { $email } と統合されます
sync-profile-different-account-title = このプロファイルのアカウント数が上限に達しました
sync-profile-different-account-header = このプロファイルは以前、別のアカウントと同期されていました
sync-profile-different-account-description = データを整理して安全に保つため、各 { -brand-product-name } プロファイルは 1 つのアカウントとのみ同期できます。{ $acctEmail } でログインするには、新しいプロファイルを作成してください。
sync-profile-different-account-title-merge = 別のアカウントと同期されたプロファイル
sync-profile-different-account-description-merge = データを整理して安全に保つため、新しいプロファイルを作成して { $acctEmail } でログインすることをおすすめします。このプロファイルで同期を続けると、両方のアカウントのデータが “{ $profileName }” で完全に統合されます。
sync-account-in-use-header = アカウントは使用中です
sync-account-in-use-header-merge = { $acctEmail } はすでに “{ $otherProfile }” プロファイルでログインしています
sync-account-in-use-description = このアカウントは、このコンピューターの 1 つのプロファイルにのみ関連付けられます。
sync-account-already-signed-in-header = このアカウントは別のプロファイルでログインしています。両方のプロファイルを同期しますか?
sync-account-in-use-description-merge = { $acctEmail } はこのコンピューターの “{ $otherProfile }” プロファイルでログインしています。“{ $currentProfile }” プロファイルを同期すると、パスワードやブックマークなど両方のプロファイルのデータが完全に統合されます。
sync-button-switch-profile = “{ $profileName }” に切り替える
sync-button-create-profile = 新しいプロファイルを作成
sync-button-sync-and-merge = データを同期して統合
sync-button-sync-profile = “{ $profileName }” を同期

### en-US

## The following strings are for displaying elements in the FxA send tab submenu to prompt users to sign in, enable sync, pair a device, troubleshoot device issues, or verify account.

##

## Dialog strings that we show the user when signing into Mozilla account/setting up sync

##

## Sync warning strings that support the browser profiles feature, these will be shown when the user might be merging data
