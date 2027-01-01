# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webpage-languages-window2 =
    .title = ウェブページの言語設定
    .style = min-width: 40em
languages-description = ウェブページは複数の言語で提供されている場合があります。表示する言語を優先順に選んでください
languages-customize-spoof-english =
    .label = プライバシー強化のため、英語版のウェブページを要求する
languages-customize-moveup =
    .label = 上へ移動
    .accesskey = U
languages-customize-movedown =
    .label = 下へ移動
    .accesskey = D
languages-customize-remove =
    .label = 削除
    .accesskey = R
languages-customize-select-language =
    .placeholder = 追加する言語を選択…
languages-customize-add =
    .label = 追加
    .accesskey = A
browser-languages-window2 =
    .title = { -brand-short-name } の言語設定
    .style = min-width: 40em
browser-languages-description = { -brand-short-name } は最初の言語を既定として表示し、必要に応じて他の言語を順に使用します。
browser-languages-search = 他の言語を検索…
browser-languages-searching =
    .label = 言語を検索中…
browser-languages-downloading =
    .label = ダウンロード中…
browser-languages-select-language =
    .label = 追加する言語を選択…
    .placeholder = 追加する言語を選択…
browser-languages-installed-label = インストール済みの言語
browser-languages-available-label = 利用できる言語
browser-languages-error = 現在、{ -brand-short-name } は言語を更新できません。インターネット接続を確認するか、もう一度お試しください。

### en-US

languages-close-key =
    .key = w

# The pattern used to generate strings presented to the user in the
# locale selection list.
#
# Example:
#   Icelandic [is]
#   Spanish (Chile) [es-CL]
#
# Variables:
#   $locale (String) - A name of the locale (for example: "Icelandic", "Spanish (Chile)")
#   $code (String) - Locale code of the locale (for example: "is", "es-CL")
languages-code-format =
    .label = { $locale } [{ $code }]

languages-active-code-format =
    .value = { languages-code-format.label }
