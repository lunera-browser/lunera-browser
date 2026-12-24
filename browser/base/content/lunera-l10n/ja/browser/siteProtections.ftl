# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-blocking-trackers-view-empty = このサイトでは検出されていません
content-blocking-cookies-blocking-trackers-label = クロスサイトトラッキング Cookie
content-blocking-cookies-blocking-third-party-label = サードパーティ Cookie
content-blocking-cookies-blocking-unvisited-label = 未訪問サイトの Cookie
content-blocking-cookies-blocking-all-label = すべての Cookie
content-blocking-cookies-view-first-party-label = このサイトから
content-blocking-cookies-view-trackers-label = クロスサイトトラッキング Cookie
content-blocking-cookies-view-third-party-label = サードパーティ Cookie
content-blocking-cookies-view-allowed-label =
    .value = 許可
content-blocking-cookies-view-blocked-label =
    .value = ブロック
content-blocking-cookies-view-remove-button =
    .tooltiptext = { $domain } の Cookie の例外を消去します
tracking-protection-icon-active = ソーシャルメディアトラッカー、クロスサイトトラッキング Cookie、フィンガープリント採取をブロックしています。
tracking-protection-icon-active-container =
    .aria-label = { tracking-protection-icon-active }
tracking-protection-icon-disabled = このサイトでは強化型トラッキング防止がオフです。
tracking-protection-icon-disabled-container =
    .aria-label = { tracking-protection-icon-disabled }
tracking-protection-icon-no-trackers-detected = このページでは { -brand-short-name } が認識できるトラッカーは検出されませんでした。
tracking-protection-icon-no-trackers-detected-container =
    .aria-label = { tracking-protection-icon-no-trackers-detected }
protections-header = { $host } の保護状況
protections-blocking-fingerprinters =
    .title = ブロックしたフィンガープリント採取
protections-blocking-cryptominers =
    .title = ブロックした暗号通貨マイニング
protections-blocking-cookies-trackers =
    .title = ブロックしたクロスサイトトラッキング Cookie
protections-blocking-cookies-third-party =
    .title = ブロックしたサードパーティ Cookie
protections-blocking-cookies-all =
    .title = ブロックしたすべての Cookie
protections-blocking-cookies-unvisited =
    .title = ブロックした未訪問サイトの Cookie
protections-blocking-tracking-content =
    .title = ブロックしたトラッキングコンテンツ
protections-blocking-social-media-trackers =
    .title = ブロックしたソーシャルメディアトラッカー
protections-not-blocking-fingerprinters =
    .title = フィンガープリント採取はブロックしていません
protections-not-blocking-cryptominers =
    .title = 暗号通貨マイニングはブロックしていません
protections-not-blocking-cookies-third-party =
    .title = サードパーティ Cookie はブロックしていません
protections-not-blocking-cookies-all =
    .title = Cookie はブロックしていません
protections-not-blocking-cross-site-tracking-cookies =
    .title = クロスサイトトラッキング Cookie はブロックしていません
protections-not-blocking-tracking-content =
    .title = トラッキングコンテンツはブロックしていません
protections-not-blocking-social-media-trackers =
    .title = ソーシャルメディアトラッカーはブロックしていません
protections-footer-blocked-tracker-counter =
    { $trackerCount ->
       *[other] ブロック数: { $trackerCount }
    }
    .tooltiptext = { DATETIME($date, year: "numeric", month: "long", day: "numeric") }から
protections-footer-blocked-tracker-counter-no-tooltip =
    { $trackerCount ->
       *[other] ブロック数: { $trackerCount }
    }
protections-milestone =
    { $trackerCount ->
       *[other] { -brand-short-name } は { DATETIME($date, year: "numeric", month: "long") }から { $trackerCount } 個を超えるトラッカーをブロックしました
    }

### en-US

## Variables:
##   $host (String): the site's hostname

## Blocking and Not Blocking sub-views in the Protections Panel

## Footer and Milestones sections in the Protections Panel
## Variables:
##   $trackerCount (Number): number of trackers blocked
##   $date (Date): the date on which we started counting
