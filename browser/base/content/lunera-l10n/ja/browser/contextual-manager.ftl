# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

contextual-manager-filter-input =
    .placeholder = パスワードを検索
    .key = F
    .aria-label = パスワードを検索
contextual-manager-menu-more-options-button =
    .title = その他のオプション
contextual-manager-more-options-popup =
    .aria-label = その他のオプション
contextual-manager-passwords-title = パスワード
contextual-manager-passwords-command-create = パスワードを追加
contextual-manager-passwords-command-import-from-browser = 他のブラウザーからインポート…
contextual-manager-passwords-command-import = ファイルからインポート…
contextual-manager-passwords-command-export = パスワードをエクスポート
contextual-manager-passwords-command-remove-all = すべてのパスワードを削除
contextual-manager-passwords-command-options = オプション
contextual-manager-passwords-command-help = ヘルプ
contextual-manager-passwords-export-os-auth-dialog-message-win = パスワードをエクスポートするには、Windows のログイン情報を入力してください。これはアカウントのセキュリティ保護に役立ちます。
contextual-manager-passwords-export-os-auth-dialog-message-macosx = 保存されたパスワードをエクスポート
contextual-manager-passwords-reveal-password-os-auth-dialog-message-win = パスワードを表示するには、Windows のログイン情報を入力してください。これはアカウントのセキュリティ保護に役立ちます。
contextual-manager-passwords-reveal-password-os-auth-dialog-message-macosx = 保存されたパスワードを表示
contextual-manager-passwords-edit-password-os-auth-dialog-message-win = パスワードを編集するには、Windows のログイン情報を入力してください。これはアカウントのセキュリティ保護に役立ちます。
contextual-manager-passwords-edit-password-os-auth-dialog-message-macosx = 保存されたパスワードを編集
contextual-manager-passwords-copy-password-os-auth-dialog-message-win = パスワードをコピーするには、Windows のログイン情報を入力してください。これはアカウントのセキュリティ保護に役立ちます。
contextual-manager-passwords-copy-password-os-auth-dialog-message-macosx = 保存されたパスワードをコピー
contextual-manager-passwords-import-file-picker-title = パスワードをインポート
contextual-manager-passwords-import-file-picker-import-button = インポート
contextual-manager-passwords-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 書類
       *[other] CSV ファイル
    }
contextual-manager-passwords-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV 書類
       *[other] TSV ファイル
    }
contextual-manager-passwords-import-success-heading =
    .heading = パスワードをインポートしました
contextual-manager-passwords-import-success-message-2 = 新規: { $added }、更新: { $modified }、重複: { $no_change }、エラー: { $error }
contextual-manager-passwords-import-detailed-report = 詳細なレポートを表示
contextual-manager-passwords-import-success-button = 完了
contextual-manager-passwords-import-error-heading-and-message =
    .heading = パスワードをインポートできませんでした
    .message = ファイルにウェブサイト、ユーザー名、パスワードの列が含まれていることを確認してください。
contextual-manager-passwords-import-error-button-try-again = 再試行
contextual-manager-passwords-import-error-button-cancel = キャンセル
contextual-manager-passwords-import-learn-more = パスワードのインポートについて
contextual-manager-passwords-export-success-heading =
    .heading = パスワードをエクスポートしました
contextual-manager-passwords-export-success-button = 完了
contextual-manager-export-passwords-dialog-title = パスワードをファイルにエクスポートしますか?
contextual-manager-export-passwords-dialog-message = この端末を使う他の人にパスワードを見られないよう、エクスポート後はファイルを削除することをおすすめします。
contextual-manager-export-passwords-dialog-confirm-button = エクスポートを続ける
contextual-manager-passwords-export-file-picker-title = { -brand-short-name } からパスワードをエクスポート
contextual-manager-passwords-export-file-picker-default-filename = パスワード
contextual-manager-passwords-export-file-picker-export-button = エクスポート
contextual-manager-passwords-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 書類
       *[other] CSV ファイル
    }
