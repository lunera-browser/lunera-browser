# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logins-page-title-name = 密码
about-logins-login-filter2 =
    .placeholder = 搜索密码
    .key = F
create-login-button =
    .title = 添加密码
fxaccounts-sign-in-text = 在其他设备上获取您的密码
fxaccounts-sign-in-sync-button = 登录以同步
fxaccounts-avatar-button =
    .title = 管理账户
menu =
    .title = 打开菜单
about-logins-menu-menuitem-import-from-another-browser = 从其他浏览器导入…
about-logins-menu-menuitem-import-from-a-file = 从文件导入…
about-logins-menu-menuitem-export-logins2 = 导出密码…
about-logins-menu-menuitem-remove-all-logins2 = 移除所有密码…
menu-menuitem-preferences =
    { PLATFORM() ->
        [windows] 选项
       *[other] 首选项
    }
about-logins-menu-menuitem-help = 帮助
login-list =
    .aria-label = 匹配搜索条件的登录信息
login-list-count2 =
    { $count ->
       *[other] { $count } 个密码
    }
login-list-filtered-count2 =
    { $total ->
       *[other] { $count }/{ $total } 个密码
    }
login-list-sort-label-text = 排序方式：
login-list-name-option = 名称 (A-Z)
login-list-name-reverse-option = 名称 (Z-A)
login-list-username-option = 用户名 (A-Z)
login-list-username-reverse-option = 用户名 (Z-A)
about-logins-login-list-alerts-option = 警报
login-list-last-changed-option = 最后修改时间
login-list-last-used-option = 最后使用时间
login-list-intro-title2 = 未保存任何密码
login-list-intro-description = 您在 { -brand-product-name } 中保存的密码将显示在这里。
about-logins-login-list-empty-search-title2 = 未找到密码
about-logins-login-list-empty-search-description = 没有与搜索匹配的结果。
login-list-item-title-new-login2 = 添加密码
login-list-item-subtitle-missing-username = （无用户名）
about-logins-list-item-breach-icon =
    .title = 发生过泄露的网站
about-logins-list-item-vulnerable-password-icon =
    .title = 易受攻击的密码
about-logins-list-section-breach = 发生过泄露的网站
about-logins-list-section-vulnerable = 易受攻击的密码
about-logins-list-section-nothing = 无警报
about-logins-list-section-today = 今天
about-logins-list-section-yesterday = 昨天
about-logins-list-section-week = 最近 7 天
about-logins-login-intro-heading-message = 将密码保存到安全的地方
login-intro-description2 = 您保存到 { -brand-product-name } 的所有密码都会加密。我们还会留意数据泄露事件，如果您受到影响会提醒您。<a data-l10n-name="breach-alert-link">详细了解</a>
login-intro-instructions-fxa2 = 在保存了登录信息的设备上注册或登录您的账户。
login-intro-instructions-fxa-settings = 前往“设置” > “同步” > “开启同步…”，勾选“登录信息和密码”复选框。
login-intro-instructions-fxa-passwords-help = 访问<a data-l10n-name="passwords-help-link">密码支持</a>获取更多帮助。
about-logins-intro-import3 = 点击上方的加号按钮即可添加密码。您也可以<a data-l10n-name="import-browser-link">从其他浏览器导入密码</a>或<a data-l10n-name="import-file-link">从文件导入</a>。
about-logins-login-item-new-login-title = 添加密码
login-item-edit-button = 编辑
about-logins-login-item-remove-button = 移除
login-item-origin-label = 网站地址
about-logins-origin-tooltip2 = 请输入完整地址，并确保与您登录的网址完全一致。
about-logins-edit-password-tooltip = 请确保您保存的是此网站的当前密码。在此处更改密码不会更改 { $webTitle } 上的密码。
about-logins-add-password-tooltip = 请确保您保存的是此网站的当前密码。
login-item-username-label = 用户名
about-logins-login-item-username =
    .placeholder = （无用户名）
login-item-copy-username-button-text = 复制
login-item-copied-username-button-text = 已复制
login-item-password-label = 密码
login-item-password-reveal-checkbox =
    .aria-label = 显示密码
login-item-password-conceal-checkbox =
    .aria-label = 隐藏密码
login-item-copy-password-button-text = 复制
login-item-copied-password-button-text = 已复制
about-logins-login-item-save-changes-button = 保存
login-item-save-new-button = 保存
login-item-cancel-button = 取消
login-item-timeline-action-created = 创建
login-item-timeline-action-updated = 更新
login-item-timeline-action-used = 使用
about-logins-os-auth-dialog-message =
    { PLATFORM() ->
        [macos] 更改密码设置
       *[other] { -brand-short-name } 正试图更改密码设置。请使用设备登录凭据以允许此操作。
    }
