# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

addons-page-title = アドオンマネージャー
search-header =
    .placeholder = addons.mozilla.org を検索
    .searchbuttonlabel = 検索
list-empty-get-extensions-message = <a data-l10n-name="get-extensions">{ $domain }</a> で拡張機能とテーマを入手できます
list-empty-get-dictionaries-message = <a data-l10n-name="get-extensions">{ $domain }</a> で辞書を入手できます
list-empty-get-language-packs-message = <a data-l10n-name="get-extensions">{ $domain }</a> で言語パックを入手できます
list-empty-installed =
    .value = この種類のアドオンはインストールされていません
list-empty-available-updates =
    .value = 更新は見つかりませんでした
list-empty-recent-updates =
    .value = 最近更新されたアドオンはありません
list-empty-find-updates =
    .label = 更新を確認
list-empty-button =
    .label = アドオンの詳細
help-button = アドオンのサポート
sidebar-help-button-title =
    .title = アドオンのサポート
addons-settings-button = { -brand-short-name } の設定
sidebar-settings-button-title =
    .title = { -brand-short-name } の設定
show-unsigned-extensions-button =
    .label = 一部の拡張機能を検証できませんでした
show-all-extensions-button =
    .label = すべての拡張機能を表示
detail-version =
    .label = バージョン
detail-last-updated =
    .label = 最終更新日
addon-detail-description-expand = もっと見る
addon-detail-description-collapse = 一部を表示
detail-contributions-description = このアドオンの開発者は、開発を継続するための少額の寄付を呼びかけています。
detail-contributions-button = 寄付する
    .title = このアドオンの開発に寄付する
    .accesskey = C
detail-update-type =
    .value = 自動更新
detail-update-default =
    .label = 既定
    .tooltiptext = 既定の設定が自動の場合のみ、更新を自動でインストールします
detail-update-automatic =
    .label = オン
    .tooltiptext = 更新を自動でインストールします
detail-update-manual =
    .label = オフ
    .tooltiptext = 更新を自動でインストールしません
detail-private-browsing-label = シークレットウィンドウでの実行
detail-private-disallowed-label = シークレットウィンドウでは使用不可
detail-private-disallowed-description2 = この拡張機能はシークレットモードでは動作しません。<a data-l10n-name="learn-more">詳細</a>
detail-private-required-label = シークレットウィンドウへのアクセスが必要
detail-private-required-description2 = この拡張機能は、シークレットモードでのオンライン上の行動にアクセスできます。<a data-l10n-name="learn-more">詳細</a>
detail-private-browsing-on =
    .label = 許可する
    .tooltiptext = シークレットモードで有効にします
detail-private-browsing-off =
    .label = 許可しない
    .tooltiptext = シークレットモードで無効にします
detail-home =
    .label = ホームページ
detail-home-value =
    .value = { detail-home.label }
detail-repository =
    .label = アドオンのプロフィール
detail-repository-value =
    .value = { detail-repository.label }
detail-check-for-updates =
    .label = 更新を確認
    .accesskey = U
    .tooltiptext = このアドオンの更新を確認します
detail-show-preferences =
    .label =
        { PLATFORM() ->
            [windows] 設定
           *[other] 設定
        }
    .accesskey =
        { PLATFORM() ->
            [windows] O
           *[other] P
        }
    .tooltiptext =
        { PLATFORM() ->
            [windows] このアドオンの設定を変更します
           *[other] このアドオンの設定を変更します
        }
detail-rating =
    .value = 評価
addon-restart-now =
    .label = 今すぐ再起動
disabled-unsigned-heading =
    .value = 一部のアドオンが無効になりました
disabled-unsigned-description =
    次のアドオンは { -brand-short-name } での使用が検証されていません。
    <label data-l10n-name="find-addons">代わりのアドオンを探す</label>か、開発者に検証を受けるよう依頼してください。
disabled-unsigned-learn-more = 安全なオンライン利用を支える取り組みの詳細。
disabled-unsigned-devinfo =
    アドオンの検証を希望する開発者は、
    <label data-l10n-name="learn-more">マニュアル</label>をご覧ください。
plugin-deprecation-description = 見当たらないものがありますか? 一部のプラグインは { -brand-short-name } で対応しなくなりました。<label data-l10n-name="learn-more">詳細。</label>
legacy-warning-show-legacy = 旧式の拡張機能を表示
legacy-extensions =
    .value = 旧式の拡張機能
