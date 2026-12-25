# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webauthn-pin-invalid-long-prompt =
    { $retriesLeft ->
       *[other] PIN が正しくありません。あと { $retriesLeft } 回失敗すると、このデバイスの認証情報に永久にアクセスできなくなります。
    }
webauthn-pin-invalid-short-prompt = PIN が正しくありません。もう一度お試しください。
webauthn-pin-required-prompt = デバイスの PIN を入力してください。
webauthn-select-sign-result-unknown-account = 不明なアカウント
webauthn-a-passkey-label = パスキーを使用
webauthn-another-passkey-label = 別のパスキーを使用
webauthn-specific-passkey-label = { $domain } のパスキー
webauthn-uv-invalid-long-prompt =
    { $retriesLeft ->
       *[other] ユーザー検証に失敗しました。残り { $retriesLeft } 回です。もう一度お試しください。
    }
webauthn-uv-invalid-short-prompt = ユーザー検証に失敗しました。もう一度お試しください。
webauthn-user-presence-prompt = { $hostname } で続行するには、セキュリティキーに触れてください。
webauthn-register-direct-prompt = { $hostname } がセキュリティキーの拡張情報を要求しています。プライバシーに影響する可能性があります。
webauthn-register-direct-prompt-hint = { -brand-short-name } はこの情報を匿名化できますが、ウェブサイトがこのキーを拒否する場合があります。拒否された場合は、もう一度お試しください。
webauthn-select-sign-result-prompt = { $hostname } のアカウントが複数見つかりました。使用するアカウントを選択するか、キャンセルしてください。
webauthn-select-device-prompt = { $hostname } 用のデバイスが複数見つかりました。1 つ選択してください。
webauthn-device-blocked-prompt = { $hostname } でのユーザー検証に失敗しました。誤った PIN が何度も入力されたため、試行回数がなくなり、デバイスがロックされました。デバイスのリセットが必要です。
webauthn-pin-auth-blocked-prompt = { $hostname } でのユーザー検証に失敗しました。失敗が連続したため、PIN 認証は一時的にブロックされています。デバイスの電源を入れ直してください (一度抜いて差し直してください)。
webauthn-pin-not-set-prompt = { $hostname } でのユーザー検証に失敗しました。デバイスに PIN を設定する必要がある可能性があります。
webauthn-uv-blocked-prompt = { $hostname } でのユーザー検証に失敗しました。失敗が多すぎるため、内蔵のユーザー検証方法はブロックされました。
webauthn-already-registered-prompt = このデバイスはすでに登録されています。別のデバイスをお試しください。
webauthn-cancel = キャンセル
    .accesskey = c
webauthn-allow = 許可
    .accesskey = A
webauthn-block = ブロック
    .accesskey = B
webauthn-continue = 続行
    .accesskey = n
webauthn-related-origin-create-header = { $origin } が { $rpId } のパスキーを作成しようとしています。
webauthn-related-origin-use-header = { $origin } が { $rpId } のパスキーを使用しようとしています。

### en-US

## WebAuthn prompts
