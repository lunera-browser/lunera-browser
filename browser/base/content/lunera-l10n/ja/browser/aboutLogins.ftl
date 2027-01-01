# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logins-page-title-name = パスワード
about-logins-login-filter2 =
    .placeholder = パスワードを検索
    .key = F
create-login-button =
    .title = パスワードを追加
fxaccounts-sign-in-text = 他の端末でもパスワードを利用
fxaccounts-sign-in-sync-button = ログインして同期
fxaccounts-avatar-button =
    .title = アカウントを管理
menu =
    .title = メニューを開く
about-logins-menu-menuitem-import-from-another-browser = 他のブラウザーからインポート…
about-logins-menu-menuitem-import-from-a-file = ファイルからインポート…
about-logins-menu-menuitem-export-logins2 = パスワードをエクスポート…
about-logins-menu-menuitem-remove-all-logins2 = すべてのパスワードを削除…
menu-menuitem-preferences =
    { PLATFORM() ->
        [windows] オプション
       *[other] 設定
    }
about-logins-menu-menuitem-help = ヘルプ
login-list =
    .aria-label = 検索に一致するログイン情報
login-list-count2 =
    { $count ->
       *[other] { $count } 件のパスワード
    }
login-list-filtered-count2 =
    { $total ->
       *[other] { $total } 件中 { $count } 件のパスワード
    }
login-list-sort-label-text = 並べ替え:
login-list-name-option = 名前 (A-Z)
login-list-name-reverse-option = 名前 (Z-A)
login-list-username-option = ユーザー名 (A-Z)
login-list-username-reverse-option = ユーザー名 (Z-A)
about-logins-login-list-alerts-option = 警告
login-list-last-changed-option = 最終更新日
login-list-last-used-option = 最終使用日
login-list-intro-title2 = 保存されたパスワードはありません
login-list-intro-description = { -brand-product-name } にパスワードを保存すると、ここに表示されます。
about-logins-login-list-empty-search-title2 = パスワードが見つかりません
about-logins-login-list-empty-search-description = 検索に一致する結果はありません。
login-list-item-title-new-login2 = パスワードを追加
login-list-item-subtitle-missing-username = (ユーザー名なし)
about-logins-list-item-breach-icon =
    .title = 漏洩のあったウェブサイト
about-logins-list-item-vulnerable-password-icon =
    .title = 脆弱なパスワード
about-logins-list-section-breach = 漏洩のあったウェブサイト
about-logins-list-section-vulnerable = 脆弱なパスワード
about-logins-list-section-nothing = 警告なし
about-logins-list-section-today = 今日
about-logins-list-section-yesterday = 昨日
about-logins-list-section-week = 過去 7 日間
about-logins-login-intro-heading-message = パスワードを安全な場所に保存
login-intro-description2 = { -brand-product-name } に保存したパスワードはすべて暗号化されます。また、情報漏洩を監視し、影響がある場合はお知らせします。<a data-l10n-name="breach-alert-link">詳細</a>
login-intro-instructions-fxa2 = ログイン情報を保存している端末で、アカウントを作成するかログインしてください。
login-intro-instructions-fxa-settings = 設定 > Sync > 同期を有効にする… に進み、「ログイン情報とパスワード」にチェックを入れてください。
login-intro-instructions-fxa-passwords-help = 詳しくは<a data-l10n-name="passwords-help-link">パスワードのサポート</a>をご覧ください。
about-logins-intro-import3 = 上のプラス記号のボタンを選択すると、パスワードを追加できます。<a data-l10n-name="import-browser-link">他のブラウザーから</a>、または<a data-l10n-name="import-file-link">ファイルから</a>パスワードをインポートすることもできます。
about-logins-login-item-new-login-title = パスワードを追加
login-item-edit-button = 編集
about-logins-login-item-remove-button = 削除
login-item-origin-label = ウェブサイトのアドレス
about-logins-origin-tooltip2 = 完全なアドレスを入力し、ログインする場所と正確に一致していることを確認してください。
about-logins-edit-password-tooltip = このサイトの現在のパスワードを保存していることを確認してください。ここでパスワードを変更しても、{ $webTitle } のパスワードは変更されません。
about-logins-add-password-tooltip = このサイトの現在のパスワードを保存していることを確認してください。
login-item-username-label = ユーザー名
about-logins-login-item-username =
    .placeholder = (ユーザー名なし)
login-item-copy-username-button-text = コピー
login-item-copied-username-button-text = コピーしました
login-item-password-label = パスワード
login-item-password-reveal-checkbox =
    .aria-label = パスワードを表示
login-item-password-conceal-checkbox =
    .aria-label = パスワードを隠す
