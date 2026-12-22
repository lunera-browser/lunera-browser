# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

serviceworker-list-header = Service Worker
serviceworker-list-aboutdebugging = 打开 <a>about:debugging</a> 查看其他域的 Service Worker
serviceworker-worker-unregister = 注销
serviceworker-worker-inspect-icon =
    .alt = 检查
serviceworker-worker-start3 = 启动
serviceworker-worker-updated = 更新于 <time>{ DATETIME($date, month: "long", year: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric") }</time>
serviceworker-worker-status-running = 运行中
serviceworker-worker-status-stopped = 已停止
serviceworker-empty-intro2 = 未找到 Service Worker
serviceworker-empty-intro-link = 详细了解
serviceworker-empty-suggestions2 = 如果当前页面应该有 Service Worker，您可以在<a>控制台</a>中查找错误，或在<span>调试器</span>中单步调试 Service Worker 的注册过程。
serviceworker-empty-suggestions-aboutdebugging2 = 查看其他域的 Service Worker
manifest-view-header = 应用清单
manifest-empty-intro2 = 未检测到 Web 应用清单
manifest-empty-intro-link = 了解如何添加清单
manifest-item-warnings = 错误和警告
manifest-item-identity = 身份标识
manifest-item-presentation = 呈现
manifest-item-icons = 图标
manifest-loading = 正在载入清单…
manifest-loaded-ok = 清单已载入。
manifest-loaded-error = 载入清单时出错：
manifest-loaded-devtools-error = { -brand-short-name } 开发者工具错误
manifest-non-existing = 未找到可检查的清单。
manifest-json-link-data-url = 清单内嵌于 Data URL 中。
manifest-icon-purpose = 用途：<code>{ $purpose }</code>
manifest-icon-img =
    .alt = 图标
manifest-icon-img-title = 图标尺寸：{ $sizes }
manifest-icon-img-title-no-sizes = 未指定尺寸的图标
sidebar-item-manifest = 清单
    .alt = 清单图标
    .title = 清单
sidebar-item-service-workers = Service Worker
    .alt = Service Worker 图标
    .title = Service Worker
sidebar-item-session-history = 会话历史
    .alt = 会话历史图标
    .title = 会话历史
session-history-entry-info-button-title =
    .title = 显示会话历史数据
session-history-unavailable = 无法显示会话历史图
session-history-target-unsupported = 目标不支持显示会话历史图
icon-warning =
    .alt = 警告图标
    .title = 警告
icon-error =
    .alt = 错误图标
    .title = 错误

### en-US

### These strings are used inside the Application panel which is available
### by setting the preference `devtools-application-enabled` to true.

### The correct localization of this file might be to keep it in English, or another
### language commonly spoken among web developers. You want to make that choice consistent
### across the developer tools. A good criteria is the language in which you'd find the
### best documentation on web development on the web.

## Service Worker status strings: all serviceworker-worker-status-* strings are also
## defined in aboutdebugging.properties and should be synchronized with them.