legacy-extensions-description = これらの拡張機能は現在の { -brand-short-name } の基準を満たしていないため、無効になっています。<label data-l10n-name="legacy-learn-more">アドオンの変更点の詳細</label>
private-browsing-description2 =
    { -brand-short-name } では、シークレットモードでの拡張機能の扱いが変わります。新しく
    { -brand-short-name } に追加した拡張機能は、既定ではシークレットウィンドウで動作しません。設定で許可しない限り、
    拡張機能はシークレットモードでは動作せず、そこでのオンライン上の行動にも
    アクセスできません。この変更は、シークレットモードのプライバシーを守るためのものです。
    <label data-l10n-name="private-browsing-learn-more">拡張機能の設定の管理方法</label>
aboutaddons-sidebar =
    .heading = アドオン
addon-category-discover = おすすめ
addon-category-discover-title =
    .title = おすすめ
addon-category-extension = 拡張機能
addon-category-extension-title =
    .title = 拡張機能
addon-category-theme = テーマ
addon-category-theme-title =
    .title = テーマ
addon-category-plugin = プラグイン
addon-category-plugin-title =
    .title = プラグイン
addon-category-dictionary = 辞書
addon-category-dictionary-title =
    .title = 辞書
addon-category-locale = 言語
addon-category-locale-title =
    .title = 言語
addon-category-available-updates = 利用可能な更新
addon-category-available-updates-title =
    .title = 利用可能な更新
addon-category-recent-updates = 最近の更新
addon-category-recent-updates-title =
    .title = 最近の更新
addon-category-sitepermission = サイトの権限
addon-category-sitepermission-title =
    .title = サイトの権限
addon-sitepermission-host = { $host } のサイト権限
extensions-warning-safe-mode3 =
    .message = トラブルシューティングモードにより、すべてのアドオンが無効になっています。
extensions-warning-check-compatibility2 =
    .message = アドオンの互換性の確認が無効になっています。互換性のないアドオンが含まれている可能性があります。
extensions-warning-check-compatibility-button = 有効にする
    .title = アドオンの互換性の確認を有効にする
extensions-warning-update-security2 =
    .message = アドオン更新時の安全確認が無効になっています。更新によって危険にさらされる可能性があります。
extensions-warning-update-security-button = 有効にする
    .title = アドオン更新時の安全確認を有効にする
extensions-warning-imported-addons2 =
    .message = { -brand-short-name } にインポートした拡張機能のインストールを完了してください。
extensions-warning-imported-addons-button = 拡張機能をインストール
addon-updates-check-for-updates = 更新を確認
    .accesskey = C
addon-updates-view-updates = 最近の更新を表示
    .accesskey = V
addon-updates-update-addons-automatically = アドオンを自動的に更新
    .accesskey = A
addon-updates-reset-updates-to-automatic = すべてのアドオンを自動更新に戻す
    .accesskey = R
addon-updates-reset-updates-to-manual = すべてのアドオンを手動更新に戻す
    .accesskey = R
addon-updates-updating = アドオンを更新しています
addon-updates-installed = アドオンを更新しました。
addon-updates-none-found = 更新は見つかりませんでした
addon-updates-manual-updates-found = 利用可能な更新を表示
addon-install-from-file = ファイルからアドオンをインストール…
    .accesskey = I
addon-install-or-update-from-file = ファイルからアドオンをインストールまたは更新…
    .accesskey = I
addon-install-from-file-dialog-title = インストールするアドオンを選択
addon-install-from-file-filter-name = アドオン
addon-open-about-debugging = アドオンをデバッグ
    .accesskey = b
addon-manage-extensions-shortcuts = 拡張機能のショートカットキーを管理
    .accesskey = S
shortcuts-no-addons = 有効な拡張機能はありません。
shortcuts-no-commands = 次の拡張機能にはショートカットキーがありません:
shortcuts-input =
    .placeholder = ショートカットキーを入力
shortcuts-remove-button =
    .aria-label = ショートカットキーを削除
