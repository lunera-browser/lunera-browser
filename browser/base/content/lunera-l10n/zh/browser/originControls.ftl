# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

origin-controls-no-access =
    .label = 扩展无法读取和更改数据
origin-controls-quarantined-status =
    .label = 扩展不允许在受限网站上运行
origin-controls-quarantined-allow =
    .label = 允许在受限网站上运行
origin-controls-options =
    .label = 扩展可以读取和更改数据：
origin-controls-option-all-domains =
    .label = 在所有网站上
origin-controls-option-when-clicked =
    .label = 仅在点击时
origin-controls-option-always-on =
    .label = 总是允许在 { $domain } 上运行
origin-controls-state-no-access = 无法读取和更改此网站上的数据
origin-controls-state-quarantined = { -vendor-short-name } 不允许在此网站上运行
origin-controls-state-always-on = 总是可以读取和更改此网站上的数据
origin-controls-state-when-clicked = 读取和更改数据需要授权
origin-controls-state-hover-run-visit-only = 仅在本次访问时运行
origin-controls-state-runnable-hover-open = 打开扩展
origin-controls-state-runnable-hover-run = 运行扩展
origin-controls-state-temporary-access = 可在本次访问中读取和更改数据
origin-controls-toolbar-button =
    .label = { $extensionTitle }
    .tooltiptext = { $extensionTitle }
origin-controls-toolbar-button-permission-needed =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        需要授权
origin-controls-toolbar-button-quarantined =
    .label = { $extensionTitle }
    .tooltiptext =
        { $extensionTitle }
        { -vendor-short-name } 不允许在此网站上运行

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
