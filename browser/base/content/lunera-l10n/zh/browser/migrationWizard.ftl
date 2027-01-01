# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

migration-wizard-selection-header = 导入浏览器数据
migration-wizard-selection-list = 选择要导入的数据。
migration-wizard-migrator-display-name-file-password-csv = 来自 CSV 文件的密码
migration-wizard-migrator-display-name-file-bookmarks = 来自 HTML 文件的书签
migration-imported-safari-reading-list = 阅读列表（导入）
migration-imported-edge-reading-list = 阅读列表（导入）
migration-no-permissions-message = { -brand-short-name } 无权访问此设备上其他浏览器的配置文件。
migration-no-permissions-instructions = 要继续从其他浏览器导入数据，请授予 { -brand-short-name } 访问其配置文件夹的权限。
migration-no-permissions-instructions-step1 = 选择“继续”
migration-no-permissions-instructions-step2 = 在文件选择器中，前往 <code>{ $permissionsPath }</code>，然后点击“选择”
migration-all-available-data-label = 导入所有可用数据
migration-no-selected-data-label = 未选择要导入的数据
migration-selected-data-label = 导入所选数据
migration-select-all-option-label = 全选
migration-bookmarks-option-label = 书签
migration-favorites-option-label = 收藏夹
migration-passwords-option-label = 保存的密码
migration-history-option-label = 浏览历史记录
migration-extensions-option-label = 扩展
migration-form-autofill-option-label = 表单自动填充数据
migration-payment-methods-option-label = 付款方式
migration-cookies-option-label = Cookie
migration-session-option-label = 窗口和标签页
migration-otherdata-option-label = 其他数据
migration-passwords-from-file-progress-header = 导入密码文件
migration-passwords-from-file-success-header = 密码导入成功
migration-passwords-from-file = 正在检查文件中的密码
migration-passwords-new = 新密码
migration-passwords-updated = 现有密码
migration-passwords-from-file-no-valid-data = 该文件不含任何有效的密码数据。请选择其他文件。
migration-passwords-from-file-picker-title = 导入密码文件
migration-passwords-from-file-csv-filter-title =
    { PLATFORM() ->
        [macos] CSV 文稿
       *[other] CSV 文件
    }
migration-passwords-from-file-tsv-filter-title =
    { PLATFORM() ->
        [macos] TSV 文稿
       *[other] TSV 文件
    }
migration-wizard-progress-success-new-passwords =
    { $newEntries ->
       *[other] 已添加 { $newEntries } 个
    }
migration-wizard-progress-success-updated-passwords =
    { $updatedEntries ->
       *[other] 已更新 { $updatedEntries } 个
    }
migration-bookmarks-from-file-picker-title = 导入书签文件
migration-bookmarks-from-file-progress-header = 正在导入书签
migration-bookmarks-from-file = 书签
migration-bookmarks-from-file-success-header = 书签导入成功
migration-bookmarks-from-file-no-valid-data = 该文件不含任何书签数据。请选择其他文件。
migration-bookmarks-from-file-html-filter-title =
    { PLATFORM() ->
        [macos] HTML 文稿
       *[other] HTML 文件
    }
migration-bookmarks-from-file-json-filter-title = JSON 文件
migration-wizard-progress-success-new-bookmarks =
    { $newEntries ->
       *[other] { $newEntries } 个书签
    }
migration-import-button-label = 导入
migration-choose-to-import-from-file-button-label = 从文件导入
migration-import-from-file-button-label = 选择文件
migration-cancel-button-label = 取消
migration-done-button-label = 完成
migration-continue-button-label = 继续
migration-wizard-import-browser-no-browsers = { -brand-short-name } 找不到任何包含书签、历史记录或密码数据的程序。
migration-wizard-import-browser-no-resources = 出错了。{ -brand-short-name } 在该浏览器配置文件中找不到可导入的数据。
migration-list-bookmark-label = 书签
migration-list-favorites-label = 收藏夹
migration-list-password-label = 密码
migration-list-history-label = 历史记录
migration-list-extensions-label = 扩展
migration-list-autofill-label = 自动填充数据
migration-list-payment-methods-label = 付款方式
migration-wizard-progress-header = 正在导入数据
migration-wizard-progress-done-header = 数据导入成功
migration-wizard-progress-done-with-warnings-header = 数据导入完成
migration-wizard-progress-icon-in-progress =
    .aria-label = 正在导入…
