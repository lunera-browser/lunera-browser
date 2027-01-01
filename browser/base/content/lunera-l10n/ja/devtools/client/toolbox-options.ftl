# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

options-select-default-tools-label = 標準の開発ツール
options-tool-not-supported-label = * 現在のツールボックスの対象では使用できません
options-select-additional-tools-label = アドオンでインストールされた開発ツール
options-select-enabled-toolbox-buttons-label = 利用できるツールボックスのボタン
options-select-dev-tools-theme-label = テーマ
options-context-inspector = インスペクター
options-show-user-agent-styles-label = ブラウザーのスタイルを表示
options-show-user-agent-styles-tooltip =
    .title = 有効にすると、ブラウザーが読み込む既定のスタイルを表示します。
options-show-user-agent-shadow-dom-label = ブラウザーの Shadow DOM を表示
options-show-user-agent-shadow-dom-tooltip =
    .title = 有効にすると、ブラウザーが扱う Shadow DOM 要素を表示します。
options-collapse-attrs-label = DOM 属性を省略表示
options-collapse-attrs-tooltip =
    .title = インスペクターで長い属性を省略表示します
options-show-comments-label = コメントを表示
options-show-comments-tooltip =
    .title = インスペクターにコメントノードを表示します
options-inspector-draggable-properties-label = クリックしてドラッグでサイズ値を編集
options-inspector-draggable-properties-tooltip =
    .title = インスペクターのルールビューで、クリックしてドラッグすることでサイズ値を編集します。
options-inspector-simplified-highlighters-label = prefers-reduced-motion の場合は簡易ハイライターを使用
options-inspector-simplified-highlighters-tooltip =
    .title = prefers-reduced-motion が有効な場合に簡易ハイライターを使用します。点滅を避けるため、ハイライトする要素を塗りつぶさず周囲に線を描きます。
options-inspector-rules-focus-next-on-enter-label = <kbd>Enter</kbd> で次の入力欄へ移動
options-inspector-rules-focus-next-on-enter-tooltip =
    .title = 有効にすると、セレクター、プロパティ名、値の編集中に Enter キーを押すと次の入力欄にフォーカスが移ります。
options-default-color-unit-label = 既定の色の単位
options-default-color-unit-authored = 作成者の指定どおり
options-default-color-unit-hex = 16 進数
options-default-color-unit-name = 色名
options-webconsole-label = ウェブコンソール
options-webconsole-split-console-label = 分割コンソールを有効にする
options-webconsole-split-console-tooltip =
    .title = Escape キーで分割コンソールを開きます
options-styleeditor-label = スタイルエディター
options-stylesheet-autocompletion-label = CSS を自動補完
options-stylesheet-autocompletion-tooltip =
    .title = スタイルエディターで入力中に CSS のプロパティ、値、セレクターを自動補完します
options-screenshot-label = スクリーンショットの動作
options-screenshot-clipboard-only-label = クリップボードにのみ撮影
options-screenshot-clipboard-tooltip2 =
    .title = スクリーンショットを直接クリップボードに保存します
options-screenshot-audio-label = シャッター音を鳴らす
options-screenshot-audio-tooltip =
    .title = スクリーンショット撮影時にシャッター音を鳴らします
options-sourceeditor-label = エディターの設定
options-sourceeditor-detectindentation-tooltip =
    .title = ソースの内容からインデントを推測します
options-sourceeditor-detectindentation-label = インデントを検出
options-sourceeditor-autoclosebrackets-tooltip =
    .title = 閉じ括弧を自動的に挿入します
options-sourceeditor-autoclosebrackets-label = 括弧を自動で閉じる
options-sourceeditor-expandtab-tooltip =
    .title = タブ文字の代わりに空白を使用します
options-sourceeditor-expandtab-label = 空白でインデント
options-sourceeditor-tabsize-label = タブ幅
options-sourceeditor-keybinding-label = キー割り当て
options-sourceeditor-keybinding-default-label = 既定
options-local-mode-label = ローカルモード
options-local-mode-only-work-locally = ローカルモードはローカルでのみ動作し、リモートコンテキストのデバッグ中は無効になります
options-local-mode-behavior = ローカルモードを使うと、外部に依存せずに https URL を通じてローカルファイルを読み込めます。これらの URL は開発ツールを開いているタブからのみ読み込めます。
options-local-mode-domain-label = カスタムドメイン:
options-local-mode-origin-input =
    .placeholder = ローカルマッピングのオリジン
