# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

page-title = トラブルシューティング情報
page-subtitle =
    このページには、問題を解決する際に役立つ可能性のある技術情報が記載されています。
    { -brand-short-name } についてのよくある質問への回答は、<a data-l10n-name="support-link">サポートサイト</a>をご覧ください。
crashes-title = クラッシュレポート
crashes-id = レポート ID
crashes-send-date = 送信日時
crashes-all-reports = すべてのクラッシュレポート
crashes-no-config = このアプリケーションはクラッシュレポートを表示するように設定されていません。
support-addons-title = アドオン
support-addons-name = 名前
support-addons-type = 種類
support-addons-enabled = 有効
support-addons-version = バージョン
support-addons-location-name = 場所
legacy-user-stylesheets-title = 従来のユーザースタイルシート
legacy-user-stylesheets-enabled = 有効
legacy-user-stylesheets-stylesheet-types = スタイルシート
legacy-user-stylesheets-no-stylesheets-found = スタイルシートが見つかりません
security-software-title = セキュリティソフトウェア
security-software-type = 種類
security-software-name = 名前
security-software-antivirus = ウイルス対策
security-software-antispyware = スパイウェア対策
security-software-firewall = ファイアウォール
processes-title = リモートプロセス
processes-type = 種類
processes-count = 数
app-basics-title = アプリケーション基本情報
app-basics-name = 名称
app-basics-version = バージョン
app-basics-build-id = ビルド ID
app-basics-distribution-id = 配布 ID
app-basics-update-channel = 更新チャンネル
app-basics-update-dir =
    { PLATFORM() ->
        [linux] 更新ディレクトリー
       *[other] 更新フォルダー
    }
app-basics-update-history = 更新履歴
app-basics-show-update-history = 更新履歴を表示
app-basics-binary = アプリケーションバイナリー
app-basics-profile-dir =
    { PLATFORM() ->
        [linux] プロファイルディレクトリー
       *[other] プロファイルフォルダー
    }
app-basics-build-config = ビルド構成
app-basics-user-agent = ユーザーエージェント
app-basics-os-theme = OS のテーマ
app-basics-rosetta = Rosetta による変換
app-basics-memory-use = メモリー使用量
app-basics-performance = パフォーマンス
app-basics-service-workers = 登録済み Service Worker
app-basics-third-party = サードパーティ製モジュール
app-basics-profiles = プロファイル
app-basics-launcher-process-status = ランチャープロセス
app-basics-multi-process-support = マルチプロセスウィンドウ
app-basics-fission-support = Fission ウィンドウ
app-basics-remote-processes-count = リモートプロセス
app-basics-enterprise-policies = エンタープライズポリシー
app-basics-location-service-key-google = Google 位置情報サービスキー
app-basics-safebrowsing-key-google = Google Safebrowsing キー
app-basics-key-mozilla = Mozilla 位置情報サービスキー
app-basics-safe-mode = セーフモード
app-basics-memory-size = メモリーサイズ (RAM)
app-basics-disk-available = ディスク空き容量
app-basics-pointing-devices = ポインティングデバイス
show-dir-label =
    { PLATFORM() ->
        [macos] Finder に表示
        [windows] フォルダーを開く
       *[other] ディレクトリーを開く
    }
