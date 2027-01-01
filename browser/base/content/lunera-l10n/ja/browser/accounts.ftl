# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

account-finish-account-setup = アカウントの設定を完了
account-disconnected2 = アカウントが切断されました
account-send-to-all-devices = すべての端末に送信
account-manage-devices = 端末を管理…
account-reconnect = { $email } を再接続
account-verify = { $email } を認証
account-send-to-all-devices-titlecase = すべての端末に送信
account-manage-devices-titlecase = 端末を管理…
account-send-tab-to-device-verify-status = アカウントが未認証です
account-send-tab-to-device-verify2 = アカウントを認証
account-connection-title-2 = アカウント
account-connection-connected-with = このコンピューターは { $deviceName } と接続されました。
account-connection-connected-with-noname = このコンピューターは新しい端末と接続されました。
account-connection-connected = ログインしました
account-connection-disconnected = このコンピューターは切断されました。
account-single-tab-arriving-title = タブを受信しました
account-single-tab-arriving-from-device-title = { $deviceName } からのタブ
account-multiple-tabs-arriving-title = タブを受信しました
account-multiple-tabs-arriving-from-single-device =
    { $tabCount ->
       *[other] { $deviceName } から { $tabCount } 個のタブが届きました
    }
account-multiple-tabs-arriving-from-multiple-devices =
    { $tabCount ->
       *[other] 接続している端末から { $tabCount } 個のタブが届きました
    }
account-multiple-tabs-arriving-from-unknown-device =
    { $tabCount ->
       *[other] { $tabCount } 個のタブが届きました
    }
account-view-recently-closed-tabs = 最近閉じたタブを表示
account-tabs-closed-remotely =
    { $closedCount ->
       *[other] { $closedCount } 個の { -brand-short-name } のタブが閉じられました
    }

### en-US

## Variables:
##   $email (String): = Email address of user's Firefox Account.

## Displayed in the Send Tab/Page/Link to Device context menu when right clicking a tab, a page or a link.

## Displayed in the Send Tabs context menu when right clicking a tab, a page or a link
## and the Sync account is unverified. Redirects to the Sync preferences page.

## These strings are used in a notification shown when a new device joins the Firefox account.

## These strings are used in a notification shown when we're opening
## a single tab another device sent us to display.
## The body for this notification is the URL of the received tab.

# Used when a tab from a remote device arrives but the URL must be truncated.
# Should display the URL with an indication that it's been truncated.
# Variables:
#   $url (String): the portion of the URL that remains after truncation.
account-single-tab-arriving-truncated-url = { $url }…

## These strings are used in a notification shown when we're opening
## multiple tabs another device or devices sent us to display.
## Variables:
##   $tabCount (Number): the number of tabs received

## These strings are used in notifications in which the user remotely closed
## tabs from other devices
## Variables:
##   $closedCount (Number): the number of tabs closed
