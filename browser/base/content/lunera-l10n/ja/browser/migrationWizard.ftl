# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

migration-wizard-selection-header = ブラウザーデータをインポート
migration-wizard-selection-list = インポートするデータを選択してください。
migration-wizard-migrator-display-name-file-password-csv = CSV ファイルのパスワード
migration-wizard-migrator-display-name-file-bookmarks = HTML ファイルのブックマーク
migration-imported-safari-reading-list = リーディングリスト (インポート)
migration-imported-edge-reading-list = リーディングリスト (インポート)
migration-no-permissions-message = { -brand-short-name } には、この端末にインストールされた他のブラウザーのプロファイルへのアクセス権がありません。
migration-no-permissions-instructions = 他のブラウザーからのインポートを続けるには、{ -brand-short-name } にそのプロファイルフォルダーへのアクセスを許可してください。
migration-no-permissions-instructions-step1 = 「続ける」を選択します
migration-no-permissions-instructions-step2 = ファイル選択画面で <code>{ $permissionsPath }</code> に移動し、「選択」を選びます
migration-all-available-data-label = 利用できるすべてのデータをインポート
migration-no-selected-data-label = インポートするデータが選択されていません
migration-selected-data-label = 選択したデータをインポート
migration-select-all-option-label = すべて選択
migration-bookmarks-option-label = ブックマーク
migration-favorites-option-label = お気に入り
migration-passwords-option-label = 保存されたパスワード
migration-history-option-label = 閲覧履歴
migration-extensions-option-label = 拡張機能
migration-form-autofill-option-label = フォーム自動入力データ
migration-payment-methods-option-label = 支払い方法
migration-cookies-option-label = Cookie
migration-session-option-label = ウィンドウとタブ
migration-otherdata-option-label = その他のデータ
migration-passwords-from-file-progress-header = パスワードファイルをインポート
migration-passwords-from-file-success-header = パスワードをインポートしました
migration-passwords-from-file = ファイル内のパスワードを確認中
migration-passwords-new = 新しいパスワード
migration-passwords-updated = 既存のパスワード
migration-passwords-from-file-no-valid-data = ファイルに有効なパスワードデータがありません。別のファイルを選んでください。
migration-passwords-from-file-picker-title = パスワードファイルをインポート
migration-passwords-from-file-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 書類
       *[other] CSV ファイル
    }
migration-passwords-from-file-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV 書類
       *[other] TSV ファイル
    }
migration-wizard-progress-success-new-passwords =
    { $newEntries ->
       *[other] { $newEntries } 件追加
    }
migration-wizard-progress-success-updated-passwords =
    { $updatedEntries ->
       *[other] { $updatedEntries } 件更新
    }
migration-bookmarks-from-file-picker-title = ブックマークファイルをインポート
migration-bookmarks-from-file-progress-header = ブックマークをインポート中
migration-bookmarks-from-file = ブックマーク
migration-bookmarks-from-file-success-header = ブックマークをインポートしました
migration-bookmarks-from-file-no-valid-data = ファイルにブックマークデータがありません。別のファイルを選んでください。
migration-bookmarks-from-file-html-filter-title =
    { PLATFORM() ->
        [macos] HTML 書類
       *[other] HTML ファイル
    }
migration-bookmarks-from-file-json-filter-title = JSON ファイル
migration-wizard-progress-success-new-bookmarks =
    { $newEntries ->
       *[other] { $newEntries } 件のブックマーク
    }
migration-import-button-label = インポート
migration-choose-to-import-from-file-button-label = ファイルからインポート
migration-import-from-file-button-label = ファイルを選択
migration-cancel-button-label = キャンセル
migration-done-button-label = 完了
migration-continue-button-label = 続ける
migration-wizard-import-browser-no-browsers = { -brand-short-name } は、ブックマーク、履歴、パスワードのデータを持つプログラムを見つけられませんでした。
migration-wizard-import-browser-no-resources = エラーが発生しました。{ -brand-short-name } は、このブラウザープロファイルにインポートできるデータを見つけられません。
migration-list-bookmark-label = ブックマーク
migration-list-favorites-label = お気に入り
migration-list-password-label = パスワード
migration-list-history-label = 履歴
migration-list-extensions-label = 拡張機能
migration-list-autofill-label = 自動入力データ
migration-list-payment-methods-label = 支払い方法
migration-wizard-progress-header = データをインポート中
migration-wizard-progress-done-header = データをインポートしました
migration-wizard-progress-done-with-warnings-header = データのインポートが完了しました
migration-wizard-progress-icon-in-progress =
    .aria-label = インポート中…
