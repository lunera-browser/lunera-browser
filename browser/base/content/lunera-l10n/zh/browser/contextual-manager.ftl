# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

contextual-manager-filter-input =
    .placeholder = 搜索密码
    .key = F
    .aria-label = 搜索密码
contextual-manager-menu-more-options-button =
    .title = 更多选项
contextual-manager-more-options-popup =
    .aria-label = 更多选项
contextual-manager-passwords-title = 密码
contextual-manager-passwords-command-create = 添加密码
contextual-manager-passwords-command-import-from-browser = 从其他浏览器导入…
contextual-manager-passwords-command-import = 从文件导入…
contextual-manager-passwords-command-export = 导出密码
contextual-manager-passwords-command-remove-all = 移除所有密码
contextual-manager-passwords-command-options = 选项
contextual-manager-passwords-command-help = 帮助
contextual-manager-passwords-export-os-auth-dialog-message-win = 要导出密码，请输入您的 Windows 登录凭据。这有助于保护您的账户安全。
contextual-manager-passwords-export-os-auth-dialog-message-macosx = 导出已保存的密码
contextual-manager-passwords-reveal-password-os-auth-dialog-message-win = 要查看密码，请输入您的 Windows 登录凭据。这有助于保护您的账户安全。
contextual-manager-passwords-reveal-password-os-auth-dialog-message-macosx = 显示已保存的密码
contextual-manager-passwords-edit-password-os-auth-dialog-message-win = 要编辑密码，请输入您的 Windows 登录凭据。这有助于保护您的账户安全。
contextual-manager-passwords-edit-password-os-auth-dialog-message-macosx = 编辑已保存的密码
contextual-manager-passwords-copy-password-os-auth-dialog-message-win = 要复制密码，请输入您的 Windows 登录凭据。这有助于保护您的账户安全。
contextual-manager-passwords-copy-password-os-auth-dialog-message-macosx = 复制已保存的密码
contextual-manager-passwords-import-file-picker-title = 导入密码
contextual-manager-passwords-import-file-picker-import-button = 导入
contextual-manager-passwords-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 文稿
       *[other] CSV 文件
    }
contextual-manager-passwords-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV 文稿
       *[other] TSV 文件
    }
contextual-manager-passwords-import-success-heading =
    .heading = 密码已导入
contextual-manager-passwords-import-success-message-2 = 新增：{ $added }，更新：{ $modified }，重复：{ $no_change }，错误：{ $error }
contextual-manager-passwords-import-detailed-report = 查看详细报告
contextual-manager-passwords-import-success-button = 完成
contextual-manager-passwords-import-error-heading-and-message =
    .heading = 无法导入密码
    .message = 请确保您的文件包含网站、用户名和密码列。
contextual-manager-passwords-import-error-button-try-again = 重试
contextual-manager-passwords-import-error-button-cancel = 取消
contextual-manager-passwords-import-learn-more = 了解如何导入密码
contextual-manager-passwords-export-success-heading =
    .heading = 密码已导出
contextual-manager-passwords-export-success-button = 完成
contextual-manager-export-passwords-dialog-title = 要将密码导出到文件吗？
contextual-manager-export-passwords-dialog-message = 导出后，建议您删除该文件，以免可能使用此设备的其他人看到您的密码。
contextual-manager-export-passwords-dialog-confirm-button = 继续导出
contextual-manager-passwords-export-file-picker-title = 从 { -brand-short-name } 导出密码
contextual-manager-passwords-export-file-picker-default-filename = 密码
contextual-manager-passwords-export-file-picker-export-button = 导出
contextual-manager-passwords-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 文稿
       *[other] CSV 文件
    }
contextual-manager-passwords-remove-all-title =
    { $total ->
        [1] 要移除密码吗？
       *[other] 要移除全部 { $total } 个密码吗？
    }
contextual-manager-passwords-remove-all-confirm =
    { $total ->
        [1] 是的，移除密码
       *[other] 是的，移除这些密码
    }
contextual-manager-passwords-remove-all-confirm-button =
    { $total ->
        [1] 移除
       *[other] 全部移除
    }
contextual-manager-passwords-remove-all-message =
    { $total ->
        [1] 这将移除您保存在 { -brand-short-name } 中的密码和所有泄露警报。此操作无法撤销。
       *[other] 这将移除保存在 { -brand-short-name } 中的这些密码和所有泄露警报。此操作无法撤销。
    }
contextual-manager-passwords-remove-all-message-sync =
    { $total ->
        [1] 这将从所有已同步的设备上移除保存在 { -brand-short-name } 中的密码，并移除所有泄露警报。此操作无法撤销。
       *[other] 这将从所有已同步的设备上移除保存在 { -brand-short-name } 中的所有密码，并移除所有泄露警报。此操作无法撤销。
    }
contextual-manager-passwords-origin-label = 网站
contextual-manager-passwords-username-label = 用户名
    .data-after = 已复制
contextual-manager-passwords-password-label = 密码
    .data-after = 已复制
contextual-manager-passwords-radiogroup-label =
    .aria-label = 筛选密码
contextual-manager-passwords-add-password-success-heading =
    .heading = 已为 { $url } 添加密码
contextual-manager-passwords-add-password-success-button = 查看
contextual-manager-passwords-password-already-exists-error-heading =
    .heading = { $url } 的密码和用户名已存在
contextual-manager-passwords-password-already-exists-error-button = 转到密码
contextual-manager-passwords-update-password-success-heading =
    .heading = 密码已保存
contextual-manager-passwords-update-password-success-button = 完成
contextual-manager-passwords-update-username-success-heading-3 =
    .heading = 用户名已保存