options-local-mode-origin-conflict = このオリジンは既存の別のマッピングと競合しています
options-local-mode-origin-invalid = このオリジンは無効です
options-local-mode-folder-label = ローカルフォルダー:
options-local-mode-choose-folder = 参照…
    .title = このマッピングで提供するローカルフォルダーを選択します
options-local-mode-choose-folder-picker-title = ローカルモードのフォルダーを選択: { $url }
options-local-mode-folder-invalid = このフォルダーは存在しないか、無効です。
options-local-mode-toggle =
    .title = このローカルマッピングを切り替え
options-local-mode-toggle-enable = 有効にする
options-local-mode-toggle-disable = 無効にする
options-local-mode-navigate-to =
    .title = このマッピングの URL に移動
options-local-mode-confirm-deletion = “{ $mappingOrigin }” のマッピングを削除しますか?
options-local-mode-new-mapping = 新しいローカルマッピングを追加
options-context-advanced-settings = 詳細設定
options-disable-http-cache-label = HTTP キャッシュを無効化 (ツールボックスを開いている間)
options-disable-http-cache-tooltip =
    .title = 有効にすると、ツールボックスを開いているすべてのタブで HTTP キャッシュが無効になります。Service Worker には影響しません。
options-disable-javascript-label-2 = JavaScript を無効にする
options-disable-javascript-tooltip =
    .title = 有効にすると、現在のタブで JavaScript が無効になります。タブまたはツールボックスを閉じると、この設定は破棄されます。
options-enable-chrome-label = ブラウザー chrome とアドオンのデバッグツールボックスを有効にする
options-enable-chrome-tooltip =
    .title = 有効にすると、ブラウザーコンテキストで各種開発ツールを使用し (ツール > ウェブ開発者 > ブラウザーツールボックス)、アドオンマネージャーからアドオンをデバッグできます
options-enable-remote-label = リモートデバッグを有効にする
options-enable-remote-tooltip2 =
    .title = 有効にすると、このブラウザーをリモートからデバッグできます
options-enable-f12-label = F12 キーで開発ツールを開閉する
options-enable-f12-tooltip =
    .title = 有効にすると、F12 キーに開発ツールボックスの開閉を割り当てます
options-enable-custom-formatters-label = カスタムフォーマッターを有効にする
options-enable-custom-formatters-tooltip =
    .title = 有効にすると、サイトが DOM オブジェクトのカスタムフォーマッターを定義できるようになります
options-enable-service-workers-http-label = HTTP 経由の Service Worker を有効にする (ツールボックスを開いている間)
options-enable-service-workers-http-tooltip =
    .title = 有効にすると、ツールボックスを開いているすべてのタブで HTTP 経由の Service Worker が有効になります。
options-source-maps-label = ソースマップを有効にする
options-source-maps-tooltip =
    .title = 有効にすると、ツール内でソースがマッピングされます。
options-context-triggers-page-refresh-temporary = (現在のセッションのみ、ページを再読み込みします)
options-context-triggers-page-refresh-persists = (ページを再読み込みします)
options-auto-theme-label = 自動
options-deprecation-notice = 非推奨です。詳細情報…

### en-US

### Localization for Developer Tools options

## Default Developer Tools section

## Inspector section

## "Default Color Unit" options for the Inspector

options-default-color-unit-hsl = HSL(A)
options-default-color-unit-rgb = RGB(A)
options-default-color-unit-hwb = HWB

## Web Console section

## Style Editor section

## Screenshot section

## Editor section

## Local Mode section

## Advanced section

# This is used to add a * marker to the label for the Options Panel tool checkbox for the
# tool which is not supported for the current toolbox target.
# Variables:
#   $toolLabel (String): The name of the tool not being supported
options-tool-not-supported-marker = { $toolLabel } *