login-item-copy-password-button-text = コピー
login-item-copied-password-button-text = コピーしました
about-logins-login-item-save-changes-button = 保存
login-item-save-new-button = 保存
login-item-cancel-button = キャンセル
login-item-timeline-point-date = { DATETIME($datetime, day: "numeric", month: "short", year: "numeric") }
login-item-timeline-action-created = 作成
login-item-timeline-action-updated = 更新
login-item-timeline-action-used = 使用
about-logins-os-auth-dialog-message =
    { PLATFORM() ->
        [macos] パスワードの設定を変更
       *[other] { -brand-short-name } がパスワードの設定を変更しようとしています。許可するには端末のログイン情報を使用してください。
    }
about-logins-edit-login-os-auth-dialog-message2-win = パスワードを編集するには、Windows のログイン情報を入力してください。これはアカウントのセキュリティ保護に役立ちます。
about-logins-edit-login-os-auth-dialog-message2-macosx = 保存されたパスワードを編集
about-logins-reveal-password-os-auth-dialog-message-win = パスワードを表示するには、Windows のログイン情報を入力してください。これはアカウントのセキュリティ保護に役立ちます。
about-logins-reveal-password-os-auth-dialog-message-macosx = 保存されたパスワードを表示
about-logins-copy-password-os-auth-dialog-message-win = パスワードをコピーするには、Windows のログイン情報を入力してください。これはアカウントのセキュリティ保護に役立ちます。
about-logins-copy-password-os-auth-dialog-message-macosx = 保存されたパスワードをコピー
about-logins-export-password-os-auth-dialog-message2-win = パスワードをエクスポートするには、Windows のログイン情報を入力してください。これはアカウントのセキュリティ保護に役立ちます。
about-logins-export-password-os-auth-dialog-message2-macosx = 保存されたパスワードをエクスポート
about-logins-primary-password-notification-message = 保存されたログイン情報とパスワードを表示するには、マスターパスワードを入力してください
master-password-reload-button =
    .label = ログイン
    .accesskey = L
confirmation-dialog-cancel-button = キャンセル
confirmation-dialog-dismiss-button =
    .title = キャンセル
about-logins-confirm-delete-dialog-title = パスワードを削除しますか?
about-logins-confirm-delete-dialog-message = この操作は取り消せません。
about-logins-confirm-remove-dialog-confirm-button = 削除
about-logins-confirm-remove-all-dialog-confirm-button-label =
    { $count ->
        [1] 削除
       *[other] すべて削除
    }
about-logins-confirm-remove-all-dialog-checkbox-label2 =
    { $count ->
        [1] はい、パスワードを削除します
       *[other] はい、パスワードを削除します
    }
about-logins-confirm-remove-all-dialog-title2 =
    { $count ->
       *[other] { $count } 件のパスワードをすべて削除しますか?
    }
about-logins-confirm-remove-all-dialog-message2 =
    { $count ->
        [1] { -brand-short-name } に保存されたパスワードと漏洩の警告が削除されます。この操作は取り消せません。
       *[other] { -brand-short-name } に保存されたパスワードと漏洩の警告が削除されます。この操作は取り消せません。
    }
about-logins-confirm-remove-all-sync-dialog-title2 =
    { $count ->
       *[other] すべての端末から { $count } 件のパスワードをすべて削除しますか?
    }
about-logins-confirm-remove-all-sync-dialog-message3 =
    { $count ->
        [1] 同期しているすべての端末で、{ -brand-short-name } に保存されたパスワードが削除されます。ここに表示される漏洩の警告も削除されます。この操作は取り消せません。
       *[other] 同期しているすべての端末で、{ -brand-short-name } に保存されたすべてのパスワードが削除されます。ここに表示される漏洩の警告も削除されます。この操作は取り消せません。
    }
about-logins-confirm-export-dialog-title2 = パスワードのエクスポートに関する注意
about-logins-confirm-export-dialog-message2 =
    エクスポートすると、パスワードは読み取り可能なテキストとしてファイルに保存されます。
    この端末を使う他の人にパスワードを見られないよう、使い終えたらファイルを削除することをおすすめします。
about-logins-confirm-export-dialog-confirm-button2 = エクスポートを続ける
about-logins-alert-import-message = インポートの詳細な概要を表示
confirm-discard-changes-dialog-title = 未保存の変更を破棄しますか?
confirm-discard-changes-dialog-message = 未保存の変更はすべて失われます。
confirm-discard-changes-dialog-confirm-button = 破棄
about-logins-breach-alert-title = ウェブサイトの情報漏洩
breach-alert-text = ログイン情報を最後に更新した後、このウェブサイトからパスワードが漏洩または盗難されました。アカウントを保護するためにパスワードを変更してください。
about-logins-breach-alert-date = この情報漏洩は { DATETIME($date, day: "numeric", month: "long", year: "numeric") } に発生しました
about-logins-breach-alert-link = { $hostname } へ移動
about-logins-vulnerable-alert-title = 脆弱なパスワード
about-logins-vulnerable-alert-text2 = このパスワードは、情報漏洩があったと思われる別のアカウントでも使われています。同じ認証情報の使い回しは、すべてのアカウントを危険にさらします。このパスワードを変更してください。
about-logins-vulnerable-alert-link = { $hostname } へ移動
about-logins-vulnerable-alert-learn-more-link = 詳細
about-logins-error-message-duplicate-login-with-link = このユーザー名の { $loginTitle } の項目はすでに存在します。<a data-l10n-name="duplicate-link">既存の項目へ移動しますか?</a>
about-logins-error-message-default = このパスワードの保存中にエラーが発生しました。
about-logins-export-file-picker-title2 = { -brand-short-name } からパスワードをエクスポート
about-logins-export-file-picker-export-button = エクスポート
about-logins-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 書類
       *[other] CSV ファイル
    }
