# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

browser-main-private-window-title =
    { PLATFORM() ->
        [macos] { -brand-full-name } — プライベートモード
       *[other] { -brand-full-name } プライベートモード
    }
browser-main-private-suffix-for-content = プライベートモード
private-browsing-shortcut-text-2 = { -brand-shortcut-name } プライベートモード
urlbar-identity-button =
    .aria-label = サイト情報を表示
urlbar-services-notification-anchor =
    .tooltiptext = インストールのメッセージパネルを開きます
urlbar-web-notification-anchor =
    .tooltiptext = サイトからの通知を受け取るかどうかを変更します
urlbar-midi-notification-anchor =
    .tooltiptext = MIDI パネルを開きます
urlbar-serial-notification-anchor =
    .tooltiptext = シリアルパネルを開きます
urlbar-eme-notification-anchor =
    .tooltiptext = DRM ソフトウェアの使用を管理します
urlbar-web-authn-anchor =
    .tooltiptext = ウェブ認証パネルを開きます
urlbar-canvas-notification-anchor =
    .tooltiptext = canvas データの抽出の許可を管理します
urlbar-web-rtc-share-microphone-notification-anchor =
    .tooltiptext = サイトとのマイクの共有を管理します
urlbar-default-notification-anchor =
    .tooltiptext = メッセージパネルを開きます
urlbar-geolocation-notification-anchor =
    .tooltiptext = 位置情報の要求パネルを開きます
urlbar-localhost-notification-anchor =
    .tooltiptext = このサイトのローカル端末へのアクセスを管理します
urlbar-local-network-notification-anchor =
    .tooltiptext = このサイトとのローカルネットワークアクセスの共有を管理します
urlbar-xr-notification-anchor =
    .tooltiptext = 仮想現実の許可パネルを開きます
urlbar-storage-access-anchor =
    .tooltiptext = ブラウジングアクティビティの許可パネルを開きます
urlbar-web-rtc-share-screen-notification-anchor =
    .tooltiptext = サイトとのウィンドウや画面の共有を管理します
urlbar-indexed-db-notification-anchor =
    .tooltiptext = オフラインストレージのメッセージパネルを開きます
urlbar-password-notification-anchor =
    .tooltiptext = パスワード保存のメッセージパネルを開きます
urlbar-web-rtc-share-devices-notification-anchor =
    .tooltiptext = サイトとのカメラやマイクの共有を管理します
urlbar-web-rtc-share-speaker-notification-anchor =
    .tooltiptext = サイトとの他のスピーカーの共有を管理します
urlbar-autoplay-notification-anchor =
    .tooltiptext = 自動再生パネルを開きます
urlbar-persistent-storage-notification-anchor =
    .tooltiptext = 永続ストレージにデータを保存します
urlbar-addons-notification-anchor =
    .tooltiptext = アドオンのインストールのメッセージパネルを開きます
urlbar-search-tips-confirm = OK、わかりました
urlbar-search-tips-confirm-short = わかりました
urlbar-result-menu-button =
    .title = メニューを開く
urlbar-result-menu-button-feedback = フィードバック
    .title = メニューを開く
urlbar-result-menu-learn-more =
    .label = 詳細
    .accesskey = L
urlbar-result-menu-remove-from-history =
    .label = 履歴から削除
urlbar-result-menu-tip-get-help =
    .label = ヘルプを表示
    .accesskey = h
urlbar-result-menu-dismiss-suggestion =
    .label = この候補を非表示にする
    .accesskey = D
urlbar-result-menu-manage-firefox-suggest =
    .label = { -firefox-suggest-brand-name } を管理
    .accesskey = M
urlbar-result-menu-report-inaccurate-location =
    .label = 不正確な位置情報を報告
urlbar-result-menu-show-less-frequently =
    .label = 表示頻度を減らす
urlbar-result-menu-dont-show-weather-suggestions =
    .label = 天気の候補を表示しない
urlbar-splitbutton-dropmarker =
    .title = メニューを開く
urlbar-feedback-acknowledgment = フィードバックを受け付けました
urlbar-dismissal-acknowledgment-weather = フィードバックを受け付けました。天気の候補は今後表示されません。
urlbar-search-tips-onboard = 少ない入力でより多く見つかる: アドレスバーから直接 { $engineName } で検索できます。
urlbar-search-tips-redirect-2 = アドレスバーで検索を始めると、{ $engineName } の候補と閲覧履歴が表示されます。
urlbar-tabtosearch-onboard = このショートカットを選ぶと、目的の情報がすばやく見つかります。
urlbar-search-mode-bookmarks = ブックマーク
urlbar-search-mode-tabs = タブ
urlbar-search-mode-history = 履歴
urlbar-search-mode-actions = 操作
urlbar-geolocation-blocked =
    .tooltiptext = このウェブサイトの位置情報の利用をブロックしています。
urlbar-localhost-blocked =
    .tooltiptext = このウェブサイトのローカル端末への接続をブロックしています。
urlbar-local-network-blocked =
    .tooltiptext = このウェブサイトのローカルネットワーク接続をブロックしています。
urlbar-xr-blocked =
    .tooltiptext = このウェブサイトの仮想現実機器へのアクセスをブロックしています。
urlbar-web-notifications-blocked =
    .tooltiptext = このウェブサイトの通知をブロックしています。
urlbar-camera-blocked =
    .tooltiptext = このウェブサイトのカメラの使用をブロックしています。
urlbar-microphone-blocked =
    .tooltiptext = このウェブサイトのマイクの使用をブロックしています。
urlbar-screen-blocked =
    .tooltiptext = このウェブサイトの画面共有をブロックしています。
urlbar-persistent-storage-blocked =
    .tooltiptext = このウェブサイトの永続ストレージをブロックしています。
urlbar-popup-blocked2 =
    .tooltiptext = このウェブサイトのポップアップと第三者へのリダイレクトをブロックしています。
urlbar-autoplay-media-blocked =
    .tooltiptext = このウェブサイトの音声付きメディアの自動再生をブロックしています。
urlbar-canvas-blocked =
    .tooltiptext = このウェブサイトの canvas データの抽出をブロックしています。
urlbar-midi-blocked =
    .tooltiptext = このウェブサイトの MIDI アクセスをブロックしています。
urlbar-serial-blocked =
    .tooltiptext = このウェブサイトのシリアルポートへのアクセスをブロックしています。
urlbar-install-blocked =
    .tooltiptext = このウェブサイトのアドオンのインストールをブロックしています。
