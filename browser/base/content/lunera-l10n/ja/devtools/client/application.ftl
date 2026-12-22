# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

serviceworker-list-header = Service Worker
serviceworker-list-aboutdebugging = 他のドメインの Service Worker は <a>about:debugging</a> を開いて確認してください
serviceworker-worker-unregister = 登録解除
serviceworker-worker-inspect-icon =
    .alt = 調査
serviceworker-worker-start3 = 開始
serviceworker-worker-updated = 更新日時 <time>{ DATETIME($date, month: "long", year: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric") }</time>
serviceworker-worker-status-running = 実行中
serviceworker-worker-status-stopped = 停止
serviceworker-empty-intro2 = Service Worker が見つかりません
serviceworker-empty-intro-link = 詳細情報
serviceworker-empty-suggestions2 = 現在のページに Service Worker があるはずの場合は、<a>コンソール</a>でエラーを確認するか、<span>デバッガー</span>で Service Worker の登録をステップ実行してください。
serviceworker-empty-suggestions-aboutdebugging2 = 他のドメインの Service Worker を表示
manifest-view-header = アプリマニフェスト
manifest-empty-intro2 = ウェブアプリマニフェストが検出されません
manifest-empty-intro-link = マニフェストの追加方法
manifest-item-warnings = エラーと警告
manifest-item-identity = 識別情報
manifest-item-presentation = 表示
manifest-item-icons = アイコン
manifest-loading = マニフェストを読み込み中…
manifest-loaded-ok = マニフェストを読み込みました。
manifest-loaded-error = マニフェストの読み込み中にエラーが発生しました:
manifest-loaded-devtools-error = { -brand-short-name } 開発ツールのエラー
manifest-non-existing = 調査するマニフェストが見つかりません。
manifest-json-link-data-url = マニフェストはデータ URL に埋め込まれています。
manifest-icon-purpose = 用途: <code>{ $purpose }</code>
manifest-icon-img =
    .alt = アイコン
manifest-icon-img-title = アイコンのサイズ: { $sizes }
manifest-icon-img-title-no-sizes = サイズ指定のないアイコン
sidebar-item-manifest = マニフェスト
    .alt = マニフェストアイコン
    .title = マニフェスト
sidebar-item-service-workers = Service Worker
    .alt = Service Worker アイコン
    .title = Service Worker
sidebar-item-session-history = セッション履歴
    .alt = セッション履歴アイコン
    .title = セッション履歴
session-history-entry-info-button-title =
    .title = セッション履歴データを表示
session-history-unavailable = セッション履歴図は利用できません
session-history-target-unsupported = このターゲットはセッション履歴図の表示に対応していません
icon-warning =
    .alt = 警告アイコン
    .title = 警告
icon-error =
    .alt = エラーアイコン
    .title = エラー

### en-US

### These strings are used inside the Application panel which is available
### by setting the preference `devtools-application-enabled` to true.

### The correct localization of this file might be to keep it in English, or another
### language commonly spoken among web developers. You want to make that choice consistent
### across the developer tools. A good criteria is the language in which you'd find the
### best documentation on web development on the web.

## Service Worker status strings: all serviceworker-worker-status-* strings are also
## defined in aboutdebugging.properties and should be synchronized with them.