shortcuts-browserAction2 = ツールバーボタンを実行
shortcuts-pageAction = ページアクションを実行
shortcuts-sidebarAction = サイドバーの表示を切り替え
shortcuts-modifier-mac = Ctrl、Alt、⌘ のいずれかを含めてください
shortcuts-modifier-other = Ctrl または Alt を含めてください
shortcuts-invalid = 無効な組み合わせです
shortcuts-letter = 文字を入力してください
shortcuts-system = { -brand-short-name } のショートカットキーは上書きできません
shortcuts-duplicate = ショートカットキーが重複しています
shortcuts-duplicate-warning-message2 =
    .message = { $shortcut } が複数のショートカットに割り当てられています。重複すると予期しない動作の原因になることがあります。
shortcuts-exists = { $addon } が使用しています
shortcuts-card-expand-button =
    { $numberToShow ->
       *[other] ほか { $numberToShow } 件を表示
    }
shortcuts-card-collapse-button = 一部を表示
header-back-button =
    .title = 戻る
discopane-intro3 =
    拡張機能とテーマで { -brand-product-name } をカスタマイズできます。プライバシーの強化、
    作業効率の向上、メディア機能の改善、{ -brand-product-name } の外観の変更など、
    さまざまなことができます。これらの小さなソフトウェアの多くは第三者が開発しています。ここでは、
    優れた安全性、性能、機能を備えたものとして { -brand-short-name } が<a data-l10n-name="learn-more-trigger">おすすめする</a>
    アドオンを紹介します。
discopane-notice-recommendations2 =
    .message =
        おすすめの一部はあなた向けに選ばれています。インストール済みのほかの拡張機能、
        プロファイルの設定、利用統計に基づいています。
discopane-notice-learn-more = 詳細
colorway-removal-notice-message =
    .heading = カラーテーマは削除されました。
    .message =
        { -brand-product-name } のカラーテーマコレクションが更新されました。古いバージョンは
        「保存済みテーマ」の一覧から削除されました。新しいバージョンは
        アドオンサイトで入手できます。
colorway-removal-notice-learn-more = 詳細
colorway-removal-notice-button = 最新のカラーテーマを入手
forced-colors-theme-notice =
    .message = Windows のコントラスト設定が { -brand-short-name } のテーマより優先されています。{ -brand-short-name } でテーマを使用するには、この設定をオフにしてください。
privacy-policy = プライバシーポリシー
created-by-author = 作者: <a data-l10n-name="author">{ $author }</a>
user-count = ユーザー数: { $dailyUsers }
install-extension-button = { -brand-product-name } へ追加
install-theme-button = テーマをインストール
manage-addon-button = 管理
find-more-addons = ほかのアドオンを探す
find-more-themes = ほかのテーマを探す
addon-options-button =
    .aria-label = その他のオプション
report-addon-button = 報告
remove-addon-button = 削除
remove-addon-disabled-button = 削除できません <a data-l10n-name="link">理由</a>
disable-addon-button = 無効にする
enable-addon-button = 有効にする
extension-enable-addon-button-label =
    .aria-label = 有効にする
preferences-addon-button =
    { PLATFORM() ->
        [windows] 設定
       *[other] 設定
    }
details-addon-button = 詳細
release-notes-addon-button = リリースノート
permissions-addon-button = 権限
extension-enabled-heading = 有効
extension-disabled-heading = 無効
theme-enabled-heading = 有効
theme-disabled-heading2 = 保存済みテーマ
plugin-enabled-heading = 有効
plugin-disabled-heading = 無効
dictionary-enabled-heading = 有効
dictionary-disabled-heading = 無効
locale-enabled-heading = 有効
locale-disabled-heading = 無効
sitepermission-enabled-heading = 有効
sitepermission-disabled-heading = 無効
always-activate-button = 常に有効化
never-activate-button = 有効化しない
addon-detail-author-label = 作者
addon-detail-version-label = バージョン
addon-detail-last-updated-label = 最終更新日
addon-detail-homepage-label = ホームページ
addon-detail-rating-label = 評価
install-postponed-message2 =
    .message = この拡張機能は { -brand-short-name } の再起動時に更新されます。
install-postponed-button = 今すぐ更新
addon-name-disabled = { $name } (無効)
addon-detail-reviews-link =
    { $numberOfReviews ->
       *[other] { $numberOfReviews } 件のレビュー
    }
pending-uninstall-description2 =
    .message = { $addon } を削除しました。
