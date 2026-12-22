# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-application-preferences =
    .label = 環境設定
menu-application-settings =
    .label = 設定…
menu-application-set-as-default =
    .label = { -brand-shorter-name } を既定のブラウザーにする
menu-application-services =
    .label = サービス
menu-application-hide-this =
    .label = { -brand-shorter-name } を隠す
menu-application-hide-other =
    .label = ほかを隠す
menu-application-show-all =
    .label = すべてを表示
menu-application-touch-bar =
    .label = Touch Bar をカスタマイズ…
menu-quit =
    .label =
        { PLATFORM() ->
            [windows] 終了
           *[other] 終了
        }
    .accesskey =
        { PLATFORM() ->
            [windows] x
           *[other] Q
        }
menu-quit-mac =
    .label = { -brand-shorter-name } を終了
menu-about =
    .label = { -brand-shorter-name } について
    .accesskey = A
menu-file =
    .label = ファイル
    .accesskey = F
menu-file-new-tab =
    .label = 新しいタブ
    .accesskey = T
menu-file-new-container-tab =
    .label = 新しいコンテナータブ
    .accesskey = b
menu-file-new-window =
    .label = 新しいウィンドウ
    .accesskey = N
menu-file-new-private-window =
    .label = 新しいシークレットウィンドウ
    .accesskey = W
menu-file-open-location =
    .label = URL を開く…
menu-file-open-file =
    .label = ファイルを開く…
    .accesskey = O
menu-file-close-tab =
    .label =
        { $tabCount ->
            [1] タブを閉じる
           *[other] { $tabCount } 個のタブを閉じる
        }
    .accesskey = C
menu-file-close-window =
    .label = ウィンドウを閉じる
    .accesskey = d
menu-file-save-page =
    .label = 名前を付けてページを保存…
    .accesskey = A
menu-file-email-link =
    .label = リンクをメールで送信…
    .accesskey = E
menu-file-share-url =
    .label = 共有
    .accesskey = h
menu-file-share-qrcode =
    .label = QR コードを生成…
    .accesskey = Q
menu-file-share-qrcode2 =
    .label = QR コードを生成
    .accesskey = Q
menu-file-print-setup =
    .label = ページ設定…
    .accesskey = u
menu-file-print =
    .label = 印刷…
    .accesskey = P
menu-file-import-from-another-browser =
    .label = 他のブラウザーからインポート…
    .accesskey = I
menu-file-go-offline =
    .label = オフライン作業
    .accesskey = k
menu-edit =
    .label = 編集
    .accesskey = E
menu-edit-find-in-page =
    .label = ページ内を検索…
    .accesskey = F
menu-edit-find-again =
    .label = 次を検索
    .accesskey = g
menu-edit-bidi-switch-text-direction =
    .label = 文字の方向を切り替える
    .accesskey = w
menu-view =
    .label = 表示
    .accesskey = V
menu-view-toolbars-menu =
    .label = ツールバー
    .accesskey = T
menu-view-customize-toolbar2 =
    .label = ツールバーをカスタマイズ…
    .accesskey = C
menu-view-sidebar =
    .label = サイドバー
    .accesskey = e
menu-view-bookmarks =
    .label = ブックマーク
menu-view-history-button =
    .label = 履歴
menu-view-synced-tabs-sidebar =
    .label = 同期したタブ
menu-view-full-zoom =
    .label = ズーム
    .accesskey = Z
menu-view-full-zoom-enlarge =
    .label = 拡大
    .accesskey = I
menu-view-full-zoom-reduce =
    .label = 縮小
    .accesskey = O
menu-view-full-zoom-actual-size =
    .label = 実際のサイズ
    .accesskey = A
menu-view-full-zoom-toggle =
    .label = 文字サイズのみ変更
    .accesskey = T
menu-view-page-style-menu =
    .label = ページスタイル
    .accesskey = y
menu-view-page-style-no-style =
    .label = スタイルなし
    .accesskey = n
menu-view-page-basic-style =
    .label = 基本ページスタイル
    .accesskey = B
menu-view-repair-text-encoding =
    .label = テキストエンコーディングを修復
    .accesskey = c
menu-view-enter-full-screen =
    .label = 全画面表示にする
    .accesskey = F
menu-view-exit-full-screen =
    .label = 全画面表示を終了
    .accesskey = F
menu-view-full-screen =
    .label = 全画面表示
    .accesskey = F
menu-view-enter-readerview =
    .label = リーダービューを開始
    .accesskey = R
menu-view-close-readerview =
    .label = リーダービューを閉じる
    .accesskey = R
menu-view-show-all-tabs =
    .label = すべてのタブを表示
    .accesskey = A
