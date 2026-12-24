# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

cert-error-intro = { $hostname } 使用了无效的安全证书。
cert-error-mitm-intro = 网站通过证书证明自己的身份，证书由证书颁发机构签发。
cert-error-mitm-mozilla = { -brand-short-name } 使用由非营利组织管理的完全开放的证书颁发机构（CA）存储库。该 CA 存储库有助于确保证书颁发机构遵循保护用户安全的最佳实践。
cert-error-mitm-connection = { -brand-short-name } 使用该 CA 存储库（而非用户操作系统提供的证书）来验证连接是否安全。因此，如果防病毒程序或网络使用不在该 CA 存储库中的机构所签发的安全证书拦截连接，则该连接会被视为不安全。
cert-error-trust-unknown-issuer-intro = 可能有人正试图冒充此网站，您不应继续访问。
cert-error-trust-unknown-issuer = 网站通过证书证明自己的身份。{ -brand-short-name } 不信任 { $hostname }，因为其证书颁发者未知、证书为自签名，或服务器未发送正确的中间证书。
cert-error-trust-cert-invalid = 此证书不受信任，因为它由无效的 CA 证书签发。
cert-error-trust-untrusted-issuer = 此证书不受信任，因为颁发者证书不受信任。
cert-error-trust-signature-algorithm-disabled = 此证书不受信任，因为签名所用的算法不安全，已被禁用。
cert-error-trust-expired-issuer = 此证书不受信任，因为颁发者证书已过期。
cert-error-trust-self-signed = 此证书不受信任，因为它是自签名证书。
cert-error-trust-certificate-transparency = { -brand-short-name } 不信任 { $hostname }，因为它无法证明其符合公开的证书透明度要求。
cert-error-revoked-certificate = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书已被吊销，不再受信任。
cert-error-bad-signature = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书签名无效。
cert-error-key-pinning-failure = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书使用的公钥与预期不符。
cert-error-bad-der = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书编码不正确。
cert-error-cert-not-in-name-space = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书不符合其颁发证书的名称限制。
cert-error-inadequate-cert-type = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书不允许用于 Web 服务器。
cert-error-path-len-constraint-invalid = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书到根证书的路径中中间证书过多。
cert-error-invalid-key = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书密钥无效，很可能是密钥过短，不够安全。
cert-error-unknown-critical-extension = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书包含不支持的关键扩展。
cert-error-extension-value-invalid = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书包含无效的扩展。
cert-error-untrusted-issuer = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书由不再受信任的证书颁发机构签发。
cert-error-untrusted-cert = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书被标记为不受信任。
cert-error-invalid-integer-encoding = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书包含无效的整数编码。常见原因包括序列号为负、RSA 模数为负，以及编码长度超出必要。
cert-error-unsupported-keyalg = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书使用了不支持的密钥类型。
cert-error-issuer-no-longer-trusted = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 签发证书的证书颁发机构不再受信任。
cert-error-signature-algorithm-mismatch = { -brand-short-name } 已阻止您访问此网站，因为为 { $hostname } 提供的证书的签名算法与其签名算法字段不匹配。
cert-error-untrusted-default = 此证书并非来自受信任的来源。
cert-error-domain-mismatch = 网站通过证书证明自己的身份。{ -brand-short-name } 不信任此网站，因为它使用的证书对 { $hostname } 无效。
cert-error-domain-mismatch-single = 网站通过证书证明自己的身份。{ -brand-short-name } 不信任此网站，因为它使用的证书对 { $hostname } 无效。该证书仅对 <a data-l10n-name="domain-mismatch-link">{ $alt-name }</a> 有效。
cert-error-domain-mismatch-single-nolink = 网站通过证书证明自己的身份。{ -brand-short-name } 不信任此网站，因为它使用的证书对 { $hostname } 无效。该证书仅对 { $alt-name } 有效。
cert-error-domain-mismatch-multiple = 网站通过证书证明自己的身份。{ -brand-short-name } 不信任此网站，因为它使用的证书对 { $hostname } 无效。该证书仅对以下名称有效：{ $subject-alt-names }
cert-error-expired-now = 网站通过证书证明自己的身份，证书在特定期限内有效。{ $hostname } 的证书已于 { $not-after-local-time } 过期。
cert-error-not-yet-valid-now = 网站通过证书证明自己的身份，证书在特定期限内有效。{ $hostname } 的证书要到 { $not-before-local-time } 才生效。
cert-error-code-prefix = 错误代码：{ $error }
cert-error-code-prefix-link = 错误代码：<a data-l10n-name="error-code-link">{ $error }</a>
cert-error-ssl-connection-error = 连接 { $hostname } 时出错。{ $errorMessage }
cert-error-old-tls-version = 此网站可能不支持 TLS 1.2 协议，这是 { -brand-short-name } 支持的最低版本。
cert-error-details-hsts-label = HTTP 严格传输安全：{ $hasHSTS }
cert-error-details-key-pinning-label = HTTP 公钥固定：{ $hasHPKP }
cert-error-details-cert-chain-label = 证书链：
csp-xfo-blocked-long-desc = 为保护您的安全，如果其他网站嵌入了 { $hostname } 的页面，它不允许 { -brand-short-name } 显示该页面。要查看此页面，您需要在新窗口中打开它。
connectionFailure-title = 无法连接
deniedPortAccess-title = 此地址受限
dnsNotFound-title = 嗯…找不到该网站。
internet-connection-offline-title = 您的互联网连接似乎有问题。
fileNotFound-title = 找不到文件
fileAccessDenied-title = 文件访问被拒绝
generic-title = 哎呀。
captivePortal-title = 登录网络
malformedURI-title = 嗯…这个地址好像不对。
netInterrupt-title = 连接已中断
notCached-title = 文档已过期
netOffline-title = 脱机模式
contentEncodingError-title = 内容编码错误
unsafeContentType-title = 不安全的文件类型
netReset-title = 连接已重置
netTimeout-title = 连接超时
httpErrorPage-title = 此网站似乎有问题
serverError-title = 此网站似乎有问题
unknownProtocolFound-title = 无法识别此地址
proxyConnectFailure-title = 代理服务器拒绝连接
proxyResolveFailure-title = 找不到代理服务器
redirectLoop-title = 页面重定向不正确
unknownSocketType-title = 服务器返回意外响应
nssFailure2-title = 建立安全连接失败
csp-xfo-error-title = { -brand-short-name } 无法打开此页面
corruptedContentErrorv2-title = 内容损坏错误
sslv3Used-title = 无法安全连接
inadequateSecurityError-title = 您的连接不安全
blockedByPolicy-title = 页面已被拦截
clockSkewError-title = 您的计算机时钟有误
networkProtocolError-title = 网络协议错误
nssBadCert-title = 警告：面临潜在的安全风险
nssBadCert-sts-title = 未连接：有潜在的安全问题
certerror-mitm-title = 有软件正在阻止 { -brand-short-name } 安全连接到此网站
fp-certerror-page-title = 警告：安全风险
fp-certerror-body-title = 请小心，有些地方不对劲。
fp-certerror-why-site-dangerous = 为什么此网站看起来有危险？
fp-certerror-what-can-you-do = 您可以怎么做？
fp-certerror-advanced-title = 高级
fp-certerror-advanced-button = 高级
fp-certerror-hide-advanced-button = 隐藏高级选项
fp-certerror-override-exception-button-2 = 继续访问 { $hostname }（有风险）
    .accesskey = P
