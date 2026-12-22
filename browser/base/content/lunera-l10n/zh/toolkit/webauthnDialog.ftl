# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webauthn-pin-invalid-long-prompt =
    { $retriesLeft ->
       *[other] PIN 不正确。您还可尝试 { $retriesLeft } 次,之后将永久无法访问此设备上的凭据。
    }
webauthn-pin-invalid-short-prompt = PIN 不正确。请重试。
webauthn-pin-required-prompt = 请输入您设备的 PIN。
webauthn-select-sign-result-unknown-account = 未知账户
webauthn-a-passkey-label = 使用通行密钥
webauthn-another-passkey-label = 使用其他通行密钥
webauthn-specific-passkey-label = { $domain } 的通行密钥
webauthn-uv-invalid-long-prompt =
    { $retriesLeft ->
       *[other] 用户验证失败。您还可尝试 { $retriesLeft } 次。请重试。
    }
webauthn-uv-invalid-short-prompt = 用户验证失败。请重试。
webauthn-user-presence-prompt = 请触摸您的安全密钥以继续访问 { $hostname }。
webauthn-register-direct-prompt = { $hostname } 正在请求有关您安全密钥的扩展信息,这可能影响您的隐私。
webauthn-register-direct-prompt-hint = { -brand-short-name } 可以为您将其匿名化,但网站可能拒绝此密钥。如果被拒绝,您可以重试。
webauthn-select-sign-result-prompt = 为 { $hostname } 找到了多个账户。请选择要使用的账户,或取消。
webauthn-select-device-prompt = 为 { $hostname } 找到了多个设备。请选择一个。
webauthn-device-blocked-prompt = { $hostname } 上的用户验证失败。错误 PIN 输入次数过多,尝试次数已用完,设备已锁定。需要重置设备。
webauthn-pin-auth-blocked-prompt = { $hostname } 上的用户验证失败。连续失败次数过多,PIN 验证已暂时锁定。请将设备重新上电(拔出后重新插入)。
webauthn-pin-not-set-prompt = { $hostname } 上的用户验证失败。您可能需要为设备设置 PIN。
webauthn-uv-blocked-prompt = { $hostname } 上的用户验证失败。失败次数过多,内置用户验证方式已被锁定。
webauthn-already-registered-prompt = 此设备已注册。请尝试其他设备。
webauthn-cancel = 取消
    .accesskey = c
webauthn-allow = 允许
    .accesskey = A
webauthn-block = 阻止
    .accesskey = B
webauthn-continue = 继续
    .accesskey = n
webauthn-related-origin-create-header = { $origin } 想要为 { $rpId } 创建通行密钥。
webauthn-related-origin-use-header = { $origin } 想要使用 { $rpId } 的通行密钥。

### en-US

## WebAuthn prompts