menu-view-bidi-switch-page-direction =
    .label = ページの方向を切り替える
    .accesskey = D
menu-history =
    .label = 履歴
    .accesskey = s
menu-history-show-all-history =
    .label = すべての履歴を表示
menu-history-clear-recent-history =
    .label = 最近の履歴を消去…
menu-history-synced-tabs =
    .label = 同期したタブ
menu-history-restore-last-session =
    .label = 以前のセッションを復元
menu-history-hidden-tabs =
    .label = 非表示のタブ
menu-history-undo-menu =
    .label = 最近閉じたタブ
menu-history-undo-window-menu =
    .label = 最近閉じたウィンドウ
menu-history-search =
    .label = 履歴を検索
menu-bookmarks-menu =
    .label = ブックマーク
    .accesskey = B
menu-bookmarks-manage =
    .label = ブックマークを管理
menu-bookmark-tab =
    .label = このタブをブックマーク…
menu-edit-bookmark =
    .label = このブックマークを編集…
menu-bookmarks-search =
    .label = ブックマークを検索
menu-bookmarks-all-tabs =
    .label = すべてのタブをブックマーク…
menu-bookmarks-toolbar =
    .label = ブックマークツールバー
menu-bookmarks-other =
    .label = 他のブックマーク
menu-bookmarks-mobile =
    .label = モバイルのブックマーク
menu-profiles-menu =
    .label = プロファイル
    .accesskey = P
menu-profiles-manage-profiles =
    .label = プロファイルを管理
menu-profiles-new-profile =
    .label = 新しいプロファイル
menu-profiles-current =
    .label = { $profileName } (現在)
menu-tools =
    .label = ツール
    .accesskey = T
menu-tools-downloads =
    .label = ダウンロード
    .accesskey = D
menu-tools-extensions-and-themes =
    .label = 拡張機能とテーマ
    .accesskey = E
menu-tools-fxa-sign-in2 =
    .label = ログイン
    .accesskey = g
menu-tools-turn-on-sync2 =
    .label = 同期をオンにする…
    .accesskey = n
menu-tools-sync-now =
    .label = 今すぐ同期
    .accesskey = o
menu-tools-fxa-re-auth =
    .label = { -brand-product-name } に再接続…
    .accesskey = R
menu-tools-browser-tools =
    .label = ブラウザーツール
    .accesskey = B
menu-tools-task-manager =
    .label = タスクマネージャー
    .accesskey = M
menu-tools-page-source =
    .label = ページのソース
    .accesskey = o
menu-tools-page-info =
    .label = ページ情報
    .accesskey = I
menu-settings =
    .label = 設定
    .accesskey =
        { PLATFORM() ->
            [windows] S
           *[other] n
        }
menu-tools-layout-debugger =
    .label = レイアウトデバッガー
    .accesskey = L
menu-window-menu =
    .label = ウィンドウ
menu-window-bring-all-to-front =
    .label = すべてを手前に移動
menu-help =
    .label = ヘルプ
    .accesskey = H
menu-get-help =
    .label = ヘルプを表示
    .accesskey = H
menu-help-more-troubleshooting-info =
    .label = その他のトラブル解決情報
    .accesskey = T
menu-help-share-ideas =
    .label = アイデアやフィードバックを送る…
    .accesskey = S
menu-help-enter-troubleshoot-mode2 =
    .label = トラブルシューティングモード…
    .accesskey = M
menu-help-exit-troubleshoot-mode =
    .label = トラブルシューティングモードをオフにする
    .accesskey = M
menu-help-switch-device =
    .label = 新しい端末への移行
    .accesskey = N
menu-help-report-deceptive-site =
    .label = 詐欺サイトを報告…
    .accesskey = D
menu-help-not-deceptive =
    .label = 詐欺サイトではないことを報告…
    .accesskey = D
menu-report-broken-site =
    .label = サイトの不具合を報告

### en-US

# NOTE: For English locales, strings in this file should be in APA-style Title Case.
# See https://apastyle.apa.org/style-grammar-guidelines/capitalization/title-case
#
# NOTE: For Engineers, please don't reuse these strings outside of the menubar.

## Application Menu (macOS only)

##

## File Menu

## Edit Menu

## View Menu

## These should match what Safari and other Apple applications
## use on macOS.

## These menu items may use the same accesskey.

##

## History Menu

## Bookmarks Menu

## Profiles Menu

## Tools Menu

## Window Menu

## Help Menu

# NOTE: For Engineers, any additions or changes to Help menu strings should
# also be reflected in the related strings in appmenu.ftl. Those strings, by
# convention, will have the same ID as these, but prefixed with "app".
# Example: appmenu-get-help
#
# These strings are duplicated to allow for different casing depending on
# where the strings appear.
