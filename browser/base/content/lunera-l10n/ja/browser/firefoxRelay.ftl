# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

firefox-relay-mask-generation-failed = { -relay-brand-name } は新しいマスクを生成できませんでした。HTTP エラーコード: { $status }
firefox-relay-get-reusable-masks-failed = { -relay-brand-name } は再利用できるマスクを見つけられませんでした。HTTP エラーコード: { $status }
firefox-relay-must-login-to-account = { -relay-brand-name } のメールマスクを使うには、アカウントにログインしてください。
firefox-relay-get-unlimited-masks =
    .label = マスクを管理
    .accesskey = M
firefox-relay-reuse-masks-header =
    { $count ->
       *[other] 無料のメールマスク { $count } 個をすべて使いました
    }
firefox-relay-reuse-masks-description-v2 = 既存のマスクを再利用するか、すべてのマスクから別のものを選べます。
firefox-relay-reuse-masks-select-label = 最近のマスクを選択
firefox-relay-see-all-masks =
    .label = すべてのマスクを表示
    .accesskey = S
firefox-relay-dismiss =
    .label = 閉じる
    .accesskey = D
firefox-relay-opt-in-title-1 = メールアドレスを保護:
firefox-relay-opt-in-subtitle-1 = { -relay-brand-name } のメールマスクを使う
firefox-relay-use-mask-title-1 = メールマスクを使う
firefox-relay-use-mask-title = { -relay-brand-name } のメールマスクを使う
firefox-relay-opt-in-title-b = 無料のメールマスクを入手
firefox-relay-opt-in-subtitle-b = 受信トレイを迷惑メールから守る
firefox-relay-opt-in-confirmation-enable-button =
    .label = メールマスクを使う
    .accesskey = U
firefox-relay-opt-in-confirmation-disable =
    .label = 今後表示しない
    .accesskey = D
firefox-relay-opt-in-confirmation-postpone =
    .label = 後で
    .accesskey = N
firefox-relay-and-fxa-opt-in-confirmation-disable =
    .label = 今後表示しない
    .accesskey = D
firefox-relay-and-fxa-opt-in-confirmation-postpone =
    .label = 後で
    .accesskey = N
firefox-relay-and-fxa-popup-notification-header-with-domain = 無料のメールマスクを入手
firefox-relay-and-fxa-popup-notification-first-sentence = 無料の<label data-l10n-name="firefox-relay-learn-more-url">{ -relay-brand-name } メールマスク</label>で本当のアドレスを隠して、受信トレイを迷惑メールから守りましょう。<label data-l10n-name="firefox-fxa-and-relay-offer-domain">このサイト</label>からのメールは、アドレスを隠したまま受信トレイに届きます。
firefox-relay-offer-why-to-use-relay-1 = 無料の<label data-l10n-name="firefox-relay-learn-more-url">{ -relay-brand-name } メールマスク</label>で本当のアドレスを隠して、受信トレイを迷惑メールから守りましょう。<label data-l10n-name="firefox-fxa-and-relay-offer-domain">このサイト</label>からのメールは、アドレスを隠したまま受信トレイに届きます。
firefox-relay-and-fxa-popup-notification-second-sentence-with-domain-and-value-prop = まず、メールマスクを使うにはアカウントを登録するかログインしてください。
firefox-relay-and-fxa-opt-in-confirmation-enable-button-with-domain-and-value-prop =
    .label = 次へ
    .accesskey = N

### en-US

## Error messages for failed HTTP web requests.
## https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status#client_error_responses
## Variables:
##   $status (Number) - HTTP status code, for example 403

##

## The "with-domain" variation of the Relay offer popup

## The "with-domain-and-value-prop" variation of the Relay offer popup
