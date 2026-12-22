# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

findbar-next =
    .tooltiptext = 查找此短语的下一处
findbar-previous =
    .tooltiptext = 查找此短语的上一处
findbar-find-button-close =
    .tooltiptext = 关闭查找栏
findbar-highlight-all2 =
    .label = 全部高亮
    .accesskey =
        { PLATFORM() ->
            [macos] l
           *[other] a
        }
    .tooltiptext = 高亮此短语的所有匹配项
findbar-case-sensitive =
    .label = 区分大小写
    .accesskey = C
    .tooltiptext = 搜索时区分大小写
findbar-match-diacritics =
    .label = 匹配变音符号
    .accesskey = i
    .tooltiptext = 区分带重音符号的字母与其基本字母（例如搜索“resume”时，不会匹配“résumé”）
findbar-entire-word =
    .label = 全词匹配
    .accesskey = W
    .tooltiptext = 仅搜索完整单词
findbar-not-found = 找不到该短语
findbar-wrapped-to-top = 已到页面末尾，从开头继续
findbar-wrapped-to-bottom = 已到页面开头，从末尾继续
findbar-normal-find =
    .placeholder = 在页面中查找
findbar-fast-find =
    .placeholder = 快速查找
findbar-fast-find-links =
    .placeholder = 快速查找（仅链接）
findbar-case-sensitive-status =
    .value = （区分大小写）
findbar-match-diacritics-status =
    .value = （匹配变音符号）
findbar-entire-word-status =
    .value = （仅完整单词）
findbar-found-matches =
    .value =
        { $total ->
           *[other] 第 { $current } 项，共 { $total } 项匹配
        }
findbar-found-matches-count-limit =
    .value =
        { $limit ->
           *[other] 匹配超过 { $limit } 项
        }

### en-US

### This file contains the entities needed to use the Find Bar.
