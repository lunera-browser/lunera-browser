# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-webauthn-page-title = 关于 WebAuthn
about-webauthn-info-section-title = 设备信息
about-webauthn-info-subsection-title = 身份验证器信息
about-webauthn-options-subsection-title = 身份验证器选项
about-webauthn-pin-section-title = PIN 管理
about-webauthn-credential-management-section-title = 管理凭据
about-webauthn-pin-required-section-title = 需要 PIN
about-webauthn-confirm-deletion-section-title = 确认删除
about-webauthn-bio-enrollment-section-title = 生物特征录入
about-webauthn-text-connect-device = 请连接安全密钥。
about-webauthn-text-select-device = 请触摸要使用的安全密钥以选中它。
about-webauthn-text-non-ctap2-device = 您的安全密钥不支持 CTAP2,无法管理选项。
about-webauthn-text-not-available = 此平台上不可用。
about-webauthn-bio-enrollment-list-subsection-title = 已录入项:
about-webauthn-add-bio-enrollment-section-title = 添加新录入项
about-webauthn-results-success = 成功
about-webauthn-results-general-error = 错误
about-webauthn-results-pin-invalid-error =
    { $retriesLeft ->
        [0] 错误:PIN 不正确。请重试。
       *[other] 错误:PIN 不正确。请重试。您还可尝试 { $retriesLeft } 次。
    }
about-webauthn-results-pin-blocked-error = 错误:错误 PIN 输入次数过多,尝试次数已用完,设备已锁定。需要重置设备。
about-webauthn-results-pin-not-set-error = 错误:未设置 PIN。此操作需要 PIN 保护。
about-webauthn-results-pin-too-short-error = 错误:输入的 PIN 过短。
about-webauthn-results-pin-too-long-error = 错误:输入的 PIN 过长。
about-webauthn-results-pin-auth-blocked-error = 错误:连续失败次数过多,PIN 验证已暂时锁定。请将设备重新上电(拔出后重新插入)。
about-webauthn-results-cancelled-by-user-error = 错误:操作已被用户取消。
about-webauthn-new-pin-label = 新 PIN:
about-webauthn-repeat-pin-label = 再次输入新 PIN:
about-webauthn-current-pin-label = 当前 PIN:
about-webauthn-pin-required-label = 请输入您的 PIN:
about-webauthn-credential-list-subsection-title = 凭据:
about-webauthn-enrollment-name-label = 录入项名称(可选):
about-webauthn-enrollment-list-empty = 设备上没有录入项。
about-webauthn-credential-list-empty = 设备上没有凭据。
about-webauthn-confirm-deletion-label = 即将删除:
about-webauthn-current-set-pin-button = 设置 PIN
about-webauthn-current-change-pin-button = 更改 PIN
about-webauthn-list-credentials-button = 列出凭据
about-webauthn-list-bio-enrollments-button = 列出录入项
about-webauthn-add-bio-enrollment-button = 添加录入项
about-webauthn-cancel-button = 取消
about-webauthn-send-pin-button = 确定
about-webauthn-delete-button = 删除
about-webauthn-start-enrollment-button = 开始录入
about-webauthn-update-button = 更新
about-webauthn-auth-option-uv = 用户验证
about-webauthn-auth-option-up = 用户在场
about-webauthn-auth-option-clientpin = 客户端 PIN
about-webauthn-auth-option-rk = 常驻密钥
about-webauthn-auth-option-plat = 平台设备
about-webauthn-auth-option-pinuvauthtoken = 命令权限(pinUvAuthToken)
about-webauthn-auth-option-nomcgapermissionswithclientpin = 使用客户端 PIN 时无 MakeCredential / GetAssertion 权限
about-webauthn-auth-option-largeblobs = 大型 Blob
about-webauthn-auth-option-ep = 企业级认证声明
about-webauthn-auth-option-bioenroll = 生物特征录入
about-webauthn-auth-option-userverificationmgmtpreview = 生物特征录入原型(FIDO_2_1_PRE)
about-webauthn-auth-option-uvbioenroll = 生物特征录入权限
about-webauthn-auth-option-authnrcfg = 身份验证器配置
about-webauthn-auth-option-uvacfg = 身份验证器配置权限
about-webauthn-auth-option-credmgmt = 凭据管理
about-webauthn-auth-option-credentialmgmtpreview = 凭据管理原型
about-webauthn-auth-option-setminpinlength = 设置 PIN 最小长度
about-webauthn-auth-option-makecreduvnotrqd = 无需用户验证即可 MakeCredential
about-webauthn-auth-option-alwaysuv = 始终要求用户验证
about-webauthn-auth-option-null = 不支持
about-webauthn-auth-info-vendor-prototype-config-commands = 供应商原型配置命令
about-webauthn-auth-info-remaining-discoverable-credentials = 剩余可发现凭据数
about-webauthn-auth-info-certifications = 认证
about-webauthn-auth-info-uv-modality = 用户验证方式
about-webauthn-auth-info-preferred-platform-uv-attempts = 首选平台用户验证尝试次数
about-webauthn-auth-info-max-rpids-for-set-min-pin-length = 设置 PIN 最小长度时的依赖方 ID 数量上限
about-webauthn-auth-info-max-cred-blob-length = 凭据 Blob 最大长度
about-webauthn-auth-info-firmware-version = 固件版本
about-webauthn-auth-info-min-pin-length = PIN 最小长度
about-webauthn-auth-info-force-pin-change = 强制更改 PIN
about-webauthn-auth-info-max-ser-large-blob-array = 大型 Blob 数组最大大小
about-webauthn-auth-info-algorithms = 算法
about-webauthn-auth-info-transports = 传输方式
about-webauthn-auth-info-max-credential-id-length = 凭据 ID 最大长度
about-webauthn-auth-info-max-credential-count-in-list = 列表中凭据数量上限
about-webauthn-auth-info-pin-protocols = PIN 协议
about-webauthn-auth-info-max-msg-size = 消息最大大小
about-webauthn-auth-info-extensions = 扩展
about-webauthn-auth-info-versions = 版本
about-webauthn-auth-info-null = 不支持
about-webauthn-samples-still-needed =
    { $repeatCount ->
       *[other] 还需采集 { $repeatCount } 个样本。
    }
