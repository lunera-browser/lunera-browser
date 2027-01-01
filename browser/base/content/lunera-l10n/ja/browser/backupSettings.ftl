# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

backup-folder-name = { -brand-product-name } の復元
settings-data-backup-header2 =
    .label = バックアップ
    .description = ブックマーク、履歴などのデータを自動的に保護します。
settings-data-backup-toggle = バックアップを管理
settings-data-backup-toggle-on2 =
    .label = バックアップを有効にする
settings-data-backup-toggle-off2 =
    .label = バックアップを無効にする
settings-data-backup-trigger-button = 今すぐバックアップ
settings-data-backup-in-progress-button = バックアップ中…
settings-data-backup-in-progress-message =
    .message = バックアップ中…
settings-data-backup-last-backup-date = 前回のバックアップ: { DATETIME($date, timeStyle: "short") }、{ DATETIME($date, dateStyle: "short") }
settings-data-backup-scheduled-backups-on2 =
    .label = バックアップはオンです
settings-data-backup-scheduled-backups-off2 =
    .label = バックアップはオフです
settings-data-backup-last-backup-location2 =
    .label = バックアップの保存先
settings-data-backup-last-backup-location-show-in-folder = フォルダーを開く
settings-data-backup-last-backup-location-edit = 変更…
settings-data-create-backup-error = { DATETIME($date, timeStyle: "short") }、{ DATETIME($date, dateStyle: "short") } のバックアップ作成中にエラーが発生しました
settings-data-backup-last-backup-filename = ファイル名: { $fileName }
settings-data-backup-restore-scheduled-on =
    .label = データを復元
    .description = 前回バックアップした時点の { -brand-product-name } のデータを復元します。
settings-data-backup-restore-scheduled-off =
    .label = データを復元
    .description = 他の端末の { -brand-product-name } のバックアップを使ってデータを復元します。
settings-sensitive-data =
    .label = 機密データ
settings-sensitive-data-encryption-description = パスワードと支払い方法もバックアップし、暗号化ですべてのデータを安全に保ちます。
settings-data-toggle-encryption-label2 =
    .label = 機密データをバックアップ
    .description = パスワードと支払い方法もバックアップし、暗号化ですべてのデータを安全に保ちます。
settings-data-toggle-encryption-support-link = 詳細
settings-data-change-password2 =
    .label = パスワードを変更
turn-on-scheduled-backups-header = バックアップを有効にする
turn-on-scheduled-backups-description = { -brand-short-name } は 24 時間ごとにデータのスナップショットを作成します。問題が起きたときや新しい端末に移るときに復元できます。
turn-on-scheduled-backups-support-link = バックアップされる内容
turn-on-scheduled-backups-location-label = 保存先
turn-on-scheduled-backups-location-default-folder =
    .value = { $recommendedFolder } (推奨)
turn-on-scheduled-backups-location-choose-button =
    { PLATFORM() ->
        [macos] 選択…
       *[other] 参照…
    }
turn-on-scheduled-backups-encryption-label = 機密データをバックアップ
turn-on-scheduled-backups-encryption-create-password-label = パスワード
turn-on-scheduled-backups-encryption-repeat-password-label = パスワードを再入力
turn-on-scheduled-backups-cancel-button = キャンセル
turn-on-scheduled-backups-confirm-button = バックアップを有効にする
turn-on-scheduled-backups-error-file-system = 選択したバックアップフォルダーに問題があります。別のフォルダーを選んで再試行してください。
backup-error-file-system = { -brand-short-name } のバックアップ中に、選択したバックアップフォルダーで問題が発生しました。
turn-off-scheduled-backups-header = バックアップを無効にしますか?
turn-off-scheduled-backups-description = すべてのバックアップデータも削除されます。この操作は取り消せません。
turn-off-scheduled-backups-support-link = 詳細
turn-off-scheduled-backups-cancel-button = キャンセル
turn-off-scheduled-backups-confirm-button = 無効にしてバックアップを削除
restore-from-backup-header = データを復元
restore-from-backup-support-link1 = 復元される内容
restore-from-backup-filepicker-label = バックアップファイル
restore-from-backup-filepicker-title = バックアップファイルを選択:
restore-from-backup-file-choose-button =
    { PLATFORM() ->
        [macos] 選択…
       *[other] 参照…
    }
restore-from-backup-password-label = パスワード
restore-from-backup-password-description = 暗号化されたバックアップのロックを解除します。
restore-from-backup-cancel-button = キャンセル
restore-from-backup-confirm-button = 復元して再起動
restore-from-backup-restoring-button = 復元中…
restore-from-backup-type-group-label =
    .label = 現在のプロファイルを置き換えますか?
restore-from-backup-type-replace =
    .label = すべてのデータをこのバックアップで置き換える
restore-from-backup-type-add =
    .label = データを保持して新しいプロファイルを作成
restore-from-backup-profiles-disabled-message = 現在の { -brand-short-name } のデータはすべてバックアップの内容に置き換えられます。
backup-service-error-incorrect-password = パスワードが違います。<a data-l10n-name="incorrect-password-support-link">まだ問題がありますか?</a>
backup-service-error-corrupt-file =
    .heading = このファイルは使用できません
    .message = バックアップファイルに問題があります。別のファイルを選んで再試行してください。
backup-service-error-unsupported-version =
    .heading = このファイルは使用できません
    .message = 選択したファイルは、このバージョンの { -brand-short-name } と互換性がありません。別のファイルを選んで再試行してください。
backup-service-error-unsupported-application =
    .heading = このファイルは使用できません
    .message = 選択したファイルは { -brand-short-name } で作成されたものではありません。別のファイルを選んで再試行してください。
