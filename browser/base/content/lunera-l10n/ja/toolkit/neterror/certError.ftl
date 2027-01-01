# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

cert-error-intro = { $hostname } は無効なセキュリティ証明書を使用しています。
cert-error-mitm-intro = ウェブサイトは、認証局が発行する証明書によって身元を証明します。
cert-error-mitm-mozilla = { -brand-short-name } は非営利団体の Mozilla に支えられています。Mozilla は完全にオープンな認証局 (CA) ストアを管理しています。この CA ストアは、認証局が利用者の安全のためのベストプラクティスに従うことを促しています。
cert-error-mitm-connection = { -brand-short-name } は、利用者のオペレーティングシステムが提供する証明書ではなく Mozilla の CA ストアを使用して、接続の安全性を検証します。そのため、ウイルス対策プログラムやネットワークが、Mozilla の CA ストアにない CA が発行した証明書を使って接続を傍受している場合、その接続は安全でないとみなされます。
cert-error-trust-unknown-issuer-intro = 何者かがこのサイトになりすまそうとしている可能性があるため、続行しないでください。
cert-error-trust-unknown-issuer = ウェブサイトは証明書によって身元を証明します。{ $hostname } の証明書は発行者が不明であるか、自己署名されているか、サーバーが正しい中間証明書を送信していないため、{ -brand-short-name } はこのサイトを信頼しません。
cert-error-trust-cert-invalid = 無効な CA 証明書によって発行されているため、この証明書は信頼されません。
cert-error-trust-untrusted-issuer = 発行者の証明書が信頼されていないため、この証明書は信頼されません。
cert-error-trust-signature-algorithm-disabled = 安全でないために無効化された署名アルゴリズムで署名されているため、この証明書は信頼されません。
cert-error-trust-expired-issuer = 発行者の証明書の有効期限が切れているため、この証明書は信頼されません。
cert-error-trust-self-signed = 自己署名されているため、この証明書は信頼されません。
cert-error-trust-certificate-transparency = { $hostname } は公開の証明書の透明性 (Certificate Transparency) の要件を満たしていることを証明できないため、{ -brand-short-name } はこのサイトを信頼しません。
cert-error-revoked-certificate = { $hostname } に提示された証明書は失効していて信頼できないため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-bad-signature = { $hostname } に提示された証明書の署名が無効なため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-key-pinning-failure = { $hostname } に提示された証明書が想定と異なる公開鍵を使用しているため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-bad-der = { $hostname } に提示された証明書が正しくエンコードされていないため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-cert-not-in-name-space = { $hostname } に提示された証明書が、発行元の証明書の名前の制約に従っていないため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-inadequate-cert-type = { $hostname } に提示された証明書はウェブサーバーでの使用が許可されていないため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-path-len-constraint-invalid = { $hostname } に提示された証明書は、ルート証明書までの経路にある中間証明書が多すぎるため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-invalid-key = { $hostname } に提示された証明書の鍵が無効なため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。おそらく、安全を保つには鍵が短すぎます。
cert-error-unknown-critical-extension = { $hostname } に提示された証明書に、対応していない重要な拡張が含まれているため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-extension-value-invalid = { $hostname } に提示された証明書に無効な拡張が含まれているため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-untrusted-issuer = { $hostname } に提示された証明書は、信頼できなくなった認証局が発行したものであるため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-untrusted-cert = { $hostname } に提示された証明書は信頼できないものとされているため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-invalid-integer-encoding = { $hostname } に提示された証明書に整数の無効なエンコードが含まれているため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。よくある原因は、負のシリアル番号、負の RSA 法、必要以上に長いエンコードです。
cert-error-unsupported-keyalg = { $hostname } に提示された証明書の鍵の種類に対応していないため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-issuer-no-longer-trusted = { $hostname } に提示された証明書を発行した認証局は信頼できなくなったため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-signature-algorithm-mismatch = { $hostname } に提示された証明書の署名アルゴリズムが、署名アルゴリズムのフィールドと一致しないため、{ -brand-short-name } はこのサイトへのアクセスをブロックしました。
cert-error-untrusted-default = この証明書は信頼できる発行元のものではありません。
cert-error-domain-mismatch = ウェブサイトは証明書によって身元を証明します。このサイトは { $hostname } には無効な証明書を使用しているため、{ -brand-short-name } はこのサイトを信頼しません。
cert-error-domain-mismatch-single = ウェブサイトは証明書によって身元を証明します。このサイトは { $hostname } には無効な証明書を使用しているため、{ -brand-short-name } はこのサイトを信頼しません。この証明書は <a data-l10n-name="domain-mismatch-link">{ $alt-name }</a> にのみ有効です。
cert-error-domain-mismatch-single-nolink = ウェブサイトは証明書によって身元を証明します。このサイトは { $hostname } には無効な証明書を使用しているため、{ -brand-short-name } はこのサイトを信頼しません。この証明書は { $alt-name } にのみ有効です。
cert-error-domain-mismatch-multiple = ウェブサイトは証明書によって身元を証明します。このサイトは { $hostname } には無効な証明書を使用しているため、{ -brand-short-name } はこのサイトを信頼しません。この証明書は次の名前にのみ有効です: { $subject-alt-names }
cert-error-expired-now = ウェブサイトは、一定期間有効な証明書によって身元を証明します。{ $hostname } の証明書は { $not-after-local-time } に有効期限が切れました。
cert-error-not-yet-valid-now = ウェブサイトは、一定期間有効な証明書によって身元を証明します。{ $hostname } の証明書は { $not-before-local-time } まで有効になりません。
cert-error-code-prefix = エラーコード: { $error }
cert-error-code-prefix-link = エラーコード: <a data-l10n-name="error-code-link">{ $error }</a>
cert-error-ssl-connection-error = { $hostname } への接続中にエラーが発生しました。{ $errorMessage }
cert-error-old-tls-version = このウェブサイトは、{ -brand-short-name } が対応する最低バージョンの TLS 1.2 プロトコルに対応していない可能性があります。
cert-error-details-cert-chain-label = 証明書チェーン:
csp-xfo-blocked-long-desc = 安全のため、{ $hostname } は、ほかのサイトに埋め込まれた状態では { -brand-short-name } でページを表示できないようにしています。このページを表示するには、新しいウィンドウで開く必要があります。
connectionFailure-title = 接続できません
deniedPortAccess-title = このアドレスは制限されています
dnsNotFound-title = このサイトが見つかりません。
internet-connection-offline-title = インターネット接続に問題があるようです。
fileNotFound-title = ファイルが見つかりません
fileAccessDenied-title = ファイルへのアクセスが拒否されました
generic-title = 問題が発生しました
captivePortal-title = ネットワークにログイン
malformedURI-title = このアドレスは正しくないようです。
netInterrupt-title = 接続が中断されました
notCached-title = 文書の有効期限切れ
netOffline-title = オフラインモード
contentEncodingError-title = コンテンツのエンコーディングエラー
unsafeContentType-title = 安全でないファイル形式
netReset-title = 接続がリセットされました
netTimeout-title = 接続がタイムアウトしました
httpErrorPage-title = このサイトに問題があるようです
serverError-title = このサイトに問題があるようです
unknownProtocolFound-title = アドレスを認識できませんでした
proxyConnectFailure-title = プロキシーサーバーが接続を拒否しています
proxyResolveFailure-title = プロキシーサーバーが見つかりません
redirectLoop-title = ページの転送が正しく行われていません
unknownSocketType-title = サーバーから予期しない応答がありました
nssFailure2-title = 安全な接続ができませんでした
csp-xfo-error-title = { -brand-short-name } はこのページを開けません
corruptedContentErrorv2-title = コンテンツ破損エラー
sslv3Used-title = 安全に接続できません
inadequateSecurityError-title = この接続は安全ではありません
blockedByPolicy-title = ブロックされたページ
clockSkewError-title = コンピューターの時計が正しくありません
networkProtocolError-title = ネットワークプロトコルエラー
nssBadCert-title = 警告: セキュリティリスクの可能性があります
nssBadCert-sts-title = 接続しませんでした: セキュリティ上の問題の可能性があります
certerror-mitm-title = ソフトウェアが原因で { -brand-short-name } はこのサイトに安全に接続できません
fp-certerror-page-title = 警告: セキュリティリスク
fp-certerror-body-title = ご注意ください。何か問題があるようです。
fp-certerror-why-site-dangerous = このサイトが危険とみなされる理由
fp-certerror-what-can-you-do = 対処方法
fp-certerror-advanced-title = 詳細
fp-certerror-advanced-button = 詳細
fp-certerror-hide-advanced-button = 詳細を隠す
fp-certerror-override-exception-button-2 = { $hostname } へ進む (危険)
    .accesskey = P