about-webauthn-ctap2-enroll-feedback-good = 样本良好。
about-webauthn-ctap2-enroll-feedback-too-high = 样本位置过高。
about-webauthn-ctap2-enroll-feedback-too-low = 样本位置过低。
about-webauthn-ctap2-enroll-feedback-too-left = 样本位置过于偏左。
about-webauthn-ctap2-enroll-feedback-too-right = 样本位置过于偏右。
about-webauthn-ctap2-enroll-feedback-too-fast = 采样过快。
about-webauthn-ctap2-enroll-feedback-too-slow = 采样过慢。
about-webauthn-ctap2-enroll-feedback-poor-quality = 样本质量差。
about-webauthn-ctap2-enroll-feedback-too-skewed = 样本变形过大。
about-webauthn-ctap2-enroll-feedback-too-short = 样本过短。
about-webauthn-ctap2-enroll-feedback-merge-failure = 样本合并失败。
about-webauthn-ctap2-enroll-feedback-exists = 样本已存在。
about-webauthn-ctap2-enroll-feedback-no-user-activity = 未检测到用户操作。
about-webauthn-ctap2-enroll-feedback-no-user-presence-transition = 用户未按预期完成采样。
about-webauthn-ctap2-enroll-feedback-other = 样本错误。

### en-US

### Localization for about:webauthn, a security token management page

## Section titles

## Info field texts

## Results label

## Labels

## Buttons

## Authenticator options fields
## Option fields correspond to the CTAP2 option IDs and definitions found in https://fidoalliance.org/specs/fido-v2.1-ps-20210615/fido-client-to-authenticator-protocol-v2.1-ps-20210615.html#option-id

# Shows when boolean value for an option is True. True should not be translated.
about-webauthn-auth-option-true = True
# Shows when boolean value of an option is False. False should not be translated.
about-webauthn-auth-option-false = False

## Authenticator info fields
## Info fields correspond to the CTAP2 authenticatorGetInfo field member name and definitions found in https://fidoalliance.org/specs/fido-v2.1-ps-20210615/fido-client-to-authenticator-protocol-v2.1-ps-20210615.html#authenticatorGetInfo

# AAGUID should not be translated.
about-webauthn-auth-info-aaguid = AAGUID

# Shows when boolean value for an info field is True. True should not be translated.
about-webauthn-auth-info-true = True
# Shows when boolean value for an info field is False. False should not be translated.
about-webauthn-auth-info-false = False

## Bio enrollment sample feedbacks

## Scan (e.g. of fingerprint) was off-center (e.g. too high, too left, etc.).

##