backup-service-error-recovery-failed =
    .heading = { -brand-short-name } を復元できませんでした
    .message = { -brand-short-name } を再起動して、もう一度バックアップの復元を試してください。
backup-service-error-went-wrong2 =
    .heading = バックアップ中に問題が発生しました。
    .message = 数分後にもう一度お試しください。
enable-backup-encryption-header = 機密データをバックアップ
enable-backup-encryption-support-link = 詳細
enable-backup-encryption-create-password-label = パスワード
enable-backup-encryption-repeat-password-label = パスワードを再入力
enable-backup-encryption-cancel-button = キャンセル
enable-backup-encryption-confirm-button = 保存
change-backup-encryption-header = バックアップのパスワードを変更
password-rules-header = パスワードの条件
password-rules-length-description = 8 文字以上
password-rules-email-description = メールアドレスでないこと
password-rules-disclaimer = 安全のため、パスワードは使い回さないでください。<a data-l10n-name="password-support-link">強いパスワードの作り方</a>もご覧ください。
password-validity-has-email = メールアドレスは使えません
password-validity-do-not-match = パスワードが一致しません
password-rules-a11y-success =
    .alt = 成功
password-rules-a11y-warning =
    .alt = 警告
disable-backup-encryption-header = パスワード保護を解除
disable-backup-encryption-description2 = 保存したパスワードと支払い方法もバックアップされなくなります。
disable-backup-encryption-support-link = バックアップされる内容
disable-backup-encryption-cancel-button = キャンセル
disable-backup-encryption-confirm-button = パスワードを削除
backup-error-password-requirements = パスワードが条件を満たしていません。別のパスワードをお試しください。
backup-error-retry = 問題が発生しました。もう一度お試しください。
backup-file-header = { -brand-short-name } を復元する準備ができました
backup-file-title = { -brand-short-name } を復元
backup-file-intro = ブラウジングを再開し、ブックマーク、履歴などのデータをすべて復元しましょう。<a data-l10n-name="backup-file-support-link">詳細</a>
backup-file-path-label = バックアップファイル:
backup-file-encryption-state-label = 暗号化:
backup-file-encryption-state-value-encrypted = あり
backup-file-encryption-state-value-not-encrypted = なし
backup-file-creation-device-label = 端末:
backup-file-creation-date-label = 作成日時:
backup-file-creation-date-value = { DATETIME($date, timeStyle: "short") }、{ DATETIME($date, dateStyle: "short") }
backup-file-how-to-restore-header = 復元方法:
backup-file-moz-browser-restore-step-1 = アプリケーションメニュー ☰ を開き、設定 > Sync に進みます
backup-file-moz-browser-restore-step-2-1 = 「データを復元」をクリックして、このファイルを選択します
backup-file-moz-browser-restore-step-3 = 指示が表示されたら { -brand-short-name } を再起動します
backup-file-other-browser-restore-step-1 = { -brand-short-name } をダウンロードしてインストールします
backup-file-download-moz-browser-button = ダウンロード
backup-file-other-browser-restore-step-2 = { -brand-short-name } を起動し、アプリケーションメニュー ☰ を開いて設定 > Sync に進みます
backup-file-other-browser-restore-step-3-1 = 「データを復元」をクリックして、このファイルを選択します
backup-file-other-browser-restore-step-4 = 指示が表示されたら { -brand-short-name } を再起動します
other-backup-files-founds =
    { $numberOfOtherBackupsFound ->
       *[other] <b>注:</b> 他に { $numberOfOtherBackupsFound } 件のバックアップファイルが見つかりました
    }
backup-file-creation-metadata2 = <b>{ $profileName }</b> — { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } に { $machineName } で作成
backup-restored-profile-name = { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } { DATETIME($date, hour: "2-digit", minute: "2-digit") } に { $deviceName } から復元
backup-file-restore-file-validation-error = このファイルは使用できません。別のファイルを選んでください。<a data-l10n-name="restore-problems">まだ問題がありますか?</a>
restore-from-backup-filepicker-input =
    .placeholder = ファイルが選択されていません

### en-US

# This string is used for the generated file that will be stored within the
# backup-folder-name folder. It will have the profile name and an encoding of
# the backup date appended to it, followed by `.html`. Please only include
# characters that can be used for filenames. Invalid characters will be
# automatically stripped out or replaced with underscores.
#
# This is an example of what the final filename might look like after the
# profile name and backup date are appended to it:
#
# FirefoxBackup_default_20240606-1830.html
backup-file-name = { -brand-product-name }Backup

## These strings are displayed in a modal when users want to turn on scheduled backups.

## These strings are displayed in a modal when users want to turn off scheduled backups.

## These strings are displayed in a modal when users want restore from a backup.

## These strings are displayed in a small error message bar in the settings
## menu if there was an error when trying to restore a backed up profile

## These strings are displayed in a modal when users want to enable encryption or change the password for an existing backup.

## These strings are displayed in a tooltip showing what requirements are met while creating a password.

## These strings are only used for assistive technologies, like screen readers, in the password requirements tooltip.

## These strings are displayed in a modal when users want to disable encryption for an existing backup.

## These strings are used to tell users when errors occur when using
## the backup system

## These strings are inserted into the generated single-file backup archive.
## The single-file backup archive is a specially-crafted, static HTML file
## that is placed within a user specified directory (the Documents folder by
## default) within a folder labelled with the "backup-folder-name" string.

## These strings are used in the about:restore and about:welcome pages
## These pages guide the user on browser startup to help them restore a backup
## if they have one on their file system.
