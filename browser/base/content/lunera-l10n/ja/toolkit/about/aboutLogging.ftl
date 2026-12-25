# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logging-title = ロギングについて
about-logging-page-title = ロギングマネージャー
about-logging-current-log-file = 現在のログファイル:
about-logging-new-log-file = 新しいログファイル:
about-logging-currently-enabled-log-modules = 現在有効なログモジュール:
about-logging-log-tutorial =
    このツールの使い方は <a data-l10n-name="logging">HTTP ロギング</a>を
    参照してください。
about-logging-open-log-file-dir = ディレクトリーを開く
about-logging-set-log-file = ログファイルを設定
about-logging-set-log-modules = ログモジュールを設定
about-logging-start-logging = ロギングを開始
about-logging-stop-logging = ロギングを停止
about-logging-copy-as-url = 現在の設定を URL としてコピー
about-logging-url-copied = ロギング設定をプリセット URL としてクリップボードにコピーしました
about-logging-buttons-disabled = ロギングは環境変数で設定されているため、動的な設定は利用できません。
about-logging-some-elements-disabled = ロギングは URL で設定されているため、一部の設定項目は利用できません
about-logging-info = 情報:
about-logging-log-modules-selection = ログモジュールの選択
about-logging-new-log-modules = 新しいログモジュール:
about-logging-logging-output-selection = ログの出力先
about-logging-logging-to-file = ファイルに記録
about-logging-logging-to-profiler = { -profiler-brand-name } に記録
about-logging-no-log-modules = なし
about-logging-no-log-file = なし
about-logging-logging-preset-selector-text = ロギングプリセット:
about-logging-with-profiler-stacks-checkbox = ログメッセージのスタックトレースを有効にする
about-logging-with-javascript-tracing-checkbox = JavaScript トレースを有効にする
about-logging-menu =
    .title = 詳細オプション
about-logging-preset-networking-label = ネットワーク
about-logging-preset-networking-description = ネットワークの問題を診断するためのログモジュール
about-logging-preset-networking-cookie-label = Cookie
about-logging-preset-networking-cookie-description = Cookie の問題を診断するためのログモジュール
about-logging-preset-networking-websocket-description = WebSocket の問題を診断するためのログモジュール
about-logging-preset-networking-http3-description = HTTP/3 と QUIC の問題を診断するためのログモジュール
about-logging-preset-networking-http3-upload-speed-label = HTTP/3 アップロード速度
about-logging-preset-networking-http3-upload-speed-description = HTTP/3 のアップロード速度の問題を診断するためのログモジュール
about-logging-preset-media-playback-label = メディア再生
about-logging-preset-media-playback-description = メディア再生の問題 (ビデオ会議の問題を除く) を診断するためのログモジュール
about-logging-preset-webrtc-description = WebRTC 通話を診断するためのログモジュール
about-logging-preset-webcodecs-description = WebCodecs の音声/動画のデコーダーとエンコーダー、および画像デコーダーの問題を診断するためのログモジュール
about-logging-preset-ml-label = 機械学習
about-logging-preset-ml-description = 機械学習の問題を診断するためのログモジュール
about-logging-preset-web-compat-label = ウェブ互換性
about-logging-preset-web-compat-description = ウェブ互換性の問題を診断するためのログモジュール
about-logging-preset-navigation = ナビゲーション
about-logging-preset-navigation-description = ナビゲーションとセッション履歴の問題を診断するためのログモジュール
about-logging-preset-webgpu-description = WebGPU の問題を診断するためのログモジュール
about-logging-preset-gfx-label = グラフィックス
about-logging-preset-gfx-description = グラフィックスの問題を診断するためのログモジュール
about-logging-preset-windows-description = Microsoft Windows 固有の問題を診断するためのログモジュール
about-logging-preset-custom-label = カスタム
about-logging-preset-custom-description = 手動で選択したログモジュール
about-logging-error = エラー:
about-logging-invalid-output = キー “{ $k }“ の値 “{ $v }“ は無効です
about-logging-unknown-logging-preset = 不明なロギングプリセット “{ $v }“
about-logging-unknown-profiler-preset = 不明なプロファイラープリセット “{ $v }“
about-logging-unknown-option = 不明な about:logging オプション “{ $k }“
about-logging-configuration-url-ignored = 設定 URL は無視されました
about-logging-file-and-profiler-override = ファイル出力の強制とプロファイラーオプションの上書きは同時にできません
about-logging-unknown-error = エラーが発生しました: { $errorText }
about-logging-configured-via-url = URL で設定されたオプション
about-logging-upload-question = プロファイルデータを取得しました。保存またはアップロードしますか?
about-logging-save-button = 保存
about-logging-upload-button = アップロード
about-logging-saved = { $path } に保存しました
about-logging-uploading-progress = プロファイルデータをアップロード中: { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
about-logging-uploaded = <a data-l10n-name="uploaded-message-url">{ $url }</a> にアップロードしました
about-logging-share-uploaded-url = <img data-l10n-name="share-image"/> URL を共有
about-logging-upload-error = プロファイルのアップロード中にエラーが発生しました: { $errorText }
about-logging-profile-storage-error = アップロードしたプロファイルの保存中にエラーが発生しました: { $errorText }
about-logging-save-error = ファイルの保存中にエラーが発生しました: { $errorText }
about-logging-uploaded-profile-name = プロファイル { DATETIME($date, dateStyle: "short", timeStyle: "medium") }
about-logging-uploaded-profiles-title = アップロードしたプロファイル
about-logging-no-uploaded-profiles = アップロードしたプロファイルはまだありません。
about-logging-delete-uploaded-profile = 削除
about-logging-view-uploaded-profile = プロファイルを表示
about-logging-delete-profile-confirm-title = プロファイルの削除
about-logging-delete-profile-confirm = プロファイル “{ $profileName }” を削除してもよろしいですか? この操作は元に戻せません。
about-logging-deleting-profile = 削除中…

### en-US

## Logging presets

about-logging-preset-networking-websocket-label = WebSockets

about-logging-preset-networking-http3-label = HTTP/3

about-logging-preset-webrtc-label = WebRTC

about-logging-preset-webcodecs-label = WebCodecs

about-logging-preset-webgpu-label = WebGPU

# This is specifically "Microsoft Windows". Microsoft normally doesn't localize it, and we should follow their convention here.
about-logging-preset-windows-label = Windows

## Variables:
##   $k (String) - Variable name
##   $v (String) - Variable value

##

## The upload interface is shown only with the preference toolkit.aboutLogging.uploadProfileToCloud
## set to true. It is false by default, except on Android.

## Uploaded Profiles section