urlbar-star-edit-bookmark =
    .tooltiptext = このブックマークを編集します ({ $shortcut })
urlbar-star-add-bookmark =
    .tooltiptext = このページをブックマークします ({ $shortcut })
urlbar-split-view-button =
    .tooltiptext = 分割ビュー
    .aria-label = 分割ビュー
clear-search-history =
    .label = 検索履歴を消去
    .accesskey = H
page-action-manage-extension2 =
    .label = 拡張機能を管理…
    .accesskey = E
page-action-remove-extension2 =
    .label = 拡張機能を削除
    .accesskey = v
full-screen-autohide =
    .label = ツールバーを隠す
    .accesskey = H
full-screen-exit =
    .label = 全画面表示モードを終了
    .accesskey = F
search-one-offs-with-title = 今回だけ使う検索エンジン:
search-one-offs-change-settings-compact-button =
    .tooltiptext = 検索設定を変更します
search-one-offs-context-open-new-tab =
    .label = 新しいタブで検索
    .accesskey = T
search-one-offs-context-set-as-default =
    .label = 既定の検索エンジンに設定
    .accesskey = D
search-one-offs-context-set-as-default-private =
    .label = プライベートウィンドウの既定の検索エンジンに設定
    .accesskey = P
search-one-offs-add-engine =
    .label = 「{ $engineName }」を追加
    .tooltiptext = 検索エンジン「{ $engineName }」を追加します
    .aria-label = 検索エンジン「{ $engineName }」を追加
search-one-offs-add-engine-menu =
    .label = 検索エンジンを追加
search-one-offs-bookmarks =
    .tooltiptext = ブックマーク ({ $restrict })
search-one-offs-tabs =
    .tooltiptext = タブ ({ $restrict })
search-one-offs-history =
    .tooltiptext = 履歴 ({ $restrict })
search-one-offs-actions =
    .tooltiptext = 操作 ({ $restrict })
quickactions-addons = アドオンを表示
quickactions-cmd-addons3 = 拡張機能, テーマ, アドオン, extensions, themes, addons
quickactions-bookmarks2 = ブックマークを管理
quickactions-cmd-bookmarks = ブックマーク, bookmarks
quickactions-clearrecenthistory = 最近の履歴を消去
quickactions-cmd-clearrecenthistory2 = クッキー, Cookie を消去, キャッシュ, キャッシュを消去, 閲覧データ, 閲覧データを消去, 履歴, 最近の履歴を消去, cookies, cache, history
quickactions-downloads2 = ダウンロードを表示
quickactions-cmd-downloads = ダウンロード, downloads
quickactions-extensions = 拡張機能を管理
quickactions-cmd-extensions2 = 拡張機能, アドオン, extensions, addons
quickactions-firefoxview = { -firefoxview-brand-name } を開く
quickactions-cmd-firefoxview = { -firefoxview-brand-name } を開く, { -firefoxview-brand-name }, ビューを開く, ビュー
quickactions-help = { -brand-product-name } ヘルプ
quickactions-cmd-help = ヘルプ, サポート, help, support
quickactions-inspector2 = 開発ツールを開く
quickactions-cmd-inspector2 = インスペクター, 開発ツール, inspector, devtools
quickactions-colorpicker = 色を抽出
quickactions-cmd-colorpicker = カラーピッカー, スポイト, 色を抽出, color picker
quickactions-cmd-library = ライブラリ, library
quickactions-library = ライブラリを開く
quickactions-logins2 = パスワードを管理
quickactions-cmd-logins = ログイン情報, パスワード, logins, passwords
quickactions-mute = 音声を再生中のタブをミュート
quickactions-cmd-mute = ミュート, 消音, 静かに, しーっ, mute
quickactions-print2 = ページを印刷
quickactions-cmd-print = 印刷, print
quickactions-savepdf = ページを PDF として保存
quickactions-cmd-savepdf2 = pdf, ページを保存
quickactions-private2 = プライベートウィンドウを開く
quickactions-cmd-private = プライベートモード, private browsing
quickactions-refresh = { -brand-short-name } をリフレッシュ
quickactions-cmd-refresh = リフレッシュ, refresh
quickactions-restart = { -brand-short-name } を再起動
quickactions-cmd-restart = 再起動, restart
quickactions-screenshot3 = スクリーンショットを撮る
quickactions-cmd-screenshot2 = スクリーンショット, スクリーンショットを撮る, screenshot
quickactions-translate = 翻訳
quickactions-cmd-translate = 翻訳, translate
quickactions-settings2 = 設定を管理
quickactions-cmd-settings2 = 設定, 環境設定, オプション, 管理, settings, preferences, options
quickactions-themes = テーマを管理
quickactions-cmd-themes2 = テーマ, アドオン, themes, addons
quickactions-update = { -brand-short-name } を更新
quickactions-cmd-update = 更新, アップデート, update
quickactions-viewsource2 = ページのソースを表示
quickactions-cmd-viewsource2 = ソースを表示, ソース, ページのソース, view source
quickactions-labs = { -firefoxlabs-brand-name } を開く
quickactions-cmd-labs = ラボ, 実験, labs, experiment
quickactions-learn-more =
    .title = クイックアクションの詳細
press-tab-label = Tab キーを押して選択:
bookmarks-add-bookmark = ブックマークを追加
bookmarks-edit-bookmark = ブックマークを編集
bookmark-panel-cancel =
    .label = キャンセル
    .accesskey = C
bookmark-panel-remove =
    .label =
        { $count ->
            [1] ブックマークを削除
           *[other] { $count } 件のブックマークを削除
        }
    .accesskey = R
bookmark-panel-show-editor-checkbox =
    .label = 保存時にエディターを表示
    .accesskey = S
bookmark-panel-save-button =
    .label = 保存
identity-site-information = { $host } のサイト情報
identity-header-security-with-host =
    .title = { $host } の接続の安全性
identity-connection-not-secure = 安全でない接続
identity-connection-secure = 安全な接続
identity-connection-failure = 接続に失敗しました
identity-connection-internal = これは安全な { -brand-short-name } のページです。
identity-connection-file = このページはお使いのコンピューターに保存されています。
identity-connection-associated = このページは別のページから読み込まれています。
identity-extension-page = このページは拡張機能から読み込まれています。
identity-active-blocked = { -brand-short-name } はこのページの安全でない部分をブロックしました。
identity-custom-root = この接続は Lunera が認識していない認証局の証明書で検証されています。
identity-passive-loaded = このページの一部 (画像など) は安全ではありません。
identity-active-loaded = このページの保護を無効にしています。
identity-weak-encryption = このページは弱い暗号化を使用しています。
identity-https-only-connection-upgraded = (HTTPS にアップグレード済み)
identity-https-only-label2 = このサイトを自動的に安全な接続にアップグレードする
identity-https-only-dropdown-on =
    .label = オン
