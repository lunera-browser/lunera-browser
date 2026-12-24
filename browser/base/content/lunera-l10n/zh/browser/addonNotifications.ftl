# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xpinstall-prompt = { -brand-short-name } 阻止了此网站请求在您的计算机上安装软件。
xpinstall-prompt-header = 要允许 { $host } 安装附加组件吗？
xpinstall-prompt-message = 您正尝试从 { $host } 安装附加组件。继续之前，请确保您信任此网站。
xpinstall-prompt-header-unknown = 要允许未知网站安装附加组件吗？
xpinstall-prompt-message-unknown = 您正尝试从未知网站安装附加组件。继续之前，请确保您信任此网站。
xpinstall-prompt-dont-allow =
    .label = 不允许
    .accesskey = D
xpinstall-prompt-never-allow =
    .label = 永不允许
    .accesskey = N
xpinstall-prompt-never-allow-and-report =
    .label = 举报可疑网站
    .accesskey = R
xpinstall-prompt-install =
    .label = 继续安装
    .accesskey = C
site-permission-install-first-prompt-midi-header = 此网站请求访问您的 MIDI（乐器数字接口）设备。安装附加组件即可启用设备访问。
site-permission-install-first-prompt-midi-message = 此访问不保证安全。仅在您信任此网站时继续。
site-permission-install-first-prompt-serial-header = 此网站请求访问您的串行设备。安装附加组件即可启用设备访问。
site-permission-install-first-prompt-serial-message = 此访问不保证安全。仅在您信任此网站时继续。
xpinstall-disabled-by-policy = 您的组织已禁止安装软件。
xpinstall-disabled = 目前已禁止安装软件。请点击“启用”后重试。
xpinstall-disabled-button =
    .label = 启用
    .accesskey = n
addon-installation-blocked-by-policy = { $addonName }（{ $addonId }）已被您的组织阻止。
addon-install-domain-blocked-by-policy = 您的组织阻止了此网站请求在您的计算机上安装软件。
addon-install-full-screen-blocked = 进入全屏模式之前或处于全屏模式时，不允许安装附加组件。
webext-perms-sideload-menu-item = { $addonName } 已添加到 { -brand-short-name }
webext-perms-update-menu-item = { $addonName } 需要新的权限
webext-imported-addons = 完成安装导入到 { -brand-short-name } 的扩展
addon-removal-title = 要移除 { $name } 吗？
addon-removal-button = 移除
addon-removal-abuse-report-checkbox = 向 { -vendor-short-name } 举报此扩展
addon-mlmodel-removal-body = 如果您使用依赖此模型的功能或扩展，它会被重新添加。
addon-downloading-and-verifying =
    { $addonCount ->
        [1] 正在下载并验证附加组件…
       *[other] 正在下载并验证 { $addonCount } 个附加组件…
    }
addon-download-verifying = 正在验证
addon-install-cancel-button =
    .label = 取消
    .accesskey = C
addon-install-accept-button =
    .label = 添加
    .accesskey = A
addon-confirm-install-message =
    { $addonCount ->
        [1] 此网站想在 { -brand-short-name } 中安装一个附加组件：
       *[other] 此网站想在 { -brand-short-name } 中安装 { $addonCount } 个附加组件：
    }
addon-confirm-install-unsigned-message =
    { $addonCount ->
        [1] 注意：此网站想在 { -brand-short-name } 中安装一个未经验证的附加组件。继续操作需自担风险。
       *[other] 注意：此网站想在 { -brand-short-name } 中安装 { $addonCount } 个未经验证的附加组件。继续操作需自担风险。
    }
addon-confirm-install-some-unsigned-message =
    { $addonCount ->
       *[other] 注意：此网站想在 { -brand-short-name } 中安装 { $addonCount } 个附加组件，其中一些未经验证。继续操作需自担风险。
    }
addon-install-error-network-failure = 由于连接失败，无法下载该附加组件。
addon-install-error-incorrect-hash = 无法安装该附加组件，因为它与 { -brand-short-name } 预期的附加组件不符。
addon-install-error-corrupt-file = 无法安装从此网站下载的附加组件，因为它似乎已损坏。
addon-install-error-file-access = 无法安装 { $addonName }，因为 { -brand-short-name } 无法修改所需文件。
addon-install-error-not-signed = { -brand-short-name } 已阻止此网站安装未经验证的附加组件。
addon-install-error-invalid-domain = 无法从此位置安装附加组件 { $addonName }。
addon-install-error-no-addon-name-file-access = 无法安装该附加组件，因为 { -brand-short-name } 无法修改所需文件。
addon-local-install-error-network-failure = 由于文件系统错误，无法安装此附加组件。
addon-local-install-error-incorrect-hash = 无法安装此附加组件，因为它与 { -brand-short-name } 预期的附加组件不符。
addon-local-install-error-corrupt-file = 无法安装此附加组件，因为它似乎已损坏。
addon-local-install-error-file-access = 无法安装 { $addonName }，因为 { -brand-short-name } 无法修改所需文件。
addon-local-install-error-not-signed = 无法安装此附加组件，因为它未经验证。
addon-local-install-no-addon-name-error-file-access = 无法安装该附加组件，因为 { -brand-short-name } 无法修改所需文件。
addon-install-error-incompatible = 无法安装 { $addonName }，因为它与 { -brand-short-name } { $appVersion } 不兼容。
addon-install-error-hard-blocked = { $addonName } 违反了附加组件政策，无法在 { -brand-short-name } 上安装。
addon-install-error-soft-blocked2 = { $addonName } 受到限制，无法在 { -brand-short-name } 上安装。
addon-install-error-admin-install-only = 您无法以最终用户身份安装 { $addonName }，它只能由组织通过企业策略安装。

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