migration-wizard-progress-icon-completed =
    .aria-label = 完了
migration-safari-password-import-header = 他のブラウザーからパスワードをインポート
migration-safari-password-import-post-sequoia-step1 = Mac の<a data-l10n-name="macos-passwords-app">パスワードアプリ</a>を開きます
migration-safari-password-import-post-sequoia-step2 = 画面上部のメニューバーから、ファイル > すべてのパスワードをファイルに書き出す… を選びます
migration-safari-password-import-post-sequoia-step3 = ファイルを保存します
migration-safari-password-import-post-sequoia-step4 = 保存したファイルを選択します
migration-safari-password-import-steps-header = 他のブラウザーのパスワードをインポートするには:
migration-safari-password-import-step1 = 他のブラウザーでアプリメニューを開き、環境設定 > パスワード に進みます
migration-safari-password-import-step2 = <img data-l10n-name="safari-icon-3dots"/> ボタンを選択して「すべてのパスワードを書き出す」を選びます
migration-safari-password-import-step3 = パスワードファイルを保存します
migration-safari-password-import-step4 = 下の「ファイルを選択」で、保存したパスワードファイルを選びます
migration-chrome-windows-password-import-header = 他のブラウザーからパスワードをインポートする方法
migration-chrome-windows-password-import-steps-header = 他のブラウザーで:
migration-chrome-windows-password-import-step1 = メインメニュー <img data-l10n-name="chrome-icon-3dots"/> を開き、「パスワードと自動入力」 > パスワードマネージャー に進みます。
migration-chrome-windows-password-import-step2 = メニューから「設定」を選びます。
migration-chrome-windows-password-import-step3 = 「ファイルをダウンロード」を選び、端末に保存します。
migration-chrome-windows-password-import-step4 = ここに戻り、「ファイルを選択」でインポートを完了します。
migration-manual-password-import-skip-button = スキップ
migration-manual-password-import-cancel-button = キャンセル
migration-manual-password-import-select-button = ファイルを選択
migration-wizard-progress-success-bookmarks =
    { $quantity ->
       *[other] { $quantity } 件のブックマーク
    }
migration-wizard-progress-success-favorites =
    { $quantity ->
       *[other] { $quantity } 件のお気に入り
    }
migration-wizard-progress-success-extensions =
    { $quantity ->
       *[other] { $quantity } 個の拡張機能
    }
migration-wizard-progress-partial-success-extensions = { $quantity } 個中 { $matched } 個の拡張機能
migration-wizard-progress-extensions-support-link = { -brand-product-name } が拡張機能を照合する仕組み
migration-wizard-progress-no-matched-extensions = 一致する拡張機能はありません
migration-wizard-progress-extensions-addons-link = { -brand-short-name } の拡張機能を探す
migration-wizard-progress-success-passwords =
    { $quantity ->
       *[other] { $quantity } 件のパスワード
    }
migration-wizard-progress-success-history =
    { $maxAgeInDays ->
        [one] 過去 1 日分
       *[other] 過去 { $maxAgeInDays } 日分
    }
migration-wizard-progress-success-formdata = フォームの入力履歴
migration-wizard-progress-success-payment-methods =
    { $quantity ->
       *[other] { $quantity } 件の支払い方法
    }
migration-wizard-safari-permissions-sub-header = 他のブラウザーのブックマークと閲覧履歴をインポートするには:
migration-wizard-safari-instructions-continue = 「続ける」を選択します
migration-wizard-safari-instructions-folder = 一覧でそのブラウザーのフォルダーを選択し、「開く」を選びます

### en-US

# Shown in the new migration wizard's dropdown selector for choosing the browser
# to import from. This variant is shown when the selected browser doesn't support
# user profiles, and so we only show the browser name.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
migration-wizard-selection-option-without-profile = { $sourceBrowser }

