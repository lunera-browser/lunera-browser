# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-copy =
    .label = コピー
    .accesskey = C
menu-select-all =
    .label = すべて選択
    .accesskey = A
general-tab =
    .label = 一般
    .accesskey = G
general-title =
    .value = タイトル:
general-url =
    .value = アドレス:
general-type =
    .value = 種類:
general-mode =
    .value = 表示モード:
general-size =
    .value = サイズ:
general-referrer =
    .value = 参照元 URL:
general-modified =
    .value = 更新日時:
general-encoding =
    .value = テキストエンコーディング:
general-meta-name =
    .label = 名前
general-meta-content =
    .label = 内容
media-tab =
    .label = メディア
    .accesskey = M
media-location =
    .value = 場所:
media-text =
    .value = 関連テキスト:
media-alt-header =
    .label = 代替テキスト
media-address =
    .label = アドレス
media-type =
    .label = 種類
media-size =
    .label = サイズ
media-count =
    .label = 数
media-dimension =
    .value = 大きさ:
media-long-desc =
    .value = 詳しい説明:
media-select-all =
    .label = すべて選択
    .accesskey = e
media-save-as =
    .label = 名前を付けて保存…
    .accesskey = A
media-save-image-as =
    .label = 名前を付けて保存…
    .accesskey = v
perm-tab =
    .label = サイト別設定
    .accesskey = P
permissions-for =
    .value = 次のサイトの権限:
security-tab =
    .label = セキュリティ
    .accesskey = S
security-view =
    .label = 証明書を表示
    .accesskey = V
security-view-unknown = 不明
    .value = 不明
security-view-identity =
    .value = ウェブサイトの識別情報
security-view-identity-owner =
    .value = 所有者:
security-view-identity-domain =
    .value = ウェブサイト:
security-view-identity-verifier =
    .value = 認証局:
security-view-identity-validity =
    .value = 有効期限:
security-view-privacy =
    .value = プライバシーと履歴
security-view-qwac =
    .label = 適格証明書を表示
    .accesskey = Q
security-view-privacy-history-value = 今日より前にこのウェブサイトを表示したことがあるか
security-view-privacy-sitedata-value = このウェブサイトはコンピューターに情報を保存しているか
security-view-privacy-clearsitedata =
    .label = Cookie とサイトデータを消去
    .accesskey = C
security-view-privacy-passwords-value = このウェブサイトのパスワードを保存しているか
security-view-privacy-viewpasswords =
    .label = 保存したパスワードを表示
    .accesskey = w
security-view-technical =
    .value = 技術情報
help-button =
    .label = ヘルプ
security-site-data-cookies = はい (Cookie と { $value } { $unit } のサイトデータ)
security-site-data-only = はい ({ $value } { $unit } のサイトデータ)
security-site-data-cookies-only = はい (Cookie)
security-site-data-no = いいえ
image-size-unknown = 不明
page-info-not-specified =
    .value = 指定なし
not-set-alternative-text = 指定なし
not-set-date = 指定なし
media-img = 画像
media-bg-img = 背景
media-border-img = 枠線
media-list-img = 行頭記号
media-cursor = カーソル
media-object = オブジェクト
media-embed = 埋め込み
media-link = アイコン
media-input = 入力
media-video = 動画
media-audio = 音声
saved-passwords-yes = はい
saved-passwords-no = いいえ
no-page-title =
    .value = 無題のページ:
general-quirks-mode =
    .value = 後方互換モード
general-strict-mode =
    .value = 標準準拠モード
page-info-security-no-owner =
    .value = このウェブサイトは所有者情報を提供していません。
media-select-folder = 画像を保存するフォルダーを選択
media-unknown-not-cached =
    .value = 不明 (キャッシュなし)
permissions-use-default =
    .label = 標準設定を使用
general-meta-tags =
    .value =
        { $tags ->
           *[other] メタ ({ $tags } 個のタグ)
        }
security-visits-number =
    { $visits ->
        [0] いいえ
        [one] はい (1 回)
       *[other] はい ({ $visits } 回)
    }
properties-general-size =
    .value =
        { $bytes ->
           *[other] { $kb } KB ({ $bytes } バイト)
        }
media-animated-image-type =
    .value =
        { $frames ->
           *[other] { $type } 画像 (アニメーション、{ $frames } フレーム)
        }
media-image-type =
    .value = { $type } 画像
media-dimensions-scaled =
    .value = { $dimx }px × { $dimy }px ({ $scaledx }px × { $scaledy }px に拡大縮小)
page-info-page =
    .title = ページの情報 — { $website }
page-info-frame =
    .title = フレームの情報 — { $website }

### en-US

page-info-window =
    .style = width: 600px; min-height: 550px;

copy =
    .key = C

select-all =
    .key = A

close-dialog =
    .key = w

## These strings are used to tell the user if the website is storing cookies
## and data on the users computer in the security tab of pageInfo
## Variables:
##   $value (number) - Amount of data being stored
##   $unit (string) - The unit of data being stored (Usually KB)

##

# This string is used to display the size of an image in pixels
# Variables:
#   $dimx (number) - The horizontal size of an image
#   $dimy (number) - The vertical size of an image
media-dimensions =
    .value = { $dimx }px × { $dimy }px

# This string is used to display the size of a media
# file in kilobytes
# Variables:
#   $size (number) - The size of the media file in kilobytes
media-file-size = { $size } KB

## Variables:
##   $website (string) — The url of the website pageInfo is getting info for
