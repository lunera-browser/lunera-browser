# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webpage-languages-window2 =
    .title = 网页语言设置
    .style = min-width: 40em
languages-description = 网页有时会提供多种语言版本。请按优先顺序选择显示这些网页时使用的语言
languages-customize-spoof-english =
    .label = 请求网页的英文版本以增强隐私保护
languages-customize-moveup =
    .label = 上移
    .accesskey = U
languages-customize-movedown =
    .label = 下移
    .accesskey = D
languages-customize-remove =
    .label = 移除
    .accesskey = R
languages-customize-select-language =
    .placeholder = 选择要添加的语言…
languages-customize-add =
    .label = 添加
    .accesskey = A
browser-languages-window2 =
    .title = { -brand-short-name } 语言设置
    .style = min-width: 40em
browser-languages-description = { -brand-short-name } 默认使用第一种语言显示，必要时将按列出顺序使用备用语言。
browser-languages-search = 搜索更多语言…
browser-languages-searching =
    .label = 正在搜索语言…
browser-languages-downloading =
    .label = 正在下载…
browser-languages-select-language =
    .label = 选择要添加的语言…
    .placeholder = 选择要添加的语言…
browser-languages-installed-label = 已安装的语言
browser-languages-available-label = 可用语言
browser-languages-error = { -brand-short-name } 目前无法更新您的语言。请检查互联网连接或重试。

### en-US

languages-close-key =
    .key = w

# The pattern used to generate strings presented to the user in the
# locale selection list.
#
# Example:
#   Icelandic [is]
#   Spanish (Chile) [es-CL]
#
# Variables:
#   $locale (String) - A name of the locale (for example: "Icelandic", "Spanish (Chile)")
#   $code (String) - Locale code of the locale (for example: "is", "es-CL")
languages-code-format =
    .label = { $locale } [{ $code }]

languages-active-code-format =
    .value = { languages-code-format.label }
