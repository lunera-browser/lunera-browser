# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-debugging-page-title-setup-page = デバッグ - 設定
about-debugging-page-title-runtime-page = デバッグ - ランタイム / { $selectedRuntimeId }
about-debugging-this-firefox-runtime-name = この { -brand-shorter-name }
about-debugging-sidebar-setup =
    .name = 設定
about-debugging-sidebar-usb-enabled = USB 有効
about-debugging-sidebar-usb-disabled = USB 無効
aboutdebugging-sidebar-runtime-connection-status-connected = 接続済み
aboutdebugging-sidebar-runtime-connection-status-disconnected = 未接続
about-debugging-sidebar-no-devices = 端末が見つかりません
about-debugging-sidebar-item-connect-button = 接続
about-debugging-sidebar-item-connect-button-connecting = 接続中…
about-debugging-sidebar-item-connect-button-connection-failed = 接続に失敗しました
about-debugging-sidebar-item-connect-button-connection-not-responding = 接続を待っています。対象のブラウザーのメッセージを確認してください
about-debugging-sidebar-item-connect-button-connection-timeout = 接続がタイムアウトしました
about-debugging-sidebar-runtime-item-waiting-for-browser = ブラウザーを待っています…
about-debugging-sidebar-runtime-item-unplugged = 取り外されました
about-debugging-sidebar-support = デバッグのサポート
about-debugging-sidebar-support-icon =
    .alt = ヘルプアイコン
about-debugging-refresh-usb-devices-button = 端末を更新
about-debugging-setup-title = 設定
about-debugging-setup-intro = 端末をリモートデバッグするための接続方法を設定します。
about-debugging-setup-this-firefox2 = このバージョンの { -brand-shorter-name } で拡張機能と Service Worker をデバッグするには <a>{ about-debugging-this-firefox-runtime-name }</a> を使用します。
about-debugging-setup-connect-heading = 端末を接続
about-debugging-setup-usb-disabled = 有効にすると、必要な Android USB デバッグコンポーネントがダウンロードされ、{ -brand-shorter-name } に追加されます。
about-debugging-setup-usb-enable-button = USB 機器を有効にする
about-debugging-setup-usb-disable-button = USB 機器を無効にする
about-debugging-setup-usb-updating-button = 更新中…
about-debugging-setup-usb-status-enabled = 有効
about-debugging-setup-usb-status-disabled = 無効
about-debugging-setup-usb-status-updating = 更新中…
about-debugging-setup-usb-step-enable-dev-menu2 = Android 端末で開発者向けメニューを有効にします。
about-debugging-setup-usb-step-enable-debug2 = Android の開発者向けメニューで USB デバッグを有効にします。
about-debugging-setup-usb-step-enable-file-transfer = ファイル転送を有効にし、端末が充電専用モードでないことを確認します。
about-debugging-setup-usb-step-enable-debug-firefox2 = Android 端末の { -brand-short-name } で USB デバッグを有効にします。
about-debugging-setup-usb-step-plug-device = Android 端末をコンピューターに接続します。
about-debugging-setup-usb-troubleshoot = USB 機器への接続に問題がありますか? <a>トラブルシューティング</a>
about-debugging-setup-network =
    .title = ネットワークロケーション
about-debugging-setup-network-troubleshoot = ネットワークロケーション経由の接続に問題がありますか? <a>トラブルシューティング</a>
about-debugging-network-locations-add-button = 追加
about-debugging-network-locations-host-input-label = ホスト
about-debugging-network-locations-remove-button = 削除
about-debugging-network-location-form-invalid = ホスト “{ $host-value }” は無効です。“ホスト名:ポート番号” の形式で入力してください。
about-debugging-network-location-form-duplicate = ホスト “{ $host-value }” はすでに登録されています
about-debugging-runtime-temporary-extensions =
    .name = 一時的な拡張機能
about-debugging-runtime-extensions =
    .name = 拡張機能
about-debugging-runtime-tabs =
    .name = タブ
about-debugging-runtime-service-workers =
    .name = Service Worker
about-debugging-runtime-shared-workers =
    .name = 共有 Worker
about-debugging-runtime-other-workers =
    .name = その他の Worker
about-debugging-runtime-processes =
    .name = プロセス
