# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

graph-week-summary =
    { $count ->
       *[other] 過去 1 週間に { -brand-short-name } は { $count } 個のトラッカーをブロックしました
    }
graph-total-tracker-summary =
    { $count ->
       *[other] { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }以降に <b>{ $count }</b> 個のトラッカーをブロックしました
    }
graph-private-window = { -brand-short-name } はシークレットウィンドウでもトラッカーをブロックし続けますが、ブロックした内容は記録しません。
graph-week-summary-private-window = { -brand-short-name } が今週ブロックしたトラッカー
protection-report-webpage-title = 保護ダッシュボード
protection-report-page-content-title = 保護ダッシュボード
protection-report-page-summary = { -brand-short-name } は閲覧中、裏側であなたのプライバシーを保護できます。これは、オンラインのセキュリティを管理するツールを含む、保護機能のあなた向けのまとめです。
protection-report-page-summary-default = { -brand-short-name } は閲覧中、裏側であなたのプライバシーを保護します。これは、オンラインのセキュリティを管理するツールを含む、保護機能のあなた向けのまとめです。
protection-report-settings-link = プライバシーとセキュリティの設定を管理
etp-card-title-always = 強化型トラッキング防止: 常にオン
etp-card-title-custom-not-blocking = 強化型トラッキング防止: オフ
etp-card-content-description = { -brand-short-name } は、企業がウェブ上であなたをひそかに追跡するのを自動的に防ぎます。
protection-report-etp-card-content-custom-not-blocking = 現在すべての保護がオフです。{ -brand-short-name } の保護設定で、ブロックするトラッカーを選択してください。
protection-report-manage-protections = 設定を管理
graph-today = 今日
graph-legend-description = 今週ブロックした各種類のトラッカーの合計数を示すグラフです。
social-tab-title = ソーシャルメディアのトラッカー
social-tab-contant = ソーシャルネットワークは他のウェブサイトにトラッカーを設置し、オンラインでのあなたの行動や閲覧内容を追跡します。これによりソーシャルメディア企業は、あなたがプロフィールで共有している以上の情報を知ることができます。<a data-l10n-name="learn-more-link">詳細情報</a>
cookie-tab-title = クロスサイトトラッキング Cookie
cookie-tab-content = これらの Cookie はサイトをまたいであなたを追跡し、オンラインでの行動に関するデータを集めます。広告会社や分析会社などの第三者が設定します。クロスサイトトラッキング Cookie をブロックすると、あなたを追いかける広告が減ります。<a data-l10n-name="learn-more-link">詳細情報</a>
tracker-tab-title = トラッキングコンテンツ
tracker-tab-description = ウェブサイトは、トラッキングコードを含む外部の広告、動画、その他のコンテンツを読み込むことがあります。トラッキングコンテンツをブロックするとサイトの読み込みが速くなることがありますが、一部のボタン、フォーム、ログイン欄が動作しなくなる可能性があります。<a data-l10n-name="learn-more-link">詳細情報</a>
fingerprinter-tab-title = フィンガープリント採取
fingerprinter-tab-content = フィンガープリント採取は、ブラウザーやコンピューターの設定を収集してあなたのプロファイルを作成します。このデジタル指紋を使って、さまざまなウェブサイトをまたいであなたを追跡できます。<a data-l10n-name="learn-more-link">詳細情報</a>
cryptominer-tab-title = 暗号通貨マイナー
cryptominer-tab-content = 暗号通貨マイナーは、あなたのシステムの計算能力を使ってデジタル通貨を採掘します。採掘スクリプトはバッテリーを消耗させ、コンピューターを遅くし、電気代を増やすことがあります。<a data-l10n-name="learn-more-link">詳細情報</a>
protections-close-button2 =
    .aria-label = 閉じる
    .title = 閉じる
mobile-app-title = より多くの端末で広告トラッカーをブロック
mobile-app-card-content = 広告トラッキング防止を内蔵したモバイルブラウザーを利用できます。
mobile-app-links = <a data-l10n-name="android-mobile-inline-link">Android</a> 版と <a data-l10n-name="ios-mobile-inline-link">iOS</a> 版の { -brand-product-name } ブラウザー
lockwise-title = もうパスワードを忘れない
passwords-title-logged-in = パスワードを管理
passwords-header-content = { -brand-product-name } はパスワードをブラウザーに安全に保存します。
lockwise-header-content-logged-in = パスワードを安全に保存し、すべての端末に同期します。
protection-report-passwords-save-passwords-button = パスワードを保存
    .title = パスワードを保存
protection-report-passwords-manage-passwords-button = パスワードを管理
    .title = パスワードを管理
lockwise-scanned-text-breached-logins =
    { $count ->
       *[other] { $count } 件のパスワードが情報漏洩で流出した可能性があります。
    }
lockwise-scanned-text-no-breached-logins =
    { $count ->
       *[other] パスワードは安全に保存されています。
    }
lockwise-how-it-works-link = 仕組み
monitor-title = 情報漏洩に注意
monitor-link = 仕組み
monitor-header-content-no-account = { -monitor-brand-name } で既知の情報漏洩に巻き込まれていないか確認し、新しい漏洩の通知を受け取れます。
monitor-header-content-signed-in = 既知の情報漏洩にあなたの情報が含まれていた場合は { -monitor-brand-name } が警告します。
monitor-sign-up-link = 漏洩の通知に登録
    .title = { -monitor-brand-name } で漏洩の通知に登録
auto-scan = 今日、自動的にスキャンしました
monitor-emails-tooltip =
    .title = { -monitor-brand-short-name } で監視中のメールアドレスを表示
monitor-breaches-tooltip =
    .title = { -monitor-brand-short-name } で既知の情報漏洩を表示
