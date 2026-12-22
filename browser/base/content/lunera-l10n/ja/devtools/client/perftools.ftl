# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

perftools-intro-title = プロファイラーの設定
perftools-intro-description =
    記録すると profiler.firefox.com が新しいタブで開きます。すべてのデータは
    ローカルに保存されますが、共有するためにアップロードすることもできます。
perftools-heading-settings = すべての設定
perftools-heading-buffer = バッファーの設定
perftools-heading-features = 機能
perftools-heading-features-default = 機能 (既定で有効を推奨)
perftools-heading-features-disabled = 無効な機能
perftools-heading-features-experimental = 実験的
perftools-heading-threads = スレッド
perftools-heading-threads-jvm = JVM スレッド
perftools-heading-local-build = ローカルビルド
perftools-description-intro =
    記録すると <a>profiler.firefox.com</a> が新しいタブで開きます。すべてのデータは
    ローカルに保存されますが、共有するためにアップロードすることもできます。
perftools-description-local-build =
    このマシンで自分でコンパイルしたビルドをプロファイルする場合は、
    シンボル情報を検索できるように、ビルドの objdir を
    下の一覧に追加してください。
perftools-pick-local-build-directory = ビルドディレクトリーを選択
perftools-range-interval-label = サンプリング間隔:
perftools-range-entries-label = バッファーサイズ:
perftools-custom-threads-label = 名前を指定してカスタムスレッドを追加:
perftools-devtools-interval-label = 間隔:
perftools-devtools-threads-label = スレッド:
perftools-devtools-settings-label = 設定
perftools-status-recording-stopped-by-another-tool = 記録は別のツールによって停止されました。
perftools-status-restart-required = この機能を有効にするにはブラウザーの再起動が必要です。
perftools-request-to-stop-profiler = 記録を停止中
perftools-request-to-get-profile-and-stop-profiler = プロファイルを取得中
perftools-button-start-recording = 記録を開始
perftools-button-capture-recording = 記録を取得
perftools-button-cancel-recording = 記録をキャンセル
perftools-button-save-settings = 設定を保存して戻る
perftools-button-restart = 再起動
perftools-button-add-directory = ディレクトリーを追加
perftools-button-remove-directory = 選択項目を削除
perftools-button-edit-settings = 設定を編集…
perftools-menu-more-actions-button =
    .title = その他の操作
perftools-menu-more-actions-restart-with-profiling = 起動プロファイリングを有効にして { -brand-shorter-name } を再起動
perftools-menu-more-actions-copy-for-startup = 起動プロファイリング用の環境変数をコピー
perftools-menu-more-actions-copy-for-perf-tests = パフォーマンステスト用のパラメーターをコピー
perftools-thread-gecko-main =
    .title = 親プロセスとコンテンツプロセスのメインプロセス
perftools-thread-compositor =
    .title = ページ上の描画された各要素を合成します
perftools-thread-dom-worker =
    .title = Web Worker と Service Worker の両方を処理します
perftools-thread-renderer =
    .title = WebRender が有効な場合に OpenGL 呼び出しを実行するスレッド
perftools-thread-render-backend =
    .title = WebRender の RenderBackend スレッド
perftools-thread-timer =
    .title = タイマー (setTimeout、setInterval、nsITimer) を処理するスレッド
perftools-thread-style-thread =
    .title = スタイル計算は複数のスレッドに分割されます
pref-thread-stream-trans =
    .title = ネットワークストリーム転送
perftools-thread-socket-thread =
    .title = ネットワークコードがブロッキングするソケット呼び出しを実行するスレッド
perftools-thread-img-decoder =
    .title = 画像デコードスレッド
perftools-thread-dns-resolver =
    .title = このスレッドで DNS 解決が行われます
perftools-thread-task-controller =
    .title = TaskController のスレッドプールのスレッド
perftools-thread-jvm-gecko =
    .title = Gecko のメイン JVM スレッド
perftools-thread-jvm-nimbus =
    .title = Nimbus 実験 SDK のメインスレッド
perftools-thread-jvm-default-dispatcher =
    .title = Kotlin コルーチンライブラリーの Default ディスパッチャー
perftools-thread-jvm-glean =
    .title = Glean テレメトリー SDK のメインスレッド
perftools-thread-jvm-arch-disk-io =
    .title = Kotlin コルーチンライブラリーの IO ディスパッチャー
