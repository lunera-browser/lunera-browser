# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-unloads-page-title = 标签页卸载
about-unloads-intro =
    { -brand-short-name } 有一项功能：当系统可用内存不足时，会自动卸载标签页，
    以防应用程序因内存不足而崩溃。下一个要卸载的标签页
    会根据多项属性来选择。本页面展示
    { -brand-short-name } 如何排定标签页的优先级，以及触发卸载时
    会卸载哪个标签页。您可以点击下方的<em>卸载</em>按钮
    手动触发标签页卸载。
about-unloads-learn-more =
    请参阅<a data-l10n-name="doc-link">标签页卸载</a>，详细了解
    此功能和本页面。
about-unloads-last-updated = 最后更新时间：{ DATETIME($date, year: "numeric", month: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric", hour12: "false") }
about-unloads-button-unload = 卸载
    .title = 卸载优先级最高的标签页
about-unloads-no-unloadable-tab = 没有可卸载的标签页。
about-unloads-column-priority = 优先级
about-unloads-column-host = 主机
about-unloads-column-last-accessed = 上次访问时间
about-unloads-column-weight = 基础权重
    .title = 标签页首先按此值排序，该值源自某些特殊属性，如正在播放声音、使用 WebRTC 等。
about-unloads-column-sortweight = 次级权重
    .title = 如果有此值，标签页按基础权重排序后再按此值排序。该值源自标签页的内存占用和进程数量。
about-unloads-column-memory = 内存
    .title = 标签页的预估内存占用
about-unloads-column-processes = 进程 ID
    .title = 承载标签页内容的进程 ID

### en-US

### Strings used in about:unloads, allowing users to manage the "tab unloading"
### feature.

about-unloads-last-accessed = { DATETIME($date,
        year: "numeric", month: "numeric", day: "numeric",
        hour: "numeric", minute: "numeric", second: "numeric",
        hour12: "false") }
about-unloads-memory-in-mb = { NUMBER($mem, maxFractionalUnits: 2) } MB
about-unloads-memory-in-mb-tooltip =
  .title = { NUMBER($mem, maxFractionalUnits: 2) } MB
