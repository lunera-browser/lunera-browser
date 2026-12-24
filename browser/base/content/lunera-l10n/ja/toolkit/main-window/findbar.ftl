# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

findbar-next =
    .tooltiptext = 次の一致箇所を検索
findbar-previous =
    .tooltiptext = 前の一致箇所を検索
findbar-find-button-close =
    .tooltiptext = 検索バーを閉じる
findbar-highlight-all2 =
    .label = すべて強調表示
    .accesskey =
        { PLATFORM() ->
            [macos] l
           *[other] a
        }
    .tooltiptext = すべての一致箇所を強調表示
findbar-case-sensitive =
    .label = 大文字/小文字を区別
    .accesskey = C
    .tooltiptext = 大文字と小文字を区別して検索
findbar-match-diacritics =
    .label = 発音区別符号を区別
    .accesskey = i
    .tooltiptext = 発音区別符号の付いた文字と基本の文字を区別します (例えば「resume」を検索すると「résumé」は一致しません)
findbar-entire-word =
    .label = 単語単位
    .accesskey = W
    .tooltiptext = 単語全体が一致するものだけを検索
findbar-not-found = 見つかりませんでした
findbar-wrapped-to-top = ページの末尾に達したため、先頭から検索しました
findbar-wrapped-to-bottom = ページの先頭に達したため、末尾から検索しました
findbar-normal-find =
    .placeholder = ページ内を検索
findbar-fast-find =
    .placeholder = クイック検索
findbar-fast-find-links =
    .placeholder = クイック検索 (リンクのみ)
findbar-case-sensitive-status =
    .value = (大文字/小文字を区別)
findbar-match-diacritics-status =
    .value = (発音区別符号を区別)
findbar-entire-word-status =
    .value = (単語単位)
findbar-found-matches =
    .value =
        { $total ->
           *[other] { $total } 件中 { $current } 件目
        }
findbar-found-matches-count-limit =
    .value =
        { $limit ->
           *[other] { $limit } 件以上一致
        }

### en-US

### This file contains the entities needed to use the Find Bar.
