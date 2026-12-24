# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

sanitize-prefs2 =
    .title = 履歴の消去の設定
    .style = min-width: 34em
sanitize-dialog-title2 =
    .title = 閲覧データと Cookie の消去
    .style = min-width: 34em
sanitize-dialog-title =
    .title = 最近の履歴の消去
    .style = min-width: 34em
sanitize-dialog-title-everything =
    .title = すべての履歴の消去
    .style = min-width: 34em
clear-data-settings-label = { -brand-short-name } の終了時に次の項目をすべて自動的に消去する
sanitize-on-shutdown-description = { -brand-short-name } の終了時に、チェックした項目をすべて自動的に消去します。
clear-time-duration-prefix =
    .value = 消去する期間:{ " " }
    .accesskey = T
clear-time-duration-prefix2 =
    .value = 期間:
    .accesskey = W
clear-time-duration-value-last-hour =
    .label = 直近 1 時間
clear-time-duration-value-last-2-hours =
    .label = 直近 2 時間
clear-time-duration-value-last-4-hours =
    .label = 直近 4 時間
clear-time-duration-value-since-midnight =
    .label = { $midnightTime } 以降
clear-time-duration-value-today =
    .label = 今日
clear-time-duration-value-everything =
    .label = すべて
history-section-label = 履歴
item-history-and-downloads =
    .label = 閲覧とダウンロードの履歴
    .accesskey = B
item-history-and-downloads-description2 = サイトの閲覧履歴とダウンロード履歴を消去します
item-cookies =
    .label = Cookie
    .accesskey = C
item-cookies-site-data-with-size =
    .label = Cookie とサイトデータ ({ $amount } { $unit })
    .accesskey = e
item-cookies-site-data =
    .label = Cookie とサイトデータ
    .accesskey = e
item-cookies-site-data-description = サイトからログアウトしたり、ショッピングカートが空になったりすることがあります
item-active-logins =
    .label = 現在のログイン情報
    .accesskey = l
item-cache =
    .label = キャッシュ
    .accesskey = a
item-cached-content-with-size =
    .label = 一時的にキャッシュされたファイルとページ ({ $amount } { $unit })
    .accesskey = f
item-cached-content =
    .label = 一時的にキャッシュされたファイルとページ
    .accesskey = f
item-cached-content-description = サイトの読み込みを速くするためのデータを消去します
item-form-search-history =
    .label = フォームと検索の履歴
    .accesskey = F
item-site-prefs =
    .label = サイトの設定
    .accesskey = i
item-formdata-prefs =
    .label = 保存したフォーム情報
    .accesskey = o
item-formdata-description = フォームに入力した名前やメールアドレスなどを消去します
item-site-prefs-description = 権限とサイトごとの設定を初期状態に戻します
data-section-label = データ
item-site-settings =
    .label = サイトの設定
    .accesskey = S
item-offline-apps =
    .label = ウェブサイトのオフラインデータ
    .accesskey = O
sanitize-everything-undo-warning = この操作は元に戻せません。
sanitize-button-ok =
    .label = 今すぐ消去
sanitize-button-ok2 =
    .label = 消去
sanitize-button-ok-on-shutdown =
    .label = 変更を保存
sanitize-button-clearing =
    .label = 消去中
sanitize-everything-warning = すべての履歴が消去されます。
sanitize-selected-warning = 選択した項目がすべて消去されます。
sanitize-calculating-size = 計算中…

### en-US

sanitize-prefs-style =
    .style = width: 17em

## clear-time-duration-prefix is followed by a dropdown list, with
## values localized using clear-time-duration-value-* messages.
## clear-time-duration-suffix is left empty in English, but can be
## used in other languages to change the structure of the message.
##
## This results in English:
## Time range to clear: (Last Hour, Today, etc.)

clear-time-duration-suffix =
    .value = { "" }

## These strings are used as section comments and checkboxes
## to select the items to remove

window-close =
    .key = w
