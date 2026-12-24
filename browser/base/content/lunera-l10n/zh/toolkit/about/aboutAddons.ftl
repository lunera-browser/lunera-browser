# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

addons-page-title = 附加组件管理器
search-header =
    .placeholder = 搜索 addons.mozilla.org
    .searchbuttonlabel = 搜索
list-empty-get-extensions-message = 到 <a data-l10n-name="get-extensions">{ $domain }</a> 获取扩展和主题
list-empty-get-dictionaries-message = 到 <a data-l10n-name="get-extensions">{ $domain }</a> 获取词典
list-empty-get-language-packs-message = 到 <a data-l10n-name="get-extensions">{ $domain }</a> 获取语言包
list-empty-installed =
    .value = 您尚未安装此类附加组件
list-empty-available-updates =
    .value = 未找到更新
list-empty-recent-updates =
    .value = 您最近未更新过任何附加组件
list-empty-find-updates =
    .label = 检查更新
list-empty-button =
    .label = 详细了解附加组件
help-button = 附加组件支持
sidebar-help-button-title =
    .title = 附加组件支持
addons-settings-button = { -brand-short-name } 设置
sidebar-settings-button-title =
    .title = { -brand-short-name } 设置
show-unsigned-extensions-button =
    .label = 部分扩展无法验证
show-all-extensions-button =
    .label = 显示所有扩展
detail-version =
    .label = 版本
detail-last-updated =
    .label = 上次更新
addon-detail-description-expand = 展开
addon-detail-description-collapse = 收起
detail-contributions-description = 此附加组件的开发者希望您通过小额捐助支持其持续开发。
detail-contributions-button = 捐助
    .title = 为此附加组件的开发提供捐助
    .accesskey = C
detail-update-type =
    .value = 自动更新
detail-update-default =
    .label = 默认
    .tooltiptext = 仅当默认设置如此时自动安装更新
detail-update-automatic =
    .label = 开
    .tooltiptext = 自动安装更新
detail-update-manual =
    .label = 关
    .tooltiptext = 不自动安装更新
detail-private-browsing-label = 在隐私窗口中运行
detail-private-disallowed-label = 不允许在隐私窗口中运行
detail-private-disallowed-description2 = 此扩展不会在隐私模式下运行。<a data-l10n-name="learn-more">详细了解</a>
detail-private-required-label = 需要访问隐私窗口
detail-private-required-description2 = 此扩展可在隐私模式下访问您的在线活动。<a data-l10n-name="learn-more">详细了解</a>
detail-private-browsing-on =
    .label = 允许
    .tooltiptext = 在隐私模式下启用
detail-private-browsing-off =
    .label = 不允许
    .tooltiptext = 在隐私模式下停用
detail-home =
    .label = 主页
detail-home-value =
    .value = { detail-home.label }
detail-repository =
    .label = 附加组件详情页
detail-repository-value =
    .value = { detail-repository.label }
detail-check-for-updates =
    .label = 检查更新
    .accesskey = U
    .tooltiptext = 检查此附加组件的更新
detail-show-preferences =
    .label =
        { PLATFORM() ->
            [windows] 选项
           *[other] 首选项
        }
    .accesskey =
        { PLATFORM() ->
            [windows] O
           *[other] P
        }
    .tooltiptext =
        { PLATFORM() ->
            [windows] 更改此附加组件的选项
           *[other] 更改此附加组件的首选项
        }
detail-rating =
    .value = 评分
addon-restart-now =
    .label = 立即重启
disabled-unsigned-heading =
    .value = 部分附加组件已被停用
disabled-unsigned-description =
    下列附加组件未经验证，无法在 { -brand-short-name } 中使用。您可以
    <label data-l10n-name="find-addons">寻找替代品</label>，或请开发者进行验证。
disabled-unsigned-learn-more = 详细了解我们为保护您的在线安全所做的努力。
disabled-unsigned-devinfo =
    想让附加组件通过验证的开发者，请继续阅读我们的
    <label data-l10n-name="learn-more">手册</label>。
plugin-deprecation-description = 少了点什么？{ -brand-short-name } 已不再支持某些插件。<label data-l10n-name="learn-more">详细了解。</label>
legacy-warning-show-legacy = 显示旧版扩展
legacy-extensions =
    .value = 旧版扩展
legacy-extensions-description = 这些扩展不符合 { -brand-short-name } 的现行标准，因此已被停用。<label data-l10n-name="legacy-learn-more">了解附加组件的变化</label>
private-browsing-description2 =
    { -brand-short-name } 正在改变扩展在隐私模式下的工作方式。您新添加到
    { -brand-short-name } 的扩展默认不会在隐私窗口中运行。除非您在设置中允许，
    否则扩展在隐私模式下不会工作，也无法访问您在其中的在线活动。
    我们做出此更改是为了让您的隐私浏览保持私密。
    <label data-l10n-name="private-browsing-learn-more">了解如何管理扩展设置</label>
