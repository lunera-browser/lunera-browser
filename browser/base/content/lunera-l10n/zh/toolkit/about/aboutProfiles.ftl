# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

profiles-title = 关于配置文件
profiles-subtitle = 此页面可帮助您管理配置文件。每个配置文件都是一个独立的世界，包含各自的历史记录、书签、设置和附加组件。
profiles-create = 创建新配置文件
profiles-restart-title = 重启
profiles-restart-in-safe-mode = 禁用附加组件并重启…
profiles-restart-normal = 正常重启…
profiles-conflict = 另一个 { -brand-product-name } 实例更改了配置文件。必须先重启 { -brand-short-name }，才能进行更多更改。
profiles-flush-fail-title = 更改未保存
profiles-flush-failed = 发生意外错误，您的更改未能保存。
profiles-flush-restart-button = 重启 { -brand-short-name }
profiles-name = 配置文件：{ $name }
profiles-is-default = 默认配置文件
profiles-rootdir = 根目录
profiles-localdir = 本地目录
profiles-current-profile = 此配置文件正在使用中，无法删除。
profiles-in-use-profile = 此配置文件正在被另一个应用使用，无法删除。
profiles-cannot-delete-profile = 无法删除与其他配置文件关联的配置文件。
profiles-rename = 重命名
profiles-remove = 移除
profiles-set-as-default = 设为默认配置文件
profiles-launch-profile = 在新浏览器中启动此配置文件
profiles-cannot-set-as-default-title = 无法设为默认
profiles-cannot-set-as-default-message = 无法更改 { -brand-short-name } 的默认配置文件。
profiles-yes = 是
profiles-no = 否
profiles-rename-profile-title = 重命名配置文件
profiles-rename-profile = 重命名配置文件 { $name }
profiles-invalid-profile-name-title = 配置文件名无效
profiles-invalid-profile-name = 不允许使用配置文件名“{ $name }”。
profiles-delete-profile-title = 删除配置文件
profiles-delete-profile-confirm =
    删除配置文件会将其从可用配置文件列表中移除，且无法撤销。
    您还可以选择删除配置文件的数据文件，包括设置、证书和其他用户相关数据。此选项将删除文件夹“{ $dir }”，且无法撤销。
    要删除配置文件的数据文件吗？
profiles-delete-files = 删除文件
profiles-dont-delete-files = 不删除文件
profiles-delete-profile-failed-title = 错误
profiles-delete-profile-failed-message = 尝试删除此配置文件时出错。
profiles-opendir =
    { PLATFORM() ->
        [macos] 在访达中显示
        [windows] 打开文件夹
       *[other] 打开目录
    }

### en-US

profiles-flush-conflict = { profiles-conflict }
