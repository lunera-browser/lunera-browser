# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

tabbrowser-empty-tab-title = 新しいタブ
tabbrowser-empty-private-tab-title = 新しいシークレットタブ
tabbrowser-menuitem-close-tab =
    .label = タブを閉じる
tabbrowser-menuitem-close =
    .label = 閉じる
tabbrowser-close-tabs-button =
    .tooltiptext =
        { $tabCount ->
            [1] タブを閉じる
           *[other] { $tabCount } 個のタブを閉じる
        }
tabbrowser-mute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [1] タブをミュート ({ $shortcut })
           *[other] { $tabCount } 個のタブをミュート ({ $shortcut })
        }
tabbrowser-unmute-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [1] タブのミュートを解除 ({ $shortcut })
           *[other] { $tabCount } 個のタブのミュートを解除 ({ $shortcut })
        }
tabbrowser-mute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [1] タブをミュート
           *[other] { $tabCount } 個のタブをミュート
        }
tabbrowser-unmute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
            [1] タブのミュートを解除
           *[other] { $tabCount } 個のタブのミュートを解除
        }
tabbrowser-unblock-tab-audio-tooltip =
    .label =
        { $tabCount ->
            [1] タブを再生
           *[other] { $tabCount } 個のタブを再生
        }
tabbrowser-unmute-tab-audio-aria-label =
    .aria-label = タブのミュートを解除
tabbrowser-mute-tab-audio-aria-label =
    .aria-label = タブをミュート
tabbrowser-unblock-tab-audio-aria-label =
    .aria-label = タブを再生
tabbrowser-confirm-close-tabs-title = { $tabCount } 個のタブを閉じますか？
tabbrowser-confirm-close-tabs-button = タブを閉じる
tabbrowser-ask-close-tabs-checkbox = 複数のタブを閉じる前に確認する
tabbrowser-confirm-close-windows-title = { $windowCount } 個のウィンドウを閉じますか？
tabbrowser-confirm-close-windows-button = 閉じて終了
tabbrowser-confirm-close-tabs-with-key-title = ウィンドウを閉じて { -brand-short-name } を終了しますか？
tabbrowser-confirm-close-tabs-with-key-button = { -brand-short-name } を終了
tabbrowser-ask-close-tabs-with-key-checkbox = { $quitKey } で終了する前に確認する
tabbrowser-confirm-close-warn-shortcut-title = { -brand-short-name } を終了しますか？ 現在のタブを閉じますか？
tabbrowser-confirm-close-windows-warn-shortcut-button = { -brand-short-name } を終了
tabbrowser-confirm-close-tab-only-button = 現在のタブを閉じる
tabbrowser-confirm-open-multiple-tabs-title = 開く前の確認
tabbrowser-confirm-open-multiple-tabs-message = { $tabCount } 個のタブを開こうとしています。ページの読み込み中は { -brand-short-name } が遅くなることがあります。続けますか？
tabbrowser-confirm-open-multiple-tabs-button = タブを開く
tabbrowser-confirm-open-multiple-tabs-checkbox = 多数のタブを開いて { -brand-short-name } が遅くなる場合に警告する
tabbrowser-confirm-caretbrowsing-title = キャレットブラウズ
tabbrowser-confirm-caretbrowsing-message = F7 キーでキャレットブラウズのオン/オフを切り替えます。この機能はウェブページ上に移動可能なカーソルを表示し、キーボードでテキストを選択できるようにします。キャレットブラウズをオンにしますか？
tabbrowser-confirm-caretbrowsing-checkbox = 今後このダイアログを表示しない
tabbrowser-confirm-close-all-duplicate-tabs-title = 重複したタブを閉じますか？
tabbrowser-confirm-close-all-duplicate-tabs-text = このウィンドウの重複したタブを閉じます。最後にアクティブだったタブは開いたままです。
tabbrowser-confirm-close-all-duplicate-tabs-button-closetabs = タブを閉じる
tabbrowser-allow-dialogs-to-get-focus =
    .label = { $domain } からのこのような通知で、そのタブへの切り替えを許可する
tabbrowser-customizemode-tab-title = { -brand-short-name } のカスタマイズ
tabbrowser-context-mute-tab =
    .label = タブをミュート
tabbrowser-context-mute-tab2 =
    .label = ミュート
tabbrowser-context-unmute-tab =
    .label = ミュートを解除
tabbrowser-context-unmute-tab2 =
    .label = ミュートを解除
tabbrowser-context-mute-selected-tabs =
    .label = タブをミュート
tabbrowser-context-unmute-selected-tabs =
    .label = ミュートを解除
tabbrowser-tab-audio-playing-description = 音声を再生中
tabbrowser-ctrl-tab-list-all-tabs =
    .label =
        { $tabCount ->
           *[other] { $tabCount } 個のタブをすべて一覧表示
        }
