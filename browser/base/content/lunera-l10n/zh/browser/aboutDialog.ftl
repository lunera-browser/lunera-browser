# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

aboutDialog-title =
    .title = 关于 { -brand-full-name }
releaseNotes-link = 新变化
update-checkForUpdatesButton =
    .label = 检查更新
    .accesskey = C
update-updateButton =
    .label = 重启以更新 { -brand-shorter-name }
    .accesskey = R
update-checkingForUpdates = 正在检查更新…
settings-update-checking-for-updates =
    .label = 正在检查更新…
settings-update-downloading-2 =
    .label = 正在下载更新 — { $transfer }
aboutdialog-update-downloading = 正在下载更新 — <label data-l10n-name="download-status">{ $transfer }</label>
update-applying = 正在应用更新…
settings-update-applying =
    .label = 正在应用更新…
update-failed = 更新失败。<label data-l10n-name="failed-link">下载最新版本</label>
update-failed-main = 更新失败。<a data-l10n-name="failed-link-main">下载最新版本</a>
update-policy-disabled = 您的组织已禁用更新
settings-update-policy-disabled =
    .label = 您的组织已禁用更新
update-noUpdatesFound = { -brand-short-name } 已是最新版本
settings-update-no-updates-found =
    .label = { -brand-short-name } 已是最新版本
aboutdialog-update-checking-failed = 检查更新失败。
settings-update-checking-failed =
    .label = 检查更新失败。
update-otherInstanceHandlingUpdates = { -brand-short-name } 正由另一实例更新
settings-update-other-instance-handling-updates =
    .label = { -brand-short-name } 正由另一实例更新
aboutdialog-update-manual-with-link = 可在此获取更新：<label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-manual-with-link = 可在此获取更新：<a data-l10n-name="manual-link">{ $displayUrl }</a>
update-unsupported = 此系统无法再进行更新。<label data-l10n-name="unsupported-link">详细了解</label>
settings-update-unsupported = 此系统无法再进行更新。<a data-l10n-name="unsupported-link">详细了解</a>
update-restarting = 正在重启…
settings-update-restarting =
    .label = 正在重启…
update-internal-error2 = 由于内部错误，无法检查更新。可在此获取更新：<label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-internal-error = 由于内部错误，无法检查更新。可在此获取更新：<a data-l10n-name="manual-link">{ $displayUrl }</a>
aboutdialog-channel-description = 您当前使用的是<label data-l10n-name="current-channel">{ $channel }</label>更新通道。
warningDesc-version = { -brand-short-name } 处于实验阶段，可能不稳定。
aboutdialog-help-user = { -brand-product-name } 帮助
aboutdialog-submit-feedback = 提交反馈
community-exp = <label data-l10n-name="community-exp-mozillaLink">{ -vendor-short-name }</label> 是一个<label data-l10n-name="community-exp-creditsLink">全球社区</label>，致力于让网络保持开放、公共、人人可用。
community-2 = { -brand-short-name } 由 <label data-l10n-name="community-mozillaLink">{ -vendor-short-name }</label> 设计，这是一个<label data-l10n-name="community-creditsLink">全球社区</label>，致力于让网络保持开放、公共、人人可用。
helpus = 想帮忙吗？<label data-l10n-name="helpus-donateLink">捐款</label>或<label data-l10n-name="helpus-getInvolvedLink">参与其中</label>
bottomLinks-license = 许可信息
bottom-links-terms = 使用条款
bottom-links-privacy = 隐私声明
aboutDialog-version = { $version } ({ $bits } 位)
aboutDialog-version-nightly = { $version } ({ $isodate }) ({ $bits } 位)

### en-US

## Variables:
##   $transfer (string) - Transfer progress.

##

## Variables:
##   $displayUrl (String): URL to page with download instructions. Example: www.mozilla.org/firefox/nightly/

##

# Example of resulting string: 131.0a1 (aarch64)
# Variables:
#   $version (String): version of Firefox, e.g. 66.0.1
#   $arch (String): name of the architecture (arm, aarch64, etc.)
aboutdialog-version-arch = { $version } ({ $arch })

# Example of resulting string: 131.0a1 (2024-08-27) (aarch64)
# Variables:
#   $version (String): version of Firefox for Nightly builds, e.g. 66.0a1
#   $isodate (String): date in ISO format, e.g. 2019-01-16
#   $arch (String): name of the architecture (arm, aarch64, etc.)
aboutdialog-version-arch-nightly = { $version } ({ $isodate }) ({ $arch })
