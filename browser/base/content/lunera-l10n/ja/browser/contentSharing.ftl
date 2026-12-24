# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-sharing-modal-more-tabs =
    { $count ->
       *[other] 他 { $count } 件
    }
content-sharing-tabs-title =
    { $count ->
       *[other] { $count } 個のタブ
    }
content-sharing-modal-view-page-2 =
    .label = ページをプレビュー
content-sharing-modal-copy-link =
    .label = リンクをコピー
content-sharing-modal-generating-page =
    .label = ページを生成中…
content-sharing-modal-link-copied =
    .label = リンクをコピーしました
content-sharing-modal-sign-in-2 =
    .label = ログインして共有
content-sharing-modal-title-2 = これらのページを誰とでも共有
content-sharing-modal-title-signed-in = リンクを共有できます
content-sharing-modal-description-2 = ログインすると、共有しやすいリンクのページを作成できます。編集や削除はできず、7 日後に期限切れになります。
content-sharing-modal-description-signed-in = リンクをまとめた共有用ページを作成しました。編集や削除はできず、7 日後に期限切れになります。
content-sharing-modal-policy = 共有すると、<a data-l10n-name="aup-link">利用規定</a>に同意したことになります
content-sharing-modal-too-many-links-2 =
    { $count ->
       *[other] 含まれるリンクは { $count } 件までです
    }
content-sharing-modal-no-shareable-links =
    .heading = 共有できるリンクがありません
    .message = 共有できるのはウェブコンテンツへのリンクのみです。
content-sharing-modal-too-many-pages =
    .heading =
        { $count ->
           *[other] { $count } ページを共有しました
        }
    .message = いずれかのページの期限が切れた後で、もう一度お試しください。
content-sharing-modal-some-invalid-links = 一部のリンクは共有できません。
content-sharing-modal-generic-error-2 =
    .heading = 問題が発生しました
    .message = 共有ページを作成できませんでした。後でもう一度お試しください。

### en-US

## Variables
##   $count (number) - The number of tabs