aboutaddons-sidebar =
    .heading = 附加组件
addon-category-discover = 推荐
addon-category-discover-title =
    .title = 推荐
addon-category-extension = 扩展
addon-category-extension-title =
    .title = 扩展
addon-category-theme = 主题
addon-category-theme-title =
    .title = 主题
addon-category-plugin = 插件
addon-category-plugin-title =
    .title = 插件
addon-category-dictionary = 词典
addon-category-dictionary-title =
    .title = 词典
addon-category-locale = 语言
addon-category-locale-title =
    .title = 语言
addon-category-available-updates = 可用更新
addon-category-available-updates-title =
    .title = 可用更新
addon-category-recent-updates = 最近更新
addon-category-recent-updates-title =
    .title = 最近更新
addon-category-sitepermission = 网站权限
addon-category-sitepermission-title =
    .title = 网站权限
addon-sitepermission-host = { $host } 的网站权限
extensions-warning-safe-mode3 =
    .message = 排障模式已停用所有附加组件。
extensions-warning-check-compatibility2 =
    .message = 附加组件兼容性检查已停用。您可能装有不兼容的附加组件。
extensions-warning-check-compatibility-button = 启用
    .title = 启用附加组件兼容性检查
extensions-warning-update-security2 =
    .message = 附加组件更新安全检查已停用。更新可能危及您的安全。
extensions-warning-update-security-button = 启用
    .title = 启用附加组件更新安全检查
extensions-warning-imported-addons2 =
    .message = 请完成导入到 { -brand-short-name } 的扩展的安装。
extensions-warning-imported-addons-button = 安装扩展
addon-updates-check-for-updates = 检查更新
    .accesskey = C
addon-updates-view-updates = 查看最近更新
    .accesskey = V
addon-updates-update-addons-automatically = 自动更新附加组件
    .accesskey = A
addon-updates-reset-updates-to-automatic = 将所有附加组件重设为自动更新
    .accesskey = R
addon-updates-reset-updates-to-manual = 将所有附加组件重设为手动更新
    .accesskey = R
addon-updates-updating = 正在更新附加组件
addon-updates-installed = 您的附加组件已更新。
addon-updates-none-found = 未找到更新
addon-updates-manual-updates-found = 查看可用更新
addon-install-from-file = 从文件安装附加组件…
    .accesskey = I
addon-install-or-update-from-file = 从文件安装或更新附加组件…
    .accesskey = I
addon-install-from-file-dialog-title = 选择要安装的附加组件
addon-install-from-file-filter-name = 附加组件
addon-open-about-debugging = 调试附加组件
    .accesskey = b
addon-manage-extensions-shortcuts = 管理扩展快捷键
    .accesskey = S
shortcuts-no-addons = 您没有启用任何扩展。
shortcuts-no-commands = 下列扩展没有快捷键：
shortcuts-input =
    .placeholder = 输入快捷键
shortcuts-remove-button =
    .aria-label = 移除快捷键
shortcuts-browserAction2 = 激活工具栏按钮
shortcuts-pageAction = 激活页面操作
shortcuts-sidebarAction = 开关侧栏
shortcuts-modifier-mac = 须包含 Ctrl、Alt 或 ⌘
shortcuts-modifier-other = 须包含 Ctrl 或 Alt
shortcuts-invalid = 组合无效
shortcuts-letter = 请输入一个字母
shortcuts-system = 无法覆盖 { -brand-short-name } 的快捷键
shortcuts-duplicate = 快捷键重复
shortcuts-duplicate-warning-message2 =
    .message = { $shortcut } 被多处用作快捷键。重复的快捷键可能导致意外行为。
shortcuts-exists = 已被 { $addon } 使用
shortcuts-card-expand-button =
    { $numberToShow ->
       *[other] 再显示 { $numberToShow } 项
    }
shortcuts-card-collapse-button = 收起
header-back-button =
    .title = 返回
discopane-intro3 =
    扩展和主题可让您自定义 { -brand-product-name }。它们能保护隐私、
    提升效率、改善媒体体验、改变 { -brand-product-name } 的外观，
    还能做更多事情。这些小型软件通常由第三方开发。以下是
    { -brand-short-name } <a data-l10n-name="learn-more-trigger">推荐</a>的精选，
    它们在安全、性能和功能方面表现出色。
discopane-notice-recommendations2 =
    .message =
        部分推荐是个性化的，基于您已安装的其他扩展、
        配置文件首选项和使用情况统计。
