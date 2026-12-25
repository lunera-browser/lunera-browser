# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

downloads-window =
    .title = 下载
downloads-panel =
    .aria-label = 下载
downloads-cmd-pause =
    .label = 暂停
downloads-cmd-resume =
    .label = 继续
downloads-cmd-cancel =
    .tooltiptext = 取消
downloads-cmd-cancel-panel =
    .aria-label = 取消
downloads-cmd-show-menuitem-2 =
    .label = 在文件夹中显示
downloads-cmd-use-system-default =
    .label = 用系统查看器打开
downloads-cmd-use-system-default-named =
    .label = 用 { $handler } 打开
downloads-cmd-always-use-system-default =
    .label = 始终用系统查看器打开
downloads-cmd-always-use-system-default-named =
    .label = 始终用 { $handler } 打开
downloads-cmd-always-open-similar-files =
    .label = 始终打开同类文件
downloads-cmd-show-button-2 =
    .tooltiptext = 在文件夹中显示
downloads-cmd-show-panel-2 =
    .aria-label = 在文件夹中显示
downloads-cmd-show-description-2 =
    .value = 在文件夹中显示
downloads-cmd-retry =
    .tooltiptext = 重试
downloads-cmd-retry-panel =
    .aria-label = 重试
downloads-cmd-go-to-download-page =
    .label = 前往下载页面
downloads-cmd-copy-download-link =
    .label = 复制下载链接
downloads-cmd-remove-from-history =
    .label = 从历史记录中移除
downloads-cmd-clear-list =
    .label = 清空列表
downloads-cmd-clear-downloads =
    .label = 清空下载
downloads-cmd-delete-file =
    .label = 删除
downloads-cmd-unblock =
    .label = 允许下载
downloads-cmd-remove-file =
    .tooltiptext = 移除文件
downloads-cmd-remove-file-panel =
    .aria-label = 移除文件
downloads-cmd-choose-unblock =
    .tooltiptext = 移除文件或允许下载
downloads-cmd-choose-unblock-panel =
    .aria-label = 移除文件或允许下载
downloads-cmd-choose-open =
    .tooltiptext = 打开或移除文件
downloads-cmd-choose-open-panel =
    .aria-label = 打开或移除文件
downloads-show-more-information =
    .value = 显示更多信息
downloads-open-file =
    .value = 打开文件
downloading-file-opens-in-hours-and-minutes-2 =
    .value = { $hours } 时 { $minutes } 分后打开…
downloading-file-opens-in-minutes-2 =
    .value = { $minutes } 分后打开…
downloading-file-opens-in-minutes-and-seconds-2 =
    .value = { $minutes } 分 { $seconds } 秒后打开…
downloading-file-opens-in-seconds-2 =
    .value = { $seconds } 秒后打开…
downloading-file-opens-in-some-time-2 =
    .value = 完成后打开…
downloading-file-click-to-open =
    .value = 完成后打开
downloads-retry-download =
    .value = 重试下载
downloads-cancel-download =
    .value = 取消下载
downloads-history =
    .label = 显示全部下载
downloads-details =
    .title = 下载详情
downloads-private-browsing-details =
    .title = 文件会保留在您的设备上
downloads-private-browsing-message = 即使您关闭所有无痕窗口，使用此设备的任何人仍能看到下载内容。
downloads-private-browsing-delete-button =
    .label = 自动删除文件
    .accesskey = D
downloads-private-browsing-accept-button =
    .label = 知道了
    .accesskey = G
downloads-files-not-downloaded =
    { $num ->
       *[other] { $num } 个文件未下载。
    }
downloads-blocked-from-url = 已拦截来自 { $url } 的下载。
downloads-blocked-download-detailed-info = { $url } 试图自动下载多个文件。该网站可能出现故障，或试图在您的设备上存储垃圾文件。
downloads-clear-downloads-button =
    .label = 清空下载
    .tooltiptext = 清除已完成、已取消和失败的下载
downloads-list-empty =
    .value = 没有下载。
downloads-panel-empty =
    .value = 本次会话没有下载。
downloads-more-downloading = 另有 { $count } 个文件正在下载
downloads-error-alert-title = 下载错误
downloads-error-blocked-by = 无法保存此下载，因为它已被 { $extension } 拦截。
downloads-error-extension = 无法保存此下载，因为它已被某个扩展拦截。
downloads-error-generic =
    发生未知错误，无法保存此下载。
    
    请重试。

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