migration-wizard-progress-icon-completed =
    .aria-label = 已完成
migration-safari-password-import-header = 从原浏览器导入密码
migration-safari-password-import-post-sequoia-step1 = 在您的 Mac 上打开<a data-l10n-name="macos-passwords-app">“密码”应用</a>
migration-safari-password-import-post-sequoia-step2 = 在屏幕顶部的菜单栏中，选择“文件” > “将所有密码导出到文件…”
migration-safari-password-import-post-sequoia-step3 = 保存文件
migration-safari-password-import-post-sequoia-step4 = 选择您保存的文件
migration-safari-password-import-steps-header = 要导入原浏览器的密码：
migration-safari-password-import-step1 = 在原浏览器中，打开以浏览器名称命名的菜单，前往“偏好设置” > “密码”
migration-safari-password-import-step2 = 点击 <img data-l10n-name="safari-icon-3dots"/> 按钮，选择“导出所有密码”
migration-safari-password-import-step3 = 保存密码文件
migration-safari-password-import-step4 = 使用下方的“选择文件”选取您保存的密码文件
migration-chrome-windows-password-import-header = 如何从原浏览器导入密码
migration-chrome-windows-password-import-steps-header = 在原浏览器中：
migration-chrome-windows-password-import-step1 = 打开主菜单 <img data-l10n-name="chrome-icon-3dots"/>，前往“密码和自动填充” > 密码管理工具。
migration-chrome-windows-password-import-step2 = 在菜单中选择“设置”。
migration-chrome-windows-password-import-step3 = 选择“下载文件”并将其保存到您的设备。
migration-chrome-windows-password-import-step4 = 返回此处，点击“选择文件”完成导入。
migration-manual-password-import-skip-button = 跳过
migration-manual-password-import-cancel-button = 取消
migration-manual-password-import-select-button = 选择文件
migration-wizard-progress-success-bookmarks =
    { $quantity ->
       *[other] { $quantity } 个书签
    }
migration-wizard-progress-success-favorites =
    { $quantity ->
       *[other] { $quantity } 个收藏
    }
migration-wizard-progress-success-extensions =
    { $quantity ->
       *[other] { $quantity } 个扩展
    }
migration-wizard-progress-partial-success-extensions = { $matched }/{ $quantity } 个扩展
migration-wizard-progress-extensions-support-link = 了解 { -brand-product-name } 如何匹配扩展
migration-wizard-progress-no-matched-extensions = 没有匹配的扩展
migration-wizard-progress-extensions-addons-link = 浏览适用于 { -brand-short-name } 的扩展
migration-wizard-progress-success-passwords =
    { $quantity ->
       *[other] { $quantity } 个密码
    }
migration-wizard-progress-success-history =
    { $maxAgeInDays ->
        [one] 最近一天
       *[other] 最近 { $maxAgeInDays } 天
    }
migration-wizard-progress-success-formdata = 表单历史记录
migration-wizard-progress-success-payment-methods =
    { $quantity ->
       *[other] { $quantity } 种付款方式
    }
migration-wizard-safari-permissions-sub-header = 要导入原浏览器的书签和浏览历史记录：
migration-wizard-safari-instructions-continue = 选择“继续”
migration-wizard-safari-instructions-folder = 在列表中选择该浏览器的文件夹，然后点击“打开”

### en-US

# Shown in the new migration wizard's dropdown selector for choosing the browser
# to import from. This variant is shown when the selected browser doesn't support
# user profiles, and so we only show the browser name.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
migration-wizard-selection-option-without-profile = { $sourceBrowser }

# Shown in the new migration wizard's dropdown selector for choosing the browser
# and user profile to import from. This variant is shown when the selected browser
# supports user profiles.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
#  $profileName (String): the name of the user profile to import from.
migration-wizard-selection-option-with-profile = { $sourceBrowser } — { $profileName }