environment-variables-title = 環境変数
environment-variables-name = 名前
environment-variables-value = 値
modified-key-prefs-title = 変更された重要な設定
modified-prefs-name = 名前
modified-prefs-value = 値
user-js-title = user.js の設定
user-js-description = プロファイルフォルダーに <a data-l10n-name="user-js-link">user.js ファイル</a>があります。このファイルには { -brand-short-name } が作成したものではない設定が含まれています。
locked-key-prefs-title = ロックされた重要な設定
locked-prefs-name = 名前
locked-prefs-value = 値
graphics-title = グラフィックス
graphics-features-title = 機能
graphics-diagnostics-title = 診断
graphics-failure-log-title = エラーログ
graphics-gpu1-title = GPU #1
graphics-gpu2-title = GPU #2
graphics-decision-log-title = 決定ログ
graphics-crash-guards-title = クラッシュガードで無効化された機能
graphics-workarounds-title = 回避策
graphics-device-pixel-ratios = ウィンドウのデバイスピクセル比
graphics-window-protocol = ウィンドウプロトコル
graphics-desktop-environment = デスクトップ環境
place-database-title = Places データベース
place-database-stats = 統計
place-database-stats-show = 統計を表示
place-database-stats-hide = 統計を隠す
place-database-stats-entity = エンティティ
place-database-stats-count = 件数
place-database-stats-size-kib = サイズ (KiB)
place-database-stats-size-perc = サイズ (%)
place-database-stats-efficiency-perc = 効率 (%)
place-database-stats-sequentiality-perc = 連続性 (%)
place-database-integrity = 整合性
place-database-verify-integrity = 整合性を検証
place-database-last-idle-maintenance-data = 前回のアイドル時メンテナンス日時
place-database-last-vacuum-date = 前回の Vacuum 日時
place-database-last-integrity-corruption-date = 前回の整合性破損日時
a11y-title = アクセシビリティ
a11y-activated = 有効化
a11y-force-disabled = アクセシビリティを抑止
a11y-handler-used = 使用中のアクセシブルハンドラー
a11y-instantiator = アクセシビリティの起動元
library-version-title = ライブラリーのバージョン
copy-text-to-clipboard-label = テキストをクリップボードにコピー
copy-raw-data-to-clipboard-label = 生データをクリップボードにコピー
sandbox-title = サンドボックス
sandbox-sys-call-log-title = 拒否されたシステムコール
sandbox-sys-call-age = 経過秒数
sandbox-sys-call-proc-type = プロセスの種類
sandbox-sys-call-number = システムコール
sandbox-sys-call-args = 引数
troubleshoot-mode-title = 問題を診断
restart-in-troubleshoot-mode-label = トラブルシューティングモード…
clear-startup-cache-title = 起動キャッシュの消去を試す
clear-startup-cache-label = 起動キャッシュを消去…
startup-cache-dialog-title2 = { -brand-short-name } を再起動して起動キャッシュを消去しますか?
startup-cache-dialog-body2 = 設定が変更されたり、拡張機能が削除されたりすることはありません。
restart-button-label = 再起動
audio-backend = オーディオバックエンド
max-audio-channels = 最大チャンネル数
sample-rate = 推奨サンプルレート
roundtrip-latency = 往復遅延 (標準偏差)
media-title = メディア
media-output-devices-title = 出力デバイス
media-input-devices-title = 入力デバイス
media-device-name = 名前
media-device-group = グループ
media-device-vendor = ベンダー
media-device-state = 状態
media-device-preferred = 優先
media-device-format = 形式
media-device-channels = チャンネル
media-device-rate = レート
media-device-latency = 遅延
media-capabilities-title = メディア機能
media-codec-support-info = コーデック対応情報
media-capabilities-enumerate = データベースを列挙
media-codec-support-sw-decoding = ソフトウェアデコード
media-codec-support-hw-decoding = ハードウェアデコード
media-codec-support-sw-encoding = ソフトウェアエンコード
media-codec-support-hw-encoding = ハードウェアエンコード
media-codec-support-codec-name = コーデック名
media-codec-support-supported = 対応
media-codec-support-unsupported = 非対応
media-codec-support-error = コーデック対応情報を取得できません。メディアファイルを再生してからもう一度お試しください。
media-codec-support-lack-of-extension = 拡張機能をインストール
media-content-decryption-modules-title = コンテンツ復号モジュール情報
media-key-system-name = キーシステム名
media-video-robustness = 映像の堅牢性
media-audio-robustness = 音声の堅牢性
media-cdm-capabilities = 機能
media-cdm-clear-lead = クリアリード
intl-title = 国際化と地域化
intl-app-title = アプリケーション設定
intl-locales-requested = 要求されたロケール
intl-locales-available = 利用可能なロケール
intl-locales-supported = アプリのロケール
intl-locales-default = 既定のロケール
intl-os-title = オペレーティングシステム
intl-os-prefs-system-locales = システムロケール
intl-regional-prefs = 地域設定
remote-debugging-title = リモートデバッグ (Chromium プロトコル)
remote-debugging-accepting-connections = 接続を受け付ける
report-crash-for-days =
    { $days ->
       *[other] 過去 { $days } 日間のクラッシュレポート
    }
crashes-time-minutes =
    { $minutes ->
       *[other] { $minutes } 分前
    }
crashes-time-hours =
    { $hours ->
       *[other] { $hours } 時間前
    }
crashes-time-days =
    { $days ->
       *[other] { $days } 日前
    }
pending-reports =
    { $reports ->
       *[other] すべてのクラッシュレポート (指定期間内の未送信 { $reports } 件を含む)
    }
