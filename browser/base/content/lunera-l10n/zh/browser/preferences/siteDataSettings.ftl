# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

site-data-settings-window =
    .title = 管理 Cookie 和网站数据
site-data-settings-description = 以下网站在您的计算机上存储了 Cookie 和网站数据。{ -brand-short-name } 会保留使用持久存储的网站数据直到您删除，并在需要空间时删除使用非持久存储的网站数据。
site-data-search-textbox =
    .placeholder = 搜索网站
    .accesskey = S
site-data-column-host =
    .label = 网站
site-data-column-cookies =
    .label = Cookie
site-data-column-storage =
    .label = 存储
site-data-column-last-used =
    .label = 上次使用
site-data-local-file-host = （本地文件）
site-data-remove-selected =
    .label = 移除所选项
    .accesskey = R
site-data-settings-dialog =
    .buttonlabelaccept = 保存更改
    .buttonaccesskeyaccept = a
site-storage-persistent =
    .value = { site-storage-usage.value }（持久）
site-data-remove-all =
    .label = 全部移除
    .accesskey = e
site-data-remove-shown =
    .label = 移除显示的所有项
    .accesskey = e
site-data-removing-dialog =
    .title = { site-data-removing-header }
    .buttonlabelaccept = 移除
site-data-removing-header = 移除 Cookie 和网站数据
site-data-removing-desc = 移除 Cookie 和网站数据可能会使您从网站退出登录。确定要进行更改吗？
site-data-removing-single-desc = 移除 Cookie 和网站数据可能会使您从网站退出登录。确定要移除 <strong>{ $baseDomain }</strong> 的 Cookie 和网站数据吗？
site-data-removing-table = 将移除以下网站的 Cookie 和网站数据

### en-US

## Settings

# Variables:
#   $value (Number) - Value of the unit (for example: 4.6, 500)
#   $unit (String) - Name of the unit (for example: "bytes", "KB")
site-storage-usage =
    .value = { $value } { $unit }

## Removing
