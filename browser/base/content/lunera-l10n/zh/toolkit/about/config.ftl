# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-config-intro-warning-title = 请谨慎操作
about-config-intro-warning-text = 更改高级配置首选项可能影响 { -brand-short-name } 的性能或安全性。
about-config-intro-warning-checkbox = 在我尝试访问这些首选项时发出警告
about-config-intro-warning-button = 接受风险并继续
about-config-caution-text = 更改这些首选项可能影响 { -brand-short-name } 的性能或安全性。
about-config-page-title = 高级首选项
about-config-search-input1 =
    .placeholder = 搜索首选项名称
about-config-show-all = 显示全部
about-config-show-only-modified = 仅显示已修改的首选项
about-config-pref-add-button =
    .title = 添加
about-config-pref-toggle-button =
    .title = 切换
about-config-pref-edit-button =
    .title = 编辑
about-config-pref-save-button =
    .title = 保存
about-config-pref-reset-button =
    .title = 重置
about-config-pref-delete-button =
    .title = 删除
about-config-pref-add-type-boolean = 布尔值
about-config-pref-add-type-number = 数字
about-config-pref-add-type-string = 字符串
about-config-pref-accessible-value-default =
    .aria-label = { $value }(默认)
about-config-pref-accessible-value-custom =
    .aria-label = { $value }(自定义)

### en-US

## These strings appear on the warning you see when first visiting about:config.

##

## Labels for the type selection radio buttons shown when adding preferences.

## Preferences with a non-default value are differentiated visually, and at the
## same time the state is made accessible to screen readers using an aria-label
## that won't be visible or copied to the clipboard.
##
## Variables:
##   $value (String): The full value of the preference.
