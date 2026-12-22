# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certmgr-title =
    .title = 証明書マネージャー
certmgr-tab-mine =
    .label = あなたの証明書
certmgr-tab-remembered =
    .label = 個人証明書の選択
certmgr-tab-people =
    .label = 他の人の証明書
certmgr-tab-servers =
    .label = サーバー証明書
certmgr-tab-ca =
    .label = 認証局証明書
certmgr-mine = 以下の認証局が発行した、あなたを識別するための証明書があります
certmgr-remembered = これらの証明書はウェブサイトであなたを識別するために使われます
certmgr-people = 以下の人を識別する証明書が保存されています
certmgr-server = 以下はサーバー証明書エラーの例外です
certmgr-ca = 以下の認証局を識別する証明書が保存されています
certmgr-edit-ca-cert2 =
    .title = CA 証明書の信頼性設定の編集
    .style = min-width: 48em;
certmgr-edit-cert-edit-trust = 信頼性の設定の編集:
certmgr-edit-cert-trust-ssl =
    .label = この証明書をウェブサイトの識別に使用する
certmgr-edit-cert-trust-email =
    .label = この証明書をメールユーザーの識別に使用する
certmgr-delete-cert2 =
    .title = 証明書の削除
    .style = min-width: 48em; min-height: 24em;
certmgr-cert-host =
    .label = ホスト
certmgr-cert-name =
    .label = 証明書名
certmgr-cert-server =
    .label = サーバー
certmgr-token-name =
    .label = セキュリティデバイス
certmgr-begins-label =
    .label = 発行日
certmgr-expires-label =
    .label = 有効期限
certmgr-email =
    .label = メールアドレス
certmgr-serial =
    .label = シリアル番号
certmgr-fingerprint-sha-256 =
    .label = SHA-256 フィンガープリント
certmgr-view =
    .label = 表示…
    .accesskey = V
certmgr-edit =
    .label = 信頼性を編集…
    .accesskey = E
certmgr-export =
    .label = エクスポート…
    .accesskey = x
certmgr-delete =
    .label = 削除…
    .accesskey = D
certmgr-delete-builtin =
    .label = 削除または信頼しない…
    .accesskey = D
certmgr-backup =
    .label = バックアップ…
    .accesskey = B
certmgr-backup-all =
    .label = すべてバックアップ…
    .accesskey = k
certmgr-restore =
    .label = インポート…
    .accesskey = m
certmgr-add-exception =
    .label = 例外を追加…
    .accesskey = x
exception-mgr =
    .title = セキュリティ例外の追加
exception-mgr-extra-button =
    .label = セキュリティ例外を承認
    .accesskey = C
exception-mgr-supplemental-warning = まともな銀行、店舗、その他の公開サイトが、このような操作を求めることはありません。
exception-mgr-cert-location-url =
    .value = URL:
exception-mgr-cert-location-download =
    .label = 証明書を取得
    .accesskey = G
exception-mgr-cert-status-view-cert =
    .label = 表示…
    .accesskey = V
exception-mgr-permanent =
    .label = 次回以降にもこの例外を有効にする
    .accesskey = P
pk11-bad-password = 入力されたパスワードが正しくありません。
pkcs12-decode-err = ファイルをデコードできませんでした。PKCS #12 形式でないか、破損しているか、入力したパスワードが正しくありません。
pkcs12-unknown-err-restore = 不明な理由で PKCS #12 ファイルを復元できませんでした。
pkcs12-unknown-err-backup = 不明な理由で PKCS #12 バックアップファイルを作成できませんでした。
pkcs12-unknown-err = 不明な理由で PKCS #12 の操作に失敗しました。
pkcs12-info-no-smartcard-backup = スマートカードなどのハードウェアセキュリティデバイスから証明書をバックアップすることはできません。
pkcs12-dup-data = 証明書と秘密鍵はセキュリティデバイスにすでに存在します。
choose-p12-backup-file-dialog = バックアップするファイル名
file-browse-pkcs12-spec = PKCS12 ファイル
choose-p12-restore-file-dialog = インポートする証明書ファイル
file-browse-certificate-spec = 証明書ファイル
import-ca-certs-prompt = インポートする CA 証明書を含むファイルを選択してください
import-email-cert-prompt = インポートする他の人のメール証明書を含むファイルを選択してください
edit-trust-ca = 証明書 “{ $certName }” は認証局を表しています。
delete-user-cert-title =
    .title = あなたの証明書の削除
