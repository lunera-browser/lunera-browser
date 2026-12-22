# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

backup-folder-name = 恢复 { -brand-product-name }
backup-file-name = { -brand-product-name }备份
settings-data-backup-header2 =
    .label = 备份
    .description = 自动保护您的书签、历史记录和其他数据。
settings-data-backup-toggle = 管理备份
settings-data-backup-toggle-on2 =
    .label = 开启备份
settings-data-backup-toggle-off2 =
    .label = 关闭备份
settings-data-backup-trigger-button = 立即备份
settings-data-backup-in-progress-button = 正在备份…
settings-data-backup-in-progress-message =
    .message = 正在备份…
settings-data-backup-last-backup-date = 上次备份：{ DATETIME($date, timeStyle: "short") }，{ DATETIME($date, dateStyle: "short") }
settings-data-backup-scheduled-backups-on2 =
    .label = 备份已开启
settings-data-backup-scheduled-backups-off2 =
    .label = 备份已关闭
settings-data-backup-last-backup-location2 =
    .label = 备份位置
settings-data-backup-last-backup-location-show-in-folder = 在文件夹中显示
settings-data-backup-last-backup-location-edit = 编辑…
settings-data-create-backup-error = 创建备份时出错（{ DATETIME($date, timeStyle: "short") }，{ DATETIME($date, dateStyle: "short") }）
settings-data-backup-last-backup-filename = 文件名：{ $fileName }
settings-data-backup-restore-scheduled-on =
    .label = 恢复您的数据
    .description = 从上次备份中找回您的 { -brand-product-name } 数据。
settings-data-backup-restore-scheduled-off =
    .label = 恢复您的数据
    .description = 使用其他设备上的 { -brand-product-name } 备份恢复您的数据。
settings-sensitive-data =
    .label = 敏感数据
settings-sensitive-data-encryption-description = 备份您的密码和付款方式，并通过加密保护所有数据。
settings-data-toggle-encryption-label2 =
    .label = 备份敏感数据
    .description = 备份您的密码和付款方式，并通过加密保护所有数据。
settings-data-toggle-encryption-support-link = 详细了解
settings-data-change-password2 =
    .label = 更改密码
turn-on-scheduled-backups-header = 开启备份
turn-on-scheduled-backups-description = { -brand-short-name } 将每 24 小时为您的数据创建一次快照。出现问题或更换新设备时，您可以用它来恢复。
turn-on-scheduled-backups-support-link = 会备份哪些内容？
turn-on-scheduled-backups-location-label = 位置
turn-on-scheduled-backups-location-default-folder =
    .value = { $recommendedFolder }（推荐）
turn-on-scheduled-backups-location-choose-button =
    { PLATFORM() ->
        [macos] 选择…
       *[other] 浏览…
    }
turn-on-scheduled-backups-encryption-label = 备份敏感数据
turn-on-scheduled-backups-encryption-create-password-label = 密码
turn-on-scheduled-backups-encryption-repeat-password-label = 再次输入密码
turn-on-scheduled-backups-cancel-button = 取消
turn-on-scheduled-backups-confirm-button = 开启备份
turn-on-scheduled-backups-error-file-system = 所选备份文件夹有问题。请选择其他文件夹后重试。
backup-error-file-system = 备份 { -brand-short-name } 时，所选备份文件夹出现问题。
turn-off-scheduled-backups-header = 要关闭备份吗？
turn-off-scheduled-backups-description = 这还会删除您的所有备份数据，且无法撤销。
turn-off-scheduled-backups-support-link = 详细了解
turn-off-scheduled-backups-cancel-button = 取消
turn-off-scheduled-backups-confirm-button = 关闭并删除备份
restore-from-backup-header = 恢复您的数据
restore-from-backup-support-link1 = 会恢复哪些内容？
restore-from-backup-filepicker-label = 备份文件
restore-from-backup-filepicker-title = 选择备份文件：
restore-from-backup-file-choose-button =
    { PLATFORM() ->
        [macos] 选择…
       *[other] 浏览…
    }
restore-from-backup-password-label = 密码
restore-from-backup-password-description = 用于解锁您的加密备份。
restore-from-backup-cancel-button = 取消
restore-from-backup-confirm-button = 恢复并重启
restore-from-backup-restoring-button = 正在恢复…
restore-from-backup-type-group-label =
    .label = 要替换当前配置文件吗？
restore-from-backup-type-replace =
    .label = 用此备份替换所有数据
restore-from-backup-type-add =
    .label = 保留数据并创建新配置文件
restore-from-backup-profiles-disabled-message = 这将用备份替换您当前的所有 { -brand-short-name } 数据。
backup-service-error-incorrect-password = 密码不正确。<a data-l10n-name="incorrect-password-support-link">仍有问题？</a>
backup-service-error-corrupt-file =
    .heading = 此文件无法使用
    .message = 您的备份文件有问题。请选择其他文件后重试。
backup-service-error-unsupported-version =
    .heading = 此文件无法使用
    .message = 所选文件与此版本的 { -brand-short-name } 不兼容。请选择其他文件后重试。