pending-uninstall-undo-button = 元に戻す
addon-detail-updates-label = 自動更新を許可
addon-detail-updates-radio-default = 既定
addon-detail-updates-radio-on = オン
addon-detail-updates-radio-off = オフ
addon-detail-update-check-label = 更新を確認
install-update-button = 更新
addon-detail-group-label-updates =
    .aria-label = { addon-detail-updates-label }
addon-badge-private-browsing-allowed3 =
    .title = シークレットウィンドウで許可
addon-detail-private-browsing-help = 許可すると、この拡張機能はシークレットモードでのオンライン上の行動にアクセスできます。<a data-l10n-name="learn-more">詳細</a>
addon-detail-private-browsing-allow = 許可する
addon-detail-private-browsing-disallow = 許可しない
addon-detail-group-label-private-browsing =
    .aria-label = { detail-private-browsing-label }
addon-detail-quarantined-domains-label = 制限のあるサイトでの実行
addon-detail-quarantined-domains-help = 許可すると、この拡張機能は { -vendor-short-name } が制限しているサイトにアクセスできます。この拡張機能を信頼する場合のみ許可してください。
addon-detail-quarantined-domains-allow = 許可する
addon-detail-quarantined-domains-disallow = 許可しない
addon-detail-group-label-quarantined-domains =
    .aria-label = { addon-detail-quarantined-domains-label }
addon-badge-recommended4 =
    .title = { -brand-short-name } は、安全性と性能の基準を満たす拡張機能のみをおすすめします
addon-badge-line4 =
    .title = Mozilla が作成した公式拡張機能です。安全性と性能の基準を満たしています
addon-badge-verified4 =
    .title = この拡張機能は、安全性と性能の基準を満たすことが審査されています
available-updates-heading = 利用可能な更新
recent-updates-heading = 最近の更新
release-notes-loading = 読み込んでいます…
release-notes-error = リリースノートの読み込み中にエラーが発生しました。
addon-permissions-heading = 権限
addon-permissions-empty2 = この拡張機能は権限を必要としません。
addon-permissions-required-label = 必須:
addon-permissions-optional-label = 任意:
addon-permissions-learnmore = 権限の詳細
addon-permissions-managed-by-policy = 一部の権限は所属組織によって管理されています。
recommended-extensions-heading = おすすめの拡張機能
recommended-themes-heading = おすすめのテーマ
addon-sitepermissions-required = <span data-l10n-name="hostname">{ $hostname }</span> に次の機能を許可します:
recommended-theme-1 = 自分らしいテーマを作りませんか? <a data-l10n-name="link">オリジナルのテーマを作成できます。</a>
extension-heading = 拡張機能の管理
theme-heading = テーマの管理
plugin-heading = プラグインの管理
dictionary-heading = 辞書の管理
locale-heading = 言語の管理
updates-heading = 更新の管理
sitepermission-heading = サイトの権限の管理
discover-heading = { -brand-short-name } を自分好みに
shortcuts-heading = 拡張機能のショートカットキーの管理
default-heading-search-label = ほかのアドオンを探す
addons-heading-search-input =
    .placeholder = addons.mozilla.org を検索
addons-heading-search-button =
    .title = addons.mozilla.org を検索
    .aria-label = addons.mozilla.org を検索
addon-page-options-button =
    .title = すべてのアドオン用ツール
details-notification-incompatible2 =
    .message = { $name } は { -brand-short-name } { $version } と互換性がありません。
details-notification-unsigned-and-disabled2 =
    .message = { $name } は { -brand-short-name } での使用を検証できなかったため、無効になりました。
details-notification-unsigned2 =
    .message = { $name } は { -brand-short-name } での使用を検証できませんでした。注意して使用してください。
details-notification-hard-blocked-extension =
    .message = この拡張機能は Mozilla のポリシーに違反しているためブロックされ、無効になりました。
details-notification-hard-blocked-other =
    .message = このアドオンは Mozilla のポリシーに違反しているためブロックされ、無効になりました。
details-notification-blocked-link2 = 詳細を表示
details-notification-soft-blocked-extension-disabled2 =
    .message = この拡張機能は制限対象のため無効になりました。有効にできますが、危険を伴う可能性があります。
details-notification-soft-blocked-extension-enabled2 =
    .message = この拡張機能は制限対象です。使用には危険を伴う可能性があります。
details-notification-soft-blocked-other-disabled2 =
    .message = このアドオンは制限対象のため無効になりました。有効にできますが、危険を伴う可能性があります。
