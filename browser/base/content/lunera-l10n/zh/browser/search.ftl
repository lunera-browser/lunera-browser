# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

opensearch-error-duplicate-title = 安装错误
opensearch-error-duplicate-desc = { -brand-short-name } 无法从“{ $location-url }”安装搜索插件，因为已存在同名的搜索引擎。
opensearch-error-format-title = 格式无效
opensearch-error-format-desc = { -brand-short-name } 无法从以下位置安装搜索引擎：{ $location-url }
opensearch-error-download-title = 下载错误
opensearch-error-download-desc = { -brand-short-name } 无法从以下位置下载搜索插件：{ $location-url }
searchbar-submit =
    .tooltiptext = 提交搜索
searchbar-input =
    .placeholder = 搜索
searchbar-icon =
    .tooltiptext = 搜索
removed-search-engine-message2 = <strong>您的默认搜索引擎已更改。</strong>{ -brand-short-name } 中的默认搜索引擎不再提供 { $oldEngine }。现在的默认搜索引擎是 { $newEngine }。如需改用其他默认搜索引擎，请转到设置。
remove-search-engine-button = 确定
reset-search-settings-message = 由于技术问题，您的默认搜索引擎已改回 { $newEngine }。如需更改默认搜索引擎，请转到设置。
reset-search-settings-button = 确定
install-search-engine = 要将 { $engineName } 添加为搜索引擎吗？
install-search-engine-add = 添加
install-search-engine-no = 否
add-engine-window =
    .title = 添加搜索引擎
    .style = min-width: 32em;
edit-engine-window =
    .title = 编辑搜索引擎
    .style = min-width: 32em;
add-engine-button = 添加自定义引擎
add-engine-name = 搜索引擎名称
add-engine-url2 = 网址（用 %s 代替搜索词）
add-engine-keyword2 = 关键词（可选）
add-engine-post-data = POST 数据（用 %s 代替搜索词，GET 方式请留空）
add-engine-suggest-url = 搜索建议网址（用 %s 代替搜索词，可选）
add-engine-name-placeholder =
    .placeholder = 例如：Example 搜索
add-engine-url-placeholder =
    .placeholder = 例如：https://www.example.com/search?q=%s
add-engine-keyword-placeholder =
    .placeholder = 例如：@mdn
add-engine-keyword-exists = 该关键词已被使用，请换一个。
add-engine-name-exists = 该名称已被使用，请换一个。
add-engine-no-name = 请添加名称。
add-engine-no-url = 请输入网址。
add-engine-invalid-url = 该网址似乎有误，请检查后重试。
add-engine-invalid-protocol = 该网址似乎有误。请使用以 http 或 https 开头的网址。
add-engine-missing-terms-url = 请尝试用 %s 代替搜索词。
add-engine-missing-terms-post-data = 请尝试用 %s 代替搜索词。
add-engine-dialog2 =
    .buttonlabelaccept = 添加引擎
    .buttonaccesskeyaccept = A
    .buttonlabelextra1 = 高级
edit-engine-dialog =
    .buttonlabelaccept = 保存引擎
    .buttonaccesskeyaccept = S
    .buttonlabelextra1 = 高级

### en-US

## These strings are used for errors when installing OpenSearch engines, e.g.
## via "Add Search Engine" on the address bar or search bar.
## Variables
## $location-url (String) - the URL of the OpenSearch engine that was attempted to be installed.

##

## Infobar shown when search engine is removed and replaced.
## Variables
## $oldEngine (String) - the search engine to be removed.
## $newEngine (String) - the search engine to replace the removed search engine.

## Infobar shown when default search engine is reset due to an issue reading the settings file.
## Variables
## $newEngine (String) - the name of the new default search engine.

## Infobar shown when user is prompted to install search engine.
## Variables
## $engineName (String) - the name of the search engine to install.

## These strings are used for the add engine dialog when adding a custom search engine
## in settings or when adding an HTML form as a search engine.

## The following strings are used as input labels.

## The following placeholders are shown in the inputs when adding a new engine.

## The following strings are used as error messages.

## The following strings are used as labels for the dialog's buttons.
