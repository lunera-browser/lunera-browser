# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-sharing-modal-more-tabs =
    { $count ->
       *[other] 另外 { $count } 个
    }
content-sharing-tabs-title =
    { $count ->
       *[other] { $count } 个标签页
    }
content-sharing-modal-view-page-2 =
    .label = 预览页面
content-sharing-modal-copy-link =
    .label = 复制链接
content-sharing-modal-generating-page =
    .label = 正在生成页面…
content-sharing-modal-link-copied =
    .label = 链接已复制
content-sharing-modal-sign-in-2 =
    .label = 登录后分享
content-sharing-modal-title-2 = 将这些页面分享给任何人
content-sharing-modal-title-signed-in = 您的链接已可分享
content-sharing-modal-description-2 = 登录即可创建一个便于分享的链接页面。该页面无法编辑或删除，7 天后过期。
content-sharing-modal-description-signed-in = 我们已用您的链接创建了一个便于分享的页面。该页面无法编辑或删除，7 天后过期。
content-sharing-modal-policy = 分享即表示您同意我们的<a data-l10n-name="aup-link">可接受使用政策</a>
content-sharing-modal-too-many-links-2 =
    { $count ->
       *[other] 仅会包含 { $count } 个链接
    }
content-sharing-modal-no-shareable-links =
    .heading = 没有可分享的链接
    .message = 只能分享指向网页内容的链接。
content-sharing-modal-too-many-pages =
    .heading =
        { $count ->
           *[other] 您已分享 { $count } 个页面
        }
    .message = 请在某个页面过期后再试。
content-sharing-modal-some-invalid-links = 部分链接无法分享。
content-sharing-modal-generic-error-2 =
    .heading = 出了点问题
    .message = 这次无法创建您的分享页面。请稍后再试。

### en-US

## Variables
##   $count (number) - The number of tabs
