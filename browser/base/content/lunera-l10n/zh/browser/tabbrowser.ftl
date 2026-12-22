# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

tabbrowser-empty-tab-title = 新标签页
tabbrowser-empty-private-tab-title = 新建无痕标签页
tabbrowser-menuitem-close-tab =
    .label = 关闭标签页
tabbrowser-menuitem-close =
    .label = 关闭
tabbrowser-close-tabs-button =
    .tooltiptext =
        { $tabCount ->
            [1] 关闭标签页
           *[other] 关闭 { $tabCount } 个标签页
        }
tabbrowser-mute-tab-audio-tooltip =
    .label =
        { $tabCount ->
           *[other] 静音 { $tabCount } 个标签页（{ $shortcut }）
        }
tabbrowser-unmute-tab-audio-tooltip =
    .label =
        { $tabCount ->
           *[other] 取消 { $tabCount } 个标签页的静音（{ $shortcut }）
        }
tabbrowser-mute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
           *[other] 静音 { $tabCount } 个标签页
        }
tabbrowser-unmute-tab-audio-background-tooltip =
    .label =
        { $tabCount ->
           *[other] 取消 { $tabCount } 个标签页的静音
        }
tabbrowser-unblock-tab-audio-tooltip =
    .label =
        { $tabCount ->
           *[other] 播放 { $tabCount } 个标签页
        }
tabbrowser-unmute-tab-audio-aria-label =
    .aria-label = 取消标签页静音
tabbrowser-mute-tab-audio-aria-label =
    .aria-label = 静音标签页
tabbrowser-unblock-tab-audio-aria-label =
    .aria-label = 播放标签页
tabbrowser-confirm-close-tabs-title = 要关闭 { $tabCount } 个标签页吗？
tabbrowser-confirm-close-tabs-button = 关闭标签页
tabbrowser-ask-close-tabs-checkbox = 关闭多个标签页前询问
tabbrowser-confirm-close-windows-title = 要关闭 { $windowCount } 个窗口吗？
tabbrowser-confirm-close-windows-button = 关闭并退出
tabbrowser-confirm-close-tabs-with-key-title = 要关闭窗口并退出 { -brand-short-name } 吗？
tabbrowser-confirm-close-tabs-with-key-button = 退出 { -brand-short-name }
tabbrowser-ask-close-tabs-with-key-checkbox = 使用 { $quitKey } 退出前询问
tabbrowser-confirm-close-warn-shortcut-title = 要退出 { -brand-short-name } 还是关闭当前标签页？
tabbrowser-confirm-close-windows-warn-shortcut-button = 退出 { -brand-short-name }
tabbrowser-confirm-close-tab-only-button = 关闭当前标签页
tabbrowser-confirm-open-multiple-tabs-title = 确认打开
tabbrowser-confirm-open-multiple-tabs-message = 即将打开 { $tabCount } 个标签页。页面加载时 { -brand-short-name } 可能变慢。要继续吗？
tabbrowser-confirm-open-multiple-tabs-button = 打开标签页
tabbrowser-confirm-open-multiple-tabs-checkbox = 打开多个标签页可能使 { -brand-short-name } 变慢时提醒
tabbrowser-confirm-caretbrowsing-title = 光标浏览
tabbrowser-confirm-caretbrowsing-message = 按 F7 可开启或关闭光标浏览。此功能会在网页中放置一个可移动的光标，让您用键盘选择文本。要开启光标浏览吗？
tabbrowser-confirm-caretbrowsing-checkbox = 不再显示此对话框。
tabbrowser-confirm-close-all-duplicate-tabs-title = 要关闭重复的标签页吗？
tabbrowser-confirm-close-all-duplicate-tabs-text = 将关闭此窗口中的重复标签页。最后活动的标签页保持打开。
tabbrowser-confirm-close-all-duplicate-tabs-button-closetabs = 关闭标签页
tabbrowser-allow-dialogs-to-get-focus =
    .label = 允许来自 { $domain } 的此类通知将您带到其标签页
tabbrowser-customizemode-tab-title = 定制 { -brand-short-name }
tabbrowser-context-mute-tab =
    .label = 静音标签页
tabbrowser-context-mute-tab2 =
    .label = 静音
tabbrowser-context-unmute-tab =
    .label = 取消静音
tabbrowser-context-unmute-tab2 =
    .label = 取消静音
tabbrowser-context-mute-selected-tabs =
    .label = 静音标签页
tabbrowser-context-unmute-selected-tabs =
    .label = 取消静音
tabbrowser-tab-audio-playing-description = 正在播放音频
tabbrowser-ctrl-tab-list-all-tabs =
    .label =
        { $tabCount ->
           *[other] 列出全部 { $tabCount } 个标签页
        }
tabbrowser-manager-mute-tab =
    .tooltiptext = 静音标签页
tabbrowser-manager-unmute-tab =
    .tooltiptext = 取消标签页静音
tabbrowser-manager-close-tab =
    .tooltiptext = 关闭标签页
tabbrowser-manager-closed-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — 已关闭
tabbrowser-manager-current-window-tab-group =
    .label = { $tabGroupName }
    .tooltiptext = { $tabGroupName } — 当前窗口
tab-groups-list-title = 文件夹
tab-group-name-default = 未命名文件夹
tab-group-editor-title-create = 新建文件夹
tab-group-editor-title-edit = 编辑文件夹
tab-group-editor-name-label = 名称
tab-group-editor-name-field =
    .placeholder = 例如：购物
tab-group-editor-cancel =
    .label = 取消
tab-group-editor-color-selector =
    .aria-label = 文件夹颜色
