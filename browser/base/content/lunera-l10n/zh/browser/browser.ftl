# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

browser-main-private-window-title =
    { PLATFORM() ->
        [macos] { -brand-full-name } — 无痕浏览
       *[other] { -brand-full-name } 无痕浏览
    }
browser-main-private-suffix-for-content = 无痕浏览
private-browsing-shortcut-text-2 = { -brand-shortcut-name } 无痕浏览
urlbar-identity-button =
    .aria-label = 查看网站信息
urlbar-services-notification-anchor =
    .tooltiptext = 打开安装消息面板
urlbar-web-notification-anchor =
    .tooltiptext = 更改是否接收此网站的通知
urlbar-midi-notification-anchor =
    .tooltiptext = 打开 MIDI 面板
urlbar-serial-notification-anchor =
    .tooltiptext = 打开串口面板
urlbar-eme-notification-anchor =
    .tooltiptext = 管理 DRM 软件的使用
urlbar-web-authn-anchor =
    .tooltiptext = 打开网络身份验证面板
urlbar-canvas-notification-anchor =
    .tooltiptext = 管理画布数据提取权限
urlbar-web-rtc-share-microphone-notification-anchor =
    .tooltiptext = 管理与此网站的麦克风共享
urlbar-default-notification-anchor =
    .tooltiptext = 打开消息面板
urlbar-geolocation-notification-anchor =
    .tooltiptext = 打开位置请求面板
urlbar-localhost-notification-anchor =
    .tooltiptext = 管理此网站的本地设备访问权限
urlbar-local-network-notification-anchor =
    .tooltiptext = 管理与此网站的本地网络访问权限共享
urlbar-xr-notification-anchor =
    .tooltiptext = 打开虚拟现实权限面板
urlbar-storage-access-anchor =
    .tooltiptext = 打开浏览活动权限面板
urlbar-web-rtc-share-screen-notification-anchor =
    .tooltiptext = 管理与此网站的窗口或屏幕共享
urlbar-indexed-db-notification-anchor =
    .tooltiptext = 打开离线存储消息面板
urlbar-password-notification-anchor =
    .tooltiptext = 打开保存密码消息面板
urlbar-web-rtc-share-devices-notification-anchor =
    .tooltiptext = 管理与此网站的摄像头和/或麦克风共享
urlbar-web-rtc-share-speaker-notification-anchor =
    .tooltiptext = 管理与此网站的其他扬声器共享
urlbar-autoplay-notification-anchor =
    .tooltiptext = 打开自动播放面板
urlbar-persistent-storage-notification-anchor =
    .tooltiptext = 将数据存入持久性存储
urlbar-addons-notification-anchor =
    .tooltiptext = 打开附加组件安装消息面板
urlbar-search-tips-confirm = 好的，知道了
urlbar-search-tips-confirm-short = 知道了
urlbar-result-menu-button =
    .title = 打开菜单
urlbar-result-menu-button-feedback = 反馈
    .title = 打开菜单
urlbar-result-menu-learn-more =
    .label = 详细了解
    .accesskey = L
urlbar-result-menu-remove-from-history =
    .label = 从历史记录中移除
urlbar-result-menu-tip-get-help =
    .label = 获取帮助
    .accesskey = h
urlbar-result-menu-dismiss-suggestion =
    .label = 忽略此建议
    .accesskey = D
urlbar-result-menu-manage-firefox-suggest =
    .label = 管理 { -firefox-suggest-brand-name }
    .accesskey = M
urlbar-result-menu-report-inaccurate-location =
    .label = 报告位置不准确
urlbar-result-menu-show-less-frequently =
    .label = 减少显示频率
urlbar-result-menu-dont-show-weather-suggestions =
    .label = 不显示天气建议
urlbar-splitbutton-dropmarker =
    .title = 打开菜单
urlbar-feedback-acknowledgment = 感谢您的反馈
urlbar-dismissal-acknowledgment-weather = 感谢您的反馈。您将不会再看到天气建议。
urlbar-search-tips-onboard = 少打字，多发现：直接在地址栏中使用 { $engineName } 搜索。
urlbar-search-tips-redirect-2 = 在地址栏中开始搜索，即可看到来自 { $engineName } 的建议和您的浏览历史。
urlbar-tabtosearch-onboard = 选择此快捷方式，更快找到所需内容。
urlbar-search-mode-bookmarks = 书签
urlbar-search-mode-tabs = 标签页
urlbar-search-mode-history = 历史记录
urlbar-search-mode-actions = 操作
urlbar-geolocation-blocked =
    .tooltiptext = 您已阻止此网站获取位置信息。
urlbar-localhost-blocked =
    .tooltiptext = 您已阻止此网站连接本地设备。
urlbar-local-network-blocked =
    .tooltiptext = 您已阻止此网站连接本地网络。
urlbar-xr-blocked =
    .tooltiptext = 您已阻止此网站访问虚拟现实设备。
urlbar-web-notifications-blocked =
    .tooltiptext = 您已阻止此网站的通知。
urlbar-camera-blocked =
    .tooltiptext = 您已阻止此网站使用摄像头。
urlbar-microphone-blocked =
    .tooltiptext = 您已阻止此网站使用麦克风。
urlbar-screen-blocked =
    .tooltiptext = 您已阻止此网站共享您的屏幕。
urlbar-persistent-storage-blocked =
    .tooltiptext = 您已阻止此网站使用持久性存储。
urlbar-popup-blocked2 =
    .tooltiptext = 您已阻止此网站的弹出式窗口和第三方重定向。
