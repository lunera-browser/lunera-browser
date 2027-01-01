# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

account-finish-account-setup = 完成账户设置
account-disconnected2 = 账户已断开连接
account-send-to-all-devices = 发送到所有设备
account-manage-devices = 管理设备…
account-reconnect = 重新连接 { $email }
account-verify = 验证 { $email }
account-send-to-all-devices-titlecase = 发送到所有设备
account-manage-devices-titlecase = 管理设备…
account-send-tab-to-device-verify-status = 账户未验证
account-send-tab-to-device-verify2 = 验证您的账户
account-connection-title-2 = 账户
account-connection-connected-with = 此计算机现已与 { $deviceName } 连接。
account-connection-connected-with-noname = 此计算机现已与一台新设备连接。
account-connection-connected = 您已成功登录
account-connection-disconnected = 此计算机已断开连接。
account-single-tab-arriving-title = 收到标签页
account-single-tab-arriving-from-device-title = 来自 { $deviceName } 的标签页
account-multiple-tabs-arriving-title = 收到标签页
account-multiple-tabs-arriving-from-single-device =
    { $tabCount ->
       *[other] 收到来自 { $deviceName } 的 { $tabCount } 个标签页
    }
account-multiple-tabs-arriving-from-multiple-devices =
    { $tabCount ->
       *[other] 收到来自已连接设备的 { $tabCount } 个标签页
    }
account-multiple-tabs-arriving-from-unknown-device =
    { $tabCount ->
       *[other] 收到 { $tabCount } 个标签页
    }
account-view-recently-closed-tabs = 查看最近关闭的标签页
account-tabs-closed-remotely =
    { $closedCount ->
       *[other] 已关闭 { $closedCount } 个 { -brand-short-name } 标签页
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