discopane-notice-learn-more = 详细了解
colorway-removal-notice-message =
    .heading = 您的配色主题已被移除。
    .message =
        { -brand-product-name } 更新了配色主题系列。我们已从您的“已保存的主题”
        列表中移除旧版本。请到附加组件网站获取新版本。
colorway-removal-notice-learn-more = 详细了解
colorway-removal-notice-button = 获取更新的配色主题
forced-colors-theme-notice =
    .message = 您的 Windows 对比度设置正在覆盖 { -brand-short-name } 主题。关闭这些设置即可在 { -brand-short-name } 中使用主题。
privacy-policy = 隐私政策
created-by-author = 作者：<a data-l10n-name="author">{ $author }</a>
user-count = 用户数：{ $dailyUsers }
install-extension-button = 添加到 { -brand-product-name }
install-theme-button = 安装主题
manage-addon-button = 管理
find-more-addons = 寻找更多附加组件
find-more-themes = 寻找更多主题
addon-options-button =
    .aria-label = 更多选项
report-addon-button = 举报
remove-addon-button = 移除
remove-addon-disabled-button = 无法移除 <a data-l10n-name="link">为什么？</a>
disable-addon-button = 停用
enable-addon-button = 启用
extension-enable-addon-button-label =
    .aria-label = 启用
preferences-addon-button =
    { PLATFORM() ->
        [windows] 选项
       *[other] 首选项
    }
details-addon-button = 详情
release-notes-addon-button = 版本说明
permissions-addon-button = 权限
extension-enabled-heading = 已启用
extension-disabled-heading = 已停用
theme-enabled-heading = 已启用
theme-disabled-heading2 = 已保存的主题
plugin-enabled-heading = 已启用
plugin-disabled-heading = 已停用
dictionary-enabled-heading = 已启用
dictionary-disabled-heading = 已停用
locale-enabled-heading = 已启用
locale-disabled-heading = 已停用
sitepermission-enabled-heading = 已启用
sitepermission-disabled-heading = 已停用
always-activate-button = 总是激活
never-activate-button = 永不激活
addon-detail-author-label = 作者
addon-detail-version-label = 版本
addon-detail-last-updated-label = 上次更新
addon-detail-homepage-label = 主页
addon-detail-rating-label = 评分
install-postponed-message2 =
    .message = 此扩展将在 { -brand-short-name } 重启后更新。
install-postponed-button = 立即更新
addon-name-disabled = { $name }（已停用）
addon-detail-reviews-link =
    { $numberOfReviews ->
       *[other] { $numberOfReviews } 条评价
    }
pending-uninstall-description2 =
    .message = { $addon } 已移除。
pending-uninstall-undo-button = 撤销
addon-detail-updates-label = 允许自动更新
addon-detail-updates-radio-default = 默认
addon-detail-updates-radio-on = 开
addon-detail-updates-radio-off = 关
addon-detail-update-check-label = 检查更新
install-update-button = 更新
addon-detail-group-label-updates =
    .aria-label = { addon-detail-updates-label }
addon-badge-private-browsing-allowed3 =
    .title = 允许在隐私窗口中运行
addon-detail-private-browsing-help = 允许后，该扩展可在隐私模式下访问您的在线活动。<a data-l10n-name="learn-more">详细了解</a>
addon-detail-private-browsing-allow = 允许
addon-detail-private-browsing-disallow = 不允许
addon-detail-group-label-private-browsing =
    .aria-label = { detail-private-browsing-label }
addon-detail-quarantined-domains-label = 在受限网站上运行
addon-detail-quarantined-domains-help = 允许后，该扩展可访问受 { -vendor-short-name } 限制的网站。请仅在信任此扩展时允许。
addon-detail-quarantined-domains-allow = 允许
addon-detail-quarantined-domains-disallow = 不允许
addon-detail-group-label-quarantined-domains =
    .aria-label = { addon-detail-quarantined-domains-label }
addon-badge-recommended4 =
    .title = { -brand-short-name } 只推荐符合安全和性能标准的扩展
addon-badge-line4 =
    .title = 官方扩展。符合安全和性能标准
addon-badge-verified4 =
    .title = 此扩展已通过审核，符合安全和性能标准
available-updates-heading = 可用更新
recent-updates-heading = 最近更新
release-notes-loading = 正在载入…
release-notes-error = 抱歉，载入版本说明时出错。
addon-permissions-heading = 权限
addon-permissions-empty2 = 此扩展无需任何权限。
addon-permissions-required-label = 必需：
addon-permissions-optional-label = 可选：
addon-permissions-learnmore = 详细了解权限
addon-permissions-managed-by-policy = 部分权限由您的组织管理。
recommended-extensions-heading = 推荐扩展
recommended-themes-heading = 推荐主题
addon-sitepermissions-required = 向 <span data-l10n-name="hostname">{ $hostname }</span> 授予以下能力：
recommended-theme-1 = 想发挥创意？<a data-l10n-name="link">打造您自己的主题。</a>
extension-heading = 管理您的扩展
theme-heading = 管理您的主题
plugin-heading = 管理您的插件
dictionary-heading = 管理您的词典
locale-heading = 管理您的语言
updates-heading = 管理您的更新
sitepermission-heading = 管理您的网站权限
discover-heading = 个性化您的 { -brand-short-name }
shortcuts-heading = 管理扩展快捷键
default-heading-search-label = 寻找更多附加组件
addons-heading-search-input =
    .placeholder = 搜索 addons.mozilla.org