urlbar-autoplay-media-blocked =
    .tooltiptext = 您已阻止此网站自动播放有声媒体。
urlbar-canvas-blocked =
    .tooltiptext = 您已阻止此网站提取画布数据。
urlbar-midi-blocked =
    .tooltiptext = 您已阻止此网站访问 MIDI。
urlbar-serial-blocked =
    .tooltiptext = 您已阻止此网站访问串口。
urlbar-install-blocked =
    .tooltiptext = 您已阻止此网站安装附加组件。
urlbar-star-edit-bookmark =
    .tooltiptext = 编辑此书签（{ $shortcut }）
urlbar-star-add-bookmark =
    .tooltiptext = 为此页面添加书签（{ $shortcut }）
urlbar-split-view-button =
    .tooltiptext = 分屏视图
    .aria-label = 分屏视图
clear-search-history =
    .label = 清除搜索历史
    .accesskey = H
page-action-manage-extension2 =
    .label = 管理扩展…
    .accesskey = E
page-action-remove-extension2 =
    .label = 移除扩展
    .accesskey = v
full-screen-autohide =
    .label = 隐藏工具栏
    .accesskey = H
full-screen-exit =
    .label = 退出全屏模式
    .accesskey = F
search-one-offs-with-title = 这次搜索使用：
search-one-offs-change-settings-compact-button =
    .tooltiptext = 更改搜索设置
search-one-offs-context-open-new-tab =
    .label = 在新标签页中搜索
    .accesskey = T
search-one-offs-context-set-as-default =
    .label = 设为默认搜索引擎
    .accesskey = D
search-one-offs-context-set-as-default-private =
    .label = 设为无痕窗口的默认搜索引擎
    .accesskey = P
search-one-offs-add-engine =
    .label = 添加“{ $engineName }”
    .tooltiptext = 添加搜索引擎“{ $engineName }”
    .aria-label = 添加搜索引擎“{ $engineName }”
search-one-offs-add-engine-menu =
    .label = 添加搜索引擎
search-one-offs-bookmarks =
    .tooltiptext = 书签（{ $restrict }）
search-one-offs-tabs =
    .tooltiptext = 标签页（{ $restrict }）
search-one-offs-history =
    .tooltiptext = 历史记录（{ $restrict }）
search-one-offs-actions =
    .tooltiptext = 操作（{ $restrict }）
quickactions-addons = 查看附加组件
quickactions-cmd-addons3 = 扩展, 主题, 附加组件, extensions, themes, addons
quickactions-bookmarks2 = 管理书签
quickactions-cmd-bookmarks = 书签, bookmarks
quickactions-clearrecenthistory = 清除最近的历史记录
quickactions-cmd-clearrecenthistory2 = Cookie, 清除 Cookie, 缓存, 清除缓存, 浏览数据, 清除浏览数据, 历史记录, 清除最近的历史记录
quickactions-downloads2 = 查看下载
quickactions-cmd-downloads = 下载, downloads
quickactions-extensions = 管理扩展
quickactions-cmd-extensions2 = 扩展, 附加组件, extensions, addons
quickactions-firefoxview = 打开 { -firefoxview-brand-name }
quickactions-cmd-firefoxview = 打开 { -firefoxview-brand-name }, { -firefoxview-brand-name }, 打开视图, 视图
quickactions-help = { -brand-product-name } 帮助
quickactions-cmd-help = 帮助, 支持, help
quickactions-inspector2 = 打开开发者工具
quickactions-cmd-inspector2 = 查看器, 开发者工具, devtools
quickactions-colorpicker = 拾取颜色
quickactions-cmd-colorpicker = 取色器, 吸管, 拾取颜色
quickactions-cmd-library = 我的足迹, library
quickactions-library = 打开我的足迹
quickactions-logins2 = 管理密码
quickactions-cmd-logins = 登录信息, 密码
quickactions-mute = 静音正在播放音频的标签页
quickactions-cmd-mute = 静音, 嘘, 安静, mute
quickactions-print2 = 打印页面
quickactions-cmd-print = 打印, print
quickactions-savepdf = 将页面保存为 PDF
quickactions-cmd-savepdf2 = pdf, 保存页面
quickactions-private2 = 打开无痕窗口
quickactions-cmd-private = 无痕浏览, 无痕模式
quickactions-refresh = 翻新 { -brand-short-name }
quickactions-cmd-refresh = 翻新, 重置
quickactions-restart = 重启 { -brand-short-name }
quickactions-cmd-restart = 重启, restart
quickactions-screenshot3 = 截图
quickactions-cmd-screenshot2 = 截图, 屏幕截图, screenshot
quickactions-translate = 翻译
quickactions-cmd-translate = 翻译, translate
quickactions-settings2 = 管理设置
quickactions-cmd-settings2 = 设置, 偏好, 选项, 管理
quickactions-themes = 管理主题
quickactions-cmd-themes2 = 主题, 附加组件, themes
quickactions-update = 更新 { -brand-short-name }
quickactions-cmd-update = 更新, update
quickactions-viewsource2 = 查看页面源代码
quickactions-cmd-viewsource2 = 查看源代码, 源代码, 页面源代码
quickactions-labs = 打开 { -firefoxlabs-brand-name }
quickactions-cmd-labs = 实验室, 实验
quickactions-learn-more =
    .title = 详细了解快捷操作
press-tab-label = 按 Tab 键选择：
bookmarks-add-bookmark = 添加书签
bookmarks-edit-bookmark = 编辑书签
bookmark-panel-cancel =
    .label = 取消
    .accesskey = C
