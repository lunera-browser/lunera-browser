# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

sanitize-prefs2 =
    .title = 清除历史记录设置
    .style = min-width: 34em
sanitize-dialog-title2 =
    .title = 清除浏览数据和 Cookie
    .style = min-width: 34em
sanitize-dialog-title =
    .title = 清除最近的历史记录
    .style = min-width: 34em
sanitize-dialog-title-everything =
    .title = 清除所有历史记录
    .style = min-width: 34em
clear-data-settings-label = 关闭时，{ -brand-short-name } 自动清除所有
sanitize-on-shutdown-description = { -brand-short-name } 关闭时自动清除所有勾选的项目。
clear-time-duration-prefix =
    .value = 要清除的时间范围：{ " " }
    .accesskey = T
clear-time-duration-prefix2 =
    .value = 时间范围：
    .accesskey = W
clear-time-duration-value-last-hour =
    .label = 最近一小时
clear-time-duration-value-last-2-hours =
    .label = 最近两小时
clear-time-duration-value-last-4-hours =
    .label = 最近四小时
clear-time-duration-value-since-midnight =
    .label = 自 { $midnightTime } 起
clear-time-duration-value-today =
    .label = 今天
clear-time-duration-value-everything =
    .label = 全部
history-section-label = 历史记录
item-history-and-downloads =
    .label = 浏览和下载历史记录
    .accesskey = B
item-history-and-downloads-description2 = 清除网站访问记录和下载记录
item-cookies =
    .label = Cookie
    .accesskey = C
item-cookies-site-data-with-size =
    .label = Cookie 和网站数据（{ $amount } { $unit }）
    .accesskey = e
item-cookies-site-data =
    .label = Cookie 和网站数据
    .accesskey = e
item-cookies-site-data-description = 可能会使您退出网站登录或清空购物车
item-active-logins =
    .label = 当前登录状态
    .accesskey = l
item-cache =
    .label = 缓存
    .accesskey = a
item-cached-content-with-size =
    .label = 临时缓存的文件和页面（{ $amount } { $unit }）
    .accesskey = f
item-cached-content =
    .label = 临时缓存的文件和页面
    .accesskey = f
item-cached-content-description = 清除帮助网站更快加载的内容
item-form-search-history =
    .label = 表单和搜索历史记录
    .accesskey = F
item-site-prefs =
    .label = 网站设置
    .accesskey = i
item-formdata-prefs =
    .label = 已保存的表单信息
    .accesskey = o
item-formdata-description = 清除您在表单中输入的姓名、电子邮件等内容
item-site-prefs-description = 将您的权限和网站偏好重置为原始设置
data-section-label = 数据
item-site-settings =
    .label = 网站设置
    .accesskey = S
item-offline-apps =
    .label = 离线网站数据
    .accesskey = O
sanitize-everything-undo-warning = 此操作无法撤销。
sanitize-button-ok =
    .label = 立即清除
sanitize-button-ok2 =
    .label = 清除
sanitize-button-ok-on-shutdown =
    .label = 保存更改
sanitize-button-clearing =
    .label = 正在清除
sanitize-everything-warning = 将清除所有历史记录。
sanitize-selected-warning = 将清除所有选中的项目。
sanitize-calculating-size = 正在计算…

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
