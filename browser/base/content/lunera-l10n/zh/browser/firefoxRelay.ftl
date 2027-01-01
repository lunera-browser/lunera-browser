# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

firefox-relay-mask-generation-failed = { -relay-brand-name } 无法生成新的邮箱掩码。HTTP 错误代码：{ $status }。
firefox-relay-get-reusable-masks-failed = { -relay-brand-name } 找不到可重复使用的邮箱掩码。HTTP 错误代码：{ $status }。
firefox-relay-must-login-to-account = 登录您的账户即可使用 { -relay-brand-name } 邮箱掩码。
firefox-relay-get-unlimited-masks =
    .label = 管理邮箱掩码
    .accesskey = M
firefox-relay-reuse-masks-header =
    { $count ->
       *[other] 您已用完全部 { $count } 个免费邮箱掩码
    }
firefox-relay-reuse-masks-description-v2 = 您可以重复使用一个，或查看全部邮箱掩码以选择其他的。
firefox-relay-reuse-masks-select-label = 选择最近使用的掩码
firefox-relay-see-all-masks =
    .label = 查看全部掩码
    .accesskey = S
firefox-relay-dismiss =
    .label = 忽略
    .accesskey = D
firefox-relay-opt-in-title-1 = 保护您的电子邮件地址：
firefox-relay-opt-in-subtitle-1 = 使用 { -relay-brand-name } 邮箱掩码
firefox-relay-use-mask-title-1 = 使用邮箱掩码
firefox-relay-use-mask-title = 使用 { -relay-brand-name } 邮箱掩码
firefox-relay-opt-in-title-b = 获取免费邮箱掩码
firefox-relay-opt-in-subtitle-b = 让收件箱远离垃圾邮件
firefox-relay-opt-in-confirmation-enable-button =
    .label = 使用邮箱掩码
    .accesskey = U
firefox-relay-opt-in-confirmation-disable =
    .label = 不再显示
    .accesskey = D
firefox-relay-opt-in-confirmation-postpone =
    .label = 暂时不要
    .accesskey = N
firefox-relay-and-fxa-opt-in-confirmation-disable =
    .label = 不再显示
    .accesskey = D
firefox-relay-and-fxa-opt-in-confirmation-postpone =
    .label = 暂时不要
    .accesskey = N
firefox-relay-and-fxa-popup-notification-header-with-domain = 获取免费邮箱掩码
firefox-relay-and-fxa-popup-notification-first-sentence = 使用免费的 <label data-l10n-name="firefox-relay-learn-more-url">{ -relay-brand-name } 邮箱掩码</label>隐藏真实地址，让收件箱远离垃圾邮件。来自<label data-l10n-name="firefox-fxa-and-relay-offer-domain">此网站</label>的邮件仍会送达您的收件箱，但您的邮箱地址会被隐藏。
firefox-relay-offer-why-to-use-relay-1 = 使用免费的 <label data-l10n-name="firefox-relay-learn-more-url">{ -relay-brand-name } 邮箱掩码</label>隐藏真实地址，让收件箱远离垃圾邮件。来自<label data-l10n-name="firefox-fxa-and-relay-offer-domain">此网站</label>的邮件仍会送达您的收件箱，但您的邮箱地址会被隐藏。
firefox-relay-and-fxa-popup-notification-second-sentence-with-domain-and-value-prop = 首先，请注册或登录账户以使用邮箱掩码。
firefox-relay-and-fxa-opt-in-confirmation-enable-button-with-domain-and-value-prop =
    .label = 下一步
    .accesskey = N

### en-US

## Error messages for failed HTTP web requests.
## https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status#client_error_responses
## Variables:
##   $status (Number) - HTTP status code, for example 403

##

## The "with-domain" variation of the Relay offer popup

## The "with-domain-and-value-prop" variation of the Relay offer popup
