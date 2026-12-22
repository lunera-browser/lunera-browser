# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-webauthn-page-title = WebAuthn について
about-webauthn-info-section-title = デバイス情報
about-webauthn-info-subsection-title = 認証器の情報
about-webauthn-options-subsection-title = 認証器のオプション
about-webauthn-pin-section-title = PIN の管理
about-webauthn-credential-management-section-title = 認証情報の管理
about-webauthn-pin-required-section-title = PIN が必要です
about-webauthn-confirm-deletion-section-title = 削除の確認
about-webauthn-bio-enrollment-section-title = 生体認証の登録
about-webauthn-text-connect-device = セキュリティトークンを接続してください。
about-webauthn-text-select-device = 使用するセキュリティトークンに触れて選択してください。
about-webauthn-text-non-ctap2-device = セキュリティトークンが CTAP2 に対応していないため、オプションを管理できません。
about-webauthn-text-not-available = このプラットフォームでは利用できません。
about-webauthn-bio-enrollment-list-subsection-title = 登録:
about-webauthn-add-bio-enrollment-section-title = 新しい登録を追加
about-webauthn-results-success = 成功しました。
about-webauthn-results-general-error = エラーが発生しました。
about-webauthn-results-pin-invalid-error =
    { $retriesLeft ->
        [0] エラー: PIN が正しくありません。もう一度お試しください。
       *[other] エラー: PIN が正しくありません。もう一度お試しください。残り { $retriesLeft } 回です。
    }
about-webauthn-results-pin-blocked-error = エラー: 誤った PIN が何度も入力されたため、試行回数がなくなり、デバイスがロックされました。デバイスのリセットが必要です。
about-webauthn-results-pin-not-set-error = エラー: PIN が設定されていません。この操作には PIN による保護が必要です。
about-webauthn-results-pin-too-short-error = エラー: 指定された PIN は短すぎます。
about-webauthn-results-pin-too-long-error = エラー: 指定された PIN は長すぎます。
about-webauthn-results-pin-auth-blocked-error = エラー: 失敗が連続したため、PIN 認証は一時的にブロックされています。デバイスの電源を入れ直してください (一度抜いて差し直してください)。
about-webauthn-results-cancelled-by-user-error = エラー: 操作はユーザーによりキャンセルされました。
about-webauthn-new-pin-label = 新しい PIN:
about-webauthn-repeat-pin-label = 新しい PIN (確認):
about-webauthn-current-pin-label = 現在の PIN:
about-webauthn-pin-required-label = PIN を入力してください:
about-webauthn-credential-list-subsection-title = 認証情報:
about-webauthn-enrollment-name-label = 登録名 (省略可):
about-webauthn-enrollment-list-empty = デバイスに登録が見つかりません。
about-webauthn-credential-list-empty = デバイスに認証情報が見つかりません。
about-webauthn-confirm-deletion-label = 次の項目を削除しようとしています:
about-webauthn-current-set-pin-button = PIN を設定
about-webauthn-current-change-pin-button = PIN を変更
about-webauthn-list-credentials-button = 認証情報を一覧表示
about-webauthn-list-bio-enrollments-button = 登録を一覧表示
about-webauthn-add-bio-enrollment-button = 登録を追加
about-webauthn-cancel-button = キャンセル
about-webauthn-delete-button = 削除
about-webauthn-start-enrollment-button = 登録を開始
about-webauthn-update-button = 更新
about-webauthn-auth-option-uv = ユーザー検証
about-webauthn-auth-option-up = ユーザーの存在確認
about-webauthn-auth-option-clientpin = クライアント PIN
about-webauthn-auth-option-rk = 常駐鍵
about-webauthn-auth-option-plat = プラットフォームデバイス
about-webauthn-auth-option-pinuvauthtoken = コマンドの権限 (pinUvAuthToken)
about-webauthn-auth-option-nomcgapermissionswithclientpin = クライアント PIN では MakeCredential / GetAssertion 権限なし
about-webauthn-auth-option-largeblobs = ラージブロブ
about-webauthn-auth-option-ep = エンタープライズアテステーション
about-webauthn-auth-option-bioenroll = 生体認証の登録
about-webauthn-auth-option-userverificationmgmtpreview = 生体認証登録のプロトタイプ (FIDO_2_1_PRE)
about-webauthn-auth-option-uvbioenroll = 生体認証登録の権限
about-webauthn-auth-option-authnrcfg = 認証器の構成
about-webauthn-auth-option-uvacfg = 認証器の構成の権限
about-webauthn-auth-option-credmgmt = 認証情報の管理
about-webauthn-auth-option-credentialmgmtpreview = 認証情報管理のプロトタイプ
about-webauthn-auth-option-setminpinlength = PIN の最小文字数の設定
about-webauthn-auth-option-makecreduvnotrqd = ユーザー検証なしの MakeCredential
about-webauthn-auth-option-alwaysuv = 常にユーザー検証を要求
about-webauthn-auth-option-null = 未対応
about-webauthn-auth-info-vendor-prototype-config-commands = ベンダープロトタイプの構成コマンド
about-webauthn-auth-info-remaining-discoverable-credentials = 検出可能な認証情報の残り数
about-webauthn-auth-info-certifications = 認定
about-webauthn-auth-info-uv-modality = ユーザー検証の方式
about-webauthn-auth-info-preferred-platform-uv-attempts = プラットフォームのユーザー検証の推奨試行回数
about-webauthn-auth-info-max-rpids-for-set-min-pin-length = PIN 最小文字数設定の RP ID 最大数
about-webauthn-auth-info-max-cred-blob-length = 認証情報ブロブの最大長
about-webauthn-auth-info-firmware-version = ファームウェアバージョン
about-webauthn-auth-info-min-pin-length = PIN の最小文字数
about-webauthn-auth-info-force-pin-change = PIN の強制変更
about-webauthn-auth-info-max-ser-large-blob-array = ラージブロブ配列の最大サイズ
about-webauthn-auth-info-algorithms = アルゴリズム
about-webauthn-auth-info-transports = トランスポート
about-webauthn-auth-info-max-credential-id-length = 認証情報 ID の最大長
about-webauthn-auth-info-max-credential-count-in-list = リスト内の認証情報の最大数
about-webauthn-auth-info-pin-protocols = PIN プロトコル
about-webauthn-auth-info-max-msg-size = メッセージの最大サイズ
about-webauthn-auth-info-extensions = 拡張
about-webauthn-auth-info-versions = バージョン
about-webauthn-auth-info-null = 未対応
about-webauthn-samples-still-needed =
    { $repeatCount ->
       *[other] あと { $repeatCount } 回の読み取りが必要です。
    }
