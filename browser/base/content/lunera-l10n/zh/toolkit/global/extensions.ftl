# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webext-perms-header2 = 添加 { $extension }
webext-perms-list-intro-unsigned = 此未经验证的扩展可能危及您的隐私或设备安全。请仅在信任其来源时添加。
webext-perms-sideload-header = 已添加 { $extension }
webext-perms-optional-perms-header2 = { $extension } 请求额外权限
webext-perms-header-required-perms = 必需权限：
webext-perms-header-optional-settings = 可选设置：
webext-perms-header-update-required-perms = 新增的必需权限：
webext-perms-header-optional-required-perms = 新权限：
webext-perms-header-data-collection-perms = 必需的数据收集：
webext-perms-header-data-collection-is-none = 数据收集：
webext-perms-header-update-data-collection-perms = 新增的必需数据收集：
webext-perms-header-optional-data-collection-perms = 新的数据收集：
webext-perms-add =
    .label = 添加
    .accesskey = A
webext-perms-cancel =
    .label = 取消
    .accesskey = C
webext-perms-sideload-text = 您计算机上的其他程序安装了一个可能影响浏览器的附加组件。请查看此附加组件请求的权限，然后选择“启用”或“取消”（保持停用）。
webext-perms-sideload-text-no-perms = 您计算机上的其他程序安装了一个可能影响浏览器的附加组件。请选择“启用”或“取消”（保持停用）。
webext-perms-sideload-enable =
    .label = 启用
    .accesskey = E
webext-perms-sideload-cancel =
    .label = 取消
    .accesskey = C
webext-perms-update-text2 = { $extension } 有更新。您必须批准新权限后，新版本才会安装。选择“取消”将保留当前的扩展版本。
webext-perms-update-accept =
    .label = 更新
    .accesskey = U
webext-perms-optional-perms-list-intro = 它想要：
webext-perms-optional-perms-allow =
    .label = 允许
    .accesskey = A
webext-perms-optional-perms-deny =
    .label = 拒绝
    .accesskey = D
webext-perms-host-description-all-urls = 访问您在所有网站的数据
webext-perms-host-description-file-urls = 访问您计算机上的本地文件
webext-perms-host-description-wildcard = 访问您在 { $domain } 域名下各网站的数据
webext-perms-host-description-one-site = 访问您在 { $domain } 的数据
webext-perms-host-description-one-domain = 访问您在 { $domain } 各域名下网站的数据
webext-perms-host-description-multiple-domains =
    { $domainCount ->
       *[other] 访问您在 { $domainCount } 个域名下网站的数据
    }
webext-perms-description-data-none = 开发者声明此扩展无需收集数据。
webext-perms-description-data-some = 开发者声明此扩展会收集：{ $permissions }
webext-perms-description-data-some-update = 开发者声明此扩展将收集：{ $permissions }
webext-perms-description-data-some-optional = 开发者声明此扩展想要收集：{ $permissions }
webext-perms-update-text-with-data-collection = { $extension } 需要新的设置才能更新
webext-perms-update-list-intro-with-data-collection = 取消可保留当前版本和设置；更新则获取新版本并批准更改。
webext-perms-optional-text-with-data-collection = { $extension } 请求额外设置
webext-perms-optional-text-with-data-collection-only = { $extension } 请求额外的数据收集
webext-site-perms-header-with-gated-perms-midi = 此附加组件会让 { $hostname } 访问您的 MIDI 设备。
webext-site-perms-header-with-gated-perms-midi-sysex = 此附加组件会让 { $hostname } 访问您的 MIDI 设备（支持 SysEx）。
webext-site-perms-header-with-gated-perms-serial = 此附加组件会让 { $hostname } 访问您的串行设备。
webext-site-perms-description-gated-perms-midi =
    这类设备通常是音频合成器等外接设备，也可能内置于您的计算机中。
    
    通常不允许网站访问 MIDI 设备。使用不当可能造成损坏或危及安全。
webext-site-perms-description-gated-perms-webserial =
    这类设备包括微控制器、3D 打印机，以及其他通过 USB、串口或蓝牙连接的设备。
    
    您可以选择网站能访问哪些设备。
    
    通常不允许网站访问串行设备。使用不当可能造成损坏或危及安全。
webext-site-perms-header-with-perms = 要添加 { $extension } 吗？此扩展会向 { $hostname } 授予以下能力：
webext-site-perms-header-unsigned-with-perms = 要添加 { $extension } 吗？此扩展未经验证。恶意扩展可能窃取您的私人信息或危害您的计算机。请仅在信任其来源时添加。此扩展会向 { $hostname } 授予以下能力：
webext-site-perms-midi = 访问 MIDI 设备
webext-site-perms-midi-sysex = 访问支持 SysEx 的 MIDI 设备
webext-site-perms-serial = 访问串行设备
webext-colorway-theme-migration-notification-message = <b>您的配色主题已被移除。</b>{ -brand-shorter-name } 更新了配色主题系列。您可以在附加组件网站找到最新版本。
webext-colorway-theme-migration-notification-button = 获取更新的配色主题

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