contextual-manager-passwords-remove-all-title =
    { $total ->
        [1] パスワードを削除しますか?
       *[other] { $total } 件のパスワードをすべて削除しますか?
    }
contextual-manager-passwords-remove-all-confirm =
    { $total ->
        [1] はい、パスワードを削除します
       *[other] はい、パスワードを削除します
    }
contextual-manager-passwords-remove-all-confirm-button =
    { $total ->
        [1] 削除
       *[other] すべて削除
    }
contextual-manager-passwords-remove-all-message =
    { $total ->
        [1] { -brand-short-name } に保存されたパスワードと漏洩の警告が削除されます。この操作は取り消せません。
       *[other] { -brand-short-name } に保存されたパスワードと漏洩の警告が削除されます。この操作は取り消せません。
    }
contextual-manager-passwords-remove-all-message-sync =
    { $total ->
        [1] 同期しているすべての端末で { -brand-short-name } に保存されたパスワードが削除され、漏洩の警告も削除されます。この操作は取り消せません。
       *[other] 同期しているすべての端末で { -brand-short-name } に保存されたすべてのパスワードが削除され、漏洩の警告も削除されます。この操作は取り消せません。
    }
contextual-manager-passwords-origin-label = ウェブサイト
contextual-manager-passwords-username-label = ユーザー名
    .data-after = コピーしました
contextual-manager-passwords-password-label = パスワード
    .data-after = コピーしました
contextual-manager-passwords-radiogroup-label =
    .aria-label = パスワードを絞り込み
contextual-manager-passwords-add-password-success-heading =
    .heading = { $url } のパスワードを追加しました
contextual-manager-passwords-add-password-success-button = 表示
contextual-manager-passwords-password-already-exists-error-heading =
    .heading = { $url } のユーザー名とパスワードはすでに存在します
contextual-manager-passwords-password-already-exists-error-button = パスワードへ移動
contextual-manager-passwords-update-password-success-heading =
    .heading = パスワードを保存しました
contextual-manager-passwords-update-password-success-button = 完了
contextual-manager-passwords-update-username-success-heading-3 =
    .heading = ユーザー名を保存しました
contextual-manager-passwords-delete-password-success-heading =
    .heading =
        { $total ->
            [1] パスワードを削除しました
           *[other] パスワードを削除しました
        }
contextual-manager-passwords-delete-password-success-button = 完了
contextual-manager-passwords-radiobutton-all = すべて ({ $total })
contextual-manager-passwords-radiobutton-alerts = 警告 ({ $total })
contextual-manager-passwords-remove-login-card-title = パスワードを削除しますか?
contextual-manager-passwords-remove-login-card-message = この操作は取り消せません。
contextual-manager-passwords-remove-login-card-back-message = 戻る
contextual-manager-passwords-remove-login-card-remove-button = 削除
contextual-manager-passwords-remove-login-card-cancel-button = キャンセル
contextual-manager-passwords-alert-card =
    .aria-label = パスワードの警告
contextual-manager-passwords-alert-back-button =
    .label = 戻る
contextual-manager-passwords-alert-list =
    .aria-label = 警告一覧
contextual-manager-passwords-breached-origin-heading-and-message =
    .heading = パスワードの変更をおすすめします
    .message = このウェブサイトのパスワードの盗難または漏洩が報告されています。アカウントを保護するためにパスワードを変更してください。
contextual-manager-passwords-breached-origin-link-message = { -brand-product-name } が情報漏洩を知る仕組み
contextual-manager-passwords-change-password-button = パスワードを変更
contextual-manager-passwords-vulnerable-password-heading-and-message =
    .heading = パスワードの変更をおすすめします
    .message = このパスワードは推測されやすいものです。アカウントを保護するためにパスワードを変更してください。
contextual-manager-passwords-vulnerable-password-link-message = { -brand-product-name } が弱いパスワードを知る仕組み
contextual-manager-passwords-no-username-heading-and-message =
    .heading = ユーザー名を追加
    .message = 追加すると、より早くログインできます。
contextual-manager-passwords-add-username-button = ユーザー名を追加
contextual-manager-passwords-create-label =
    .label = パスワードを追加
