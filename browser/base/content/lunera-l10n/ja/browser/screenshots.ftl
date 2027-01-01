# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

screenshot-toolbar-button =
    .label = スクリーンショット
    .tooltiptext = スクリーンショットを撮ります ({ $shortcut })
screenshots-instructions = ページ上をドラッグまたはクリックして範囲を選択します。キャンセルするには ESC キーを押してください。
screenshots-cancel-button = キャンセル
screenshots-save-visible-button = 表示範囲を保存
screenshots-save-page-button = ページ全体を保存
screenshots-notification-link-copied-title = リンクをコピーしました
screenshots-notification-link-copied-details = ショットへのリンクをクリップボードにコピーしました。{ screenshots-meta-key }-V で貼り付けできます。
screenshots-notification-image-copied-title = ショットをコピーしました
screenshots-notification-image-copied-details = ショットをクリップボードにコピーしました。{ screenshots-meta-key }-V で貼り付けできます。
screenshots-too-large-error-title = スクリーンショットが大きすぎるため切り取られました
screenshots-too-large-error-details = 長辺が 32,700 ピクセル未満、または総面積が 124,900,000 ピクセル未満の範囲を選択してください。
screenshots-component-retry-button =
    .title = スクリーンショットを撮り直す
    .aria-label = スクリーンショットを撮り直す
screenshots-component-cancel-button =
    .title =
        { PLATFORM() ->
            [macos] キャンセル (esc)
           *[other] キャンセル (Esc)
        }
    .aria-label = キャンセル
screenshots-component-copy-button-2 = コピー
    .title = コピー ({ $shortcut })
    .aria-label = コピー
screenshots-component-download-button-2 = ダウンロード
    .title = ダウンロード ({ $shortcut })
    .aria-label = ダウンロード
screenshots-overlay-preview-face-label =
    .aria-label = この範囲を選択

### en-US

screenshot-shortcut =
  .key = S

screenshots-meta-key = {
  PLATFORM() ->
    [macos] ⌘
   *[other] Ctrl
}

## The below strings are used to capture keydown events so the strings should
## not be changed unless the keyboard layout in the locale requires it.

screenshots-component-download-key = S
screenshots-component-copy-key = C

##

# This string represents the selection size area
# "×" here represents "by" (i.e 123 by 456)
# Variables:
#   $width (Number) - The width of the selection region in pixels
#   $height (Number) - The height of the selection region in pixels
screenshots-overlay-selection-region-size-3 = { $width } × { $height }