bookmark-panel-remove =
    .label =
        { $count ->
            [1] 移除书签
           *[other] 移除 { $count } 个书签
        }
    .accesskey = R
bookmark-panel-show-editor-checkbox =
    .label = 保存时显示编辑器
    .accesskey = S
bookmark-panel-save-button =
    .label = 保存
identity-site-information = { $host } 的网站信息
identity-header-security-with-host =
    .title = { $host } 的连接安全性
identity-connection-not-secure = 连接不安全
identity-connection-secure = 连接安全
identity-connection-failure = 连接失败
identity-connection-internal = 这是安全的 { -brand-short-name } 页面。
identity-connection-file = 此页面存储在您的计算机上。
identity-connection-associated = 此页面由另一个页面载入。
identity-extension-page = 此页面由扩展载入。
identity-active-blocked = { -brand-short-name } 已拦截此页面中不安全的部分。
identity-custom-root = 连接由 Lunera 无法识别的证书颁发机构验证。
identity-passive-loaded = 此页面的部分内容不安全（例如图像）。
identity-active-loaded = 您已停用此页面的保护。
identity-weak-encryption = 此页面使用弱加密。
identity-https-only-connection-upgraded = （已升级为 HTTPS）
identity-https-only-label2 = 自动将此网站升级为安全连接
identity-https-only-dropdown-on =
    .label = 开启
identity-https-only-dropdown-off =
    .label = 关闭
identity-https-only-dropdown-off-temporarily =
    .label = 暂时关闭
identity-https-only-info-turn-on3 = 如果您希望 { -brand-short-name } 尽可能升级连接，请为此网站开启 HTTPS 升级。
identity-https-only-info-turn-off3 = 如果页面似乎无法正常运行，您可以关闭此网站的 HTTPS 升级，改用不安全的 HTTP 重新载入。
identity-https-only-info-no-upgrade = 无法将连接从 HTTP 升级。
identity-permissions-storage-access-header = 跨网站 Cookie
identity-permissions-storage-access-hint = 当您在此网站上时，这些第三方可以使用跨网站 Cookie 和网站数据。
identity-permissions-storage-access-learn-more = 详细了解
identity-permissions-reload-hint = 您可能需要重新载入页面才能使更改生效。
identity-clear-site-data =
    .label = 清除 Cookie 和网站数据…
identity-connection-not-secure-security-view = 您与此网站的连接不安全。
identity-connection-verified = 您已安全连接到此网站。
identity-ev-owner-label = 证书颁发给：
identity-verifier-label = 验证者：
identity-etsi = 依据欧盟第 2024/1183 号条例认定为合格。
identity-description-custom-root2 = Lunera 无法识别此证书颁发机构。它可能是由您的操作系统或管理员添加的。
identity-cert-exception-overridden = 您已为此网站添加安全例外。
identity-remove-cert-exception =
    .label = 移除例外
    .accesskey = R
identity-description-insecure = 您与此网站的连接非私密连接。您提交的信息（如密码、消息、信用卡等）可能被他人看到。
identity-description-weak-cipher-intro = 您与此网站的连接使用弱加密，非私密连接。
identity-description-weak-cipher-risk = 他人可以查看您的信息或篡改网站的行为。
identity-description-active-blocked2 = { -brand-short-name } 已拦截此页面中不安全的部分。
identity-description-passive-loaded = 您的连接非私密连接，您与此网站共享的信息可能被他人看到。
identity-description-passive-loaded-insecure2 = 此网站包含不安全的内容（例如图像）。
identity-description-passive-loaded-mixed2 = 虽然 { -brand-short-name } 已拦截部分内容，但页面上仍有不安全的内容（例如图像）。
identity-description-active-loaded = 此网站包含不安全的内容（例如脚本），您与它的连接非私密连接。
identity-description-active-loaded-insecure = 您与此网站共享的信息（如密码、消息、信用卡等）可能被他人看到。
identity-more-info-link-text =
    .label = 更多信息
browser-window-minimize-button =
    .tooltiptext = 最小化
browser-window-maximize-button =
    .tooltiptext = 最大化
browser-window-restore-down-button =
    .tooltiptext = 向下还原
browser-window-close-button =
    .tooltiptext = 关闭
browser-window-return-to-opener =
    .tooltiptext = 返回
browser-import-button2 =
    .label = 导入书签…
    .tooltiptext = 将其他浏览器的书签导入 { -brand-short-name }。
bookmarks-toolbar-empty-message = 将书签放到书签工具栏上，即可快速访问。<a data-l10n-name="manage-bookmarks">管理书签…</a>
popup-select-camera-device =
    .value = 摄像头：
    .accesskey = C
popup-select-camera-icon =
    .tooltiptext = 摄像头
popup-select-microphone-device =
    .value = 麦克风：
    .accesskey = M
popup-select-microphone-icon =
    .tooltiptext = 麦克风
popup-select-speaker-icon =
    .tooltiptext = 扬声器
popup-select-window-or-screen =
    .label = 窗口或屏幕：
    .accesskey = W
popup-all-windows-shared = 您屏幕上的所有可见窗口都将被共享。
sharing-warning-window = 您正在共享 { -brand-short-name }。当您切换到新标签页时，他人可以看到。
sharing-warning-screen = 您正在共享整个屏幕。当您切换到新标签页时，他人可以看到。
sharing-warning-proceed-to-tab =
    .label = 继续前往标签页