identity-https-only-dropdown-off =
    .label = オフ
identity-https-only-dropdown-off-temporarily =
    .label = 一時的にオフ
identity-https-only-info-turn-on3 = { -brand-short-name } で可能な場合に接続をアップグレードするには、このサイトの HTTPS アップグレードをオンにしてください。
identity-https-only-info-turn-off3 = ページが正しく表示されない場合は、このサイトの HTTPS アップグレードをオフにして、安全でない HTTP で再読み込みしてください。
identity-https-only-info-no-upgrade = HTTP から接続をアップグレードできません。
identity-permissions-storage-access-header = クロスサイト Cookie
identity-permissions-storage-access-hint = このサイトの閲覧中、以下の第三者はクロスサイト Cookie とサイトデータを使用できます。
identity-permissions-storage-access-learn-more = 詳細
identity-permissions-reload-hint = 変更を適用するには、ページの再読み込みが必要な場合があります。
identity-clear-site-data =
    .label = Cookie とサイトデータを消去…
identity-connection-not-secure-security-view = このサイトとの接続は安全ではありません。
identity-connection-verified = このサイトとの接続は安全です。
identity-ev-owner-label = 証明書の発行先:
identity-verifier-label = 認証局:
identity-etsi = 規則 (EU) 2024/1183 の定める適格証明書です。
identity-description-custom-root2 = Lunera はこの証明書の発行者を認識していません。お使いの OS または管理者によって追加された可能性があります。
identity-cert-exception-overridden = このサイトにはセキュリティ例外が追加されています。
identity-remove-cert-exception =
    .label = 例外を削除
    .accesskey = R
identity-description-insecure = このサイトへの接続は秘密が保たれません。送信する情報 (パスワード、メッセージ、クレジットカードなど) は他の人に見られる可能性があります。
identity-description-weak-cipher-intro = このウェブサイトへの接続は弱い暗号化を使用しており、秘密が保たれません。
identity-description-weak-cipher-risk = 他の人があなたの情報を閲覧したり、ウェブサイトの動作を改変したりできます。
identity-description-active-blocked2 = { -brand-short-name } はこのページの安全でない部分をブロックしました。
identity-description-passive-loaded = 接続は秘密が保たれず、このサイトと共有する情報は他の人に見られる可能性があります。
identity-description-passive-loaded-insecure2 = このウェブサイトには安全でないコンテンツ (画像など) が含まれています。
identity-description-passive-loaded-mixed2 = { -brand-short-name } は一部のコンテンツをブロックしましたが、ページにはまだ安全でないコンテンツ (画像など) があります。
identity-description-active-loaded = このウェブサイトには安全でないコンテンツ (スクリプトなど) が含まれており、接続は秘密が保たれません。
identity-description-active-loaded-insecure = このサイトと共有する情報 (パスワード、メッセージ、クレジットカードなど) は他の人に見られる可能性があります。
identity-more-info-link-text =
    .label = 詳しい情報
browser-window-minimize-button =
    .tooltiptext = 最小化
browser-window-maximize-button =
    .tooltiptext = 最大化
browser-window-restore-down-button =
    .tooltiptext = 元に戻す (縮小)
browser-window-close-button =
    .tooltiptext = 閉じる
browser-window-return-to-opener =
    .tooltiptext = 戻る
browser-import-button2 =
    .label = ブックマークをインポート…
    .tooltiptext = 他のブラウザーから { -brand-short-name } にブックマークをインポートします。
bookmarks-toolbar-empty-message = すぐにアクセスできるように、ブックマークはこのブックマークツールバーに置いてください。<a data-l10n-name="manage-bookmarks">ブックマークを管理…</a>
popup-select-camera-device =
    .value = カメラ:
    .accesskey = C
popup-select-camera-icon =
    .tooltiptext = カメラ
popup-select-microphone-device =
    .value = マイク:
    .accesskey = M
popup-select-microphone-icon =
    .tooltiptext = マイク
popup-select-speaker-icon =
    .tooltiptext = スピーカー
popup-select-window-or-screen =
    .label = ウィンドウまたは画面:
    .accesskey = W
popup-all-windows-shared = 画面に表示されているすべてのウィンドウが共有されます。
sharing-warning-window = { -brand-short-name } を共有中です。新しいタブに切り替えると、他の人にも見えます。
sharing-warning-screen = 画面全体を共有中です。新しいタブに切り替えると、他の人にも見えます。
sharing-warning-proceed-to-tab =
    .label = タブに切り替える
sharing-warning-disable-for-session =
    .label = このセッションでは共有の保護を無効にする
webserial-select-port-label = シリアルポートを選択:
webserial-no-ports-available = 利用できるシリアルポートはありません
urlbar-search-mode-indicator-close =
    .aria-label = 閉じる
urlbar-placeholder =
    .placeholder = 検索語または URL を入力
urlbar-placeholder-keyword-disabled =
    .placeholder = URL を入力
urlbar-placeholder-search-mode-web-2 =
    .placeholder = ウェブを検索
    .aria-label = { $name } で検索
urlbar-placeholder-search-mode-other-engine =
    .placeholder = 検索語を入力
    .aria-label = { $name } を検索
urlbar-placeholder-search-mode-other-bookmarks =
    .placeholder = 検索語を入力
    .aria-label = ブックマークを検索
urlbar-placeholder-search-mode-other-history =
    .placeholder = 検索語を入力
    .aria-label = 履歴を検索
urlbar-placeholder-search-mode-other-tabs =
    .placeholder = 検索語を入力
    .aria-label = タブを検索
urlbar-placeholder-search-mode-other-actions =
    .placeholder = 検索語を入力
    .aria-label = 操作を検索
urlbar-placeholder-with-name =
    .placeholder = { $name } で検索、または URL を入力
urlbar-remote-control-notification-anchor2 =
    .tooltiptext = ブラウザーは遠隔操作されています (理由: { $component })
urlbar-permissions-granted =
    .tooltiptext = このウェブサイトに追加の権限を許可しています。
urlbar-switch-to-tab =
    .value = タブに切り替え:
urlbar-extension =
    .value = 拡張機能:
urlbar-go-button2 =
    .title = ロケーションバーの URL へ移動
