# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

aboutDialog-title =
    .title = { -brand-full-name } について
releaseNotes-link = 更新情報
update-checkForUpdatesButton =
    .label = 更新を確認
    .accesskey = C
update-updateButton =
    .label = 再起動して { -brand-shorter-name } を更新
    .accesskey = R
update-checkingForUpdates = 更新を確認中…
settings-update-checking-for-updates =
    .label = 更新を確認中…
settings-update-downloading-2 =
    .label = 更新をダウンロード中 — { $transfer }
aboutdialog-update-downloading = 更新をダウンロード中 — <label data-l10n-name="download-status">{ $transfer }</label>
update-applying = 更新を適用中…
settings-update-applying =
    .label = 更新を適用中…
update-failed = 更新に失敗しました。<label data-l10n-name="failed-link">最新版をダウンロード</label>
update-failed-main = 更新に失敗しました。<a data-l10n-name="failed-link-main">最新版をダウンロード</a>
update-policy-disabled = 組織により更新が無効化されています
settings-update-policy-disabled =
    .label = 組織により更新が無効化されています
update-noUpdatesFound = { -brand-short-name } は最新版です
settings-update-no-updates-found =
    .label = { -brand-short-name } は最新版です
aboutdialog-update-checking-failed = 更新の確認に失敗しました。
settings-update-checking-failed =
    .label = 更新の確認に失敗しました。
update-otherInstanceHandlingUpdates = { -brand-short-name } は別のインスタンスで更新中です
settings-update-other-instance-handling-updates =
    .label = { -brand-short-name } は別のインスタンスで更新中です
aboutdialog-update-manual-with-link = 更新は <label data-l10n-name="manual-link">{ $displayUrl }</label> から入手できます
settings-update-manual-with-link = 更新は <a data-l10n-name="manual-link">{ $displayUrl }</a> から入手できます
update-unsupported = このシステムではこれ以上更新できません。<label data-l10n-name="unsupported-link">詳細</label>
settings-update-unsupported = このシステムではこれ以上更新できません。<a data-l10n-name="unsupported-link">詳細</a>
update-restarting = 再起動中…
settings-update-restarting =
    .label = 再起動中…
update-internal-error2 = 内部エラーのため更新を確認できません。更新は <label data-l10n-name="manual-link">{ $displayUrl }</label> から入手できます
settings-update-internal-error = 内部エラーのため更新を確認できません。更新は <a data-l10n-name="manual-link">{ $displayUrl }</a> から入手できます
aboutdialog-channel-description = 現在の更新チャンネルは <label data-l10n-name="current-channel">{ $channel }</label> です。
warningDesc-version = { -brand-short-name } は実験的なバージョンで、動作が不安定な場合があります。
aboutdialog-help-user = { -brand-product-name } ヘルプ
aboutdialog-submit-feedback = フィードバックを送信
community-exp = <label data-l10n-name="community-exp-mozillaLink">{ -vendor-short-name }</label> は、ウェブをオープンで誰もが利用できるものに保つために活動する<label data-l10n-name="community-exp-creditsLink">グローバルコミュニティ</label>です。
community-2 = { -brand-short-name } は、ウェブをオープンで誰もが利用できるものに保つために活動する<label data-l10n-name="community-creditsLink">グローバルコミュニティ</label>、<label data-l10n-name="community-mozillaLink">{ -vendor-short-name }</label> が開発しています。
helpus = ご協力いただけますか? <label data-l10n-name="helpus-donateLink">寄付する</label>か、<label data-l10n-name="helpus-getInvolvedLink">活動に参加できます</label>
bottomLinks-license = ライセンス情報
bottom-links-terms = 利用規約
bottom-links-privacy = プライバシー通知
aboutDialog-version = { $version } ({ $bits } ビット)
aboutDialog-version-nightly = { $version } ({ $isodate }) ({ $bits } ビット)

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