sharing-warning-disable-for-session =
    .label = 在本次会话中停用共享保护
webserial-select-port-label = 选择串口：
webserial-no-ports-available = 没有可用的串口
urlbar-search-mode-indicator-close =
    .aria-label = 关闭
urlbar-placeholder =
    .placeholder = 搜索或输入网址
urlbar-placeholder-keyword-disabled =
    .placeholder = 输入网址
urlbar-placeholder-search-mode-web-2 =
    .placeholder = 搜索网络
    .aria-label = 使用 { $name } 搜索
urlbar-placeholder-search-mode-other-engine =
    .placeholder = 输入搜索词
    .aria-label = 搜索 { $name }
urlbar-placeholder-search-mode-other-bookmarks =
    .placeholder = 输入搜索词
    .aria-label = 搜索书签
urlbar-placeholder-search-mode-other-history =
    .placeholder = 输入搜索词
    .aria-label = 搜索历史记录
urlbar-placeholder-search-mode-other-tabs =
    .placeholder = 输入搜索词
    .aria-label = 搜索标签页
urlbar-placeholder-search-mode-other-actions =
    .placeholder = 输入搜索词
    .aria-label = 搜索操作
urlbar-placeholder-with-name =
    .placeholder = 用 { $name } 搜索或输入网址
urlbar-remote-control-notification-anchor2 =
    .tooltiptext = 浏览器正受远程控制（原因：{ $component }）
urlbar-permissions-granted =
    .tooltiptext = 您已授予此网站额外权限。
urlbar-switch-to-tab =
    .value = 切换到标签页：
urlbar-extension =
    .value = 扩展：
urlbar-go-button2 =
    .title = 转到地址栏中的网址
urlbar-page-action-button =
    .tooltiptext = 页面操作
urlbar-revert-button =
    .tooltiptext = 在地址栏中显示网址
urlbar-result-action-ai-chat = 提问
urlbar-result-action-search-in-private-w-engine = 使用 { $engine } 在无痕窗口中搜索
urlbar-result-action-search-in-private = 在无痕窗口中搜索
urlbar-result-action-search-w-engine = 使用 { $engine } 搜索
urlbar-result-action-sponsored = 赞助
urlbar-result-action-switch-tab = 切换到标签页
urlbar-result-action-move-tab-to-split-view = 将标签页移到分屏视图
urlbar-result-action-visit = 访问
urlbar-result-action-switch-tab-with-container = 切换到标签页 · <span>{ $container }</span>
urlbar-result-action-tab-group-unnamed = 未命名文件夹
urlbar-result-action-visit-from-clipboard = 从剪贴板访问
urlbar-result-action-before-tabtosearch-web = 按 Tab 键使用 { $engine } 搜索
urlbar-result-action-before-tabtosearch-other = 按 Tab 键搜索 { $engine }
urlbar-result-action-tabtosearch-web = 直接在地址栏使用 { $engine } 搜索
urlbar-result-action-tabtosearch-other-engine = 直接在地址栏搜索 { $engine }
urlbar-result-action-copy-to-clipboard = 复制
urlbar-result-action-undefined-calculator-result = 未定义
urlbar-result-explanation-last-visited-relative = 您上次访问时间：{ $date }
urlbar-result-explanation-last-visited-days =
    { $daysAgo ->
       *[other] 您 { $daysAgo } 天前访问过
    }
urlbar-result-explanation-last-visited-weeks =
    { $weeksAgo ->
       *[other] 您 { $weeksAgo } 周前访问过
    }
urlbar-result-explanation-last-visited-months =
    { $monthsAgo ->
       *[other] 您 { $monthsAgo } 个月前访问过
    }
urlbar-result-explanation-last-visited-absolute = 您上次访问于 { $date }
urlbar-result-explanation-bookmarked = 添加书签于 { $date }
urlbar-result-addons-subtitle = { -brand-product-name } 扩展
urlbar-result-suggestion-recommended = 推荐
urlbar-result-weather-title = { $city }，{ $region } <strong>{ $temperature }°{ $unit }</strong>
urlbar-result-weather-title-with-country = { $country } { $region } { $city } <strong>{ $temperature }°{ $unit }</strong>
urlbar-result-weather-title-city-only = { $city } <strong>{ $temperature }°{ $unit }</strong>
urlbar-result-weather-provider-sponsored = { $provider } · 赞助
urlbar-result-market-opt-in-title = 直接在搜索栏中获取股市行情
urlbar-result-market-opt-in-description = 向 { -vendor-short-name } 共享搜索查询数据后，即可显示市场动态以及来自合作伙伴的更多内容。<a data-l10n-name="learn-more-link">详细了解</a>
urlbar-result-realtime-opt-in-allow = 显示建议
urlbar-result-realtime-opt-in-not-now = 暂时不要
urlbar-result-realtime-opt-in-dismiss = 忽略
urlbar-result-realtime-opt-in-dismiss-all =
    .label = 不显示此类建议
urlbar-result-menu-dont-show-market =
    .label = 不显示股市建议
urlbar-result-dismissal-acknowledgment-market = 感谢您的反馈。您将不会再看到股市建议。
urlbar-result-aria-group-market =
    .aria-label = 股市建议
urlbar-result-dismissal-acknowledgment-all = 感谢您的反馈。您将不会再看到这些建议。
urlbar-result-dates-countdown =
    { $daysUntilStart ->
       *[other] { $name } · { $daysUntilStart } 天后
    }
urlbar-result-dates-countdown-range =
    { $daysUntilStart ->
       *[other] { $name } · { $daysUntilStart } 天后开始
    }
