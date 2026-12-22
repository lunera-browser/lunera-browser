# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

screenshot-toolbar-button =
    .label = 截图
    .tooltiptext = 截取屏幕（{ $shortcut }）
screenshots-instructions = 在页面上拖动或点击以选择区域。按 ESC 取消。
screenshots-cancel-button = 取消
screenshots-save-visible-button = 保存可见部分
screenshots-save-page-button = 保存整个页面
screenshots-notification-link-copied-title = 链接已复制
screenshots-notification-link-copied-details = 截图链接已复制到剪贴板。按 { screenshots-meta-key }-V 粘贴。
screenshots-notification-image-copied-title = 截图已复制
screenshots-notification-image-copied-details = 截图已复制到剪贴板。按 { screenshots-meta-key }-V 粘贴。
screenshots-too-large-error-title = 由于截图过大，已被裁剪
screenshots-too-large-error-details = 请尝试选择最长边小于 32,700 像素或总面积小于 124,900,000 像素的区域。
screenshots-component-retry-button =
    .title = 重新截图
    .aria-label = 重新截图
screenshots-component-cancel-button =
    .title =
        { PLATFORM() ->
            [macos] 取消（esc）
           *[other] 取消（Esc）
        }
    .aria-label = 取消
screenshots-component-copy-button-2 = 复制
    .title = 复制（{ $shortcut }）
    .aria-label = 复制
screenshots-component-download-button-2 = 下载
    .title = 下载（{ $shortcut }）
    .aria-label = 下载
screenshots-overlay-preview-face-label =
    .aria-label = 选择此区域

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
