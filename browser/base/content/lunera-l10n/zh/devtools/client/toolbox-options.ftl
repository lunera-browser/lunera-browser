# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

options-select-default-tools-label = 默认开发者工具
options-tool-not-supported-label = * 当前工具箱目标不支持
options-select-additional-tools-label = 由附加组件安装的开发者工具
options-select-enabled-toolbox-buttons-label = 可用的工具箱按钮
options-select-dev-tools-theme-label = 主题
options-context-inspector = 查看器
options-show-user-agent-styles-label = 显示浏览器样式
options-show-user-agent-styles-tooltip =
    .title = 开启后将显示浏览器载入的默认样式。
options-show-user-agent-shadow-dom-label = 显示浏览器 Shadow DOM
options-show-user-agent-shadow-dom-tooltip =
    .title = 开启后将显示由浏览器处理的 Shadow DOM 元素。
options-collapse-attrs-label = 截断 DOM 属性
options-collapse-attrs-tooltip =
    .title = 在查看器中截断过长的属性
options-show-comments-label = 显示注释
options-show-comments-tooltip =
    .title = 在查看器中显示注释节点
options-inspector-draggable-properties-label = 点击并拖动以编辑尺寸值
options-inspector-draggable-properties-tooltip =
    .title = 在查看器的规则视图中点击并拖动以编辑尺寸值。
options-inspector-simplified-highlighters-label = 启用 prefers-reduced-motion 时使用简化高亮
options-inspector-simplified-highlighters-tooltip =
    .title = 启用 prefers-reduced-motion 时使用简化高亮。在高亮元素周围绘制线条而非填充矩形，以避免闪烁效果。
options-inspector-rules-focus-next-on-enter-label = 按 <kbd>Enter</kbd> 时聚焦下一个输入框
options-inspector-rules-focus-next-on-enter-tooltip =
    .title = 启用后，在编辑选择器、属性名称或值时按回车键，焦点将移到下一个输入框。
options-default-color-unit-label = 默认颜色单位
options-default-color-unit-authored = 按原样
options-default-color-unit-name = 颜色名称
options-webconsole-label = Web 控制台
options-webconsole-split-console-label = 启用分栏控制台
options-webconsole-split-console-tooltip =
    .title = 按 Escape 键打开分栏控制台
options-styleeditor-label = 样式编辑器
options-stylesheet-autocompletion-label = CSS 自动补全
options-stylesheet-autocompletion-tooltip =
    .title = 在样式编辑器中输入时自动补全 CSS 属性、值和选择器
options-screenshot-label = 截图行为
options-screenshot-clipboard-only-label = 仅截图到剪贴板
options-screenshot-clipboard-tooltip2 =
    .title = 将截图直接保存到剪贴板
options-screenshot-audio-label = 播放快门声
options-screenshot-audio-tooltip =
    .title = 截图时播放相机快门声
options-sourceeditor-label = 编辑器首选项
options-sourceeditor-detectindentation-tooltip =
    .title = 根据源代码内容推测缩进
options-sourceeditor-detectindentation-label = 检测缩进
options-sourceeditor-autoclosebrackets-tooltip =
    .title = 自动插入右括号
options-sourceeditor-autoclosebrackets-label = 自动闭合括号
options-sourceeditor-expandtab-tooltip =
    .title = 使用空格代替制表符
options-sourceeditor-expandtab-label = 使用空格缩进
options-sourceeditor-tabsize-label = 制表符宽度
options-sourceeditor-keybinding-label = 按键绑定
options-sourceeditor-keybinding-default-label = 默认
options-local-mode-label = 本地模式
options-local-mode-only-work-locally = 本地模式仅在本地有效，调试远程上下文时会停用
options-local-mode-behavior = 本地模式让您无需任何外部依赖即可通过 https 网址载入本地文件。这些网址只能在打开了开发者工具的标签页中载入。
options-local-mode-domain-label = 自定义域名：
options-local-mode-origin-input =
    .placeholder = 本地映射的来源
options-local-mode-origin-conflict = 此来源与另一个现有映射冲突
options-local-mode-origin-invalid = 此来源无效
options-local-mode-folder-label = 本地文件夹：
options-local-mode-choose-folder = 浏览…
    .title = 选择为此映射提供内容的本地文件夹
options-local-mode-choose-folder-picker-title = 为 { $url } 选择本地模式文件夹
options-local-mode-folder-invalid = 此文件夹不存在或无效。
options-local-mode-toggle =
    .title = 切换此本地映射
options-local-mode-toggle-enable = 启用
options-local-mode-toggle-disable = 停用
options-local-mode-navigate-to =
    .title = 前往此映射网址
options-local-mode-confirm-deletion = 要移除“{ $mappingOrigin }”映射吗？
options-local-mode-new-mapping = 添加本地映射
options-context-advanced-settings = 高级设置
options-disable-http-cache-label = 禁用 HTTP 缓存（工具箱打开时）
options-disable-http-cache-tooltip =
    .title = 开启此选项将为所有打开了工具箱的标签页禁用 HTTP 缓存。Service Worker 不受此选项影响。
options-disable-javascript-label-2 = 禁用 JavaScript
options-disable-javascript-tooltip =
    .title = 开启此选项将为当前标签页禁用 JavaScript。关闭标签页或工具箱后，此设置将被丢弃。
options-enable-chrome-label = 启用浏览器界面与附加组件调试工具箱
options-enable-chrome-tooltip =
    .title = 开启此选项后，您可以在浏览器上下文中使用各种开发者工具（通过 工具 > Web 开发者 > 浏览器工具箱），并从附加组件管理器调试附加组件
options-enable-remote-label = 启用远程调试
options-enable-remote-tooltip2 =
    .title = 开启此选项将允许远程调试此浏览器实例
options-enable-f12-label = 使用 F12 键打开或关闭开发者工具
options-enable-f12-tooltip =
    .title = 开启此选项将把 F12 键绑定为打开或关闭开发者工具箱
options-enable-custom-formatters-label = 启用自定义格式化器
options-enable-custom-formatters-tooltip =
    .title = 开启此选项将允许网站为 DOM 对象定义自定义格式化器
options-enable-service-workers-http-label = 启用通过 HTTP 使用 Service Worker（工具箱打开时）
options-enable-service-workers-http-tooltip =
    .title = 开启此选项将为所有打开了工具箱的标签页启用通过 HTTP 使用 Service Worker。
options-source-maps-label = 启用源映射
options-source-maps-tooltip =
    .title = 启用此选项后，工具中将对源代码进行映射。
options-context-triggers-page-refresh-temporary = （仅限本次会话，会重新载入页面）
options-context-triggers-page-refresh-persists = （会重新载入页面）
options-auto-theme-label = 自动
options-deprecation-notice = 已弃用。详细了解…

### en-US

### Localization for Developer Tools options

## Default Developer Tools section

## Inspector section

## "Default Color Unit" options for the Inspector

options-default-color-unit-hex = Hex
options-default-color-unit-hsl = HSL(A)
options-default-color-unit-rgb = RGB(A)
options-default-color-unit-hwb = HWB

## Web Console section

## Style Editor section

## Screenshot section

## Editor section

## Local Mode section

## Advanced section

# This is used to add a * marker to the label for the Options Panel tool checkbox for the
# tool which is not supported for the current toolbox target.
# Variables:
#   $toolLabel (String): The name of the tool not being supported
options-tool-not-supported-marker = { $toolLabel } *