contextual-manager-passwords-update-label =
    .label = パスワードを更新
contextual-manager-passwords-remove-label =
    .title = パスワードを削除
contextual-manager-passwords-origin-tooltip = このサイトにログインする正確なアドレスを入力してください。
contextual-manager-passwords-username-tooltip = ログインに使うユーザー名、メールアドレス、またはアカウント番号を入力してください。
contextual-manager-passwords-password-tooltip-2 = このアカウントのログインに使うパスワードを入力してください。
contextual-manager-passwords-list-label =
    .aria-label = パスワード
contextual-manager-website-icon =
    .alt = ウェブサイトのアイコン
contextual-manager-copy-icon =
    .alt = コピー
contextual-manager-check-icon-username =
    .alt = コピーしました
contextual-manager-check-icon-password =
    .alt = コピーしました
contextual-manager-alert-icon =
    .alt = 警告
contextual-manager-origin-login-line =
    .aria-label = { $url } を開く
    .title = { $url } を開く
contextual-manager-origin-login-line-with-alert =
    .aria-label = { $url } を開く (警告)
    .title = { $url } を開く (警告)
contextual-manager-username-login-line =
    .aria-label = ユーザー名 { $username } をコピー
    .title = ユーザー名 { $username } をコピー
contextual-manager-username-login-line-with-alert =
    .aria-label = ユーザー名 { $username } をコピー (警告)
    .title = ユーザー名 { $username } をコピー (警告)
contextual-manager-password-login-line =
    .aria-label = パスワードをコピー
    .title = パスワードをコピー
contextual-manager-password-login-line-with-alert =
    .aria-label = パスワードをコピー (警告)
    .title = パスワードをコピー (警告)
contextual-manager-edit-login-button = 編集
    .tooltiptext = パスワードを編集
contextual-manager-view-alert-heading-2 =
    .heading =
        { $count ->
            [1] 警告を表示
           *[other] 警告を表示
        }
contextual-manager-view-alert-button-2 =
    .tooltiptext =
        { $count ->
            [1] 警告を確認
           *[other] 警告を確認
        }
contextual-manager-show-password-button =
    .aria-label = パスワードを表示
    .title = パスワードを表示
contextual-manager-hide-password-button =
    .aria-label = パスワードを隠す
    .title = パスワードを隠す
contextual-manager-passwords-no-passwords-found-header =
    .heading = パスワードが見つかりません
contextual-manager-passwords-no-passwords-found-message-2 = 別の語句でもう一度検索してください。
contextual-manager-passwords-no-passwords-header-2 = パスワードを安全な場所に保存
contextual-manager-passwords-no-passwords-message = すべてのパスワードは暗号化されます。また、情報漏洩を監視し、影響がある場合はお知らせします。
contextual-manager-passwords-no-passwords-get-started-message = ここに追加して始めましょう。
contextual-manager-passwords-add-manually = 手動で追加
contextual-manager-passwords-discard-changes-heading-and-message =
    .heading = 保存せずに閉じますか?
    .message = 変更は保存されません。
contextual-manager-passwords-discard-changes-close-button = 閉じる
contextual-manager-passwords-discard-changes-go-back-button = 戻る
contextual-manager-passwords-remove-all-passwords-checkbox =
    { $total ->
        [1] はい、パスワードを削除します
       *[other] はい、パスワードを削除します
    }
contextual-manager-primary-password-reauth-header = 保存されたパスワードを表示するには、マスターパスワードを入力してください。
contextual-manager-primary-password-reauth-button = マスターパスワードを入力
contextual-manager-primary-password-learn-more-link = 詳細

### en-US

## Passwords

contextual-manager-passwords-os-auth-dialog-caption = { -brand-full-name }

## Login Form

## Password Card

## When the user has no saved passwords, we display the following messages to inform the user they can save
## their passwords safely and securely in Firefox:

## When the user cancels a login that's currently being edited, we display a message to confirm whether
## or not the user wants to discard their current edits to the login.
