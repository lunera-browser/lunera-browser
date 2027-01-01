# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

fxa-toolbar-sync-syncing2 = 正在同步…
sync-disconnect-dialog-title2 = 要断开连接吗？
sync-disconnect-dialog-body = { -brand-product-name } 将停止同步您的账户，但不会删除此设备上的任何浏览数据。
sync-disconnect-dialog-button = 断开连接
fxa-signout-dialog-title2 = 要退出账户吗？
fxa-signout-dialog-body = 已同步的数据将保留在您的账户中。
fxa-signout-dialog2-button = 退出登录
fxa-signout-dialog2-checkbox = 删除此设备上的数据（密码、历史记录、书签等）
fxa-menu-sync-settings =
    .label = 同步设置
fxa-menu-turn-on-sync =
    .value = 开启同步
fxa-menu-turn-on-sync-default = 开启同步
fxa-menu-connect-another-device =
    .label = 连接其他设备…
fxa-menu-send-to-device =
    .label =
        { $tabCount ->
            [1] 发送到设备
           *[other] 将 { $tabCount } 个标签页发送到设备
        }
fxa-menu-send-to-mobile =
    .label =
        { $tabCount ->
            [1] 发送到手机
           *[other] 将 { $tabCount } 个标签页发送到手机
        }
fxa-menu-send-to-mobile-sign-in = 登录以发送标签页
fxa-menu-send-to-mobile-turn-on-sync = 开启同步以发送标签页
fxa-menu-send-to-mobile-connect-device = 连接设备以发送标签页
fxa-menu-send-to-mobile-device-missing2 = 没有看到您的设备？
fxviewtabrow-send-to-mobile-not-verified = 账户未验证
fxviewtabrow-send-to-mobile-verify-account = 验证您的账户
fxa-menu-send-tab-to-device-syncnotready =
    .label = 正在同步设备…
fxa-menu-send-tab-to-device-description = 将标签页即时发送到您已登录的任意设备。
fxa-menu-sign-out =
    .label = 退出登录…
fxa-menu-sync-description = 随时随地访问您的网络
fxa-avatar-sign-in = 登录
fxa-avatar-sign-up = 注册
fxa-avatar-tooltip =
    .tooltiptext = 登录您的账户
sync-setup-verify-continue = 继续
sync-setup-verify-title = 合并警告
sync-setup-verify-heading = 确定要登录同步吗？
sync-setup-verify-description = 此计算机上此前有其他用户登录过同步。登录会将此浏览器的书签、密码和其他设置与 { $email } 合并
sync-profile-different-account-title = 此配置文件已达账户上限
sync-profile-different-account-header = 此配置文件曾与其他账户同步
sync-profile-different-account-description = 为使数据保持有序和安全，每个 { -brand-product-name } 配置文件只能与一个账户同步。要使用 { $acctEmail } 登录，请创建新的配置文件。
sync-profile-different-account-title-merge = 配置文件已与其他账户同步
sync-profile-different-account-description-merge = 为使数据保持有序和安全，建议您创建新的配置文件并使用 { $acctEmail } 登录。如果选择在此配置文件上继续同步，两个账户的数据将在“{ $profileName }”上永久合并。
sync-account-in-use-header = 账户已在使用
sync-account-in-use-header-merge = { $acctEmail } 已登录到“{ $otherProfile }”配置文件
sync-account-in-use-description = 在此计算机上，此账户只能关联一个配置文件。
sync-account-already-signed-in-header = 此账户已登录到另一个配置文件。要同步两个配置文件吗？
sync-account-in-use-description-merge = { $acctEmail } 已在此计算机上登录到“{ $otherProfile }”配置文件。同步“{ $currentProfile }”配置文件将永久合并两个配置文件的数据，例如密码和书签。
sync-button-switch-profile = 切换到“{ $profileName }”
sync-button-create-profile = 创建新的配置文件
sync-button-sync-and-merge = 同步并合并数据
sync-button-sync-profile = 同步“{ $profileName }”

### en-US

## The following strings are for displaying elements in the FxA send tab submenu to prompt users to sign in, enable sync, pair a device, troubleshoot device issues, or verify account.

##

## Dialog strings that we show the user when signing into Mozilla account/setting up sync

##

## Sync warning strings that support the browser profiles feature, these will be shown when the user might be merging data