delete-user-cert-confirm = これらの証明書を削除してもよろしいですか?
delete-user-cert-impact = 自分の証明書を削除すると、その証明書で自分を識別できなくなります。
delete-ssl-override-title =
    .title = サーバー証明書の例外の削除
delete-ssl-override-confirm = このサーバー例外を削除してもよろしいですか?
delete-ssl-override-impact = サーバー例外を削除すると、そのサーバーに対する通常のセキュリティ確認が復元され、有効な証明書が必要になります。
delete-ca-cert-title =
    .title = CA 証明書の削除または信頼の取り消し
delete-ca-cert-confirm = これらの CA 証明書の削除が要求されました。組み込みの証明書はすべての信頼が取り消され、削除と同じ効果になります。削除または信頼の取り消しを行ってもよろしいですか?
delete-ca-cert-impact = 認証局 (CA) の証明書を削除または信頼しないようにすると、このアプリケーションはその CA が発行した証明書を信頼しなくなります。
delete-email-cert-title =
    .title = メール証明書の削除
delete-email-cert-confirm = これらの人のメール証明書を削除してもよろしいですか?
delete-email-cert-impact = ある人のメール証明書を削除すると、その人に暗号化メールを送信できなくなります。
cert-with-serial =
    .value = 次のシリアル番号を持つ証明書: { $serialNumber }
send-no-client-certificate = クライアント証明書を送信しない
no-cert-stored-for-override = (保存されていません)
certificate-not-available = (利用できません)
permanent-override = 永続的
temporary-override = 一時的
add-exception-branded-warning = { -brand-short-name } がこのサイトを識別する方法を変更しようとしています。
add-exception-invalid-header = このサイトは不正な情報で自身を識別させようとしています。
add-exception-domain-mismatch-short = 不正なサイト
add-exception-domain-mismatch-long = この証明書は別のサイトのものです。誰かがこのサイトになりすまそうとしている可能性があります。
add-exception-expired-short = 古い情報
add-exception-expired-long = この証明書は現在有効ではありません。盗難や紛失の可能性があり、このサイトになりすますために使われる恐れがあります。
add-exception-unverified-or-bad-signature-short = 不明な身元
add-exception-unverified-or-bad-signature-long = 信頼できる認証局が安全な署名で発行したことを確認できないため、この証明書は信頼されません。
add-exception-valid-short = 有効な証明書
add-exception-valid-long = このサイトは有効で検証済みの識別情報を提供しています。例外を追加する必要はありません。
add-exception-checking-short = 情報を確認中
add-exception-checking-long = このサイトを識別しています…
add-exception-no-cert-short = 情報がありません
add-exception-no-cert-long = このサイトの識別状態を取得できません。
save-cert-as = 証明書をファイルに保存
cert-format-base64 = X.509 証明書 (PEM)
cert-format-base64-chain = 証明書チェーンを含む X.509 証明書 (PEM)
cert-format-der = X.509 証明書 (DER)
cert-format-pkcs7 = X.509 証明書 (PKCS#7)
cert-format-pkcs7-chain = 証明書チェーンを含む X.509 証明書 (PKCS#7)
write-file-failure = ファイルエラー

### en-US

## PKCS#12 file dialogs

## Import certificate(s) file dialog

## For editing certificates trust

## For Deleting Certificates

## Used to show whether an override is temporary or permanent

## Add Security Exception dialog

## Certificate export "Save as" and error dialogs