raw-data-copied = 生データをクリップボードにコピーしました
text-copied = テキストをクリップボードにコピーしました
blocked-driver = お使いのグラフィックスドライバーのバージョンではブロックされています。
blocked-gfx-card = 未解決のドライバーの問題により、お使いのグラフィックスカードではブロックされています。
blocked-os-version = お使いのオペレーティングシステムのバージョンではブロックされています。
blocked-mismatched-version = レジストリと DLL でグラフィックスドライバーのバージョンが一致しないため、ブロックされています。
try-newer-driver = お使いのグラフィックスドライバーのバージョンではブロックされています。グラフィックスドライバーをバージョン { $driverVersion } 以降に更新してください。
clear-type-parameters = ClearType パラメーター
compositing = コンポジット
support-font-determination = フォント可視性のデバッグ情報
hardware-h264 = H264 ハードウェアデコード
main-thread-no-omtc = メインスレッド、OMTC なし
yes = はい
no = いいえ
unknown = 不明
virtual-monitor-disp = 仮想モニターディスプレイ
found = あり
missing = なし
gpu-description = 説明
gpu-vendor-id = ベンダー ID
gpu-device-id = デバイス ID
gpu-subsys-id = サブシステム ID
gpu-drivers = ドライバー
gpu-driver-vendor = ドライバーベンダー
gpu-driver-version = ドライバーバージョン
gpu-driver-date = ドライバー日付
gpu-active = アクティブ
webgl1-wsiinfo = WebGL 1 ドライバー WSI 情報
webgl1-renderer = WebGL 1 ドライバーレンダラー
webgl1-version = WebGL 1 ドライバーバージョン
webgl1-driver-extensions = WebGL 1 ドライバー拡張機能
webgl1-extensions = WebGL 1 拡張機能
webgl2-wsiinfo = WebGL 2 ドライバー WSI 情報
webgl2-renderer = WebGL 2 ドライバーレンダラー
webgl2-version = WebGL 2 ドライバーバージョン
webgl2-driver-extensions = WebGL 2 ドライバー拡張機能
webgl2-extensions = WebGL 2 拡張機能
webgpu-default-adapter = WebGPU 既定のアダプター
webgpu-fallback-adapter = WebGPU フォールバックアダプター
support-blocklisted-bug = 既知の問題によりブロックリストに登録されています: <a data-l10n-name="bug-link">bug { $bugNumber }</a>
unknown-failure = ブロックリストに登録されています。エラーコード { $failureCode }
d3d11layers-crash-guard = D3D11 コンポジター
wmfvpxvideo-crash-guard = WMF VPX 動画デコーダー
reset-on-next-restart = 次回の再起動時にリセット
gpu-process-kill-button = GPU プロセスを終了
gpu-device-reset = デバイスのリセット
gpu-device-reset-button = デバイスをリセット
uses-tiling = タイリングを使用
content-uses-tiling = タイリングを使用 (コンテンツ)
off-main-thread-paint-enabled = メインスレッド外描画が有効
off-main-thread-paint-worker-count = メインスレッド外描画のワーカー数
target-frame-rate = 目標フレームレート
min-lib-versions = 期待される最小バージョン
loaded-lib-versions = 使用中のバージョン
has-seccomp-bpf = Seccomp-BPF (システムコールのフィルタリング)
has-seccomp-tsync = Seccomp スレッド同期
has-user-namespaces = ユーザー名前空間
has-privileged-user-namespaces = 特権プロセス用ユーザー名前空間
support-user-namespaces-unavailable = { $status } — この機能はお使いのシステムで許可されていません。そのため { -brand-short-name } のセキュリティ機能が制限される場合があります。
can-sandbox-content = コンテンツプロセスのサンドボックス
can-sandbox-media = メディアプラグインのサンドボックス
content-sandbox-level = コンテンツプロセスのサンドボックスレベル
effective-content-sandbox-level = 有効なコンテンツプロセスのサンドボックスレベル
content-win32k-lockdown-state = コンテンツプロセスの Win32k ロックダウン状態
support-sandbox-gpu-level = GPU プロセスのサンドボックスレベル
sandbox-proc-type-content = コンテンツ
sandbox-proc-type-file = ファイルコンテンツ
sandbox-proc-type-media-plugin = メディアプラグイン
sandbox-proc-type-data-decoder = データデコーダー
startup-cache-title = 起動キャッシュ
startup-cache-disk-cache-path = ディスクキャッシュのパス
startup-cache-ignore-disk-cache = ディスクキャッシュを無視
startup-cache-found-disk-cache-on-init = 初期化時にディスクキャッシュを検出
startup-cache-wrote-to-disk-cache = ディスクキャッシュに書き込み済み
launcher-process-status-0 = 有効
launcher-process-status-1 = エラーにより無効
launcher-process-status-2 = 強制的に無効
launcher-process-status-unknown = 不明な状態
fission-status-disabled-by-e10s-env = 環境変数により無効
fission-status-enabled-by-env = 環境変数により有効
fission-status-disabled-by-env = 環境変数により無効
fission-status-enabled-by-default = 既定で有効
fission-status-disabled-by-default = 既定で無効
fission-status-enabled-by-user-pref = ユーザーにより有効
fission-status-disabled-by-user-pref = ユーザーにより無効
fission-status-disabled-by-e10s-other = E10s は無効
async-pan-zoom = 非同期パン/ズーム
apz-none = なし
wheel-enabled = ホイール入力有効
touch-enabled = タッチ入力有効
drag-enabled = スクロールバーのドラッグ有効
keyboard-enabled = キーボード有効
autoscroll-enabled = 自動スクロール有効
zooming-enabled = スムーズピンチズーム有効
wheel-warning = サポートされていない設定のため非同期ホイール入力は無効です: { $preferenceKey }
touch-warning = サポートされていない設定のため非同期タッチ入力は無効です: { $preferenceKey }
policies-inactive = 無効
policies-active = 有効
policies-error = エラー
support-printing-title = 印刷
support-printing-troubleshoot = トラブルシューティング
support-printing-clear-settings-button = 保存された印刷設定を消去
support-printing-modified-settings = 変更された印刷設定
support-printing-prefs-name = 名前
support-printing-prefs-value = 値
support-remote-settings-title = リモート設定
support-remote-settings-status = 状態
support-remote-settings-status-broken = 動作していません
support-remote-settings-last-check = 最終確認
support-remote-settings-local-timestamp = ローカルのタイムスタンプ
support-remote-settings-sync-history = 履歴
support-remote-settings-sync-history-status = 状態
support-remote-settings-sync-history-datetime = 日付
support-remote-settings-sync-history-infos = 情報
support-remote-experiments-title = リモート実験
support-remote-experiments-name = 名前
support-remote-experiments-branch = 実験ブランチ
support-remote-experiments-see-about-studies = 個々の実験を無効にする方法や、今後 { -brand-short-name } でこの種類の実験を実行しないようにする方法などの詳細は、<a data-l10n-name="support-about-studies-link">about:studies</a> をご覧ください。
support-remote-features-title = リモート機能
support-remote-features-name = 名前
support-remote-features-status = 状態
pointing-device-mouse = マウス
pointing-device-touchscreen = タッチスクリーン
pointing-device-pen-digitizer = ペンデジタイザー
pointing-device-none = ポインティングデバイスはありません
content-analysis-title = コンテンツ分析 (DLP)
content-analysis-active = 有効
content-analysis-connected-to-agent = エージェントに接続済み
content-analysis-agent-path = エージェントのパス
content-analysis-agent-failed-signature-verification = エージェントの署名検証に失敗
content-analysis-request-count = リクエスト数