# Each migrator is expected to include a display name string, and that display
# name string should have a key with "migration-wizard-migrator-display-name-"
# as a prefix followed by the unique identification key for the migrator.

migration-wizard-migrator-display-name-brave = Brave
migration-wizard-migrator-display-name-canary = Chrome Canary
migration-wizard-migrator-display-name-chrome = Chrome
migration-wizard-migrator-display-name-chrome-beta = Chrome Beta
migration-wizard-migrator-display-name-chrome-dev = Chrome Dev
migration-wizard-migrator-display-name-chromium = Chromium
migration-wizard-migrator-display-name-chromium-360se = 360 Secure Browser
migration-wizard-migrator-display-name-chromium-edge = Microsoft Edge
migration-wizard-migrator-display-name-chromium-edge-beta = Microsoft Edge Beta
migration-wizard-migrator-display-name-edge-legacy = Microsoft Edge Legacy
migration-wizard-migrator-display-name-firefox = Firefox

migration-wizard-migrator-display-name-ie = Microsoft Internet Explorer
migration-wizard-migrator-display-name-opera = Opera
migration-wizard-migrator-display-name-opera-gx = Opera GX
migration-wizard-migrator-display-name-safari = Safari
migration-wizard-migrator-display-name-vivaldi = Vivaldi

migration-source-name-ie = Internet Explorer
migration-source-name-edge = Microsoft Edge
migration-source-name-chrome = Google Chrome

## These strings are shown if the selected browser data directory is unreadable.
## In practice, this tends to only occur on Linux when Firefox
## is installed as a Snap.

## These strings will be displayed based on how many resources are selected to import

##

## These strings will be used to create a dynamic list of items that can be
## imported. The list will be created using Intl.ListFormat(), so it will
## follow each locale's rules, and the first item will be capitalized by code.
## When applicable, the resources should be in their plural form.
## For example, a possible list could be "Bookmarks, passwords and autofill data".

##

## These instructions only appear and are applicable on versions of macOS before
## Sequoia (macOS 15). They can be removed once importing on pre-Sequoia macOS
## is no longer supported.

##

## The import process identifies extensions installed in other supported
## browsers and installs the corresponding (matching) extensions compatible
## with Firefox, if available.

##

migration-wizard-migrator-display-name-chromium-edge-dev = Microsoft Edge Dev
migration-wizard-migrator-display-name-chromium-edge-canary = Microsoft Edge Canary
migration-wizard-migrator-display-name-helium = Helium
migration-wizard-migrator-display-name-yandex = Yandex Browser
migration-wizard-migrator-display-name-thorium = Thorium
migration-wizard-migrator-display-name-supermium = Supermium
migration-wizard-migrator-display-name-comet = Comet
migration-wizard-migrator-display-name-arc = Arc
migration-wizard-migrator-display-name-dia = Dia
migration-wizard-migrator-display-name-phi = Phi
migration-wizard-migrator-display-name-opera-air = Opera Air
migration-wizard-migrator-display-name-brave-beta = Brave Beta
migration-wizard-migrator-display-name-brave-nightly = Brave Nightly
migration-wizard-migrator-display-name-whale = Naver Whale
migration-wizard-migrator-display-name-coccoc = Cốc Cốc
migration-wizard-migrator-display-name-avg-secure = AVG Secure Browser
migration-wizard-migrator-display-name-ccleaner = CCleaner Browser
migration-wizard-migrator-display-name-slimjet = Slimjet
migration-wizard-migrator-display-name-iridium = Iridium
migration-wizard-migrator-display-name-avast-secure = Avast Secure Browser
migration-wizard-migrator-display-name-cent = Cent Browser
migration-wizard-migrator-display-name-mozilla-firefox = Firefox
migration-wizard-migrator-display-name-zen = Zen Browser
migration-wizard-migrator-display-name-librewolf = LibreWolf
migration-wizard-migrator-display-name-waterfox = Waterfox
migration-wizard-migrator-display-name-floorp = Floorp