backup-service-error-unsupported-application =
    .heading = 此文件无法使用
    .message = 所选文件不是由 { -brand-short-name } 创建的。请选择其他文件后重试。
backup-service-error-recovery-failed =
    .heading = { -brand-short-name } 无法恢复
    .message = 请重启 { -brand-short-name }，然后再次尝试恢复备份。
backup-service-error-went-wrong2 =
    .heading = 备份时出现问题。
    .message = 请几分钟后再试。
enable-backup-encryption-header = 备份敏感数据
enable-backup-encryption-support-link = 详细了解
enable-backup-encryption-create-password-label = 密码
enable-backup-encryption-repeat-password-label = 再次输入密码
enable-backup-encryption-cancel-button = 取消
enable-backup-encryption-confirm-button = 保存
change-backup-encryption-header = 更改备份密码
password-rules-header = 密码要求
password-rules-length-description = 至少 8 个字符
password-rules-email-description = 不是您的电子邮件地址
password-rules-disclaimer = 注意安全，请勿重复使用密码。查看更多<a data-l10n-name="password-support-link">创建高强度密码</a>的技巧。
password-validity-has-email = 不能是电子邮件地址
password-validity-do-not-match = 两次输入的密码不一致
password-rules-a11y-success =
    .alt = 成功
password-rules-a11y-warning =
    .alt = 警告
disable-backup-encryption-header = 移除密码保护
disable-backup-encryption-description2 = 您保存的密码和付款方式也将不再备份。
disable-backup-encryption-support-link = 会备份哪些内容？
disable-backup-encryption-cancel-button = 取消
disable-backup-encryption-confirm-button = 移除密码
backup-error-password-requirements = 您的密码不符合要求。请换一个密码再试。
backup-error-retry = 出了点问题。请重试。
backup-file-header = { -brand-short-name } 已可恢复
backup-file-title = 恢复 { -brand-short-name }
backup-file-intro = 继续浏览，找回您的所有书签、历史记录和其他数据。<a data-l10n-name="backup-file-support-link">详细了解</a>
backup-file-path-label = 备份文件：
backup-file-encryption-state-label = 已加密：
backup-file-encryption-state-value-encrypted = 是
backup-file-encryption-state-value-not-encrypted = 否
backup-file-creation-device-label = 设备：
backup-file-creation-date-label = 创建时间：
backup-file-how-to-restore-header = 恢复方法：
backup-file-moz-browser-restore-step-1 = 打开应用程序菜单 ☰，前往“设置” > “同步”
backup-file-moz-browser-restore-step-2-1 = 点击“恢复您的数据”并选择此文件
backup-file-moz-browser-restore-step-3 = 按提示重启 { -brand-short-name }
backup-file-other-browser-restore-step-1 = 下载并安装 { -brand-short-name }
backup-file-download-moz-browser-button = 下载
backup-file-other-browser-restore-step-2 = 启动 { -brand-short-name }，打开应用程序菜单 ☰，前往“设置” > “同步”
backup-file-other-browser-restore-step-3-1 = 点击“恢复您的数据”并选择此文件
backup-file-other-browser-restore-step-4 = 按提示重启 { -brand-short-name }
other-backup-files-founds =
    { $numberOfOtherBackupsFound ->
       *[other] <b>注意：</b>还找到 { $numberOfOtherBackupsFound } 个其他备份文件
    }
backup-file-creation-metadata2 = <b>{ $profileName }</b>，创建于 { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") }，设备：{ $machineName }
backup-restored-profile-name = { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } { DATETIME($date, hour: "2-digit", minute: "2-digit") } 从 { $deviceName } 恢复
backup-file-restore-file-validation-error = 此文件无法使用。请尝试选择其他文件。<a data-l10n-name="restore-problems">仍有问题？</a>
restore-from-backup-filepicker-input =
    .placeholder = 未选择文件

### en-US

## These strings are displayed in a modal when users want to turn on scheduled backups.

## These strings are displayed in a modal when users want to turn off scheduled backups.

## These strings are displayed in a modal when users want restore from a backup.

## These strings are displayed in a small error message bar in the settings
## menu if there was an error when trying to restore a backed up profile

## These strings are displayed in a modal when users want to enable encryption or change the password for an existing backup.

## These strings are displayed in a tooltip showing what requirements are met while creating a password.

## These strings are only used for assistive technologies, like screen readers, in the password requirements tooltip.

## These strings are displayed in a modal when users want to disable encryption for an existing backup.

## These strings are used to tell users when errors occur when using
## the backup system

## These strings are inserted into the generated single-file backup archive.
## The single-file backup archive is a specially-crafted, static HTML file
## that is placed within a user specified directory (the Documents folder by
## default) within a folder labelled with the "backup-folder-name" string.

# Variables:
#   $date (Datetime) - The date the backup was created
backup-file-creation-date-value = { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }

## These strings are used in the about:restore and about:welcome pages
## These pages guide the user on browser startup to help them restore a backup
## if they have one on their file system.