### en-US

support-addons-id = ID

app-basics-os = OS

# Variables:
#   $value (number) - Amount of data being stored
#   $unit (string) - The unit of data being stored (e.g. MB)
app-basics-data-size = { $value } { $unit }

sandbox-sys-call-index = #

sandbox-sys-call-pid = PID
sandbox-sys-call-tid = TID

## Media titles

## Codec support table

## Media Content Decryption Modules (CDM)
## See EME Spec for more explanation for following technical terms
## https://w3c.github.io/encrypted-media/

##

## Remote Debugging
##
## The Firefox remote protocol provides low-level debugging interfaces
## used to inspect state and control execution of documents,
## browser instrumentation, user interaction simulation,
## and for subscribing to browser-internal events.
##
## See also https://firefox-source-docs.mozilla.org/remote/

remote-debugging-url = URL

##

## The verb "blocked" here refers to a graphics feature such as "Direct2D" or "OpenGL layers".

## The following strings indicate if an API key has been found.
## In some development versions, it's expected for some API keys that they are
## not found.

gpu-process-pid = GPUProcessPid
gpu-process = GPUProcess

gpu-ram = RAM

glcontext-crash-guard = OpenGL

# Variables
# $remoteWindows (integer) - Number of remote windows
# $totalWindows (integer) - Number of total windows
multi-process-windows = { $remoteWindows }/{ $totalWindows }
# Variables
# $fissionWindows (integer) - Number of remote windows
# $totalWindows (integer) - Number of total windows
fission-windows = { $fissionWindows }/{ $totalWindows }

## Variables
## $preferenceKey (string) - String ID of preference

## Strings representing the status of the Enterprise Policies engine.

## Printing section

## Remote Settings sections

support-remote-settings-status-ok = OK

## Normandy sections

## Pointing devices

## Content Analysis (DLP)
