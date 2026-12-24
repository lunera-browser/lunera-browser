# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

network-menu-summary-tooltip-perf =
    .title = パフォーマンス解析を開始
network-menu-summary-tooltip-domcontentloaded =
    .title = “DOMContentLoaded” イベントが発生した時間
network-menu-summary-tooltip-load =
    .title = “load” イベントが発生した時間
network-menu-summary-requests-count =
    { $requestCount ->
        [0] リクエストなし
       *[other] { $requestCount } 件のリクエスト
    }
network-menu-summary-tooltip-requests-count =
    .title = リクエスト数
network-menu-summary-transferred = { $formattedContentSize } / { $formattedTransferredSize } 転送
network-menu-summary-tooltip-transferred =
    .title = すべてのリクエストのサイズ/転送サイズ
network-menu-summary-finish = 完了: { $formattedTime }
network-menu-summary-tooltip-finish =
    .title = すべてのリクエストの読み込みに要した合計時間

### en-US

## Strings used in the status bar of the DevTools Network Panel