addons-heading-search-button =
    .title = 搜索 addons.mozilla.org
    .aria-label = 搜索 addons.mozilla.org
addon-page-options-button =
    .title = 适用于所有附加组件的工具
details-notification-incompatible2 =
    .message = { $name } 与 { -brand-short-name } { $version } 不兼容。
details-notification-unsigned-and-disabled2 =
    .message = { $name } 无法通过验证，不能在 { -brand-short-name } 中使用，已被停用。
details-notification-unsigned2 =
    .message = { $name } 无法通过在 { -brand-short-name } 中使用的验证。请谨慎操作。
details-notification-hard-blocked-extension =
    .message = 此扩展因违反附加组件政策已被屏蔽并停用。
details-notification-hard-blocked-other =
    .message = 此附加组件因违反附加组件政策已被屏蔽并停用。
details-notification-blocked-link2 = 查看详情
details-notification-soft-blocked-extension-disabled2 =
    .message = 此扩展受到限制，已被停用。您可以启用它，但可能存在风险。
details-notification-soft-blocked-extension-enabled2 =
    .message = 此扩展受到限制。使用它可能存在风险。
details-notification-soft-blocked-other-disabled2 =
    .message = 此附加组件受到限制，已被停用。您可以启用它，但可能存在风险。
details-notification-soft-blocked-other-enabled2 =
    .message = 此附加组件受到限制。使用它可能存在风险。
details-notification-softblocked-link2 = 查看详情
details-notification-gmp-pending2 =
    .message = { $name } 即将安装。
plugins-gmp-license-info = 许可证信息
plugins-gmp-privacy-info = 隐私信息
plugins-openh264-name = OpenH264 视频编解码器，由 Cisco Systems, Inc. 提供
plugins-openh264-description = 此插件会自动安装，以符合 WebRTC 规范，并支持与需要 H.264 视频编解码器的设备进行 WebRTC 通话。访问 https://www.openh264.org/ 可查看编解码器源代码并详细了解其实现。
plugins-widevine-name = Widevine 内容解密模块，由 Google Inc. 提供
plugins-widevine-description = 此插件可按照加密媒体扩展（Encrypted Media Extensions）规范播放加密媒体。网站通常使用加密媒体防止付费媒体内容被复制。有关加密媒体扩展的更多信息，请访问 https://www.w3.org/TR/encrypted-media/。
addon-permissions-data-collection-heading = 数据收集
addon-permissions-data-collection-empty = 开发者声明此扩展无需收集数据。
addon-data-collection-provided = 扩展开发者提供的信息
addon-data-collection-learnmore = 详细了解数据收集
permissions-data-addon-button = 权限和数据
mlmodel-extension-label = 扩展 { $extensionName } 正在使用
mlmodel-about-inference = { -brand-short-name } 在 about:inference 页面使用此模型
mlmodel-link-preview = { -brand-short-name } 在您预览链接时用它生成要点
mlmodel-pdfjs = { -brand-short-name } 用它为您添加到 PDF 的图像生成替代文本
mlmodel-smart-tab-topic-engine = { -brand-short-name } 用它为您的标签页文件夹建议名称
mlmodel-smart-tab-embedding-engine = { -brand-short-name } 用它为您的标签页文件夹推荐标签页
mlmodel-formfill-engine = { -brand-short-name } 用它协助填写地址表单
addon-category-mlmodel = 设备端 AI
addon-category-mlmodel-title =
    .title = 设备端 AI
mlmodel-heading = 管理设备端 AI 模型
mlmodel-description = { -brand-short-name } 中的部分功能和扩展由在您设备本地运行的 AI 模型驱动。这种方式可保护您的隐私，并且在很多情况下能提升性能。<a data-l10n-name="learn-more">详细了解</a>
mlmodel-remove-addon-button =
    .aria-label = 移除
mlmodel-addon-detail-totalsize-label = 文件大小
mlmodel-addon-detail-last-used-label = 上次使用
mlmodel-addon-detail-used-by-label = 使用者
mlmodel-addon-detail-model-card = 模型卡
mlmodel-addon-detail-model-card-link-label = 在 Hugging Face 上查看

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
