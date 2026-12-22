# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certificate-viewer-certificate-section-title = 証明書
certificate-viewer-error-message = 証明書の情報が見つからないか、証明書が壊れています。もう一度お試しください。
certificate-viewer-error-title = 問題が発生しました。
certificate-viewer-algorithm = アルゴリズム
certificate-viewer-certificate-authority = 認証局
certificate-viewer-cipher-suite = 暗号スイート
certificate-viewer-common-name = コモンネーム
certificate-viewer-email-address = メールアドレス
certificate-viewer-tab-title = { $firstCertName } の証明書
certificate-viewer-inc-country = 法人設立国
certificate-viewer-country = 国
certificate-viewer-curve = 曲線
certificate-viewer-distribution-point = 配布ポイント
certificate-viewer-dns-name = DNS 名
certificate-viewer-ip-address = IP アドレス
certificate-viewer-other-name = その他の名前
certificate-viewer-exponent = 指数
certificate-viewer-key-exchange-group = 鍵交換グループ
certificate-viewer-key-id = 鍵 ID
certificate-viewer-key-size = 鍵長
certificate-viewer-inc-locality = 法人設立地の市区町村
certificate-viewer-locality = 市区町村
certificate-viewer-location = 場所
certificate-viewer-log-name = ログ名
certificate-viewer-logid = ログ ID
certificate-viewer-method = 方式
certificate-viewer-modulus = モジュラス
certificate-viewer-name = 名前
certificate-viewer-surname = 姓
certificate-viewer-given-name = 名
certificate-viewer-not-after = 有効期限の終了
certificate-viewer-not-before = 有効期限の開始
certificate-viewer-organization = 組織
certificate-viewer-organizational-unit = 部門
certificate-viewer-policy = ポリシー
certificate-viewer-protocol = プロトコル
certificate-viewer-public-value = 公開値
certificate-viewer-purposes = 用途
certificate-viewer-qualifier = 修飾子
certificate-viewer-qualifiers = 修飾子
certificate-viewer-required = 必須
certificate-viewer-unsupported = &lt;未対応&gt;
certificate-viewer-inc-state-province = 法人設立地の都道府県
certificate-viewer-state-province = 都道府県
certificate-viewer-serial-number = シリアル番号
certificate-viewer-signature-algorithm = 署名アルゴリズム
certificate-viewer-signature-scheme = 署名方式
certificate-viewer-timestamp = タイムスタンプ
certificate-viewer-value = 値
certificate-viewer-version = バージョン
certificate-viewer-business-category = 事業分類
certificate-viewer-subject-name = サブジェクト名
certificate-viewer-issuer-name = 発行者名
certificate-viewer-validity = 有効期間
certificate-viewer-subject-alt-names = サブジェクト代替名
certificate-viewer-public-key-info = 公開鍵情報
certificate-viewer-miscellaneous = その他
certificate-viewer-fingerprints = フィンガープリント
certificate-viewer-basic-constraints = 基本制約
certificate-viewer-key-usages = 鍵用途
certificate-viewer-extended-key-usages = 拡張鍵用途
certificate-viewer-ocsp-stapling = OCSP ステープリング
certificate-viewer-subject-key-id = サブジェクト鍵 ID
certificate-viewer-authority-key-id = 認証局鍵 ID
certificate-viewer-authority-info-aia = 認証局情報 (AIA)
certificate-viewer-certificate-policies = 証明書ポリシー
certificate-viewer-embedded-scts = 埋め込み SCT
certificate-viewer-crl-endpoints = CRL エンドポイント
certificate-viewer-download = ダウンロード
certificate-viewer-boolean =
    { $boolean ->
        [true] はい
       *[false] いいえ
    }
certificate-viewer-download-pem = PEM (証明書)
    .download = { $fileName }.pem
certificate-viewer-download-pem-chain = PEM (証明書チェーン)
    .download = { $fileName }-chain.pem
certificate-viewer-critical-extension =
    .title = この拡張は重要 (critical) に指定されています。クライアントがこの拡張を理解できない場合、証明書を拒否しなければなりません。
certificate-viewer-export = エクスポート
    .download = { $fileName }.pem
certificate-viewer-unknown-group-label = (不明)
certificate-viewer-unknown-file-name = 証明書
certificate-viewer-tab-mine = あなたの証明書
certificate-viewer-tab-people = 個人
certificate-viewer-tab-servers = サーバー
certificate-viewer-tab-ca = 認証局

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