about-debugging-runtime-profile-button2 = パフォーマンスを計測
about-debugging-runtime-service-workers-not-compatible = ブラウザーの構成が Service Worker に対応していません。<a>詳細情報</a>
about-debugging-browser-version-too-old = 接続先のブラウザーは古いバージョン ({ $runtimeVersion }) です。サポートされる最小バージョンは ({ $minVersion }) です。これはサポート外の構成で、開発ツールが正常に動作しない可能性があります。接続先のブラウザーを更新してください。<a>トラブルシューティング</a>
about-debugging-browser-version-too-old-fennec = このバージョンの { -brand-short-name } では Android 版 { -brand-short-name } (68) をデバッグできません。テストにはスマートフォンに Android 版 { -brand-short-name } Nightly をインストールすることをおすすめします。<a>詳細情報</a>
about-debugging-browser-version-too-recent = 接続先のブラウザー ({ $runtimeVersion }、ビルド ID { $runtimeID }) はお使いの { -brand-shorter-name } ({ $localVersion }、ビルド ID { $localID }) より新しいバージョンです。これはサポート外の構成で、開発ツールが正常に動作しない可能性があります。{ -brand-short-name } を更新してください。<a>トラブルシューティング</a>
about-debugging-runtime-disconnect-button = 接続を解除
about-debugging-connection-prompt-enable-button = 接続確認を有効にする
about-debugging-connection-prompt-disable-button = 接続確認を無効にする
about-debugging-profiler-dialog-title2 = プロファイラー
about-debugging-collapse-expand-debug-targets = 折りたたむ / 展開する
about-debugging-debug-target-list-empty = まだありません。
about-debugging-debug-target-inspect-button = 調査
about-debugging-tmp-extension-install-button = 一時的なアドオンを読み込む…
about-debugging-tmp-extension-install-error = 一時的なアドオンのインストール中にエラーが発生しました。
about-debugging-tmp-extension-reload-button = 再読み込み
about-debugging-tmp-extension-remove-button = 削除
about-debugging-tmp-extension-terminate-bgscript-button = バックグラウンドスクリプトを終了
about-debugging-tmp-extension-install-message = manifest.json ファイルまたは .xpi/.zip アーカイブを選択してください
about-debugging-tmp-extension-temporary-id = この WebExtension には一時的な ID が割り当てられています。<a>詳細情報</a>
about-debugging-extension-manifest-url =
    .label = マニフェスト URL
about-debugging-extension-uuid =
    .label = 内部 UUID
about-debugging-extension-location =
    .label = 場所
about-debugging-extension-id =
    .label = 拡張機能 ID
about-debugging-extension-backgroundscript =
    .label = バックグラウンドスクリプト
about-debugging-extension-backgroundscript-status-running = 実行中
about-debugging-extension-backgroundscript-status-stopped = 停止中
about-debugging-worker-action-push2 = プッシュ
    .disabledTitle = マルチプロセスの { -brand-shorter-name } では現在 Service Worker のプッシュは無効です
about-debugging-worker-action-start2 = 開始
    .disabledTitle = マルチプロセスの { -brand-shorter-name } では現在 Service Worker の開始は無効です
about-debugging-worker-action-unregister = 登録解除
about-debugging-worker-fetch-listening =
    .label = Fetch
    .value = fetch イベントを待ち受けています
about-debugging-worker-fetch-not-listening =
    .label = Fetch
    .value = fetch イベントを待ち受けていません
about-debugging-worker-status-running = 実行中
about-debugging-worker-status-stopped = 停止中
about-debugging-worker-status-registering = 登録中
about-debugging-worker-scope =
    .label = スコープ
about-debugging-worker-push-service =
    .label = プッシュサービス
about-debugging-worker-origin =
    .label = オリジン
about-debugging-worker-inspect-action-disabled =
    .title = マルチプロセスの { -brand-shorter-name } では現在 Service Worker の調査は無効です
about-debugging-zombie-tab-inspect-action-disabled =
    .title = タブが完全に読み込まれていないため調査できません
about-debugging-multiprocess-toolbox-name = マルチプロセスツールボックス
about-debugging-multiprocess-toolbox-description = 対象ブラウザーのメインプロセスとコンテンツプロセス
about-debugging-message-close-icon =
    .alt = メッセージを閉じる
about-debugging-message-details-label-error = エラーの詳細
about-debugging-message-details-label-warning = 警告の詳細
about-debugging-message-details-label = 詳細

### en-US

### These strings are used inside the about:debugging UI.

# Page Title strings

# Sidebar strings

# Sidebar heading for selecting the currently running instance of Firefox
# .name is processed by fluent-react / SidebarFixedItem
about-debugging-sidebar-this-firefox =
  .name = { about-debugging-this-firefox-runtime-name }

# Title for runtime sidebar items that are related to a specific device (USB, WiFi).
# Variables:
#   $displayName (string) - Displayed name
#   $deviceName (string) - Name of the device
about-debugging-sidebar-runtime-item-name =
  .title = { $displayName } ({ $deviceName })
# Title for runtime sidebar items where we cannot get device information (network
# locations).
# Variables:
#   $displayName (string) - Displayed name
about-debugging-sidebar-runtime-item-name-no-device =
  .title = { $displayName }

# Setup Page strings

# USB section of the Setup page
about-debugging-setup-usb-title = USB

# Runtime Page strings

# Displayed for runtime info in runtime pages.
# { $name } is brand name such as "Firefox Nightly"
# { $version } is version such as "64.0a1"
about-debugging-runtime-name = { $name } ({ $version })

# Debug Targets strings