about-logins-import-file-picker-title2 = { -brand-short-name } へパスワードをインポート
about-logins-import-file-picker-import-button = インポート
about-logins-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 書類
       *[other] CSV ファイル
    }
about-logins-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV 書類
       *[other] TSV ファイル
    }
about-logins-import-dialog-title = インポート完了
about-logins-import-dialog-items-added2 =
    { $count ->
       *[other] <span>追加されたパスワード:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-modified2 =
    { $count ->
       *[other] <span>更新された項目:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-no-change2 =
    { $count ->
       *[other] <span>重複する項目:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(インポートされません)</span>
    }
about-logins-import-dialog-items-error =
    { $count ->
       *[other] <span>エラー:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(インポートされません)</span>
    }
about-logins-import-dialog-done = 完了
about-logins-import-dialog-error-title = インポートエラー
about-logins-import-dialog-error-conflicting-values-title = 1 つのログイン情報に競合する値が複数あります
about-logins-import-dialog-error-conflicting-values-description = 例: 1 つのログイン情報に複数のユーザー名、パスワード、URL など。
about-logins-import-dialog-error-file-format-title = ファイル形式の問題
about-logins-import-dialog-error-file-format-description = 列の見出しが間違っているか、不足しています。ファイルにユーザー名、パスワード、URL の列が含まれていることを確認してください。
about-logins-import-dialog-error-file-permission-title = ファイルを読み込めません
about-logins-import-dialog-error-file-permission-description = { -brand-short-name } にはこのファイルを読み込む権限がありません。ファイルの権限を変更してみてください。
about-logins-import-dialog-error-unable-to-read-title = ファイルを解析できません
about-logins-import-dialog-error-unable-to-read-description = CSV または TSV ファイルを選択したことを確認してください。
about-logins-import-dialog-error-no-logins-imported = ログイン情報はインポートされませんでした
about-logins-import-dialog-error-learn-more = 詳細
about-logins-import-dialog-error-try-import-again = インポートを再試行…
about-logins-import-dialog-error-cancel = キャンセル
about-logins-import-report-title = インポートの概要
about-logins-import-report-description2 = { -brand-short-name } にインポートしたパスワードです。
about-logins-import-report-row-index = { $number } 行目
about-logins-import-report-row-description-no-change2 = 重複: 既存の項目と完全に一致
about-logins-import-report-row-description-modified2 = 既存の項目を更新しました
about-logins-import-report-row-description-added2 = 新しいパスワードを追加しました
about-logins-import-report-row-description-error = エラー: 項目がありません
about-logins-import-report-row-description-error-multiple-values = エラー: { $field } に複数の値があります
about-logins-import-report-row-description-error-missing-field = エラー: { $field } がありません
about-logins-import-report-added2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">件の新しいパスワードを追加</div>
    }
about-logins-import-report-modified2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">件の既存の項目を更新</div>
    }
about-logins-import-report-no-change2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">件の重複する項目</div> <div data-l10n-name="not-imported">(インポートされません)</div>
    }
about-logins-import-report-error =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">件のエラー</div> <div data-l10n-name="not-imported">(インポートされません)</div>
    }
about-logins-import-report-page-title = インポート概要レポート

### en-US

# NOTE: New strings should use the about-logins- prefix.

## The ⋯ menu that is in the top corner of the page

## Login List

## Introduction screen

## Login

login-item-origin =
  .placeholder = https://www.example.com

## The date is displayed in a timeline showing the password evolution.
## A label is displayed under the date to describe the type of change.
## (e.g. updated, created, etc.)

## OS Authentication dialog

about-logins-os-auth-dialog-caption = { -brand-full-name }

## The macOS strings are preceded by the operating system with "Firefox is trying to "
## and includes subtitle of "Enter password for the user "xxx" to allow this." These
## notes are only valid for English. Please test in your respected locale.

## Primary Password notification

## Dialogs

## Variables
##   $count (number) - Number of items

##

## Breach Alert notification

## Vulnerable Password notification

## Error Messages

## Login Export Dialog

# The default file name shown in the file picker when exporting saved logins.
# This must end in .csv
about-logins-export-file-picker-default-filename2 = passwords.csv

## Login Import Dialog

##
## Variables:
##  $count (number) - The number of affected elements

##
## Variables:
##  $field (String) - The name of the field from the CSV file for example url, username or password

##
## Variables:
##  $count (number) - The number of affected elements

## Logins import report page
