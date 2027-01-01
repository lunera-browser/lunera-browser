# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

site-data-settings-window =
    .title = Cookie とサイトデータの管理
site-data-settings-description = 次のウェブサイトがコンピューターに Cookie とサイトデータを保存しています。{ -brand-short-name } は永続ストレージを持つウェブサイトのデータを削除されるまで保持し、永続ストレージを持たないウェブサイトのデータは空き容量が必要になると削除します。
site-data-search-textbox =
    .placeholder = ウェブサイトを検索
    .accesskey = S
site-data-column-host =
    .label = サイト
site-data-column-cookies =
    .label = Cookie
site-data-column-storage =
    .label = ストレージ
site-data-column-last-used =
    .label = 最終使用日時
site-data-local-file-host = (ローカルファイル)
site-data-remove-selected =
    .label = 選択した項目を削除
    .accesskey = R
site-data-settings-dialog =
    .buttonlabelaccept = 変更を保存
    .buttonaccesskeyaccept = a
site-storage-persistent =
    .value = { site-storage-usage.value } (永続)
site-data-remove-all =
    .label = すべて削除
    .accesskey = e
site-data-remove-shown =
    .label = 表示中の項目をすべて削除
    .accesskey = e
site-data-removing-dialog =
    .title = { site-data-removing-header }
    .buttonlabelaccept = 削除
site-data-removing-header = Cookie とサイトデータの削除
site-data-removing-desc = Cookie とサイトデータを削除すると、ウェブサイトからログアウトされることがあります。変更してもよろしいですか?
site-data-removing-single-desc = Cookie とサイトデータを削除すると、ウェブサイトからログアウトされることがあります。<strong>{ $baseDomain }</strong> の Cookie とサイトデータを削除してもよろしいですか?
site-data-removing-table = 次のウェブサイトの Cookie とサイトデータが削除されます

### en-US

## Settings

# Variables:
#   $value (Number) - Value of the unit (for example: 4.6, 500)
#   $unit (String) - Name of the unit (for example: "bytes", "KB")
site-storage-usage =
    .value = { $value } { $unit }

## Removing