urlbar-page-action-button =
    .tooltiptext = ページの操作
urlbar-revert-button =
    .tooltiptext = ロケーションバーに URL を表示します
urlbar-result-action-ai-chat = 質問する
urlbar-result-action-search-in-private-w-engine = { $engine } でプライベートウィンドウで検索
urlbar-result-action-search-in-private = プライベートウィンドウで検索
urlbar-result-action-search-w-engine = { $engine } で検索
urlbar-result-action-sponsored = 広告
urlbar-result-action-switch-tab = タブに切り替え
urlbar-result-action-move-tab-to-split-view = タブを分割ビューに移動
urlbar-result-action-visit = 開く
urlbar-result-action-switch-tab-with-container = タブに切り替え · <span>{ $container }</span>
urlbar-result-action-tab-group-unnamed = 名前のないフォルダー
urlbar-result-action-visit-from-clipboard = クリップボードから開く
urlbar-result-action-before-tabtosearch-web = Tab キーで { $engine } 検索
urlbar-result-action-before-tabtosearch-other = Tab キーで { $engine } を検索
urlbar-result-action-tabtosearch-web = アドレスバーから { $engine } で検索
urlbar-result-action-tabtosearch-other-engine = アドレスバーから { $engine } を検索
urlbar-result-action-copy-to-clipboard = コピー
urlbar-result-action-undefined-calculator-result = 未定義
urlbar-result-explanation-last-visited-relative = 前回の訪問: { $date }
urlbar-result-explanation-last-visited-days =
    { $daysAgo ->
       *[other] { $daysAgo } 日前に訪問
    }
urlbar-result-explanation-last-visited-weeks =
    { $weeksAgo ->
       *[other] { $weeksAgo } 週間前に訪問
    }
urlbar-result-explanation-last-visited-months =
    { $monthsAgo ->
       *[other] { $monthsAgo } か月前に訪問
    }
urlbar-result-explanation-last-visited-absolute = 前回の訪問: { $date }
urlbar-result-explanation-bookmarked = { $date } にブックマーク
urlbar-result-addons-subtitle = { -brand-product-name } の拡張機能
urlbar-result-suggestion-recommended = おすすめ
urlbar-result-weather-title = { $city }、{ $region } は <strong>{ $temperature }°{ $unit }</strong>
urlbar-result-weather-title-with-country = { $city }、{ $region }、{ $country } は <strong>{ $temperature }°{ $unit }</strong>
urlbar-result-weather-title-city-only = { $city } は <strong>{ $temperature }°{ $unit }</strong>
urlbar-result-weather-provider-sponsored = { $provider } · 広告
urlbar-result-market-opt-in-title = 検索バーで株式市場の情報を表示
urlbar-result-market-opt-in-description = 検索語のデータを { -vendor-short-name } と共有すると、市場の最新情報やパートナーからの情報が表示されます。<a data-l10n-name="learn-more-link">詳細</a>
urlbar-result-realtime-opt-in-allow = 候補を表示
urlbar-result-realtime-opt-in-not-now = 後で
urlbar-result-realtime-opt-in-dismiss = 閉じる
urlbar-result-realtime-opt-in-dismiss-all =
    .label = この候補を表示しない
urlbar-result-menu-dont-show-market =
    .label = 市場の候補を表示しない
urlbar-result-dismissal-acknowledgment-market = フィードバックを受け付けました。市場の候補は今後表示されません。
urlbar-result-aria-group-market =
    .aria-label = 株式市場の候補
urlbar-result-dismissal-acknowledgment-all = フィードバックを受け付けました。この候補は今後表示されません。
urlbar-result-dates-countdown =
    { $daysUntilStart ->
       *[other] { $name } · あと { $daysUntilStart } 日
    }
urlbar-result-dates-countdown-range =
    { $daysUntilStart ->
       *[other] { $name } · { $daysUntilStart } 日後に開始
    }
urlbar-result-dates-ongoing =
    { $daysUntilEnd ->
       *[other] { $name } · { $daysUntilEnd } 日後に終了
    }
urlbar-result-dates-today = { $name } · 今日
urlbar-result-dates-ends-today = { $name } · 今日終了
urlbar-searchmode-button3 =
    .title = { $engine }、検索エンジンを選択
urlbar-searchmode-button-no-engine2 =
    .title = ショートカット未選択、ショートカットを選択
urlbar-searchmode-no-keyword2 =
    .title = キーワード検索は無効です
urlbar-searchmode-dropmarker2 =
    .title = 検索エンジンを選択
urlbar-searchmode-bookmarks3 = ブックマーク
urlbar-searchmode-tabs3 = タブ
urlbar-searchmode-history3 = 履歴
urlbar-searchmode-actions3 = アクション
urlbar-searchmode-exit-button2 =
    .title = 閉じる
urlbar-searchmode-default2 =
    .title = 既定の検索エンジン
urlbar-searchmode-popup-add-engine = 「{ $engineName }」を追加
    .title = 検索エンジン「{ $engineName }」を追加
urlbar-searchmode-popup-one-off-header = 今回だけ使う検索エンジン:
urlbar-searchmode-popup-header = 使用する検索エンジン:
urlbar-searchmode-popup-search-settings = 検索の設定
    .accesskey = S
urlbar-searchmode-popup-settings = 設定
    .accesskey = S
urlbar-result-search-with = { $engine } で検索
urlbar-result-search-with-local-search-mode =
    { $keywords } – { $localSearchMode ->
        [bookmarks] ブックマークを検索
        [history] 履歴を検索
        [actions] アクションを検索
       *[other] タブを検索
    }
urlbar-result-search-with-engine-keywords = { $keywords } – { $engine } で検索
urlbar-result-action-search-bookmarks = ブックマークを検索
urlbar-result-action-search-history = 履歴を検索
urlbar-result-action-search-tabs = タブを検索
urlbar-result-action-search-actions = アクションを検索
urlbar-result-action-switch-to-tabgroup = { $group } に切り替え
urlbar-result-action-open-saved-tabgroup = { $group } を開く
urlbar-view-context-menu-open-in-tab =
    .label = 新しいタブで開く
    .accesskey = w
urlbar-view-context-menu-open-in-container-tab =
    .label = 新しいコンテナータブで開く
    .accesskey = i
urlbar-view-context-menu-open-in-window =
    .label = 新しいウィンドウで開く
    .accesskey = N
urlbar-view-context-menu-open-in-private-window =
    .label = 新しいプライベートウィンドウで開く
    .accesskey = P