urlbar-result-dates-ongoing =
    { $daysUntilEnd ->
       *[other] { $name } · { $daysUntilEnd } 天后结束
    }
urlbar-result-dates-today = { $name } · 今天
urlbar-result-dates-ends-today = { $name } · 今天结束
urlbar-searchmode-button3 =
    .title = { $engine }，选择搜索引擎
urlbar-searchmode-button-no-engine2 =
    .title = 未选择快捷方式，请选择一个
urlbar-searchmode-no-keyword2 =
    .title = 关键词搜索已停用
urlbar-searchmode-dropmarker2 =
    .title = 选择搜索引擎
urlbar-searchmode-bookmarks3 = 书签
urlbar-searchmode-tabs3 = 标签页
urlbar-searchmode-history3 = 历史记录
urlbar-searchmode-actions3 = 操作
urlbar-searchmode-exit-button2 =
    .title = 关闭
urlbar-searchmode-default2 =
    .title = 默认搜索引擎
urlbar-searchmode-popup-add-engine = 添加“{ $engineName }”
    .title = 添加搜索引擎“{ $engineName }”
urlbar-searchmode-popup-one-off-header = 这次搜索使用：
urlbar-searchmode-popup-header = 搜索使用：
urlbar-searchmode-popup-search-settings = 搜索设置
    .accesskey = S
urlbar-searchmode-popup-settings = 设置
    .accesskey = S
urlbar-result-search-with = 使用 { $engine } 搜索
urlbar-result-search-with-local-search-mode =
    { $keywords } – { $localSearchMode ->
        [bookmarks] 搜索书签
        [history] 搜索历史记录
        [actions] 搜索操作
       *[other] 搜索标签页
    }
urlbar-result-search-with-engine-keywords = { $keywords } – 使用 { $engine } 搜索
urlbar-result-action-search-bookmarks = 搜索书签
urlbar-result-action-search-history = 搜索历史记录
urlbar-result-action-search-tabs = 搜索标签页
urlbar-result-action-search-actions = 搜索操作
urlbar-result-action-switch-to-tabgroup = 切换到 { $group }
urlbar-result-action-open-saved-tabgroup = 打开 { $group }
urlbar-view-context-menu-open-in-tab =
    .label = 在新标签页中打开
    .accesskey = w
urlbar-view-context-menu-open-in-container-tab =
    .label = 在新身份标签页中打开
    .accesskey = i
urlbar-view-context-menu-open-in-window =
    .label = 在新窗口中打开
    .accesskey = N
urlbar-view-context-menu-open-in-private-window =
    .label = 在新无痕窗口中打开
    .accesskey = P
urlbar-group-firefox-suggest =
    .label = 建议
urlbar-group-search-suggestions =
    .label = { $engine } 建议
urlbar-group-quickactions =
    .label = 快捷操作
urlbar-group-recent-searches =
    .label = 最近搜索
urlbar-group-trending =
    .label = { $engine } 热门搜索
urlbar-result-menu-trending-dont-show =
    .label = 不显示热门搜索
    .accesskey = D
urlbar-trending-dismissal-acknowledgment = 感谢您的反馈。您将不会再看到热门搜索。
reader-view-enter-button =
    .aria-label = 进入阅读视图
reader-view-close-button =
    .aria-label = 关闭阅读视图
picture-in-picture-urlbar-button-open =
    .tooltiptext = 打开画中画（{ $shortcut }）
picture-in-picture-urlbar-button-close =
    .tooltiptext = 关闭画中画（{ $shortcut }）
picture-in-picture-panel-header = 画中画
picture-in-picture-panel-headline = 此网站不建议使用画中画
picture-in-picture-panel-body = 启用画中画时，视频可能无法按开发者的预期显示。
picture-in-picture-enable-toggle =
    .label = 仍然启用
fullscreen-warning-domain = <span data-l10n-name="domain">{ $domain }</span> 现已全屏显示
fullscreen-warning-no-domain = 此文档现已全屏显示
fullscreen-exit-button = 退出全屏 (Esc)
fullscreen-exit-mac-button = 退出全屏 (esc)
fullscreen-keyboardlock-exit-button = 退出全屏（长按 Esc）
fullscreen-keyboardlock-exit-mac-button = 退出全屏（长按 esc）
pointerlock-warning-domain = <span data-l10n-name="domain">{ $domain }</span> 已控制您的鼠标指针。按 Esc 键取回控制权。
pointerlock-warning-no-domain = 此文档已控制您的鼠标指针。按 Esc 键取回控制权。
bookmarks-manage-bookmarks =
    .label = 管理书签
bookmarks-recent-bookmarks-panel-subheader = 最近的书签
bookmarks-toolbar-chevron =
    .tooltiptext = 显示更多书签
bookmarks-sidebar-content =
    .aria-label = 书签
bookmarks-menu-button =
    .label = 书签菜单
bookmarks-other-bookmarks-menu =
    .label = 其他书签
bookmarks-mobile-bookmarks-menu =
    .label = 移动设备书签
bookmarks-tools-sidebar-visibility =
    .label =
        { $isVisible ->
            [true] 隐藏书签侧栏
           *[other] 查看书签侧栏
        }
bookmarks-tools-toolbar-visibility-menuitem =
    .label =
        { $isVisible ->
            [true] 隐藏书签工具栏
           *[other] 查看书签工具栏
        }
