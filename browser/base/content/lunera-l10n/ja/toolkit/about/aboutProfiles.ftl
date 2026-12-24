# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

profiles-title = プロファイルについて
profiles-subtitle = このページではプロファイルを管理できます。各プロファイルは独立しており、履歴、ブックマーク、設定、アドオンを別々に持ちます。
profiles-create = 新しいプロファイルを作成
profiles-restart-title = 再起動
profiles-restart-in-safe-mode = アドオンを無効にして再起動…
profiles-restart-normal = 通常の再起動…
profiles-conflict = 別の { -brand-product-name } がプロファイルを変更しました。さらに変更する前に { -brand-short-name } を再起動する必要があります。
profiles-flush-fail-title = 変更は保存されていません
profiles-flush-failed = 予期しないエラーにより、変更を保存できませんでした。
profiles-flush-restart-button = { -brand-short-name } を再起動
profiles-name = プロファイル: { $name }
profiles-is-default = 既定のプロファイル
profiles-rootdir = ルートディレクトリー
profiles-localdir = ローカルディレクトリー
profiles-current-profile = これは使用中のプロファイルのため、削除できません。
profiles-in-use-profile = このプロファイルは別のアプリケーションで使用中のため、削除できません。
profiles-cannot-delete-profile = 他のプロファイルとリンクしているプロファイルは削除できません。
profiles-rename = 名前を変更
profiles-remove = 削除
profiles-set-as-default = 既定のプロファイルに設定
profiles-launch-profile = プロファイルを新しいブラウザーで起動
profiles-cannot-set-as-default-title = 既定に設定できません
profiles-cannot-set-as-default-message = { -brand-short-name } の既定のプロファイルは変更できません。
profiles-yes = はい
profiles-no = いいえ
profiles-rename-profile-title = プロファイル名の変更
profiles-rename-profile = プロファイル { $name } の名前を変更
profiles-invalid-profile-name-title = 無効なプロファイル名
profiles-invalid-profile-name = “{ $name }” というプロファイル名は使用できません。
profiles-delete-profile-title = プロファイルの削除
profiles-delete-profile-confirm =
    プロファイルを削除すると、利用できるプロファイルの一覧から除かれ、元に戻せません。
    設定、証明書、その他のユーザー関連データなど、プロファイルのデータファイルも削除できます。この操作ではフォルダー “{ $dir }” が削除され、元に戻せません。
    プロファイルのデータファイルを削除しますか?
profiles-delete-files = ファイルを削除
profiles-dont-delete-files = ファイルを削除しない
profiles-delete-profile-failed-title = エラー
profiles-delete-profile-failed-message = このプロファイルを削除しようとしてエラーが発生しました。
profiles-opendir =
    { PLATFORM() ->
        [macos] Finder に表示
        [windows] フォルダーを開く
       *[other] ディレクトリーを開く
    }

### en-US

profiles-flush-conflict = { profiles-conflict }
