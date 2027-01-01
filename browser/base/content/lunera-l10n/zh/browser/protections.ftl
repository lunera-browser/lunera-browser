# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

graph-week-summary =
    { $count ->
       *[other] { -brand-short-name } 在过去一周拦截了 { $count } 个跟踪器
    }
graph-total-tracker-summary =
    { $count ->
       *[other] 自 { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }起已拦截 <b>{ $count }</b> 个跟踪器
    }
graph-private-window = { -brand-short-name } 会继续在隐私窗口中拦截跟踪器，但不记录拦截内容。
graph-week-summary-private-window = { -brand-short-name } 本周拦截的跟踪器
protection-report-webpage-title = 保护面板
protection-report-page-content-title = 保护面板
protection-report-page-summary = { -brand-short-name } 可在您浏览时于后台保护您的隐私。这是这些保护的个性化摘要，并包含掌控在线安全的工具。
protection-report-page-summary-default = { -brand-short-name } 在您浏览时于后台保护您的隐私。这是这些保护的个性化摘要，并包含掌控在线安全的工具。
protection-report-settings-link = 管理您的隐私和安全设置
etp-card-title-always = 增强型跟踪保护：始终开启
etp-card-title-custom-not-blocking = 增强型跟踪保护：关闭
etp-card-content-description = { -brand-short-name } 自动阻止公司在网上暗中跟随您。
protection-report-etp-card-content-custom-not-blocking = 当前所有保护均已关闭。在 { -brand-short-name } 保护设置中选择要拦截的跟踪器。
protection-report-manage-protections = 管理设置
graph-today = 今天
graph-legend-description = 显示本周拦截的各类跟踪器总数的图表。
social-tab-title = 社交媒体跟踪器
social-tab-contant = 社交网络在其他网站上放置跟踪器，以追踪您在网上做什么、看什么。这使社交媒体公司能够了解超出您在个人资料中分享内容的更多信息。<a data-l10n-name="learn-more-link">详细了解</a>
cookie-tab-title = 跨网站跟踪性 Cookie
cookie-tab-content = 这些 Cookie 在网站间跟随您，收集您的在线活动数据。它们由广告商和分析公司等第三方设置。拦截跨网站跟踪性 Cookie 可减少追着您出现的广告。<a data-l10n-name="learn-more-link">详细了解</a>
tracker-tab-title = 跟踪内容
tracker-tab-description = 网站可能载入带有跟踪代码的外部广告、视频和其他内容。拦截跟踪内容有助于加快网站载入，但某些按钮、表单和登录框可能无法使用。<a data-l10n-name="learn-more-link">详细了解</a>
fingerprinter-tab-title = 指纹追踪程序
fingerprinter-tab-content = 指纹追踪程序收集您浏览器和计算机的设置，以建立您的档案。借助这种数字指纹，它们可以跨网站跟踪您。<a data-l10n-name="learn-more-link">详细了解</a>
cryptominer-tab-title = 加密货币挖矿程序
cryptominer-tab-content = 加密货币挖矿程序利用您系统的运算能力挖掘数字货币。挖矿脚本会消耗电池、拖慢计算机，并可能增加电费。<a data-l10n-name="learn-more-link">详细了解</a>
protections-close-button2 =
    .aria-label = 关闭
    .title = 关闭
mobile-app-title = 在更多设备上拦截广告跟踪器
mobile-app-card-content = 使用内置广告跟踪保护的移动版浏览器。
mobile-app-links = 适用于 <a data-l10n-name="android-mobile-inline-link">Android</a> 和 <a data-l10n-name="ios-mobile-inline-link">iOS</a> 的 { -brand-product-name } 浏览器
lockwise-title = 再也不会忘记密码
passwords-title-logged-in = 管理您的密码
passwords-header-content = { -brand-product-name } 在您的浏览器中安全地存储密码。
lockwise-header-content-logged-in = 安全地存储密码并同步到您的所有设备。
protection-report-passwords-save-passwords-button = 保存密码
    .title = 保存密码
protection-report-passwords-manage-passwords-button = 管理密码
    .title = 管理密码
lockwise-scanned-text-breached-logins =
    { $count ->
       *[other] { $count } 个密码可能已在数据泄露事件中外泄。
    }
lockwise-scanned-text-no-breached-logins =
    { $count ->
       *[other] 您的密码正在安全存储。
    }
lockwise-how-it-works-link = 运作方式
monitor-title = 留意数据泄露
monitor-link = 运作方式
monitor-header-content-no-account = 使用 { -monitor-brand-name } 查看您是否受到已知数据泄露事件影响，并获取新泄露事件的警报。
monitor-header-content-signed-in = 如果您的信息出现在已知数据泄露事件中，{ -monitor-brand-name } 会向您发出警告。
monitor-sign-up-link = 订阅泄露警报
    .title = 在 { -monitor-brand-name } 订阅泄露警报
auto-scan = 今天已自动扫描
monitor-emails-tooltip =
    .title = 在 { -monitor-brand-short-name } 查看受监控的邮箱地址
monitor-breaches-tooltip =
    .title = 在 { -monitor-brand-short-name } 查看已知数据泄露事件
monitor-passwords-tooltip =
    .title = 在 { -monitor-brand-short-name } 查看外泄的密码
info-monitored-emails =
    { $count ->
       *[other] 个邮箱地址受监控
    }
