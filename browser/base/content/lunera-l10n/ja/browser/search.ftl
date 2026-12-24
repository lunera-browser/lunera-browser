# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

opensearch-error-duplicate-title = インストールエラー
opensearch-error-duplicate-desc = 同じ名前の検索エンジンがすでに存在するため、{ -brand-short-name } は “{ $location-url }” から検索プラグインをインストールできませんでした。
opensearch-error-format-title = 無効な形式
opensearch-error-format-desc = { -brand-short-name } は次の場所から検索エンジンをインストールできませんでした: { $location-url }
opensearch-error-download-title = ダウンロードエラー
opensearch-error-download-desc = { -brand-short-name } は次の場所から検索プラグインをダウンロードできませんでした: { $location-url }
searchbar-submit =
    .tooltiptext = 検索を実行します
searchbar-input =
    .placeholder = 検索
searchbar-icon =
    .tooltiptext = 検索
removed-search-engine-message2 = <strong>既定の検索エンジンが変更されました。</strong>{ $oldEngine } は { -brand-short-name } の既定の検索エンジンとして利用できなくなりました。現在の既定の検索エンジンは { $newEngine } です。別の検索エンジンに変更するには、設定を開いてください。
reset-search-settings-message = 技術的な問題により、既定の検索エンジンが { $newEngine } に戻されました。既定の検索エンジンを変更するには、設定を開いてください。
install-search-engine = { $engineName } を検索エンジンに追加しますか？
install-search-engine-add = 追加
install-search-engine-no = いいえ
add-engine-window =
    .title = 検索エンジンの追加
    .style = min-width: 32em;
edit-engine-window =
    .title = 検索エンジンの編集
    .style = min-width: 32em;
add-engine-button = 検索エンジンを追加
add-engine-name = 検索エンジン名
add-engine-url2 = 検索語の位置に %s を指定した URL
add-engine-keyword2 = キーワード (任意)
add-engine-post-data = 検索語の位置に %s を指定した POST データ (GET の場合は空欄)
add-engine-suggest-url = 検索語の位置に %s を指定した検索候補の URL (任意)
add-engine-name-placeholder =
    .placeholder = 例: Example Search
add-engine-url-placeholder =
    .placeholder = 例: https://www.example.com/search?q=%s
add-engine-keyword-placeholder =
    .placeholder = 例: @mdn
add-engine-keyword-exists = そのキーワードはすでに使われています。別のキーワードを指定してください。
add-engine-name-exists = その名前はすでに使われています。別の名前を指定してください。
add-engine-no-name = 名前を入力してください。
add-engine-no-url = URL を入力してください。
add-engine-invalid-url = URL が正しくないようです。確認してもう一度試してください。
add-engine-invalid-protocol = URL が正しくないようです。http または https で始まる URL を指定してください。
add-engine-missing-terms-url = 検索語の位置に %s を含めてください。
add-engine-missing-terms-post-data = 検索語の位置に %s を含めてください。
add-engine-dialog2 =
    .buttonlabelaccept = 検索エンジンを追加
    .buttonaccesskeyaccept = A
    .buttonlabelextra1 = 詳細
edit-engine-dialog =
    .buttonlabelaccept = 検索エンジンを保存
    .buttonaccesskeyaccept = S
    .buttonlabelextra1 = 詳細

### en-US

## These strings are used for errors when installing OpenSearch engines, e.g.
## via "Add Search Engine" on the address bar or search bar.
## Variables
## $location-url (String) - the URL of the OpenSearch engine that was attempted to be installed.

##

## Infobar shown when search engine is removed and replaced.
## Variables
## $oldEngine (String) - the search engine to be removed.
## $newEngine (String) - the search engine to replace the removed search engine.

remove-search-engine-button = OK

## Infobar shown when default search engine is reset due to an issue reading the settings file.
## Variables
## $newEngine (String) - the name of the new default search engine.

reset-search-settings-button = OK

## Infobar shown when user is prompted to install search engine.
## Variables
## $engineName (String) - the name of the search engine to install.

## These strings are used for the add engine dialog when adding a custom search engine
## in settings or when adding an HTML form as a search engine.

## The following strings are used as input labels.

## The following placeholders are shown in the inputs when adding a new engine.

## The following strings are used as error messages.

## The following strings are used as labels for the dialog's buttons.