perftools-thread-jvm-pool =
    .title = 名前のないスレッドプールで作成されたスレッド
perftools-record-all-registered-threads = 上の選択を無視して、登録されたすべてのスレッドを記録する
perftools-tools-threads-input-label =
    .title = プロファイラーでスレッドのプロファイリングを有効にするための、カンマ区切りのスレッド名一覧です。スレッド名の一部が一致すれば対象になります。空白文字は区別されます。
perftools-onboarding-message = <b>新機能</b>: { -profiler-brand-name } が開発ツールに統合されました。この強力な新ツールの<a>詳細情報</a>。
perftools-onboarding-close-button =
    .aria-label = 紹介メッセージを閉じる
perftools-presets-web-developer-label = ウェブ開発者
perftools-presets-web-developer-description = ほとんどのウェブアプリのデバッグに推奨される、低負荷のプリセットです。
perftools-presets-firefox-description = { -brand-shorter-name } のプロファイリングに推奨されるプリセットです。
perftools-presets-graphics-label = グラフィックス
perftools-presets-graphics-description = { -brand-shorter-name } のグラフィックスの不具合を調査するためのプリセットです。
perftools-presets-media-label = メディア
perftools-presets-media-description2 = { -brand-shorter-name } の音声と動画の不具合を調査するためのプリセットです。
perftools-presets-ml-label = 機械学習
perftools-presets-ml-description2 = { -brand-shorter-name } の機械学習の不具合を調査するためのプリセットです。
perftools-presets-networking-label = ネットワーク
perftools-presets-networking-description = { -brand-shorter-name } のネットワークの不具合を調査するためのプリセットです。
perftools-presets-power-label = 電力
perftools-presets-power-description = { -brand-shorter-name } の電力使用の不具合を調査するための、低負荷のプリセットです。
perftools-presets-debug-label = デバッグ
perftools-presets-debug-description = { -brand-shorter-name } でのデバッグ用プリセットです。負荷が高いため、パフォーマンス測定には使用せず、ブラウザーの動作を理解する目的で使用してください。
perftools-presets-web-compat-label = ウェブ互換性
perftools-presets-web-compat-description = パフォーマンスの追跡ではなく、ウェブサイトの互換性の問題をデバッグするための推奨プリセットです。
perftools-presets-custom-label = カスタム

### en-US

### These strings are used in DevTools’ performance-new panel, about:profiling, and
### the remote profiling panel. There are additional profiler strings in the appmenu.ftl
### file that are used for the profiler popup.

## All of the headings for the various sections.

##

## The controls for the interval at which the profiler samples the code.

perftools-range-interval-milliseconds = {NUMBER($interval, maxFractionalUnits: 2)} ms

## Generic memory units that can be used in various places, eg for the buffer size.

# Byte
perftools-memory-unit-b = { NUMBER($num, maxFractionalUnits: 2) } B
# Kibibyte
perftools-memory-unit-kib = { NUMBER($num, maxFractionalUnits: 2) } KiB
# Mebibyte
perftools-memory-unit-mib = { NUMBER($num, maxFractionalUnits: 2) } MiB
# Gibibyte
perftools-memory-unit-gib = { NUMBER($num, maxFractionalUnits: 2) } GiB
# Tebibyte
perftools-memory-unit-tib = { NUMBER($num, maxFractionalUnits: 2) } TiB
# Pebibyte
perftools-memory-unit-pib = { NUMBER($num, maxFractionalUnits: 2) } PiB
# Exbibyte
perftools-memory-unit-eib = { NUMBER($num, maxFractionalUnits: 2) } EiB
# Zebibyte
perftools-memory-unit-zib = { NUMBER($num, maxFractionalUnits: 2) } ZiB
# Yobibyte
perftools-memory-unit-yib = { NUMBER($num, maxFractionalUnits: 2) } YiB

##

## Various statuses that affect the current state of profiling, not typically displayed.

## These are shown briefly when the user is waiting for the profiler to respond.

##

## More actions menu

## These messages are descriptions of the threads that can be enabled for the profiler.

##

## Onboarding UI labels. These labels are displayed in the new performance panel UI, when
## devtools.performance.new-panel-onboarding preference is true.

## Profiler presets

# Presets and their l10n IDs are defined in the file
# devtools/client/performance-new/shared/background.sys.mjs
# The same labels and descriptions are also defined in appmenu.ftl.

perftools-presets-firefox-label = { -brand-shorter-name }

##