tab-group-editor-color-selector2-blue = 蓝色
    .title = 蓝色
tab-group-editor-color-selector2-purple = 紫色
    .title = 紫色
tab-group-editor-color-selector2-cyan = 青色
    .title = 青色
tab-group-editor-color-selector2-orange = 橙色
    .title = 橙色
tab-group-editor-color-selector2-yellow = 黄色
    .title = 黄色
tab-group-editor-color-selector2-pink = 粉色
    .title = 粉色
tab-group-editor-color-selector2-green = 绿色
    .title = 绿色
tab-group-editor-color-selector2-gray = 灰色
    .title = 灰色
tab-group-editor-color-selector2-red = 红色
    .title = 红色
tab-group-menu-closed-tab-group =
    .label = { $tabGroupName }
    .title = { $tabGroupName } — 已关闭
tab-group-description = { $tabGroupName } — 文件夹
tab-group-label-tooltip-collapsed = { $tabGroupName } — 已折叠
tab-group-label-tooltip-expanded = { $tabGroupName } — 已展开
tab-group-preview-name =
    .aria-label = 已折叠文件夹中的标签页
tab-group-preview-open-description = 标签页列表已展开
tab-group-preview-closed-description = 标签页列表已收起
tab-context-unnamed-group =
    .label = 未命名文件夹
tab-group-overflow-count-tooltip =
    { $tabCount ->
       *[other] 另外 { $tabCount } 个标签页
    }
tab-context-move-tab-to-new-group =
    .label = 将标签页加入新文件夹
tab-context-move-tab-to-group =
    .label = 将标签页加入文件夹
tab-context-move-split-view-to-new-group =
    .label =
        { $splitViewCount ->
            [1] 将分屏视图添加到新文件夹
           *[other] 将分屏视图添加到新文件夹
        }
    .accesskey = G
tab-context-move-split-view-to-group =
    .label =
        { $splitViewCount ->
            [1] 将分屏视图添加到文件夹
           *[other] 将分屏视图添加到文件夹
        }
    .accesskey = G
tab-splitview-splitter =
    .aria-label = 调整分屏视图标签页大小
tab-context-move-tab-to-group-saved-groups =
    .label = 已关闭的文件夹
tab-group-editor-action-new-tab =
    .label = 在文件夹中新建标签页
tab-group-editor-action-new-window =
    .label = 将文件夹移到新窗口
tab-group-editor-action-copy-links =
    .label =
        { $linkCount ->
            [1] 复制文件夹中的链接
           *[other] 复制文件夹中的 { $linkCount } 个链接
        }
tab-group-editor-action-save =
    .label = 保存并关闭文件夹
tab-group-editor-action-ungroup =
    .label = 解散文件夹
tab-group-editor-action-delete =
    .label = 删除文件夹
tab-group-editor-done =
    .label = 完成
tab-group-editor-action-share-tab-group =
    .label = 分享文件夹
tab-context-reopen-tab-group =
    .label = 重新打开文件夹
tab-context-ungroup-tab =
    .label = 从文件夹移除
tab-groups-list-create-group-button = 新建文件夹
tab-groups-list-empty-header = 整理您的标签页
tab-groups-list-empty-description = 将一个标签页拖到另一个上面，或右键点击标签页即可开始整理。文件夹会保存在这里，方便日后查找。
tab-groups-list-empty-button = 创建文件夹
tab-group-context-move-to-new-window =
    .label = 将文件夹移到新窗口
tab-group-context-move-to-this-window =
    .label = 将文件夹移到此窗口
tab-group-context-delete =
    .label = 删除文件夹
tab-group-context-open-saved-group-in-this-window =
    .label = 在此窗口打开文件夹
tab-group-context-open-saved-group-in-new-window =
    .label = 在新窗口打开文件夹
tab-context-add-note =
    .label = 添加笔记
    .accesskey = A
tab-context-edit-note =
    .label = 编辑笔记
    .accesskey = E
tab-context-delete-note =
    .label = 删除笔记
    .accesskey = D
tab-note-editor-title-create = 添加笔记
tab-note-editor-title-edit = 编辑笔记
tab-note-editor-text-field =
    .placeholder = 关于这个标签页，您想记住什么？
tab-note-editor-button-cancel =
    .label = 取消
    .accesskey = C
tab-note-editor-button-save =
    .label = 保存
    .accesskey = S
tab-note-editor-button-delete =
    .title = 删除笔记
    .aria-label = 删除笔记
    .accesskey = D
tab-note-preview-edit-icon =
    .alt = 编辑笔记
tab-note-preview-expand = 阅读更多
tab-note-panel-add-note-new-badge =
    .label = 新
tab-note-editor-character-limit =
    { $maxAllowedCharacters ->
       *[other] { NUMBER($totalCharacters, useGrouping: "false") }/{ NUMBER($maxAllowedCharacters, useGrouping: "false") } 个字符
    }
tabbrowser-tab-label-tab-split-view-left = { $label }，分屏视图左侧
tabbrowser-tab-label-tab-split-view-right = { $label }，分屏视图右侧
tab-context-add-split-view =
    .label = 添加分屏视图
tab-context-open-in-split-view =
    .label = 在分屏视图中打开
tab-context-separate-split-view =
    .label = 取消分屏视图
tab-context-reverse-split-view =
    .label = 交换标签页
tab-context-badge-new = 新
split-view-menuitem-separate-tabs =
    .label = 分开标签页
split-view-menuitem-reverse-tabs =
    .label = 交换标签页
split-view-menuitem-close-both-tabs =
    .label = 关闭两个标签页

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