# Shown in the new migration wizard's dropdown selector for choosing the browser
# and user profile to import from. This variant is shown when the selected browser
# supports user profiles.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
#  $profileName (String): the name of the user profile to import from.
migration-wizard-selection-option-with-profile = { $sourceBrowser } — { $profileName }

# Each migrator is expected to include a display name string, and that display
# name string should have a key with "migration-wizard-migrator-display-name-"
# as a prefix followed by the unique identification key for the migrator.

migration-wizard-migrator-display-name-brave = Brave
migration-wizard-migrator-display-name-canary = Chrome Canary
migration-wizard-migrator-display-name-chrome = Chrome
migration-wizard-migrator-display-name-chrome-beta = Chrome Beta
migration-wizard-migrator-display-name-chrome-dev = Chrome Dev
migration-wizard-migrator-display-name-chromium = Chromium
migration-wizard-migrator-display-name-chromium-360se = 360 Secure Browser
migration-wizard-migrator-display-name-chromium-edge = Microsoft Edge
migration-wizard-migrator-display-name-chromium-edge-beta = Microsoft Edge Beta
migration-wizard-migrator-display-name-edge-legacy = Microsoft Edge Legacy
migration-wizard-migrator-display-name-firefox = Firefox

migration-wizard-migrator-display-name-ie = Microsoft Internet Explorer
migration-wizard-migrator-display-name-opera = Opera
migration-wizard-migrator-display-name-opera-gx = Opera GX
migration-wizard-migrator-display-name-safari = Safari
migration-wizard-migrator-display-name-vivaldi = Vivaldi

migration-source-name-ie = Internet Explorer
migration-source-name-edge = Microsoft Edge
migration-source-name-chrome = Google Chrome

## These strings are shown if the selected browser data directory is unreadable.
## In practice, this tends to only occur on Linux when Firefox
## is installed as a Snap.

## These strings will be displayed based on how many resources are selected to import

##

## These strings will be used to create a dynamic list of items that can be
## imported. The list will be created using Intl.ListFormat(), so it will
## follow each locale's rules, and the first item will be capitalized by code.
## When applicable, the resources should be in their plural form.
## For example, a possible list could be "Bookmarks, passwords and autofill data".

##

## These instructions only appear and are applicable on versions of macOS before
## Sequoia (macOS 15). They can be removed once importing on pre-Sequoia macOS
## is no longer supported.

##

## The import process identifies extensions installed in other supported
## browsers and installs the corresponding (matching) extensions compatible
## with Firefox, if available.

##

migration-wizard-migrator-display-name-chromium-edge-dev = Microsoft Edge Dev
migration-wizard-migrator-display-name-chromium-edge-canary = Microsoft Edge Canary
migration-wizard-migrator-display-name-helium = Helium
migration-wizard-migrator-display-name-yandex = Yandex Browser
migration-wizard-migrator-display-name-thorium = Thorium
migration-wizard-migrator-display-name-supermium = Supermium
migration-wizard-migrator-display-name-comet = Comet
migration-wizard-migrator-display-name-arc = Arc
migration-wizard-migrator-display-name-dia = Dia
migration-wizard-migrator-display-name-phi = Phi
migration-wizard-migrator-display-name-opera-air = Opera Air
migration-wizard-migrator-display-name-brave-beta = Brave Beta
migration-wizard-migrator-display-name-brave-nightly = Brave Nightly
migration-wizard-migrator-display-name-whale = Naver Whale
migration-wizard-migrator-display-name-coccoc = Cốc Cốc
migration-wizard-migrator-display-name-avg-secure = AVG Secure Browser
migration-wizard-migrator-display-name-ccleaner = CCleaner Browser
migration-wizard-migrator-display-name-slimjet = Slimjet
migration-wizard-migrator-display-name-iridium = Iridium
migration-wizard-migrator-display-name-avast-secure = Avast Secure Browser
migration-wizard-migrator-display-name-cent = Cent Browser
migration-wizard-migrator-display-name-mozilla-firefox = Firefox
migration-wizard-migrator-display-name-zen = Zen Browser
migration-wizard-migrator-display-name-librewolf = LibreWolf
migration-wizard-migrator-display-name-waterfox = Waterfox
migration-wizard-migrator-display-name-floorp = Floorp