about-webauthn-ctap2-enroll-feedback-good = 読み取りは良好です。
about-webauthn-ctap2-enroll-feedback-too-high = 読み取り位置が上すぎます。
about-webauthn-ctap2-enroll-feedback-too-low = 読み取り位置が下すぎます。
about-webauthn-ctap2-enroll-feedback-too-left = 読み取り位置が左すぎます。
about-webauthn-ctap2-enroll-feedback-too-right = 読み取り位置が右すぎます。
about-webauthn-ctap2-enroll-feedback-too-fast = 読み取りが速すぎます。
about-webauthn-ctap2-enroll-feedback-too-slow = 読み取りが遅すぎます。
about-webauthn-ctap2-enroll-feedback-poor-quality = 読み取りの品質が低すぎます。
about-webauthn-ctap2-enroll-feedback-too-skewed = 読み取りのゆがみが大きすぎます。
about-webauthn-ctap2-enroll-feedback-too-short = 読み取りが短すぎます。
about-webauthn-ctap2-enroll-feedback-merge-failure = 読み取りデータの結合に失敗しました。
about-webauthn-ctap2-enroll-feedback-exists = この読み取りデータはすでに存在します。
about-webauthn-ctap2-enroll-feedback-no-user-activity = ユーザーの操作がありません。
about-webauthn-ctap2-enroll-feedback-no-user-presence-transition = 読み取りが想定どおりに完了しませんでした。
about-webauthn-ctap2-enroll-feedback-other = 読み取りエラーです。

### en-US

### Localization for about:webauthn, a security token management page

## Section titles

## Info field texts

## Results label

## Labels

## Buttons

about-webauthn-send-pin-button = OK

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