urlbar-group-firefox-suggest =
    .label = 候補
urlbar-group-search-suggestions =
    .label = { $engine } の候補
urlbar-group-quickactions =
    .label = クイックアクション
urlbar-group-recent-searches =
    .label = 最近の検索
urlbar-group-trending =
    .label = { $engine } の急上昇
urlbar-result-menu-trending-dont-show =
    .label = 急上昇の検索を表示しない
    .accesskey = D
urlbar-trending-dismissal-acknowledgment = フィードバックを受け付けました。急上昇の検索は今後表示されません。
reader-view-enter-button =
    .aria-label = リーダービューを開始
reader-view-close-button =
    .aria-label = リーダービューを閉じる
picture-in-picture-urlbar-button-open =
    .tooltiptext = ピクチャーインピクチャーを開きます ({ $shortcut })
picture-in-picture-urlbar-button-close =
    .tooltiptext = ピクチャーインピクチャーを閉じます ({ $shortcut })
picture-in-picture-panel-header = ピクチャーインピクチャー
picture-in-picture-panel-headline = このウェブサイトはピクチャーインピクチャーを推奨していません
picture-in-picture-panel-body = ピクチャーインピクチャーを有効にすると、動画が開発者の意図どおりに表示されない可能性があります。
picture-in-picture-enable-toggle =
    .label = このまま有効にする
fullscreen-warning-domain = <span data-l10n-name="domain">{ $domain }</span> が全画面表示になりました
fullscreen-warning-no-domain = この文書が全画面表示になりました
fullscreen-exit-button = 全画面表示を終了 (Esc)
fullscreen-exit-mac-button = 全画面表示を終了 (esc)
fullscreen-keyboardlock-exit-button = 全画面表示を終了 (Esc キーを長押し)
fullscreen-keyboardlock-exit-mac-button = 全画面表示を終了 (esc キーを長押し)
pointerlock-warning-domain = <span data-l10n-name="domain">{ $domain }</span> がポインターを制御しています。Esc キーを押すと制御が戻ります。
pointerlock-warning-no-domain = この文書がポインターを制御しています。Esc キーを押すと制御が戻ります。
bookmarks-manage-bookmarks =
    .label = ブックマークを管理
bookmarks-recent-bookmarks-panel-subheader = 最近のブックマーク
bookmarks-toolbar-chevron =
    .tooltiptext = 他のブックマークを表示します
bookmarks-sidebar-content =
    .aria-label = ブックマーク
bookmarks-menu-button =
    .label = ブックマークメニュー
bookmarks-other-bookmarks-menu =
    .label = 他のブックマーク
bookmarks-mobile-bookmarks-menu =
    .label = モバイルのブックマーク
bookmarks-tools-sidebar-visibility =
    .label =
        { $isVisible ->
            [true] ブックマークサイドバーを隠す
           *[other] ブックマークサイドバーを表示
        }
bookmarks-tools-toolbar-visibility-menuitem =
    .label =
        { $isVisible ->
            [true] ブックマークツールバーを隠す
           *[other] ブックマークツールバーを表示
        }
bookmarks-tools-toolbar-visibility-panel =
    .label =
        { $isVisible ->
            [true] ブックマークツールバーを隠す
           *[other] ブックマークツールバーを表示
        }
bookmarks-search =
    .label = ブックマークを検索
bookmarks-tools =
    .label = ブックマークツール
bookmarks-subview-edit-bookmark =
    .label = このブックマークを編集…
bookmarks-toolbar =
    .toolbarname = ブックマークツールバー
    .accesskey = B
    .aria-label = ブックマーク
bookmarks-toolbar-menu =
    .label = ブックマークツールバー
bookmarks-toolbar-placeholder =
    .title = ブックマークツールバーの項目
bookmarks-toolbar-placeholder-button =
    .label = ブックマークツールバーの項目
bookmarks-subview-bookmark-tab =
    .label = このタブをブックマーク…
library-bookmarks-menu =
    .label = ブックマーク
repair-text-encoding-button =
    .label = テキストエンコーディングを修復
    .tooltiptext = ページの内容から正しい文字エンコーディングを推定します
toolbar-settings-button =
    .label = 設定
    .tooltiptext =
        { PLATFORM() ->
            [macos] 設定を開きます ({ $shortcut })
           *[other] 設定を開きます
        }
toolbar-overflow-customize-button =
    .label = ツールバーをカスタマイズ…
    .accesskey = C
toolbar-button-email-link =
    .label = リンクをメールで送信
    .tooltiptext = このページのリンクをメールで送信します
toolbar-button-logins =
    .label = パスワード
    .tooltiptext = 保存したパスワードを表示して管理します
qrcode-panel-error =
    .message = QR コードを生成できませんでした。もう一度お試しください。
qrcode-copy-button =
    .label = コピー
qrcode-copy-success =
    .message = QR コードをクリップボードにコピーしました。
qrcode-copy-error =
    .message = QR コードをコピーできませんでした。
qrcode-save-button =
    .label = 保存
qrcode-window-title = QR コード
qrcode-dialog-title = QR コード
qrcode-image =
    .aria-label = QR コード
qrcode-close-button =
    .aria-label = 閉じる
toolbar-button-save-page =
    .label = ページを保存
    .tooltiptext = このページを保存します ({ $shortcut })
toolbar-button-open-file =
    .label = ファイルを開く
    .tooltiptext = ファイルを開きます ({ $shortcut })
toolbar-button-synced-tabs =
    .label = 同期したタブ
    .tooltiptext = 他の端末のタブを表示します
toolbar-button-send-tab =
    .label = タブを送信
    .tooltiptext = 現在のタブを別の端末に送信します
toolbar-button-new-private-window =
    .label = 新しいプライベートウィンドウ
    .tooltiptext = 新しいプライベートウィンドウを開きます ({ $shortcut })
toolbar-button-share-tab =
    .label = 共有
    .tooltiptext = このページを共有します
toolbar-button-tab-groups =
    .label = フォルダー
    .tooltiptext = フォルダーを表示します
eme-notifications-drm-content-playing = このサイトの一部の音声や動画は DRM ソフトウェアを使用しているため、{ -brand-short-name } で可能な操作が制限される場合があります。
eme-notifications-drm-content-playing-manage = 設定を管理
eme-notifications-drm-content-playing-dismiss = 閉じる
panel-save-update-username-2 =
    .label = ユーザー名
panel-save-update-password-2 =
    .label = パスワード
