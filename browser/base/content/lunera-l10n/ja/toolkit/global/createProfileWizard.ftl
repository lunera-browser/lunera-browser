# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = プロファイル作成ウィザード
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] はじめに
       *[other] { create-profile-window2.title }の開始
    }
profile-creation-explanation-1 = { -brand-short-name } は設定などの情報をあなたの個人プロファイルに保存します。
profile-creation-explanation-2 = この { -brand-short-name } を他のユーザーと共有している場合は、プロファイルを使ってユーザーごとの情報を分けて管理できます。そのためには、ユーザーごとに自分のプロファイルを作成してください。
profile-creation-explanation-3 = この { -brand-short-name } を使うのがあなただけの場合でも、プロファイルが少なくとも 1 つ必要です。必要に応じて、異なる設定を保存する複数のプロファイルを作成できます。たとえば、仕事用と個人用でプロファイルを分けることができます。
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] プロファイルの作成を始めるには、[続ける] をクリックしてください。
       *[other] プロファイルの作成を始めるには、[次へ] をクリックしてください。
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] 完了
       *[other] { create-profile-window2.title }の完了
    }
profile-creation-intro = 複数のプロファイルを作成した場合は、プロファイル名で区別できます。表示されている名前を使うことも、独自の名前を付けることもできます。
profile-prompt = 新しいプロファイル名を入力してください:
    .accesskey = E
profile-default-name =
    .value = 既定のユーザー
profile-directory-explanation = ユーザー設定などのユーザー関連データは次の場所に保存されます:
create-profile-choose-folder =
    .label = フォルダーを選択…
    .accesskey = C
create-profile-use-default =
    .label = 既定のフォルダーを使用
    .accesskey = U

### en-US

## First wizard page

## Second wizard page
