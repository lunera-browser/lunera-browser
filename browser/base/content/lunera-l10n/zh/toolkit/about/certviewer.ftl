# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certificate-viewer-certificate-section-title = 证书
certificate-viewer-error-message = 找不到证书信息,或证书已损坏。请重试。
certificate-viewer-error-title = 出了点问题。
certificate-viewer-algorithm = 算法
certificate-viewer-certificate-authority = 证书颁发机构
certificate-viewer-cipher-suite = 密码套件
certificate-viewer-common-name = 通用名称
certificate-viewer-email-address = 电子邮件地址
certificate-viewer-tab-title = { $firstCertName } 的证书
certificate-viewer-inc-country = 注册国家/地区
certificate-viewer-country = 国家/地区
certificate-viewer-curve = 曲线
certificate-viewer-distribution-point = 分发点
certificate-viewer-dns-name = DNS 名称
certificate-viewer-ip-address = IP 地址
certificate-viewer-other-name = 其他名称
certificate-viewer-exponent = 指数
certificate-viewer-key-exchange-group = 密钥交换组
certificate-viewer-key-id = 密钥 ID
certificate-viewer-key-size = 密钥大小
certificate-viewer-inc-locality = 注册地
certificate-viewer-locality = 所在地
certificate-viewer-location = 位置
certificate-viewer-log-name = 日志名称
certificate-viewer-logid = 日志 ID
certificate-viewer-method = 方法
certificate-viewer-modulus = 模数
certificate-viewer-name = 名称
certificate-viewer-surname = 姓氏
certificate-viewer-given-name = 名字
certificate-viewer-not-after = 截止时间
certificate-viewer-not-before = 生效时间
certificate-viewer-organization = 组织
certificate-viewer-organizational-unit = 组织单位
certificate-viewer-policy = 策略
certificate-viewer-protocol = 协议
certificate-viewer-public-value = 公开值
certificate-viewer-purposes = 用途
certificate-viewer-qualifier = 限定符
certificate-viewer-qualifiers = 限定符
certificate-viewer-required = 必需
certificate-viewer-unsupported = &lt;不支持&gt;
certificate-viewer-inc-state-province = 注册省/州
certificate-viewer-state-province = 省/州
certificate-viewer-serial-number = 序列号
certificate-viewer-signature-algorithm = 签名算法
certificate-viewer-signature-scheme = 签名方案
certificate-viewer-timestamp = 时间戳
certificate-viewer-value = 值
certificate-viewer-version = 版本
certificate-viewer-business-category = 业务类别
certificate-viewer-subject-name = 使用者名称
certificate-viewer-issuer-name = 颁发者名称
certificate-viewer-validity = 有效期
certificate-viewer-subject-alt-names = 使用者备用名称
certificate-viewer-public-key-info = 公钥信息
certificate-viewer-miscellaneous = 杂项
certificate-viewer-fingerprints = 指纹
certificate-viewer-basic-constraints = 基本约束
certificate-viewer-key-usages = 密钥用法
certificate-viewer-extended-key-usages = 扩展密钥用法
certificate-viewer-ocsp-stapling = OCSP 装订
certificate-viewer-subject-key-id = 使用者密钥 ID
certificate-viewer-authority-key-id = 颁发机构密钥 ID
certificate-viewer-authority-info-aia = 颁发机构信息(AIA)
certificate-viewer-certificate-policies = 证书策略
certificate-viewer-embedded-scts = 嵌入的 SCT
certificate-viewer-crl-endpoints = CRL 端点
certificate-viewer-download = 下载
certificate-viewer-boolean =
    { $boolean ->
        [true] 是
       *[false] 否
    }
certificate-viewer-download-pem = PEM(证书)
    .download = { $fileName }.pem
certificate-viewer-download-pem-chain = PEM(证书链)
    .download = { $fileName }-chain.pem
certificate-viewer-critical-extension =
    .title = 此扩展已标记为关键,表示客户端如果无法识别它,则必须拒绝该证书。
certificate-viewer-export = 导出
    .download = { $fileName }.pem
certificate-viewer-unknown-group-label = (未知)
certificate-viewer-unknown-file-name = 证书
certificate-viewer-tab-mine = 您的证书
certificate-viewer-tab-people = 个人
certificate-viewer-tab-servers = 服务器
certificate-viewer-tab-ca = 证书颁发机构

### en-US

## Error messages

## Certificate information labels

certificate-viewer-id = ID

certificate-viewer-sha-1 = SHA-1
certificate-viewer-sha-256 = SHA-256

## Variables:
##   $fileName (String) - The file name to save the PEM data in, derived from the common name from the certificate being displayed.

##

## Labels for tabs displayed in stand-alone about:certificate page