menu-share-more =
    .label = その他…
menu-share-windows =
    .label = その他のオプション
menu-share-copy-links =
    .label =
        { $count ->
            [1] リンクをコピー
           *[other] { $count } 件のリンクをコピー
        }
    .accesskey = L
ui-tour-info-panel-close =
    .tooltiptext = 閉じる
popups-infobar-allow2 =
    .label = { $uriHost } のポップアップと第三者へのリダイレクトを許可
    .accesskey = p
popups-infobar-dont-show-message2 =
    .label = ポップアップや第三者へのリダイレクトをブロックしたときにこのメッセージを表示しない
    .accesskey = D
edit-popup-settings2 =
    .label = ポップアップと第三者へのリダイレクトの設定を管理…
    .accesskey = M
picture-in-picture-hide-toggle =
    .label = ピクチャーインピクチャーの切り替えボタンを隠す
    .accesskey = H
picture-in-picture-move-toggle-right =
    .label = ピクチャーインピクチャーの切り替えボタンを右側へ移動
    .accesskey = R
picture-in-picture-move-toggle-left =
    .label = ピクチャーインピクチャーの切り替えボタンを左側へ移動
    .accesskey = L
navbar-accessible =
    .aria-label = ナビゲーション
navbar-downloads =
    .label = ダウンロード
navbar-overflow-2 =
    .tooltiptext = その他のツール
navbar-print =
    .label = 印刷
    .tooltiptext = このページを印刷します… ({ $shortcut })
navbar-home =
    .label = ホーム
    .tooltiptext = { -brand-short-name } のホームページ
navbar-library =
    .label = ライブラリ
    .tooltiptext = 履歴や保存したブックマークなどを表示します
navbar-search =
    .title = 検索
tabs-toolbar =
    .aria-label = ブラウザーのタブ
tabs-toolbar-new-tab =
    .label = 新しいタブ
tabs-toolbar-list-all-tabs =
    .label = すべてのタブを一覧表示
    .tooltiptext = すべてのタブを一覧表示します
pinned-tabs-drop-indicator = ここにタブをドロップしてピン留め
restore-session-startup-suggestion-message = <strong>以前のタブを開きますか？</strong> { -brand-short-name } のアプリケーションメニュー <img data-l10n-name="icon"/> の「履歴」から、以前のセッションを復元できます。
restore-session-startup-suggestion-button = 方法を表示
filepicker-blocked-infobar = 組織の管理者により、このコンピューターのローカルファイルへのアクセスがブロックされています
data-reporting-notification-message = { -brand-short-name } は使い勝手を改善するため、一部のデータを自動的に { -vendor-short-name } へ送信します。
data-reporting-notification-button =
    .label = 共有する内容を選択
    .accesskey = C
private-browsing-indicator-label = プライベートモード
private-browsing-indicator-tooltip =
    .tooltiptext = プライベートモード
content-analysis-indicator-tooltip =
    .tooltiptext = { $agentName } によるデータ損失防止 (DLP)。クリックで詳細を表示します。
content-analysis-panel-title = データ保護
content-analysis-panel-text-styled = 組織はデータ損失を防ぐために <b>{ $agentName }</b> を使用しています。<a data-l10n-name="info">詳細</a>
unified-extensions-button =
    .label = 拡張機能
    .tooltiptext = 拡張機能
unified-extensions-button-permissions-needed =
    .label = 拡張機能
    .tooltiptext =
        拡張機能
        許可が必要です
unified-extensions-button-quarantined =
    .label = 拡張機能
    .tooltiptext =
        拡張機能
        一部の拡張機能は許可されていません
unified-extensions-button-blocklisted =
    .label = 拡張機能
    .tooltiptext =
        拡張機能
        一部の拡張機能は無効化されています
reset-pbm-toolbar-button2 =
    .label = プライベートセッションを消去
    .tooltiptext = プライベートセッションを消去します
reset-pbm-panel-heading2 = データを消去して新しいプライベートセッションを開始しますか？
reset-pbm-panel-description2 = プライベートウィンドウを閉じずに、履歴、Cookie、その他すべてのサイトデータを削除します。
reset-pbm-panel-always-ask-checkbox =
    .label = 常に確認する
    .accesskey = A
reset-pbm-panel-cancel-button =
    .label = キャンセル
    .accesskey = C
reset-pbm-panel-confirm-button2 =
    .label = プライベートセッションを消去
    .accesskey = l
reset-pbm-panel-complete = プライベートセッションのデータを削除しました
refresh-blocked-refresh-label = { -brand-short-name } はこのページの自動再読み込みをブロックしました。
refresh-blocked-redirect-label = { -brand-short-name } はこのページから別のページへの自動リダイレクトをブロックしました。
refresh-blocked-allow =
    .label = 許可
    .accesskey = A
firefox-relay-offer-why-to-use-relay = 安全で使いやすいメールマスクは、あなたのメールアドレスを隠すことで個人情報を保護し、迷惑メールを防ぎます。
firefox-relay-offer-what-relay-provides = メールマスク宛てのメールはすべて <strong>{ $useremail }</strong> に転送されます (ブロックした場合を除く)。
firefox-relay-offer-legal-notice = 「メールマスクを使用」をクリックすると、<label data-l10n-name="tos-url">利用規約</label>と<label data-l10n-name="privacy-url">プライバシー通知</label>に同意したことになります。
firefox-relay-offer-legal-notice-1 = 登録してメールマスクを作成すると、<label data-l10n-name="tos-url">利用規約</label>と<label data-l10n-name="privacy-url">プライバシー通知</label>に同意したことになります。
popup-notification-addon-install-unsigned =
    .value = (未検証)
popup-notification-xpinstall-prompt-learn-more = アドオンを安全にインストールする方法の詳細
popup-notification-xpinstall-prompt-block-url = 詳細を表示
popup-notification-addon-privatebrowsing-checkbox2 =
    .label = プライベートウィンドウでの拡張機能の実行を許可する
    .accesskey = p
popup-notification-addon-technical-and-interaction-checkbox =
    .label = 技術データと操作データを拡張機能の開発者と共有する
    .accesskey = S
popup-warning-message =
    { $popupCount ->
        [1] { -brand-short-name } はこのサイトがポップアップウィンドウを開くのをブロックしました。
       *[other] { -brand-short-name } はこのサイトが { $popupCount } 個のポップアップウィンドウを開くのをブロックしました。
    }