about-logins-edit-login-os-auth-dialog-message2-win = 要编辑密码，请输入您的 Windows 登录凭据。这有助于保护您的账户安全。
about-logins-edit-login-os-auth-dialog-message2-macosx = 编辑已保存的密码
about-logins-reveal-password-os-auth-dialog-message-win = 要查看密码，请输入您的 Windows 登录凭据。这有助于保护您的账户安全。
about-logins-reveal-password-os-auth-dialog-message-macosx = 显示已保存的密码
about-logins-copy-password-os-auth-dialog-message-win = 要复制密码，请输入您的 Windows 登录凭据。这有助于保护您的账户安全。
about-logins-copy-password-os-auth-dialog-message-macosx = 复制已保存的密码
about-logins-export-password-os-auth-dialog-message2-win = 要导出密码，请输入您的 Windows 登录凭据。这有助于保护您的账户安全。
about-logins-export-password-os-auth-dialog-message2-macosx = 导出已保存的密码
about-logins-primary-password-notification-message = 请输入主密码以查看已保存的登录信息和密码
master-password-reload-button =
    .label = 登录
    .accesskey = L
confirmation-dialog-cancel-button = 取消
confirmation-dialog-dismiss-button =
    .title = 取消
about-logins-confirm-delete-dialog-title = 要移除密码吗？
about-logins-confirm-delete-dialog-message = 此操作无法撤销。
about-logins-confirm-remove-dialog-confirm-button = 移除
about-logins-confirm-remove-all-dialog-confirm-button-label =
    { $count ->
        [1] 移除
       *[other] 全部移除
    }
about-logins-confirm-remove-all-dialog-checkbox-label2 =
    { $count ->
        [1] 是的，移除密码
       *[other] 是的，移除这些密码
    }
about-logins-confirm-remove-all-dialog-title2 =
    { $count ->
       *[other] 要移除全部 { $count } 个密码吗？
    }
about-logins-confirm-remove-all-dialog-message2 =
    { $count ->
        [1] 这将移除保存在 { -brand-short-name } 中的密码和所有泄露警报。此操作无法撤销。
       *[other] 这将移除保存在 { -brand-short-name } 中的这些密码和所有泄露警报。此操作无法撤销。
    }
about-logins-confirm-remove-all-sync-dialog-title2 =
    { $count ->
       *[other] 要从所有设备移除全部 { $count } 个密码吗？
    }
about-logins-confirm-remove-all-sync-dialog-message3 =
    { $count ->
        [1] 这将从所有已同步的设备上移除保存在 { -brand-short-name } 中的密码，并移除此处显示的所有泄露警报。此操作无法撤销。
       *[other] 这将从所有已同步的设备上移除保存在 { -brand-short-name } 中的所有密码，并移除此处显示的所有泄露警报。此操作无法撤销。
    }
about-logins-confirm-export-dialog-title2 = 导出密码须知
about-logins-confirm-export-dialog-message2 =
    导出后，您的密码将以可读文本保存到文件中。
    使用完该文件后，建议将其删除，以免使用此设备的其他人看到您的密码。
about-logins-confirm-export-dialog-confirm-button2 = 继续导出
about-logins-alert-import-message = 查看详细的导入摘要
confirm-discard-changes-dialog-title = 要放弃未保存的更改吗？
confirm-discard-changes-dialog-message = 所有未保存的更改都将丢失。
confirm-discard-changes-dialog-confirm-button = 放弃
about-logins-breach-alert-title = 网站泄露
breach-alert-text = 自您上次更新登录信息后，此网站的密码已被泄露或窃取。请更改密码以保护您的账户。
about-logins-breach-alert-date = 此次泄露发生于 { DATETIME($date, day: "numeric", month: "long", year: "numeric") }
about-logins-breach-alert-link = 前往 { $hostname }
about-logins-vulnerable-alert-title = 易受攻击的密码
about-logins-vulnerable-alert-text2 = 此密码曾用于另一个可能已发生数据泄露的账户。重复使用登录凭据会让您的所有账户面临风险。请更改此密码。
about-logins-vulnerable-alert-link = 前往 { $hostname }
about-logins-vulnerable-alert-learn-more-link = 详细了解
about-logins-error-message-duplicate-login-with-link = { $loginTitle } 已存在使用该用户名的条目。<a data-l10n-name="duplicate-link">要转到现有条目吗？</a>
about-logins-error-message-default = 尝试保存此密码时发生错误。
about-logins-export-file-picker-title2 = 从 { -brand-short-name } 导出密码
about-logins-export-file-picker-default-filename2 = 密码.csv
about-logins-export-file-picker-export-button = 导出
about-logins-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 文稿
       *[other] CSV 文件
    }
