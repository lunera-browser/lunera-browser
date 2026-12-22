# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

network-menu-summary-tooltip-perf =
    .title = 开始性能分析
network-menu-summary-tooltip-domcontentloaded =
    .title = “DOMContentLoaded”事件发生的时间
network-menu-summary-tooltip-load =
    .title = “load”事件发生的时间
network-menu-summary-requests-count =
    { $requestCount ->
        [0] 无请求
       *[other] { $requestCount } 个请求
    }
network-menu-summary-tooltip-requests-count =
    .title = 请求数
network-menu-summary-transferred = 已传输 { $formattedContentSize } / { $formattedTransferredSize }
network-menu-summary-tooltip-transferred =
    .title = 所有请求的大小/传输大小
network-menu-summary-finish = 完成：{ $formattedTime }
network-menu-summary-tooltip-finish =
    .title = 载入所有请求所需的总时间

### en-US

## Strings used in the status bar of the DevTools Network Panel
