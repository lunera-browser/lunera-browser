# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-unloads-page-title = タブのアンロード
about-unloads-intro =
    { -brand-short-name } には、システムの空きメモリーが少なくなったときに、
    メモリー不足によるクラッシュを防ぐためにタブを自動的にアンロードする
    機能があります。次にアンロードするタブは複数の属性に基づいて選ばれます。
    このページでは、{ -brand-short-name } がタブをどう優先順位付けし、
    アンロードが実行されたときにどのタブがアンロードされるかを確認できます。
    下の<em>アンロード</em>ボタンをクリックすると手動で実行できます。
about-unloads-learn-more =
    この機能とページの詳細は <a data-l10n-name="doc-link">Tab Unloading</a> を
    ご覧ください。
about-unloads-last-updated = 最終更新: { DATETIME($date, year: "numeric", month: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric", hour12: "false") }
about-unloads-button-unload = アンロード
    .title = 優先順位が最も高いタブをアンロード
about-unloads-no-unloadable-tab = アンロードできるタブはありません。
about-unloads-column-priority = 優先順位
about-unloads-column-host = ホスト
about-unloads-column-last-accessed = 最終アクセス
about-unloads-column-weight = 基本の重み
    .title = タブはまずこの値で並べ替えられます。音声の再生や WebRTC などの特別な属性から算出されます。
about-unloads-column-sortweight = 第 2 の重み
    .title = 利用できる場合、基本の重みで並べ替えた後にこの値で並べ替えられます。タブのメモリー使用量とプロセス数から算出されます。
about-unloads-column-memory = メモリー
    .title = タブの推定メモリー使用量
about-unloads-column-processes = プロセス ID
    .title = タブのコンテンツを処理しているプロセスの ID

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