contextual-manager-passwords-delete-password-success-heading =
    .heading =
        { $total ->
            [1] 密码已移除
           *[other] 密码已移除
        }
contextual-manager-passwords-delete-password-success-button = 完成
contextual-manager-passwords-radiobutton-all = 全部 ({ $total })
contextual-manager-passwords-radiobutton-alerts = 警报 ({ $total })
contextual-manager-passwords-remove-login-card-title = 要移除密码吗？
contextual-manager-passwords-remove-login-card-message = 此操作无法撤销。
contextual-manager-passwords-remove-login-card-back-message = 返回
contextual-manager-passwords-remove-login-card-remove-button = 移除
contextual-manager-passwords-remove-login-card-cancel-button = 取消
contextual-manager-passwords-alert-card =
    .aria-label = 密码警报
contextual-manager-passwords-alert-back-button =
    .label = 返回
contextual-manager-passwords-alert-list =
    .aria-label = 警报列表
contextual-manager-passwords-breached-origin-heading-and-message =
    .heading = 建议更改密码
    .message = 据报告，此网站的密码已被窃取或泄露。请更改密码以保护您的账户。
contextual-manager-passwords-breached-origin-link-message = { -brand-product-name } 如何得知数据泄露事件？
contextual-manager-passwords-change-password-button = 更改密码
contextual-manager-passwords-vulnerable-password-heading-and-message =
    .heading = 建议更改密码
    .message = 此密码很容易被猜到。请更改密码以保护您的账户。
contextual-manager-passwords-vulnerable-password-link-message = { -brand-product-name } 如何识别弱密码？
contextual-manager-passwords-no-username-heading-and-message =
    .heading = 添加用户名
    .message = 添加用户名以便更快登录。
contextual-manager-passwords-add-username-button = 添加用户名
contextual-manager-passwords-create-label =
    .label = 添加密码
contextual-manager-passwords-update-label =
    .label = 更新密码
contextual-manager-passwords-remove-label =
    .title = 移除密码
contextual-manager-passwords-origin-tooltip = 请输入您登录此网站时使用的确切网址。
contextual-manager-passwords-username-tooltip = 请输入您登录时使用的用户名、电子邮件地址或账号。
contextual-manager-passwords-password-tooltip-2 = 请输入登录此账户的密码。
contextual-manager-passwords-list-label =
    .aria-label = 密码
contextual-manager-website-icon =
    .alt = 网站图标
contextual-manager-copy-icon =
    .alt = 复制
contextual-manager-check-icon-username =
    .alt = 已复制
contextual-manager-check-icon-password =
    .alt = 已复制
contextual-manager-alert-icon =
    .alt = 警告
contextual-manager-origin-login-line =
    .aria-label = 访问 { $url }
    .title = 访问 { $url }
contextual-manager-origin-login-line-with-alert =
    .aria-label = 访问 { $url }（警告）
    .title = 访问 { $url }（警告）
contextual-manager-username-login-line =
    .aria-label = 复制用户名 { $username }
    .title = 复制用户名 { $username }
contextual-manager-username-login-line-with-alert =
    .aria-label = 复制用户名 { $username }（警告）
    .title = 复制用户名 { $username }（警告）
contextual-manager-password-login-line =
    .aria-label = 复制密码
    .title = 复制密码
contextual-manager-password-login-line-with-alert =
    .aria-label = 复制密码（警告）
    .title = 复制密码（警告）
contextual-manager-edit-login-button = 编辑
    .tooltiptext = 编辑密码
contextual-manager-view-alert-heading-2 =
    .heading =
        { $count ->
            [1] 查看警报
           *[other] 查看警报
        }
contextual-manager-view-alert-button-2 =
    .tooltiptext =
        { $count ->
            [1] 检查警报
           *[other] 检查警报
        }
contextual-manager-show-password-button =
    .aria-label = 显示密码
    .title = 显示密码
contextual-manager-hide-password-button =
    .aria-label = 隐藏密码
    .title = 隐藏密码
contextual-manager-passwords-no-passwords-found-header =
    .heading = 未找到密码
contextual-manager-passwords-no-passwords-found-message-2 = 请换一个关键词再搜索。
contextual-manager-passwords-no-passwords-header-2 = 将密码保存到安全的地方
contextual-manager-passwords-no-passwords-message = 所有密码都会加密，我们还会留意数据泄露事件，并在您受影响时发出警报。
contextual-manager-passwords-no-passwords-get-started-message = 在此添加即可开始使用。
contextual-manager-passwords-add-manually = 手动添加
contextual-manager-passwords-discard-changes-heading-and-message =
    .heading = 不保存就关闭？
    .message = 您的更改将不会保存。
contextual-manager-passwords-discard-changes-close-button = 关闭
contextual-manager-passwords-discard-changes-go-back-button = 返回
contextual-manager-passwords-remove-all-passwords-checkbox =
    { $total ->
        [1] 是的，移除密码
       *[other] 是的，移除这些密码
    }
contextual-manager-primary-password-reauth-header = 要查看已保存的密码，请输入您的主密码。
contextual-manager-primary-password-reauth-button = 输入主密码
contextual-manager-primary-password-learn-more-link = 详细了解

### en-US

## Passwords

contextual-manager-passwords-os-auth-dialog-caption = { -brand-full-name }

## Login Form

## Password Card

## When the user has no saved passwords, we display the following messages to inform the user they can save
## their passwords safely and securely in Firefox:

## When the user cancels a login that's currently being edited, we display a message to confirm whether
## or not the user wants to discard their current edits to the login.