redirect-warning-with-popup-message =
    { $popupCount ->
        [0] { -brand-short-name } はこのサイトのリダイレクトをブロックしました。
        [1] { -brand-short-name } はこのサイトがポップアップウィンドウを開いてリダイレクトするのをブロックしました。
       *[other] { -brand-short-name } はこのサイトが { $popupCount } 個のポップアップウィンドウを開いてリダイレクトするのをブロックしました。
    }
popup-warning-exceeded-message =
    { $popupCount ->
       *[other] { -brand-short-name } はこのサイトが { $popupCount } 個を超えるポップアップウィンドウを開くのをブロックしました。
    }
popup-warning-exceeded-with-redirect-message =
    { $popupCount ->
       *[other] { -brand-short-name } はこのサイトが { $popupCount } 個を超えるポップアップウィンドウを開いてリダイレクトするのをブロックしました。
    }
popup-warning-button =
    .label =
        { PLATFORM() ->
            [windows] オプション
           *[other] 設定
        }
    .accesskey =
        { PLATFORM() ->
            [windows] O
           *[other] P
        }
popup-show-popup-menuitem =
    .label = 「{ $popupURI }」を表示
popup-trigger-redirect-menuitem =
    .label = 「{ $redirectURI }」を表示
file-picker-failed-open = Windows のファイルダイアログを開けませんでした。ファイルやフォルダーを選択できませんでした。
file-picker-failed-save-somewhere = Windows のファイルダイアログを開けませんでした。ファイルは { $path } に保存されます。
file-picker-failed-save-nowhere = Windows のファイルダイアログを開けませんでした。既定のフォルダーが見つからないため、ファイルは保存されません。
file-picker-crashed-open = Windows のファイルダイアログがクラッシュしました。ファイルやフォルダーを選択できませんでした。
file-picker-crashed-save-somewhere = Windows のファイルダイアログがクラッシュしました。ファイルは { $path } に保存されます。
file-picker-crashed-save-nowhere = Windows のファイルダイアログがクラッシュしました。既定のフォルダーが見つからないため、ファイルは保存されません。
file-picker-crashed-show-in-folder =
    .label = フォルダーに表示
    .accessKey = F
onboarding-aw-finish-setup-button =
    .label = セットアップを完了
    .tooltiptext = { -brand-short-name } のセットアップを完了します
onboarding-checklist-button-label = セットアップを完了
urlbar-trust-icon-notsecure-label = 保護なし
trustpanel-etp-label-enabled = トラッキング防止はオンです
trustpanel-etp-label-disabled = このサイトではトラッキング防止はオフです
trustpanel-etp-toggle-on =
    .aria-label = 強化型トラッキング防止: { $host } でオン
trustpanel-etp-toggle-off =
    .aria-label = 強化型トラッキング防止: { $host } でオフ
trustpanel-etp-description-enabled = このサイトが正しく表示されない場合は、保護をオフにしてみてください。
trustpanel-etp-description-disabled = { -brand-product-name } は、企業による追跡はもっと少なくあるべきだと考えています。保護をオンにすると、できる限り多くのトラッカーをブロックします。
trustpanel-connection-label-secure = 安全な接続
trustpanel-connection-label-insecure = 安全でない接続
trustpanel-header-enabled = { -brand-product-name } が保護中です
trustpanel-description-enabled2 = 保護されています。何か見つかった場合はお知らせします。
trustpanel-header-enabled-insecure = このサイトには注意してください
trustpanel-description-enabled-insecure = { -brand-product-name } が不審な点を検出しました。
trustpanel-header-disabled = 保護をオフにしています
trustpanel-description-disabled = { -brand-product-name } は保護を停止中です。保護をオンに戻すことをおすすめします。
trustpanel-clear-cookies-button = Cookie とサイトデータを消去
trustpanel-privacy-link = プライバシー設定
trustpanel-clear-cookies-header =
    .title = { $host } の Cookie とサイトデータを消去
trustpanel-clear-cookies-description = Cookie とサイトデータを削除すると、ウェブサイトからログアウトされたり、ショッピングカートが空になったりする場合があります。
trustpanel-clear-cookies-subview-button-clear = 消去
trustpanel-clear-cookies-subview-button-cancel = キャンセル
trustpanel-site-information-header =
    .title = { $host } の接続の保護
trustpanel-siteinformation-morelink = サイトの詳しい情報
trustpanel-blocker-see-all = すべて表示
trustpanel-blocker-header =
    .title = { $host } のトラッキング防止
trustpanel-blocker-section-header2 =
    { $count ->
       *[other] このサイトでブロックしたトラッカー: <span data-l10n-name="count">{ $count }</span> 個
    }
trustpanel-blocker-description = { -brand-product-name } は、企業による追跡はもっと少なくあるべきだと考えています。そのため、できる限り多くをブロックします。
trustpanel-blocked-header = { -brand-product-name } が次のものをブロックしました:
trustpanel-tracking-header = サイトが正しく動作するように、{ -brand-product-name } は次のものを許可しました:
trustpanel-tracking-description = トラッカーがないと、一部のボタン、フォーム、ログイン欄が動作しない場合があります。
trustpanel-insecure-section-header = 接続が安全ではありません
trustpanel-insecure-description = このサイトに送信するデータは暗号化されていません。閲覧、窃取、改変される可能性があります。
trustpanel-list-label-tracking-cookies =
    { $count ->
       *[other] クロスサイトトラッキング Cookie { $count } 個
    }
trustpanel-list-label-tracking-content = トラッキングコンテンツ
trustpanel-list-label-fingerprinter =
    { $count ->
       *[other] フィンガープリント採取 { $count } 件
    }
trustpanel-list-label-social-tracking =
    { $count ->
       *[other] ソーシャルメディアトラッカー { $count } 個
    }
trustpanel-list-label-cryptominer =
    { $count ->
       *[other] 暗号通貨マイニング { $count } 件
    }
trustpanel-social-tracking-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 個のソーシャルメディアトラッカーをブロックしました
    }
trustpanel-social-tracking-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 個のソーシャルメディアトラッカーを許可しました
    }
trustpanel-tracking-cookies-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 個のクロスサイトトラッキング Cookie をブロックしました
    }
trustpanel-tracking-cookies-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 個のクロスサイトトラッキング Cookie を許可しました
    }
trustpanel-tracking-content-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 個のトラッカーをブロックしました
    }
trustpanel-tracking-content-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 個のトラッカーを許可しました
    }
trustpanel-tracking-content-tab-list-header = 次のサイトがあなたを追跡しようとしています:
trustpanel-fingerprinter-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 件のフィンガープリント採取をブロックしました
    }