tabbrowser-manager-mute-tab =
    .tooltiptext = タブをミュートします
tabbrowser-manager-unmute-tab =
    .tooltiptext = タブのミュートを解除します
tabbrowser-manager-close-tab =
    .tooltiptext = タブを閉じます
tabbrowser-manager-closed-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — 閉じたフォルダー
tabbrowser-manager-current-window-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — 現在のウィンドウ
tab-groups-list-title = フォルダー
tab-group-name-default = 名称未設定のフォルダー
tab-group-editor-title-create = フォルダーを作成
tab-group-editor-title-edit = フォルダーを編集
tab-group-editor-name-label = 名前
tab-group-editor-name-field =
    .placeholder = 例: 買い物
tab-group-editor-cancel =
    .label = キャンセル
tab-group-editor-color-selector =
    .aria-label = フォルダーの色
tab-group-editor-color-selector2-blue = 青
    .title = 青
tab-group-editor-color-selector2-purple = 紫
    .title = 紫
tab-group-editor-color-selector2-cyan = シアン
    .title = シアン
tab-group-editor-color-selector2-orange = オレンジ
    .title = オレンジ
tab-group-editor-color-selector2-yellow = 黄
    .title = 黄
tab-group-editor-color-selector2-pink = ピンク
    .title = ピンク
tab-group-editor-color-selector2-green = 緑
    .title = 緑
tab-group-editor-color-selector2-gray = グレー
    .title = グレー
tab-group-editor-color-selector2-red = 赤
    .title = 赤
tab-group-menu-closed-tab-group =
    .label = { $tabGroupName }
    .title = { $tabGroupName } — 閉じたフォルダー
tab-group-description = { $tabGroupName } — フォルダー
tab-group-label-tooltip-collapsed = { $tabGroupName } — 折りたたみ
tab-group-label-tooltip-expanded = { $tabGroupName } — 展開
tab-group-preview-name =
    .aria-label = 折りたたまれたフォルダー内のタブ
tab-group-preview-open-description = タブ一覧を表示中
tab-group-preview-closed-description = タブ一覧は閉じています
tab-context-unnamed-group =
    .label = 名前のないフォルダー
tab-group-overflow-count-tooltip =
    { $tabCount ->
       *[other] 他 { $tabCount } 個のタブ
    }
tab-context-move-tab-to-new-group =
    .label = 新しいフォルダーにタブを追加
tab-context-move-tab-to-group =
    .label = フォルダーにタブを追加
tab-context-move-split-view-to-new-group =
    .label =
        { $splitViewCount ->
            [1] 新しいフォルダーに分割ビューを追加
           *[other] 新しいフォルダーに分割ビューを追加
        }
    .accesskey = G
tab-context-move-split-view-to-group =
    .label =
        { $splitViewCount ->
            [1] フォルダーに分割ビューを追加
           *[other] フォルダーに分割ビューを追加
        }
    .accesskey = G
tab-splitview-splitter =
    .aria-label = 分割ビューのタブのサイズを変更
tab-context-move-tab-to-group-saved-groups =
    .label = 閉じたフォルダー
tab-group-editor-action-new-tab =
    .label = フォルダーに新しいタブ
tab-group-editor-action-new-window =
    .label = フォルダーを新しいウィンドウへ移動
tab-group-editor-action-copy-links =
    .label =
        { $linkCount ->
            [1] フォルダー内のリンクをコピー
           *[other] フォルダー内の { $linkCount } 件のリンクをコピー
        }
tab-group-editor-action-save =
    .label = フォルダーを保存して閉じる
tab-group-editor-action-ungroup =
    .label = フォルダーを解除
tab-group-editor-action-delete =
    .label = フォルダーを削除
tab-group-editor-done =
    .label = 完了
tab-group-editor-action-share-tab-group =
    .label = フォルダーを共有
tab-context-reopen-tab-group =
    .label = フォルダーを開き直す
tab-context-ungroup-tab =
    .label = フォルダーから外す
tab-groups-list-create-group-button = 新しいフォルダー
tab-groups-list-empty-header = タブを整理しましょう
tab-groups-list-empty-description = タブを別のタブにドラッグするか、タブを右クリックすると整理を始められます。フォルダーはここに保存され、後で簡単に見つけられます。
tab-groups-list-empty-button = フォルダーを作成
tab-group-context-move-to-new-window =
    .label = フォルダーを新しいウィンドウへ移動
tab-group-context-move-to-this-window =
    .label = フォルダーをこのウィンドウへ移動
tab-group-context-delete =
    .label = フォルダーを削除
tab-group-context-open-saved-group-in-this-window =
    .label = フォルダーをこのウィンドウで開く
tab-group-context-open-saved-group-in-new-window =
    .label = フォルダーを新しいウィンドウで開く