bookmarks-tools-toolbar-visibility-panel =
    .label =
        { $isVisible ->
            [true] 隐藏书签工具栏
           *[other] 显示书签工具栏
        }
bookmarks-search =
    .label = 搜索书签
bookmarks-tools =
    .label = 书签工具
bookmarks-subview-edit-bookmark =
    .label = 编辑此书签…
bookmarks-toolbar =
    .toolbarname = 书签工具栏
    .accesskey = B
    .aria-label = 书签
bookmarks-toolbar-menu =
    .label = 书签工具栏
bookmarks-toolbar-placeholder =
    .title = 书签工具栏项目
bookmarks-toolbar-placeholder-button =
    .label = 书签工具栏项目
bookmarks-subview-bookmark-tab =
    .label = 为当前标签页添加书签…
library-bookmarks-menu =
    .label = 书签
repair-text-encoding-button =
    .label = 修复文字编码
    .tooltiptext = 根据页面内容推测正确的文字编码
toolbar-settings-button =
    .label = 设置
    .tooltiptext =
        { PLATFORM() ->
            [macos] 打开设置（{ $shortcut }）
           *[other] 打开设置
        }
toolbar-overflow-customize-button =
    .label = 定制工具栏…
    .accesskey = C
toolbar-button-email-link =
    .label = 邮件发送链接
    .tooltiptext = 用邮件发送此页面的链接
toolbar-button-logins =
    .label = 密码
    .tooltiptext = 查看和管理已保存的密码
qrcode-panel-error =
    .message = 二维码生成失败。请重试。
qrcode-copy-button =
    .label = 复制
qrcode-copy-success =
    .message = 二维码已复制到剪贴板。
qrcode-copy-error =
    .message = 二维码复制失败。
qrcode-save-button =
    .label = 保存
qrcode-save-filename-base = 二维码
qrcode-save-filename-with-domain-base = 二维码-{ $domain }
qrcode-window-title = 二维码
qrcode-dialog-title = 二维码
qrcode-image =
    .aria-label = 二维码
qrcode-close-button =
    .aria-label = 关闭
toolbar-button-save-page =
    .label = 保存页面
    .tooltiptext = 保存此页面（{ $shortcut }）
toolbar-button-open-file =
    .label = 打开文件
    .tooltiptext = 打开一个文件（{ $shortcut }）
toolbar-button-synced-tabs =
    .label = 同步的标签页
    .tooltiptext = 显示其他设备上的标签页
toolbar-button-send-tab =
    .label = 发送标签页
    .tooltiptext = 将当前标签页发送到其他设备
toolbar-button-new-private-window =
    .label = 新建无痕窗口
    .tooltiptext = 打开新的无痕浏览窗口（{ $shortcut }）
toolbar-button-share-tab =
    .label = 分享
    .tooltiptext = 分享此页面
toolbar-button-tab-groups =
    .label = 文件夹
    .tooltiptext = 显示您的文件夹
eme-notifications-drm-content-playing = 此网站上的部分音频或视频使用了 DRM 软件，这可能会限制您通过 { -brand-short-name } 对其进行的操作。
eme-notifications-drm-content-playing-manage = 管理设置
eme-notifications-drm-content-playing-dismiss = 忽略
panel-save-update-username-2 =
    .label = 用户名
panel-save-update-password-2 =
    .label = 密码
menu-share-more =
    .label = 更多…
menu-share-windows =
    .label = 更多选项
menu-share-copy-links =
    .label =
        { $count ->
           *[other] 复制 { $count } 个链接
        }
    .accesskey = L
ui-tour-info-panel-close =
    .tooltiptext = 关闭
popups-infobar-allow2 =
    .label = 允许 { $uriHost } 的弹出式窗口和第三方重定向
    .accesskey = p
popups-infobar-dont-show-message2 =
    .label = 拦截弹出式窗口或第三方重定向时不显示此消息
    .accesskey = D
edit-popup-settings2 =
    .label = 管理弹出式窗口和第三方重定向设置…
    .accesskey = M
picture-in-picture-hide-toggle =
    .label = 隐藏画中画开关
    .accesskey = H
picture-in-picture-move-toggle-right =
    .label = 将画中画开关移到右侧
    .accesskey = R
picture-in-picture-move-toggle-left =
    .label = 将画中画开关移到左侧
    .accesskey = L
navbar-accessible =
    .aria-label = 导航
navbar-downloads =
    .label = 下载
navbar-overflow-2 =
    .tooltiptext = 更多工具
navbar-print =
    .label = 打印
    .tooltiptext = 打印此页面…（{ $shortcut }）
navbar-home =
    .label = 主页
    .tooltiptext = { -brand-short-name } 主页
navbar-library =
    .label = 我的足迹
    .tooltiptext = 查看历史记录、已保存的书签等
navbar-search =
    .title = 搜索
tabs-toolbar =
    .aria-label = 浏览器标签页
tabs-toolbar-new-tab =
    .label = 新建标签页
tabs-toolbar-list-all-tabs =
    .label = 列出所有标签页
    .tooltiptext = 列出所有标签页
pinned-tabs-drop-indicator = 将标签页拖到此处固定
restore-session-startup-suggestion-message = <strong>打开先前的标签页？</strong>您可以从 { -brand-short-name } 应用程序菜单 <img data-l10n-name="icon"/> 的“历史记录”中恢复先前的会话。
restore-session-startup-suggestion-button = 告诉我怎么做
filepicker-blocked-infobar = 您的组织已禁止访问此计算机上的本地文件
data-reporting-notification-message = { -brand-short-name } 会自动向 { -vendor-short-name } 发送部分数据，以便我们改善您的体验。
data-reporting-notification-button =
    .label = 选择分享内容
    .accesskey = C
