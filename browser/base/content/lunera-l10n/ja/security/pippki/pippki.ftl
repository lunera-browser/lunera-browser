# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

password-quality-meter = パスワードの品質メーター
change-device-password-window =
    .title = パスワードの変更
change-password-token = セキュリティデバイス: { $tokenName }
change-password-old = 現在のパスワード:
change-password-new = 新しいパスワード:
change-password-reenter = 新しいパスワード (再入力):
pippki-failed-pw-change = パスワードを変更できません。
pippki-incorrect-pw = 現在のパスワードが正しく入力されていません。もう一度お試しください。
pippki-pw-change-ok = パスワードを変更しました。
pippki-pw-empty-warning = 保存されているパスワードと秘密鍵は保護されません。
pippki-pw-erased-ok = パスワードを削除しました。{ pippki-pw-empty-warning }
pippki-pw-not-wanted = 警告: パスワードを使用しないことが選択されました。{ pippki-pw-empty-warning }
pippki-pw-change2empty-in-fips-mode = 現在 FIPS モードです。FIPS では空でないパスワードが必要です。
reset-primary-password-window2 =
    .title = マスターパスワードのリセット
    .style = min-width: 40em
reset-password-button-label =
    .label = リセット
reset-primary-password-text = マスターパスワードをリセットすると、保存されているウェブとメールのパスワード、個人の証明書、秘密鍵がすべて失われます。マスターパスワードをリセットしてもよろしいですか?
pippki-reset-password-confirmation-title = マスターパスワードのリセット
pippki-reset-password-confirmation-message = マスターパスワードをリセットしました。
download-cert-window2 =
    .title = 証明書のダウンロード
    .style = min-width: 46em
download-cert-message = 新しい認証局 (CA) を信頼するよう求められています。
download-cert-trust-ssl =
    .label = この認証局によるウェブサイトの識別を信頼する
download-cert-trust-email =
    .label = この認証局によるメールユーザーの識別を信頼する
download-cert-message-desc = この認証局を何らかの目的で信頼する前に、その証明書、ポリシー、手続き (入手できる場合) を確認してください。
download-cert-view-cert =
    .label = 表示
download-cert-view-text = CA 証明書を調査
client-auth-window =
    .title = ユーザー識別情報の要求
client-auth-send-no-certificate =
    .label = 証明書を送信しない
client-auth-site-identification = “{ $hostname }” が証明書による本人確認を求めています:
client-auth-cert-details = 選択した証明書の詳細:
client-auth-cert-details-issued-to = 発行対象: { $issuedTo }
client-auth-cert-details-serial-number = シリアル番号: { $serialNumber }
client-auth-cert-details-validity-period = 有効期間: { $notBefore } から { $notAfter } まで
client-auth-cert-details-key-usages = 鍵の用途: { $keyUsages }
client-auth-cert-details-email-addresses = メールアドレス: { $emailAddresses }
client-auth-cert-details-issued-by = 発行者: { $issuedBy }
client-auth-cert-details-stored-on = 保存先: { $storedOn }
client-auth-cert-remember-label = この決定を記憶:
client-auth-cert-remember-never =
    .label = 今回のみ
client-auth-cert-remember-always =
    .label = 常に
client-auth-cert-remember-temporarily =
    .label = このセッションのみ
set-password-window =
    .title = 証明書バックアップ用パスワードの設定
set-password-message = ここで設定する証明書バックアップ用パスワードは、これから作成するバックアップファイルを保護します。バックアップを続けるには、このパスワードを設定する必要があります。
set-password-backup-pw =
    .value = 証明書バックアップ用パスワード:
set-password-repeat-backup-pw =
    .value = 証明書バックアップ用パスワード (再入力):
set-password-reminder = 重要: 証明書バックアップ用パスワードを忘れると、後でこのバックアップを復元できなくなります。安全な場所に記録してください。
protected-auth-window =
    .title = 保護された認証
protected-auth-prompt = セキュリティデバイス ({ $tokenName }) の認証を行ってください。方法はデバイスによって異なります (指紋リーダーを使う、キーパッドでコードを入力するなど)。

### en-US

## Change Password dialog

## Reset Primary Password dialog

## Downloading cert dialog

## Client Authentication Ask dialog

## Set password (p12) dialog

## Protected authentication dialog