fp-certerror-intro = { -brand-short-name } は <strong>{ $hostname }</strong> に重大なセキュリティ問題の可能性を検出しました。このサイトになりすました何者かが、クレジットカード情報、パスワード、メールアドレスなどを盗もうとするおそれがあります。
fp-certerror-expired-into = { -brand-short-name } は <strong>{ $hostname }</strong> にセキュリティ問題を検出しました。サイトの設定が正しくないか、端末の日付と時刻の設定が間違っています。
fp-certerror-transparency-intro = <strong>{ $hostname }</strong> になりすました何者かが、クレジットカード情報、パスワード、メールアドレスなどを盗もうとするおそれがあります。
fp-certerror-view-certificate-link = サイトの証明書を表示
fp-certerror-return-to-previous-page-recommended-button-2 = 戻る (推奨)
    .accesskey = G
fp-certerror-revoked-why-dangerous-body = { $hostname } に提示された証明書は失効していて信頼できないため、{ -brand-short-name } はこのサイトについて警告しています。
fp-certerror-revoked-what-can-you-do-body = サイト自体に問題がある可能性が高いため、利用者側でできることはおそらくありません。ウェブサイトの管理者に、問題に対処しているか問い合わせることはできます。
fp-certerror-bad-domain-why-dangerous-body = このサイトは安全な接続のみを許可するように設定されていますが、サイトの証明書に問題があります。悪意のある何者かがサイトになりすまそうとしている可能性があります。サイトは、認証局が発行する証明書を使って本物であることを証明します。このサイトの証明書は { $hostname } には無効なため、{ -brand-short-name } はこのサイトを信頼しません。この証明書が有効なのは次の名前のみです: { $validHosts }
fp-certerror-bad-domain-what-can-you-do-body = サイト自体に問題がある可能性が高いため、利用者側でできることはおそらくありません。サイトは、認証局が発行する証明書を使って本物であることを証明します。ただし、企業のネットワークを使用している場合は、サポート担当が詳しい情報を持っているかもしれません。ウイルス対策ソフトウェアを使用している場合は、競合や既知の問題がないか調べてみてください。
fp-certerror-untrusted-issuer-why-dangerous-body = { $hostname } に提示された証明書は、信頼できなくなった認証局が発行したものであるため、{ -brand-short-name } はこのサイトについて警告しています。
fp-certerror-untrusted-issuer-what-can-you-do-body = サイト自体に問題がある可能性が高いため、利用者側でできることはおそらくありません。ウェブサイトの管理者に、問題に対処しているか問い合わせることはできます。
fp-certerror-unknown-issuer-why-dangerous-body = サイトの証明書に問題があります。悪意のある何者かがサイトになりすまそうとしている可能性があります。サイトは、認証局が発行する証明書を使って本物であることを証明します。証明書の発行者が確認できないか、自己署名されているか、サイトが信頼できる中間証明書を送信していないため、{ -brand-short-name } はこのサイトを信頼しません。
fp-certerror-unknown-issuer-what-can-you-do-body = サイト自体に問題がある可能性が高いため、利用者側でできることはおそらくありません。ただし、企業のネットワークを使用している場合は、サポート担当が詳しい情報を持っているかもしれません。ウイルス対策ソフトウェアを使用している場合は、{ -brand-short-name } と連携するための設定が必要な可能性があります。
fp-certerror-self-signed-why-dangerous-body = サイトの証明書に問題があるためです。サイトは、認証局が発行する証明書を使って本物であることを証明します。このサイトの証明書は自己署名されたもので、認められた認証局が発行したものではないため、既定では信頼されません。
fp-certerror-self-signed-what-can-you-do-body = できることはあまりありません。サイト自体に問題がある可能性が高いです。
fp-certerror-self-signed-important-note = 重要: 企業のイントラネットでこのサイトを訪問しようとしている場合は、IT 担当者が自己署名証明書を使用している可能性があります。証明書が本物かどうかの確認は IT 担当者に相談してください。
fp-certerror-expired-why-dangerous-body = サイトは、認証局が発行する証明書を使って本物であることを証明します。証明書の有効期限が { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } に切れているようなので、{ -brand-short-name } はこのサイトを信頼しません。
fp-certerror-not-yet-valid-why-dangerous-body = サイトは、認証局が発行する証明書を使って本物であることを証明します。証明書が { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } まで有効にならないようなので、{ -brand-short-name } はこのサイトを信頼しません。
fp-certerror-expired-what-can-you-do-body = 端末の日付は { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } に設定されています。これが正しい場合、セキュリティの問題はおそらくサイト側にあります。間違っている場合は、端末のシステム設定で変更できます。
fp-cert-error-code = エラーコード: { $error }
fp-datetime = { DATETIME($datetime, month: "short", year: "numeric", day: "numeric") } { DATETIME($datetime, timeStyle: "long") }
fp-certerror-transparency-why-dangerous-body = { $hostname } は公開の証明書の透明性 (Certificate Transparency) の要件を満たしていることを証明できないため、{ -brand-short-name } はこのサイトを信頼しません。
fp-certerror-transparency-what-can-you-do-body = サイト自体に問題がある可能性が高いため、利用者側でできることはおそらくありません。
fp-learn-more-about-secure-connection-failures = 安全な接続の失敗についての詳細
fp-learn-more-about-cert-issues = この種の証明書の問題についての詳細
fp-learn-more-about-time-related-errors = 時刻関連のエラーの解決方法の詳細
fp-certerror-pkix-not-yet-valid-why-dangerous-body = 提示された証明書が { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } { DATETIME($date, timeStyle: "short") } まで有効にならないようなので、{ -brand-short-name } はこのサイトを信頼しません。
fp-certerror-pkix-not-yet-valid-what-can-you-do-body = 端末の時計は { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } { DATETIME($date, timeStyle: "short") } に設定されています。これが正しい場合、セキュリティの問題はおそらくサイト側にあります。間違っている場合は、端末のシステム設定で変更できます。
fp-certerror-invalid-cert-why-dangerous = { $hostname } の所有者がサイトを正しく設定していないため、安全な接続を確立できません。
fp-certerror-clock-skew-intro = コンピューターの日付が { DATETIME($now, dateStyle: "medium") } になっているため、{ -brand-short-name } は安全に接続できません。<strong>{ $hostname }</strong> を訪問するには、システム設定でコンピューターの日付、時刻、タイムゾーンを正しく設定してから、ページを再読み込みしてください。
fp-certerror-clock-skew-what-can-you-do-body = システム設定で、コンピューターの日付、時刻、タイムゾーンを正しく設定してください。現在、コンピューターの日付は { DATETIME($now, dateStyle: "medium") } になっています。

### en-US

## Variables:
##   $hostname (string) - Hostname of the website with cert error.

# Variables:
#   $hasHSTS (Boolean) - Indicates whether HSTS header is present.
cert-error-details-hsts-label = HTTP Strict Transport Security: { $hasHSTS }

# Variables:
#   $hasHPKP (Boolean) - Indicates whether HPKP header is present.
cert-error-details-key-pinning-label = HTTP Public Key Pinning: { $hasHPKP }

## Messages used for certificate error titles

## Felt Privacy V1 Strings

## Variables:
##   $hostname (String) - Hostname of the website to which the user was trying to connect.

##