about-logins-import-file-picker-title2 = 将密码导入 { -brand-short-name }
about-logins-import-file-picker-import-button = 导入
about-logins-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 文稿
       *[other] CSV 文件
    }
about-logins-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV 文稿
       *[other] TSV 文件
    }
about-logins-import-dialog-title = 导入完成
about-logins-import-dialog-items-added2 =
    { $count ->
       *[other] <span>已添加的新密码：</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-modified2 =
    { $count ->
       *[other] <span>已更新的现有条目：</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-no-change2 =
    { $count ->
       *[other] <span>发现重复条目：</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">（未导入）</span>
    }
about-logins-import-dialog-items-error =
    { $count ->
       *[other] <span>错误：</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">（未导入）</span>
    }
about-logins-import-dialog-done = 完成
about-logins-import-dialog-error-title = 导入错误
about-logins-import-dialog-error-conflicting-values-title = 同一登录信息存在多个冲突值
about-logins-import-dialog-error-conflicting-values-description = 例如：同一登录信息有多个用户名、密码、网址等。
about-logins-import-dialog-error-file-format-title = 文件格式问题
about-logins-import-dialog-error-file-format-description = 列标题不正确或缺失。请确保文件包含用户名、密码和网址列。
about-logins-import-dialog-error-file-permission-title = 无法读取文件
about-logins-import-dialog-error-file-permission-description = { -brand-short-name } 无权读取该文件。请尝试更改文件权限。
about-logins-import-dialog-error-unable-to-read-title = 无法解析文件
about-logins-import-dialog-error-unable-to-read-description = 请确保您选择的是 CSV 或 TSV 文件。
about-logins-import-dialog-error-no-logins-imported = 未导入任何登录信息
about-logins-import-dialog-error-learn-more = 详细了解
about-logins-import-dialog-error-try-import-again = 重新尝试导入…
about-logins-import-dialog-error-cancel = 取消
about-logins-import-report-title = 导入摘要
about-logins-import-report-description2 = 已导入 { -brand-short-name } 的密码。
about-logins-import-report-row-index = 第 { $number } 行
about-logins-import-report-row-description-no-change2 = 重复：与现有条目完全一致
about-logins-import-report-row-description-modified2 = 已更新现有条目
about-logins-import-report-row-description-added2 = 已添加新密码
about-logins-import-report-row-description-error = 错误：缺少字段
about-logins-import-report-row-description-error-multiple-values = 错误：{ $field } 有多个值
about-logins-import-report-row-description-error-missing-field = 错误：缺少 { $field }
about-logins-import-report-added2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">已添加的新密码</div>
    }
about-logins-import-report-modified2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">已更新的现有条目</div>
    }
about-logins-import-report-no-change2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">重复条目</div> <div data-l10n-name="not-imported">（未导入）</div>
    }
about-logins-import-report-error =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">错误</div> <div data-l10n-name="not-imported">（未导入）</div>
    }
about-logins-import-report-page-title = 导入摘要报告

### en-US

# NOTE: New strings should use the about-logins- prefix.

## The ⋯ menu that is in the top corner of the page

## Login List

## Introduction screen

## Login

login-item-origin =
  .placeholder = https://www.example.com

## The date is displayed in a timeline showing the password evolution.
## A label is displayed under the date to describe the type of change.
## (e.g. updated, created, etc.)

# Variables
#   $datetime (date) - Event date
login-item-timeline-point-date = { DATETIME($datetime, day: "numeric", month: "short", year: "numeric") }

## OS Authentication dialog

about-logins-os-auth-dialog-caption = { -brand-full-name }

## The macOS strings are preceded by the operating system with "Firefox is trying to "
## and includes subtitle of "Enter password for the user "xxx" to allow this." These
## notes are only valid for English. Please test in your respected locale.

## Primary Password notification

## Dialogs

## Variables
##   $count (number) - Number of items

##

## Breach Alert notification

## Vulnerable Password notification

## Error Messages

## Login Export Dialog

## Login Import Dialog

##
## Variables:
##  $count (number) - The number of affected elements

##
## Variables:
##  $field (String) - The name of the field from the CSV file for example url, username or password

##
## Variables:
##  $count (number) - The number of affected elements

## Logins import report page