tab-context-add-note =
    .label = メモを追加
    .accesskey = A
tab-context-edit-note =
    .label = メモを編集
    .accesskey = E
tab-context-delete-note =
    .label = メモを削除
    .accesskey = D
tab-note-editor-title-create = メモを追加
tab-note-editor-title-edit = メモを編集
tab-note-editor-text-field =
    .placeholder = このタブについて覚えておきたいことは？
tab-note-editor-button-cancel =
    .label = キャンセル
    .accesskey = C
tab-note-editor-button-save =
    .label = 保存
    .accesskey = S
tab-note-editor-button-delete =
    .title = メモを削除
    .aria-label = メモを削除
    .accesskey = D
tab-note-preview-edit-icon =
    .alt = メモを編集
tab-note-preview-expand = 続きを読む
tab-note-panel-add-note-new-badge =
    .label = 新規
tab-note-editor-character-limit =
    { $maxAllowedCharacters ->
       *[other] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } 文字
    }
tabbrowser-tab-label-tab-split-view-left = { $label }、分割ビューの左側
tabbrowser-tab-label-tab-split-view-right = { $label }、分割ビューの右側
tab-context-add-split-view =
    .label = 分割ビューを追加
tab-context-open-in-split-view =
    .label = 分割ビューで開く
tab-context-separate-split-view =
    .label = 分割ビューを解除
tab-context-reverse-split-view =
    .label = タブを入れ替え
tab-context-badge-new = 新機能
split-view-menuitem-separate-tabs =
    .label = タブを分離
split-view-menuitem-reverse-tabs =
    .label = タブを入れ替え
split-view-menuitem-close-both-tabs =
    .label = 両方のタブを閉じる

### en-US

# Displayed within the tooltip on tabs inside of a tab group.
# Variables:
#   $tabGroupName (String): the user-defined name of the current tab group.
tabbrowser-tab-tooltip-tab-group = { $tabGroupName }

# Displayed within the tooltip on tabs in a container.
# Variables:
#   $containerName (String): the name of the current container.
tabbrowser-tab-tooltip-container = { $containerName }

# Displayed within the tooltip on tabs inside of a tab group if the tab is also in a container.
# Variables:
#   $tabGroupName (String): the user-defined name of the current tab group.
#   $containerName (String): the name of the current container.
tabbrowser-tab-tooltip-tab-group-container = { $tabGroupName } — { $containerName }

## Tooltips for tab audio control
## Variables:
##   $tabCount (Number): The number of tabs that will be affected.

## Tooltips for tab audio control

## Confirmation dialog when closing a window with more than one tab open,
## or when quitting when only one window is open.

## Confirmation dialog when quitting using the menu and multiple windows are open.

## Confirmation dialog when quitting using the keyboard shortcut (Ctrl/Cmd+Q)
## Windows does not show a prompt on quit when using the keyboard shortcut by default.

## Confirmation dialog when quitting using the keyboard shortcut (Ctrl/Cmd+Q)
## and browser.warnOnQuitShortcut is true.

## Confirmation dialog when opening multiple tabs simultaneously

## Confirmation dialog for enabling caret browsing

## Confirmation dialog for closing all duplicate tabs

##

## Context menu buttons, of which only one will be visible at a time

## Ctrl-Tab dialog

## Tab manager menu buttons
## Variables:
##  $tabGroupName (String): The name of the tab group. See also tab-group-name-default, which will be
##                          used when the group's name is empty.

## Tab Groups
## Variables:
##  $tabGroupName (String): The name of the tab group. See also tab-group-name-default, which will be
##                          used when the group's name is empty.

## Variables:
##  $tabGroupName (String): The name of the tab group. Defaults to the value
##                          of tab-group-name-default.

## When collapsed, the tab group label's aria-description will indicate
## whether the hover menu is open or closed.

##

## Variables:
##  $tabCount (Number): the number of tabs that are affected by the action.
##  $splitViewCount (Number): the number of split views that are affected by the action.

# When a tab group containing the active tab is collapsed, the active tab
# remains visible. An indicator appears at the end of the group showing the
# number of remaining tabs that are hidden by the collapsed group,
# e.g. "+2" for a group with 3 total tabs.
tab-group-overflow-count = +{ $tabCount }

##

## The tab groups list provides a list of all open tab groups and saved tab
## groups in one place. When the user has no tab groups, the list instead
## recommends that the user create a tab group.

## Open/saved tab group context menu

# For right-click context menu use in the "all tabs"/"tab overflow menu" when
# right-clicking on a tab group that is currently open in one of the user's
# windows.

## Tab Notes

# TODO Bug 2023230: `tab-context-delete-note` is no longer used as of bug 2023200,
# but it seems likely to return, so this string is being left in place for now.

## Split View

## Manage Split View (icon in the address bar & three-dot menu in the footer)

##