monitor-passwords-tooltip =
    .title = { -monitor-brand-short-name } で流出したパスワードを表示
info-monitored-emails =
    { $count ->
       *[other] 件のメールアドレスを監視中
    }
info-known-breaches-found =
    { $count ->
       *[other] 件の既知の情報漏洩で情報が流出しました
    }
info-known-breaches-resolved =
    { $count ->
       *[other] 件の既知の情報漏洩を解決済みにしました
    }
info-exposed-passwords-found =
    { $count ->
       *[other] 件のパスワードが漏洩全体で流出
    }
info-exposed-passwords-resolved =
    { $count ->
       *[other] 件のパスワードが未解決の漏洩で流出
    }
monitor-no-breaches-title = 朗報です
monitor-no-breaches-description = 既知の漏洩はありません。状況が変わった場合はお知らせします。
monitor-view-report-link = レポートを表示
    .title = { -monitor-brand-short-name } で漏洩を解決
monitor-breaches-unresolved-title = 漏洩を解決してください
monitor-breaches-unresolved-description = 漏洩の詳細を確認して情報を保護する対策をしたら、漏洩を解決済みにできます。
monitor-manage-breaches-link = 漏洩を管理
    .title = { -monitor-brand-short-name } で漏洩を管理
monitor-breaches-resolved-title = 既知の漏洩はすべて解決済みです。
monitor-breaches-resolved-description = あなたのメールアドレスが新たな漏洩に含まれた場合はお知らせします。
monitor-partial-breaches-title =
    { $numBreaches ->
       *[other] { $numBreaches } 件中 { $numBreachesResolved } 件の漏洩を解決済み
    }
monitor-partial-breaches-percentage = { $percentageResolved }% 完了
monitor-partial-breaches-motivation-title-start = 順調な滑り出しです
monitor-partial-breaches-motivation-title-middle = この調子です
monitor-partial-breaches-motivation-title-end = あと少しです。
monitor-partial-breaches-motivation-description = 残りの漏洩を { -monitor-brand-short-name } で解決しましょう。
monitor-resolve-breaches-link = 漏洩を解決
    .title = { -monitor-brand-short-name } で漏洩を解決
bar-tooltip-social =
    .title = ソーシャルメディアのトラッカー
    .aria-label =
        { $count ->
           *[other] ソーシャルメディアのトラッカー { $count } 個 ({ $percentage }%)
        }
bar-tooltip-cookie =
    .title = クロスサイトトラッキング Cookie
    .aria-label =
        { $count ->
           *[other] クロスサイトトラッキング Cookie { $count } 個 ({ $percentage }%)
        }
bar-tooltip-tracker =
    .title = トラッキングコンテンツ
    .aria-label =
        { $count ->
           *[other] トラッキングコンテンツ { $count } 個 ({ $percentage }%)
        }
bar-tooltip-fingerprinter =
    .title = フィンガープリント採取
    .aria-label =
        { $count ->
           *[other] フィンガープリント採取 { $count } 個 ({ $percentage }%)
        }
bar-tooltip-cryptominer =
    .title = 暗号通貨マイナー
    .aria-label =
        { $count ->
           *[other] 暗号通貨マイナー { $count } 個 ({ $percentage }%)
        }
privacy-metrics-title = プライバシー保護
privacy-metrics-blocked-this-week =
    { $count ->
       *[other] 今週 { $count } 件ブロック
    }
privacy-metrics-trackers =
    { $count ->
       *[other] トラッカー { $count } 個
    }
privacy-metrics-fingerprinters =
    { $count ->
       *[other] フィンガープリント採取 { $count } 個
    }
privacy-metrics-cookies =
    { $count ->
       *[other] トラッキング Cookie { $count } 個
    }
privacy-metrics-social =
    { $count ->
       *[other] ソーシャルトラッカー { $count } 個
    }
privacy-metrics-empty = 今週ブロックしたトラッカーはありません。{ -brand-short-name } は閲覧中、次の脅威から保護します。
privacy-metrics-loading = 保護の統計を読み込み中…
privacy-metrics-error = 保護の統計を読み込めません。
privacy-metrics-private-window = { -brand-short-name } はシークレットウィンドウでもトラッカーをブロックし続けますが、ブロックした内容は記録しません。
protections-vpn-title = ブラウザーの外でもプライバシーを保護
protections-vpn-header-content = { -mozilla-vpn-brand-name } で端末全体を保護します。ワンタップですべての通信を暗号化し、現在地を隠します。
protections-get-vpn-link = { -mozilla-vpn-brand-name } を入手
protections-vpn-title-subscribed = VPN: 登録済み
protections-vpn-header-content-subscribed =
    { $count ->
       *[other] { -mozilla-vpn-brand-name } はすべての通信を暗号化して現在地を隠します。最大 { $count } 台の端末で利用できます。登録を最大限に活用するには、<a data-l10n-name="playstore-link">Google Play ストア</a>または <a data-l10n-name="appstore-link">Apple App Store</a> から追加してください。
    }
protections-vpn-banner-header = ブラウザーの外まで広がる保護
protections-vpn-banner-content = { -mozilla-vpn-brand-name } を気軽にお試しください。TechRadar は「速さ、手軽さ、手頃な月額料金で、検討する価値がある」と評しています。
protections-vpn-banner-link = { -mozilla-vpn-brand-name } を入手

### en-US

## The title attribute is used to display the type of protection.
## The aria-label is spoken by screen readers to make the visual graph accessible to blind users.
##
## Variables:
##   $count (Number) - Number of specific trackers
##   $percentage (Number) - Percentage this type of tracker contributes to the whole graph

## VPN promo card and banner
