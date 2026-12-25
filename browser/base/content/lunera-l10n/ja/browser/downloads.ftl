# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

downloads-window =
    .title = ダウンロード
downloads-panel =
    .aria-label = ダウンロード
downloads-cmd-pause =
    .label = 一時停止
downloads-cmd-resume =
    .label = 再開
downloads-cmd-cancel =
    .tooltiptext = キャンセル
downloads-cmd-cancel-panel =
    .aria-label = キャンセル
downloads-cmd-show-menuitem-2 =
    .label = フォルダーで表示
downloads-cmd-use-system-default =
    .label = システムのビューアーで開く
downloads-cmd-use-system-default-named =
    .label = { $handler } で開く
downloads-cmd-always-use-system-default =
    .label = 常にシステムのビューアーで開く
downloads-cmd-always-use-system-default-named =
    .label = 常に { $handler } で開く
downloads-cmd-always-open-similar-files =
    .label = 同じ種類のファイルを常に開く
downloads-cmd-show-button-2 =
    .tooltiptext = フォルダーで表示
downloads-cmd-show-panel-2 =
    .aria-label = フォルダーで表示
downloads-cmd-show-description-2 =
    .value = フォルダーで表示
downloads-cmd-retry =
    .tooltiptext = 再試行
downloads-cmd-retry-panel =
    .aria-label = 再試行
downloads-cmd-go-to-download-page =
    .label = ダウンロードページを開く
downloads-cmd-copy-download-link =
    .label = ダウンロードリンクをコピー
downloads-cmd-remove-from-history =
    .label = 履歴から削除
downloads-cmd-clear-list =
    .label = リストを消去
downloads-cmd-clear-downloads =
    .label = ダウンロードを消去
downloads-cmd-delete-file =
    .label = 削除
downloads-cmd-unblock =
    .label = ダウンロードを許可
downloads-cmd-remove-file =
    .tooltiptext = ファイルを削除
downloads-cmd-remove-file-panel =
    .aria-label = ファイルを削除
downloads-cmd-choose-unblock =
    .tooltiptext = ファイルを削除またはダウンロードを許可
downloads-cmd-choose-unblock-panel =
    .aria-label = ファイルを削除またはダウンロードを許可
downloads-cmd-choose-open =
    .tooltiptext = ファイルを開くまたは削除
downloads-cmd-choose-open-panel =
    .aria-label = ファイルを開くまたは削除
downloads-show-more-information =
    .value = 詳細を表示
downloads-open-file =
    .value = ファイルを開く
downloading-file-opens-in-hours-and-minutes-2 =
    .value = { $hours } 時間 { $minutes } 分後に開きます…
downloading-file-opens-in-minutes-2 =
    .value = { $minutes } 分後に開きます…
downloading-file-opens-in-minutes-and-seconds-2 =
    .value = { $minutes } 分 { $seconds } 秒後に開きます…
downloading-file-opens-in-seconds-2 =
    .value = { $seconds } 秒後に開きます…
downloading-file-opens-in-some-time-2 =
    .value = 完了後に開きます…
downloading-file-click-to-open =
    .value = 完了後に開く
downloads-retry-download =
    .value = ダウンロードを再試行
downloads-cancel-download =
    .value = ダウンロードをキャンセル
downloads-history =
    .label = すべてのダウンロードを表示
downloads-details =
    .title = ダウンロードの詳細
downloads-private-browsing-details =
    .title = ファイルは端末に残ります
downloads-private-browsing-message = すべてのシークレットウィンドウを閉じても、この端末を使う人は誰でもダウンロードしたファイルを見られます。
downloads-private-browsing-delete-button =
    .label = ファイルを自動的に削除
    .accesskey = D
downloads-private-browsing-accept-button =
    .label = 了解
    .accesskey = G
downloads-files-not-downloaded =
    { $num ->
       *[other] { $num } 個のファイルはダウンロードされませんでした。
    }
downloads-blocked-from-url = { $url } からのダウンロードをブロックしました。
downloads-blocked-download-detailed-info = { $url } が複数のファイルを自動的にダウンロードしようとしました。サイトに不具合があるか、端末に迷惑ファイルを保存しようとしている可能性があります。
downloads-clear-downloads-button =
    .label = ダウンロードを消去
    .tooltiptext = 完了・キャンセル・失敗したダウンロードを消去します
downloads-list-empty =
    .value = ダウンロードはありません。
downloads-panel-empty =
    .value = このセッションのダウンロードはありません。
downloads-more-downloading = 他に { $count } 件ダウンロード中
downloads-error-alert-title = ダウンロードエラー
downloads-error-blocked-by = { $extension } にブロックされたため、ダウンロードを保存できません。
downloads-error-extension = 拡張機能にブロックされたため、ダウンロードを保存できません。
downloads-error-generic =
    不明なエラーが発生したため、ダウンロードを保存できませんでした。
    
    もう一度試してください。

### en-US

## The title and aria-label attributes are used by screen readers to describe
## the Downloads Panel.

##

# The style attribute has the width of the Downloads Panel expressed using
# a CSS unit. The longest labels that should fit are usually those of
# in-progress and blocked downloads.
downloads-panel-items =
  .style = width: 35em

## Displayed in the downloads context menu for files that can be opened.
## Variables:
##   $handler (String) - The name of the mime type's default file handler.
##   Example: "Notepad", "Acrobat Reader DC", "7-Zip File Manager"

##

## Displayed when the user clicked on a download in process. Indicates that the
## downloading file will be opened after certain amount of time using an app
## available in the system.
## Variables:
##   $hours (number) - Amount of hours left till the file opens.
##   $seconds (number) - Amount of seconds left till the file opens.
##   $minutes (number) - Amount of minutes till the file opens.

##

## These strings are displayed in the private browsing view of the downloads panel

## Displayed when a site attempts to automatically download many files.
## Variables:
##   $num (number) - Number of blocked downloads.
##   $url (string) - The url of the suspicious site, stripped of http, https and www prefix.

##

## Download errors