info-known-breaches-found =
    { $count ->
       *[other] 起已知数据泄露事件暴露了您的信息
    }
info-known-breaches-resolved =
    { $count ->
       *[other] 起已知数据泄露事件已标记为解决
    }
info-exposed-passwords-found =
    { $count ->
       *[other] 个密码在各泄露事件中外泄
    }
info-exposed-passwords-resolved =
    { $count ->
       *[other] 个密码在未解决的泄露事件中外泄
    }
monitor-no-breaches-title = 好消息
monitor-no-breaches-description = 没有发现与您有关的已知泄露事件。如有变化，我们会通知您。
monitor-view-report-link = 查看报告
    .title = 在 { -monitor-brand-short-name } 处理泄露事件
monitor-breaches-unresolved-title = 处理您的泄露事件
monitor-breaches-unresolved-description = 查看泄露详情并采取措施保护信息后，您可以将泄露事件标记为已解决。
monitor-manage-breaches-link = 管理泄露事件
    .title = 在 { -monitor-brand-short-name } 管理泄露事件
monitor-breaches-resolved-title = 您已解决所有已知泄露事件。
monitor-breaches-resolved-description = 如果您的邮箱出现在任何新的泄露事件中，我们会通知您。
monitor-partial-breaches-title =
    { $numBreaches ->
       *[other] { $numBreaches } 起泄露事件中已有 { $numBreachesResolved } 起标记为解决
    }
monitor-partial-breaches-percentage = 已完成 { $percentageResolved }%
monitor-partial-breaches-motivation-title-start = 开局很好
monitor-partial-breaches-motivation-title-middle = 继续保持
monitor-partial-breaches-motivation-title-end = 即将完成，继续保持。
monitor-partial-breaches-motivation-description = 在 { -monitor-brand-short-name } 处理剩余的泄露事件。
monitor-resolve-breaches-link = 处理泄露事件
    .title = 在 { -monitor-brand-short-name } 处理泄露事件
bar-tooltip-social =
    .title = 社交媒体跟踪器
    .aria-label =
        { $count ->
           *[other] { $count } 个社交媒体跟踪器（{ $percentage }%）
        }
bar-tooltip-cookie =
    .title = 跨网站跟踪性 Cookie
    .aria-label =
        { $count ->
           *[other] { $count } 个跨网站跟踪性 Cookie（{ $percentage }%）
        }
bar-tooltip-tracker =
    .title = 跟踪内容
    .aria-label =
        { $count ->
           *[other] { $count } 项跟踪内容（{ $percentage }%）
        }
bar-tooltip-fingerprinter =
    .title = 指纹追踪程序
    .aria-label =
        { $count ->
           *[other] { $count } 个指纹追踪程序（{ $percentage }%）
        }
bar-tooltip-cryptominer =
    .title = 加密货币挖矿程序
    .aria-label =
        { $count ->
           *[other] { $count } 个加密货币挖矿程序（{ $percentage }%）
        }
privacy-metrics-title = 隐私保护
privacy-metrics-blocked-this-week =
    { $count ->
       *[other] 本周拦截 { $count } 个
    }
privacy-metrics-trackers =
    { $count ->
       *[other] { $count } 个跟踪器
    }
privacy-metrics-fingerprinters =
    { $count ->
       *[other] { $count } 个指纹追踪程序
    }
privacy-metrics-cookies =
    { $count ->
       *[other] { $count } 个跟踪性 Cookie
    }
privacy-metrics-social =
    { $count ->
       *[other] { $count } 个社交跟踪器
    }
privacy-metrics-empty = 本周未拦截任何跟踪器。{ -brand-short-name } 会在您浏览时保护您免受以下威胁。
privacy-metrics-loading = 正在载入保护统计…
privacy-metrics-error = 无法载入保护统计。
privacy-metrics-private-window = { -brand-short-name } 会继续在隐私窗口中拦截跟踪器，但不记录拦截内容。
protections-vpn-title = 将隐私保护扩展到浏览器之外
protections-vpn-header-content = 使用 { -mozilla-vpn-brand-name } 保护整个设备。一键加密所有流量并隐藏您的位置。
protections-get-vpn-link = 获取 { -mozilla-vpn-brand-name }
protections-vpn-title-subscribed = VPN：已订阅
protections-vpn-header-content-subscribed =
    { $count ->
       *[other] 使用 { -mozilla-vpn-brand-name } 可加密您的所有流量并隐藏您的位置，最多支持 { $count } 台设备。要充分利用订阅，请从 <a data-l10n-name="playstore-link">Google Play 商店</a>或 <a data-l10n-name="appstore-link">Apple App Store</a> 添加。
    }
protections-vpn-banner-header = 超越浏览器的保护
protections-vpn-banner-content = 无风险试用 { -mozilla-vpn-brand-name }，了解 TechRadar 为何称“它的速度、简洁和低廉月费值得一看”。
protections-vpn-banner-link = 获取 { -mozilla-vpn-brand-name }

### en-US

## The title attribute is used to display the type of protection.
## The aria-label is spoken by screen readers to make the visual graph accessible to blind users.
##
## Variables:
##   $count (Number) - Number of specific trackers
##   $percentage (Number) - Percentage this type of tracker contributes to the whole graph

## VPN promo card and banner