trustpanel-fingerprinter-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 件のフィンガープリント採取を許可しました
    }
trustpanel-fingerprinter-list-header = 次のサイトがあなたのフィンガープリントを採取しようとしています:
trustpanel-cryptominer-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 件の暗号通貨マイニングをブロックしました
    }
trustpanel-cryptominer-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } は { $count } 件の暗号通貨マイニングを許可しました
    }
trustpanel-cryptominer-tab-list-header = 次のサイトが暗号通貨をマイニングしようとしています:
trustpanel-breachalerts-anonymous-breached-header = このサイトのアカウントをお持ちですか？
trustpanel-breachalerts-anonymous-breached-description = このサイトで過去 12 か月以内にデータ漏洩が発生していたことを { -brand-product-name } が確認しました。影響を受けたかどうかを確認できます。
trustpanel-breachalerts-anonymous-breached-button-dismiss = 閉じる
trustpanel-breachalerts-anonymous-breached-button-check-monitor = 無料スキャンを開始
reduced-protection-infobar-message = <strong>サイトが正しく表示されませんか？</strong> ページを再読み込みすると、トラッキング防止を一時的に弱めます。
reduced-protection-infobar-reload-button = 再読み込み
    .accesskey = R
reduced-protection-infobar-never-show-button = 今後表示しない
    .accesskey = D

### en-US

# This is the initial default title for the browser window.
# It gets updated based on loaded tabs or private browsing state.
browser-main-window-default-title = { -brand-full-name }

##

## Tooltips for images appearing in the address bar

## Prompts users to use the Urlbar when they open a new tab or visit the
## homepage of their default search engine.
## Variables:
##  $engineName (String): The name of the user's default search engine. e.g. "Google" or "DuckDuckGo".

## Local search mode indicator labels in the urlbar

##

## Searchbar context menu

## Page Action Context Menu

## Auto-hide Context Menu

## Search Engine selection buttons (one-offs)

# Search engine one-off buttons with an @alias shortcut/keyword.
# Variables:
#  $engineName (String): The name of the engine.
#  $alias (String): The @alias shortcut/keyword.
search-one-offs-engine-with-alias =
    .tooltiptext = { $engineName } ({ $alias })

## Local search mode one-off buttons
## Variables:
##  $restrict (String): The restriction token corresponding to the search mode.
##    Restriction tokens are special characters users can type in the urlbar to
##    restrict their searches to certain sources (e.g., "*" to search only
##    bookmarks).

## QuickActions are shown in the urlbar as the user types a matching string
## The -cmd- strings are comma separated list of keywords that will match
## the action. English commas should be used, i.e. ,

## Bookmark Panel

# Width of the bookmark panel.
# Should be large enough to fully display the Done and
# Cancel/Remove Bookmark buttons.
bookmark-panel =
    .style = min-width: 23em

## Identity Panel

## Window controls

## Bookmarks toolbar items

## WebRTC Pop-up notifications

## WebRTC window or screen share tab switch warning

## WebSerial "select a port" popup

## URL Bar

## Action text shown in urlbar results, usually appended after the search
## string or the url, like "result value - action text".

## "Last visited" and "bookmarked" explanation strings. For bookmarks and urlbar
## results with last-visited dates like history and top sites, these strings
## explain why the result is shown.

# The sub title of a mdn suggestion in the urlbar.
urlbar-result-mdn-subtitle = { -mdn-brand-name }

# The sub title of a Yelp suggestion in the urlbar.
urlbar-result-yelp-subtitle = { -yelp-brand-name }

## These strings are used for Realtime suggestions in the urlbar.
## Market refers to stocks, indexes, and funds.

## These strings are used for suggestions of important dates in the urlbar.

## Strings used for buttons in the urlbar

## Action text shown in urlbar results, usually appended after the search
## string or the url, like "result value - action text".
## In these actions "Search" is a verb, followed by where the search is performed.

## Used in the context menu in urlbar view.

## Labels shown above groups of urlbar results

## Reader View toolbar buttons

## Picture-in-Picture urlbar button
## Variables:
##   $shortcut (String) - Keyboard shortcut to execute the command.

## Full Screen and Pointer Lock UI

## Bookmarks panels, menus and toolbar

## Variables:
##   $isVisible (boolean): if the specific element (e.g. bookmarks sidebar,
##                         bookmarks toolbar, etc.) is visible or not.

##

## Library Panel items

## Repair text encoding toolbar button

## Customize Toolbar Buttons

## Default filenames used when saving a QR code. The file extension (.png)
## is added automatically.

qrcode-save-filename-base = qrcode
# Variables:
#  $domain (String): The current page's domain used in the suggested filename.
qrcode-save-filename-with-domain-base = qrcode-{ $domain }

##

## EME notification panel

eme-notifications-drm-content-playing-manage-accesskey = M

eme-notifications-drm-content-playing-dismiss-accesskey = D

## Password save/update panel

##

## Variables:
##  $uriHost (String): URI host for which the popup was allowed or blocked.

##

## Since the default position for PiP controls does not change for RTL layout,
## right-to-left languages should use "Left" and "Right" as in the English strings,

##

# Navigator Toolbox

## Drop indicator text for pinned tabs when no tabs are pinned.

## Infobar shown at startup to suggest session-restore

## Infobar shown when the user tries to open a file picker and file pickers are blocked by enterprise policy

## Mozilla data reporting notification (Telemetry, Firefox Health Report, etc)

## Unified extensions (toolbar) button

## Unified extensions button when permission(s) are needed.
## Note that the new line is intentionally part of the tooltip.

## Unified extensions button when some extensions are quarantined.
## Note that the new line is intentionally part of the tooltip.

## Unified extensions button when some extensions are disabled (e.g. through add-ons blocklist).
## Note that the new line is intentionally part of the tooltip.

## Private browsing reset button

## Autorefresh blocker

## Firefox Relay integration

## Add-on Pop-up Notifications

## Pop-up warning

## File-picker crash notification ("FilePickerCrashed.sys.mjs")

# Button used with file-picker-crashed-save-default. Opens the folder in Windows
# Explorer, with the saved file selected and in focus.
#
# The wording here should be consistent with the Windows variant of
# `downloads-cmd-show-menuitem-2` and similar messages.

## Onboarding Finish Setup checklist

## The urlbar trust icon & panel

## Variables
##  $count (String): the number of trackers blocked.

## Reduced Protection Infobar ("ReducedProtectionNotification.sys.mjs")