private-browsing-indicator-label = 无痕浏览
private-browsing-indicator-tooltip =
    .tooltiptext = 无痕浏览
content-analysis-indicator-tooltip =
    .tooltiptext = 由 { $agentName } 提供数据丢失防护（DLP）。点击了解详情。
content-analysis-panel-title = 数据保护
content-analysis-panel-text-styled = 您的组织使用 <b>{ $agentName }</b> 防止数据丢失。<a data-l10n-name="info">详细了解</a>
unified-extensions-button =
    .label = 扩展
    .tooltiptext = 扩展
unified-extensions-button-permissions-needed =
    .label = 扩展
    .tooltiptext =
        扩展
        需要权限
unified-extensions-button-quarantined =
    .label = 扩展
    .tooltiptext =
        扩展
        部分扩展不被允许
unified-extensions-button-blocklisted =
    .label = 扩展
    .tooltiptext =
        扩展
        部分扩展已停用
reset-pbm-toolbar-button2 =
    .label = 清除无痕会话
    .tooltiptext = 清除无痕会话
reset-pbm-panel-heading2 = 清除数据并开始新的无痕会话？
reset-pbm-panel-description2 = 这将删除历史记录、Cookie 和其他所有网站数据，但不会关闭您的无痕窗口。
reset-pbm-panel-always-ask-checkbox =
    .label = 总是询问我
    .accesskey = A
reset-pbm-panel-cancel-button =
    .label = 取消
    .accesskey = C
reset-pbm-panel-confirm-button2 =
    .label = 清除无痕会话
    .accesskey = l
reset-pbm-panel-complete = 无痕会话数据已删除
refresh-blocked-refresh-label = { -brand-short-name } 已阻止此页面自动重新载入。
refresh-blocked-redirect-label = { -brand-short-name } 已阻止此页面自动重定向到另一个页面。
refresh-blocked-allow =
    .label = 允许
    .accesskey = A
firefox-relay-offer-why-to-use-relay = 我们安全易用的邮箱马甲可隐藏您的电子邮件地址，保护您的身份并防止垃圾邮件。
firefox-relay-offer-what-relay-provides = 发送到您邮箱马甲的所有邮件都将转发至 <strong>{ $useremail }</strong>（除非您决定拦截）。
firefox-relay-offer-legal-notice = 点击“使用邮箱马甲”即表示您同意<label data-l10n-name="tos-url">服务条款</label>和<label data-l10n-name="privacy-url">隐私声明</label>。
firefox-relay-offer-legal-notice-1 = 注册并创建邮箱马甲即表示您同意<label data-l10n-name="tos-url">服务条款</label>和<label data-l10n-name="privacy-url">隐私声明</label>。
popup-notification-addon-install-unsigned =
    .value = （未验证）
popup-notification-xpinstall-prompt-learn-more = 详细了解如何安全地安装附加组件
popup-notification-xpinstall-prompt-block-url = 查看详情
popup-notification-addon-privatebrowsing-checkbox2 =
    .label = 允许扩展在无痕窗口中运行
    .accesskey = p
popup-notification-addon-technical-and-interaction-checkbox =
    .label = 与扩展开发者分享技术和交互数据
    .accesskey = S
popup-warning-message =
    { $popupCount ->
        [1] { -brand-short-name } 已阻止此网站打开弹出式窗口。
       *[other] { -brand-short-name } 已阻止此网站打开 { $popupCount } 个弹出式窗口。
    }
redirect-warning-with-popup-message =
    { $popupCount ->
        [0] { -brand-short-name } 已阻止此网站进行重定向。
        [1] { -brand-short-name } 已阻止此网站打开弹出式窗口并重定向。
       *[other] { -brand-short-name } 已阻止此网站打开 { $popupCount } 个弹出式窗口并重定向。
    }
popup-warning-exceeded-message =
    { $popupCount ->
       *[other] { -brand-short-name } 已阻止此网站打开超过 { $popupCount } 个弹出式窗口。
    }
popup-warning-exceeded-with-redirect-message =
    { $popupCount ->
       *[other] { -brand-short-name } 已阻止此网站打开超过 { $popupCount } 个弹出式窗口并重定向。
    }
popup-warning-button =
    .label =
        { PLATFORM() ->
            [windows] 选项
           *[other] 偏好设置
        }
    .accesskey =
        { PLATFORM() ->
            [windows] O
           *[other] P
        }
popup-show-popup-menuitem =
    .label = 显示“{ $popupURI }”
popup-trigger-redirect-menuitem =
    .label = 显示“{ $redirectURI }”
file-picker-failed-open = 无法打开 Windows 文件对话框。未能选择任何文件或文件夹。
file-picker-failed-save-somewhere = 无法打开 Windows 文件对话框。文件将保存到 { $path }。
file-picker-failed-save-nowhere = 无法打开 Windows 文件对话框。找不到默认文件夹，文件不会被保存。
file-picker-crashed-open = Windows 文件对话框已崩溃。未能选择任何文件或文件夹。
file-picker-crashed-save-somewhere = Windows 文件对话框已崩溃。文件将保存到 { $path }。
file-picker-crashed-save-nowhere = Windows 文件对话框已崩溃。找不到默认文件夹，文件不会被保存。
file-picker-crashed-show-in-folder =
    .label = 在文件夹中显示
    .accessKey = F
