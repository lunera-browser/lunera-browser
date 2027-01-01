# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

password-quality-meter = 密码强度计
change-device-password-window =
    .title = 更改密码
change-password-token = 安全设备：{ $tokenName }
change-password-old = 当前密码：
change-password-new = 新密码：
change-password-reenter = 新密码（再次输入）：
pippki-failed-pw-change = 无法更改密码。
pippki-incorrect-pw = 您输入的当前密码不正确。请重试。
pippki-pw-change-ok = 密码更改成功。
pippki-pw-empty-warning = 您存储的密码和私钥将不受保护。
pippki-pw-erased-ok = 您已删除密码。{ pippki-pw-empty-warning }
pippki-pw-not-wanted = 警告：您已决定不使用密码。{ pippki-pw-empty-warning }
pippki-pw-change2empty-in-fips-mode = 您当前处于 FIPS 模式。FIPS 要求密码不能为空。
reset-primary-password-window2 =
    .title = 重置主密码
    .style = min-width: 40em
reset-password-button-label =
    .label = 重置
reset-primary-password-text = 如果重置主密码，您存储的所有网站和电子邮件密码、个人证书以及私钥都将被丢弃。确定要重置主密码吗？
pippki-reset-password-confirmation-title = 重置主密码
pippki-reset-password-confirmation-message = 您的主密码已重置。
download-cert-window2 =
    .title = 正在下载证书
    .style = min-width: 46em
download-cert-message = 您被要求信任一个新的证书颁发机构（CA）。
download-cert-trust-ssl =
    .label = 信任此 CA 以标识网站。
download-cert-trust-email =
    .label = 信任此 CA 以标识电子邮件用户。
download-cert-message-desc = 在出于任何目的信任此 CA 之前，应检查其证书、政策和流程（如果有）。
download-cert-view-cert =
    .label = 查看
download-cert-view-text = 检查 CA 证书
client-auth-window =
    .title = 用户身份识别请求
client-auth-send-no-certificate =
    .label = 不发送证书
client-auth-site-identification = “{ $hostname }”要求您使用证书表明身份：
client-auth-cert-details = 所选证书的详细信息：
client-auth-cert-details-issued-to = 颁发给：{ $issuedTo }
client-auth-cert-details-serial-number = 序列号：{ $serialNumber }
client-auth-cert-details-validity-period = 有效期从 { $notBefore } 至 { $notAfter }
client-auth-cert-details-key-usages = 密钥用途：{ $keyUsages }
client-auth-cert-details-email-addresses = 电子邮件地址：{ $emailAddresses }
client-auth-cert-details-issued-by = 颁发者：{ $issuedBy }
client-auth-cert-details-stored-on = 存储于：{ $storedOn }
client-auth-cert-remember-label = 记住此决定：
client-auth-cert-remember-never =
    .label = 仅一次
client-auth-cert-remember-always =
    .label = 永久
client-auth-cert-remember-temporarily =
    .label = 仅本次会话
set-password-window =
    .title = 设定证书备份密码
set-password-message = 您在此设置的证书备份密码将保护即将创建的备份文件。必须设置此密码才能继续备份。
set-password-backup-pw =
    .value = 证书备份密码：
set-password-repeat-backup-pw =
    .value = 证书备份密码（再次输入）：
set-password-reminder = 重要：如果忘记证书备份密码，日后将无法恢复此备份。请将它记录在安全的地方。
protected-auth-window =
    .title = 受保护的身份验证
protected-auth-prompt = 请向安全设备（{ $tokenName }）进行身份验证。具体方式取决于设备（例如使用指纹读取器或通过键盘输入代码）。

### en-US

## Change Password dialog

## Reset Primary Password dialog

## Downloading cert dialog

## Client Authentication Ask dialog

## Set password (p12) dialog

## Protected authentication dialog
