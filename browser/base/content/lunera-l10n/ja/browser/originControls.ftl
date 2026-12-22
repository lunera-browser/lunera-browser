# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

origin-controls-no-access =
    .label = この拡張機能はデータの読み取りと変更ができません
origin-controls-quarantined-status =
    .label = この拡張機能は制限されたサイトで許可されていません
origin-controls-quarantined-allow =
    .label = 制限されたサイトで許可
origin-controls-options =
    .label = この拡張機能はデータの読み取りと変更ができます:
origin-controls-option-all-domains =
    .label = すべてのサイト
origin-controls-option-when-clicked =
    .label = クリックした場合のみ
origin-controls-option-always-on =
    .label = { $domain } では常に許可
origin-controls-state-no-access = このサイトのデータの読み取りと変更はできません
origin-controls-state-quarantined = { -vendor-short-name } によりこのサイトでは許可されていません
origin-controls-state-always-on = このサイトのデータを常に読み取り、変更できます
origin-controls-state-when-clicked = データの読み取りと変更には許可が必要です
origin-controls-state-hover-run-visit-only = 今回の訪問のみ実行
origin-controls-state-runnable-hover-open = 拡張機能を開く
origin-controls-state-runnable-hover-run = 拡張機能を実行
origin-controls-state-temporary-access = 今回の訪問ではデータの読み取りと変更ができます
origin-controls-toolbar-button-permission-needed =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        許可が必要です
origin-controls-toolbar-button-quarantined =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        { -vendor-short-name } によりこのサイトでは許可されていません

### en-US

## These strings appear in Origin Controls for Extensions.  Currently,
## they are visible in the context menu for extension toolbar buttons,
## and are used to inform the user how the extension can access their
## data for the current website, and allow them to control it.

## These strings are used to map Origin Controls states to user-friendly
## messages. They currently appear in the unified extensions panel.

## Extension's toolbar button.
## Variables:
##   $extensionTitle (String) - Extension name or title message.

origin-controls-toolbar-button =
    .label = { $extensionTitle }
    .tooltiptext = { $extensionTitle }