onboarding-aw-finish-setup-button =
    .label = 完成设置
    .tooltiptext = 完成 { -brand-short-name } 的设置
onboarding-checklist-button-label = 完成设置
urlbar-trust-icon-notsecure-label = 不安全
trustpanel-etp-label-enabled = 增强型跟踪保护已开启
trustpanel-etp-label-disabled = 增强型跟踪保护已关闭
trustpanel-etp-toggle-on =
    .aria-label = 增强型跟踪保护：已为 { $host } 开启
trustpanel-etp-toggle-off =
    .aria-label = 增强型跟踪保护：已为 { $host } 关闭
trustpanel-etp-description-enabled = 如果此网站似乎无法正常运行，请尝试关闭保护。
trustpanel-etp-description-disabled = { -brand-product-name } 认为公司应该减少对您的跟踪。开启保护后，我们会尽可能多地拦截跟踪器。
trustpanel-connection-label-secure = 连接安全
trustpanel-connection-label-insecure = 连接不安全
trustpanel-header-enabled = { -brand-product-name } 正在守护
trustpanel-description-enabled2 = 您已受到保护。如发现问题，我们会告知您。
trustpanel-header-enabled-insecure = 访问此网站请小心
trustpanel-description-enabled-insecure = { -brand-product-name } 发现了可疑情况。
trustpanel-header-disabled = 您已关闭保护
trustpanel-description-disabled = { -brand-product-name } 当前未在守护。建议重新开启保护。
trustpanel-clear-cookies-button = 清除 Cookie 和网站数据
trustpanel-privacy-link = 隐私设置
trustpanel-clear-cookies-header =
    .title = 清除 { $host } 的 Cookie 和网站数据
trustpanel-clear-cookies-description = 移除 Cookie 和网站数据可能会使您退出网站登录状态并清空购物车。
trustpanel-clear-cookies-subview-button-clear = 清除
trustpanel-clear-cookies-subview-button-cancel = 取消
trustpanel-site-information-header =
    .title = { $host } 的连接保护
trustpanel-siteinformation-morelink = 更多网站信息
trustpanel-blocker-see-all = 查看全部
trustpanel-blocker-header =
    .title = { $host } 的跟踪保护
trustpanel-blocker-section-header2 =
    { $count ->
       *[other] 此网站已拦截 <span data-l10n-name="count">{ $count }</span> 个跟踪器
    }
trustpanel-blocker-description = { -brand-product-name } 认为公司应该减少对您的跟踪，因此我们会尽可能多地拦截。
trustpanel-blocked-header = { -brand-product-name } 为您拦截了以下内容：
trustpanel-tracking-header = 为避免网站出错，{ -brand-product-name } 放行了以下内容：
trustpanel-tracking-description = 没有跟踪器，部分按钮、表单和登录框可能无法使用。
trustpanel-insecure-section-header = 您的连接不安全
trustpanel-insecure-description = 您发送给此网站的数据未经加密，可能被查看、窃取或篡改。
trustpanel-list-label-tracking-cookies =
    { $count ->
       *[other] { $count } 个跨网站跟踪性 Cookie
    }
trustpanel-list-label-tracking-content = 跟踪性内容
trustpanel-list-label-fingerprinter =
    { $count ->
       *[other] { $count } 个数字指纹跟踪器
    }
trustpanel-list-label-social-tracking =
    { $count ->
       *[other] { $count } 个社交媒体跟踪器
    }
trustpanel-list-label-cryptominer =
    { $count ->
       *[other] { $count } 个加密货币挖矿程序
    }
trustpanel-social-tracking-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已拦截 { $count } 个社交媒体跟踪器
    }
trustpanel-social-tracking-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已放行 { $count } 个社交媒体跟踪器
    }
trustpanel-tracking-cookies-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已拦截 { $count } 个跨网站跟踪性 Cookie
    }
trustpanel-tracking-cookies-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已放行 { $count } 个跨网站跟踪性 Cookie
    }
trustpanel-tracking-content-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已拦截 { $count } 个跟踪器
    }
trustpanel-tracking-content-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已放行 { $count } 个跟踪器
    }
trustpanel-tracking-content-tab-list-header = 以下网站试图跟踪您：
trustpanel-fingerprinter-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已拦截 { $count } 个数字指纹跟踪器
    }
trustpanel-fingerprinter-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已放行 { $count } 个数字指纹跟踪器
    }
trustpanel-fingerprinter-list-header = 以下网站试图采集您的数字指纹：
trustpanel-cryptominer-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已拦截 { $count } 个加密货币挖矿程序
    }
trustpanel-cryptominer-not-blocking-tab-header =
    { $count ->
       *[other] { -brand-product-name } 已放行 { $count } 个加密货币挖矿程序
    }
trustpanel-cryptominer-tab-list-header = 以下网站试图挖掘加密货币：
trustpanel-breachalerts-anonymous-breached-header = 您在此网站有账户吗？
trustpanel-breachalerts-anonymous-breached-description = { -brand-product-name } 发现此网站在过去 12 个月内发生过数据外泄。查看您是否受到影响。
trustpanel-breachalerts-anonymous-breached-button-dismiss = 忽略
trustpanel-breachalerts-anonymous-breached-button-check-monitor = 开始免费扫描
reduced-protection-infobar-message = <strong>网站似乎无法正常运行？</strong>重新载入页面可暂时降低跟踪保护。
reduced-protection-infobar-reload-button = 重新载入
    .accesskey = R
reduced-protection-infobar-never-show-button = 不再显示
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