fp-certerror-intro = { -brand-short-name } 发现 <strong>{ $hostname }</strong> 可能存在严重的安全问题。冒充此网站的人可能会尝试窃取您的信用卡信息、密码或电子邮件等。
fp-certerror-expired-into = { -brand-short-name } 发现 <strong>{ $hostname }</strong> 存在安全问题。可能是网站设置不正确，或您设备的日期/时间有误。
fp-certerror-transparency-intro = 冒充 <strong>{ $hostname }</strong> 的人可能会尝试窃取您的信用卡信息、密码或电子邮件等。
fp-certerror-view-certificate-link = 查看此网站的证书
fp-certerror-return-to-previous-page-recommended-button-2 = 返回（推荐）
    .accesskey = G
fp-certerror-revoked-why-dangerous-body = { -brand-short-name } 对此网站发出警告，因为为 { $hostname } 提供的证书已被吊销，不再受信任。
fp-certerror-revoked-what-can-you-do-body = 可能无能为力，因为问题很可能出在网站本身。您可以向网站所有者确认他们是否正在处理。
fp-certerror-bad-domain-why-dangerous-body = 此网站设置为仅允许安全连接，但其证书有问题。可能有不法分子正试图冒充此网站。网站使用证书颁发机构签发的证书来证明自己的真实身份。{ -brand-short-name } 不信任此网站，因为其证书对 { $hostname } 无效。该证书仅对以下名称有效：{ $validHosts }。
fp-certerror-bad-domain-what-can-you-do-body = 可能无能为力，因为问题很可能出在网站本身。网站使用证书颁发机构签发的证书来证明自己的真实身份。但如果您使用的是公司网络，支持团队可能掌握更多信息。如果您使用了防病毒软件，请尝试搜索可能的冲突或已知问题。
fp-certerror-untrusted-issuer-why-dangerous-body = { -brand-short-name } 对此网站发出警告，因为为 { $hostname } 提供的证书由不再受信任的证书颁发机构签发。
fp-certerror-untrusted-issuer-what-can-you-do-body = 可能无能为力，因为问题很可能出在网站本身。您可以向网站所有者确认他们是否正在处理。
fp-certerror-unknown-issuer-why-dangerous-body = 此网站的证书有问题。可能有不法分子正试图冒充此网站。网站使用证书颁发机构签发的证书来证明自己的真实身份。{ -brand-short-name } 不信任此网站，因为无法确认证书的签发者、证书为自签名，或网站未发送我们信任的中间证书。
fp-certerror-unknown-issuer-what-can-you-do-body = 可能无能为力，因为问题很可能出在网站本身。但如果您使用的是公司网络，支持团队可能掌握更多信息。如果您使用了防病毒软件，可能需要对其进行配置，使其与 { -brand-short-name } 协同工作。
fp-certerror-self-signed-why-dangerous-body = 因为此网站的证书有问题。网站使用证书颁发机构签发的证书来证明自己的真实身份。此网站的证书是自签名的，并非由公认的证书颁发机构签发，因此默认不受信任。
fp-certerror-self-signed-what-can-you-do-body = 能做的不多。问题很可能出在网站本身。
fp-certerror-self-signed-important-note = 重要提示：如果您正尝试访问公司内网上的此网站，您的 IT 人员可能使用了自签名证书。他们可以帮助您核实其真实性。
fp-certerror-expired-why-dangerous-body = 网站使用证书颁发机构签发的证书来证明自己的真实身份。{ -brand-short-name } 不信任此网站，因为其证书似乎已于 { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } 过期。
fp-certerror-not-yet-valid-why-dangerous-body = 网站使用证书颁发机构签发的证书来证明自己的真实身份。{ -brand-short-name } 不信任此网站，因为其证书似乎要到 { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } 才生效。
fp-certerror-expired-what-can-you-do-body = 您设备的时钟为 { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }。如果时间正确，安全问题很可能出在网站本身。如果不正确，您可以在设备的系统设置中更改。
fp-cert-error-code = 错误代码：{ $error }
fp-certerror-transparency-why-dangerous-body = { -brand-short-name } 不信任 { $hostname }，因为它无法证明其符合公开的证书透明度要求。
fp-certerror-transparency-what-can-you-do-body = 可能无能为力，因为问题很可能出在网站本身。
fp-learn-more-about-secure-connection-failures = 详细了解安全连接失败
fp-learn-more-about-cert-issues = 详细了解此类证书问题
fp-learn-more-about-time-related-errors = 详细了解如何排查时间相关错误
fp-certerror-pkix-not-yet-valid-why-dangerous-body = { -brand-short-name } 不信任此网站，因为所提供的证书似乎要到 { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } { DATETIME($date, timeStyle: "short") } 才生效。
fp-certerror-pkix-not-yet-valid-what-can-you-do-body = 您设备的时钟为 { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } { DATETIME($date, timeStyle: "short") }。如果时间正确，安全问题很可能出在网站本身。如果不正确，您可以在设备的系统设置中更改。
fp-certerror-invalid-cert-why-dangerous = { $hostname } 的所有者未正确设置网站，无法建立安全连接。
fp-certerror-clock-skew-intro = 您的计算机认为现在是 { DATETIME($now, dateStyle: "medium") }，导致 { -brand-short-name } 无法安全连接。要访问 <strong>{ $hostname }</strong>，请在系统设置中将计算机时钟调整为当前的日期、时间和时区，然后刷新页面。
fp-certerror-clock-skew-what-can-you-do-body = 请在系统设置中将计算机时钟调整为当前的日期、时间和时区。您的计算机认为现在是 { DATETIME($now, dateStyle: "medium") }。

### en-US

## Variables:
##   $hostname (string) - Hostname of the website with cert error.

## Messages used for certificate error titles

## Felt Privacy V1 Strings

## Variables:
##   $hostname (String) - Hostname of the website to which the user was trying to connect.

##

# Variables:
#   $datetime (Date) - Current datetime.
fp-datetime = { DATETIME($datetime, month: "short", year: "numeric", day: "numeric") } { DATETIME($datetime, timeStyle: "long") }
