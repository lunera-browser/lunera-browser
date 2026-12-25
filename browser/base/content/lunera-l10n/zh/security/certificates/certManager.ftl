# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certmgr-title =
    .title = 证书管理器
certmgr-tab-mine =
    .label = 您的证书
certmgr-tab-remembered =
    .label = 身份验证决策
certmgr-tab-people =
    .label = 个人
certmgr-tab-servers =
    .label = 服务器
certmgr-tab-ca =
    .label = 证书颁发机构
certmgr-mine = 您拥有以下组织颁发的用于标识您身份的证书
certmgr-remembered = 这些证书用于向网站标识您的身份
certmgr-people = 您存有用于标识以下人员身份的证书
certmgr-server = 这些条目标识服务器证书错误例外
certmgr-ca = 您存有用于标识以下证书颁发机构的证书
certmgr-edit-ca-cert2 =
    .title = 编辑 CA 证书信任设置
    .style = min-width: 48em;
certmgr-edit-cert-edit-trust = 编辑信任设置：
certmgr-edit-cert-trust-ssl =
    .label = 此证书可以标识网站。
certmgr-edit-cert-trust-email =
    .label = 此证书可以标识电子邮件用户。
certmgr-delete-cert2 =
    .title = 删除证书
    .style = min-width: 48em; min-height: 24em;
certmgr-cert-host =
    .label = 主机
certmgr-cert-name =
    .label = 证书名称
certmgr-cert-server =
    .label = 服务器
certmgr-token-name =
    .label = 安全设备
certmgr-begins-label =
    .label = 生效日期
certmgr-expires-label =
    .label = 过期日期
certmgr-email =
    .label = 电子邮件地址
certmgr-serial =
    .label = 序列号
certmgr-fingerprint-sha-256 =
    .label = SHA-256 指纹
certmgr-view =
    .label = 查看…
    .accesskey = V
certmgr-edit =
    .label = 编辑信任…
    .accesskey = E
certmgr-export =
    .label = 导出…
    .accesskey = x
certmgr-delete =
    .label = 删除…
    .accesskey = D
certmgr-delete-builtin =
    .label = 删除或不信任…
    .accesskey = D
certmgr-backup =
    .label = 备份…
    .accesskey = B
certmgr-backup-all =
    .label = 全部备份…
    .accesskey = k
certmgr-restore =
    .label = 导入…
    .accesskey = m
certmgr-add-exception =
    .label = 添加例外…
    .accesskey = x
exception-mgr =
    .title = 添加安全例外
exception-mgr-extra-button =
    .label = 确认安全例外
    .accesskey = C
exception-mgr-supplemental-warning = 正规的银行、商店和其他公共网站不会要求您这样做。
exception-mgr-cert-location-url =
    .value = 地址：
exception-mgr-cert-location-download =
    .label = 获取证书
    .accesskey = G
exception-mgr-cert-status-view-cert =
    .label = 查看…
    .accesskey = V
exception-mgr-permanent =
    .label = 永久保存此例外
    .accesskey = P
pk11-bad-password = 输入的密码不正确。
pkcs12-decode-err = 无法解码文件。该文件可能不是 PKCS #12 格式、已损坏，或您输入的密码不正确。
pkcs12-unknown-err-restore = 由于未知原因，无法恢复 PKCS #12 文件。
pkcs12-unknown-err-backup = 由于未知原因，无法创建 PKCS #12 备份文件。
pkcs12-unknown-err = 由于未知原因，PKCS #12 操作失败。
pkcs12-info-no-smartcard-backup = 无法从智能卡等硬件安全设备备份证书。
pkcs12-dup-data = 安全设备上已存在该证书和私钥。
choose-p12-backup-file-dialog = 备份文件名
file-browse-pkcs12-spec = PKCS12 文件
choose-p12-restore-file-dialog = 要导入的证书文件
file-browse-certificate-spec = 证书文件
import-ca-certs-prompt = 选择包含要导入的 CA 证书的文件
import-email-cert-prompt = 选择包含要导入的他人电子邮件证书的文件
edit-trust-ca = 证书“{ $certName }”代表一个证书颁发机构。
delete-user-cert-title =
    .title = 删除您的证书
delete-user-cert-confirm = 确定要删除这些证书吗？
delete-user-cert-impact = 如果删除您自己的某个证书，您将无法再用它标识自己的身份。
delete-ssl-override-title =
    .title = 删除服务器证书例外
delete-ssl-override-confirm = 确定要删除此服务器例外吗？
delete-ssl-override-impact = 删除服务器例外后，将对该服务器恢复常规安全检查，并要求它使用有效证书。
delete-ca-cert-title =
    .title = 删除或不信任 CA 证书
delete-ca-cert-confirm = 您已请求删除这些 CA 证书。对于内置证书，将移除所有信任，效果相同。确定要删除或不信任吗？
delete-ca-cert-impact = 如果删除或不信任某个证书颁发机构（CA）的证书，本应用将不再信任该 CA 颁发的任何证书。
delete-email-cert-title =
    .title = 删除电子邮件证书
delete-email-cert-confirm = 确定要删除这些人员的电子邮件证书吗？
delete-email-cert-impact = 如果删除某人的电子邮件证书，您将无法再向其发送加密邮件。
cert-with-serial =
    .value = 证书序列号：{ $serialNumber }
send-no-client-certificate = 不发送客户端证书
no-cert-stored-for-override = （未存储）
certificate-not-available = （不可用）
permanent-override = 永久
temporary-override = 临时
add-exception-branded-warning = 您即将覆盖 { -brand-short-name } 识别此网站的方式。
add-exception-invalid-header = 此网站试图使用无效信息标识自身。
add-exception-domain-mismatch-short = 错误的网站
add-exception-domain-mismatch-long = 该证书属于另一个网站，这可能意味着有人试图冒充此网站。
add-exception-expired-short = 过时的信息
add-exception-expired-long = 该证书目前无效。它可能已被盗或丢失，并可能被人用来冒充此网站。
add-exception-unverified-or-bad-signature-short = 未知身份
add-exception-unverified-or-bad-signature-long = 该证书不受信任，因为尚未验证它是由受信任的机构使用安全签名颁发的。
add-exception-valid-short = 有效证书
add-exception-valid-long = 此网站提供了有效且经过验证的身份标识，无需添加例外。
add-exception-checking-short = 正在检查信息
add-exception-checking-long = 正在尝试识别此网站…
add-exception-no-cert-short = 无可用信息
add-exception-no-cert-long = 无法获取此网站的身份识别状态。
save-cert-as = 将证书保存到文件
cert-format-base64 = X.509 证书（PEM）
cert-format-base64-chain = 带证书链的 X.509 证书（PEM）
cert-format-der = X.509 证书（DER）
cert-format-pkcs7 = X.509 证书（PKCS#7）
cert-format-pkcs7-chain = 带证书链的 X.509 证书（PKCS#7）
write-file-failure = 文件错误

### en-US

## PKCS#12 file dialogs

## Import certificate(s) file dialog

## For editing certificates trust

## For Deleting Certificates

## Used to show whether an override is temporary or permanent

## Add Security Exception dialog

## Certificate export "Save as" and error dialogs