details-notification-soft-blocked-other-enabled2 =
    .message = このアドオンは制限対象です。使用には危険を伴う可能性があります。
details-notification-softblocked-link2 = 詳細を表示
details-notification-gmp-pending2 =
    .message = { $name } はまもなくインストールされます。
plugins-gmp-license-info = ライセンス情報
plugins-gmp-privacy-info = プライバシー情報
plugins-openh264-name = Cisco Systems, Inc. 提供の OpenH264 ビデオコーデック
plugins-openh264-description = このプラグインは、WebRTC の仕様に準拠し、H.264 ビデオコーデックを必要とする端末との WebRTC 通話を可能にするために、Mozilla によって自動的にインストールされます。コーデックのソースコードの閲覧と実装の詳細については https://www.openh264.org/ をご覧ください。
plugins-widevine-name = Google Inc. 提供の Widevine Content Decryption Module
plugins-widevine-description = このプラグインは、Encrypted Media Extensions の仕様に準拠した暗号化メディアの再生を可能にします。暗号化メディアは通常、有料メディアコンテンツのコピーを防ぐためにサイトで使用されます。Encrypted Media Extensions の詳細については https://www.w3.org/TR/encrypted-media/ をご覧ください。
addon-permissions-data-collection-heading = データ収集
addon-permissions-data-collection-empty = 開発者によると、この拡張機能はデータ収集を必要としません。
addon-data-collection-provided = 拡張機能の開発者が提供した情報
addon-data-collection-learnmore = データ収集の詳細
permissions-data-addon-button = 権限とデータ
mlmodel-extension-label = 拡張機能 { $extensionName } が使用
mlmodel-about-inference = { -brand-short-name } が about:inference で使用します
mlmodel-link-preview = { -brand-short-name } がリンクのプレビュー時に要点を生成するために使用します
mlmodel-pdfjs = { -brand-short-name } が PDF に追加した画像の代替テキストを作成するために使用します
mlmodel-smart-tab-topic-engine = { -brand-short-name } がフォルダー名を提案するために使用します
mlmodel-smart-tab-embedding-engine = { -brand-short-name } がフォルダーに追加するタブを提案するために使用します
mlmodel-formfill-engine = { -brand-short-name } が住所フォームの入力を支援するために使用します
addon-category-mlmodel = 端末上の AI
addon-category-mlmodel-title =
    .title = 端末上の AI
mlmodel-heading = 端末上の AI モデルの管理
mlmodel-description = { -brand-short-name } の一部の機能と拡張機能は、端末上で動作する AI モデルを利用しています。この方式はプライバシーを保護し、多くの場合、動作も速くなります。<a data-l10n-name="learn-more">詳細</a>
mlmodel-remove-addon-button =
    .aria-label = 削除
mlmodel-addon-detail-totalsize-label = ファイルサイズ
mlmodel-addon-detail-last-used-label = 最終使用日
mlmodel-addon-detail-used-by-label = 使用元
mlmodel-addon-detail-model-card = モデルカード
mlmodel-addon-detail-model-card-link-label = Hugging Face で表示

### en-US

## Variables
##   $domain - Domain name where add-ons are available (e.g. addons.mozilla.org)

##

## These are global warnings

## Strings connected to add-on updates

# This menu item is a checkbox that toggles the default global behavior for
# add-on update checking.

## Specific add-ons can have custom update checking behaviors ("Manually",
## "Automatically", "Use default global behavior"). These menu items reset the
## update checking behavior for all add-ons to the default global behavior
## (which itself is either "Automatically" or "Manually", controlled by the
## extensions-updates-update-addons-automatically.label menu item).

## Status messages displayed when updating add-ons

## Add-on install/debug strings for page options menu

## Extension shortcut management

## Recommended add-ons page

## Add-on actions

## Pending uninstall message bar

## "sites with restrictions" (internally called "quarantined") are special domains
## where add-ons are normally blocked for security reasons.

## This is the tooltip text for the recommended badges for an extension in about:addons. The
## badge is a small icon displayed next to an extension when it is recommended on AMO.

##

## Page headings

## Detail notifications
## Variables:
##   $name (string) - Name of the add-on.

## Gecko Media Plugins (GMPs)

## Headings for the Permissions tab in `about:addons` when the data collection
## feature is enabled.

## Mapping Engine IDs from AI models to how that feature represented by the engine Id is described in the used by section in local model management
