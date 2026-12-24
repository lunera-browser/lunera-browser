# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = すべてのダウンロードをキャンセルしますか?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] 今終了すると、1 件のダウンロードがキャンセルされます。終了してもよろしいですか?
       *[other] 今終了すると、{ $downloadsCount } 件のダウンロードがキャンセルされます。終了してもよろしいですか?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] 今終了すると、1 件のダウンロードがキャンセルされます。終了してもよろしいですか?
       *[other] 今終了すると、{ $downloadsCount } 件のダウンロードがキャンセルされます。終了してもよろしいですか?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] 終了しない
       *[other] 終了しない
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] 今オフラインにすると、1 件のダウンロードがキャンセルされます。オフラインにしてもよろしいですか?
       *[other] 今オフラインにすると、{ $downloadsCount } 件のダウンロードがキャンセルされます。オフラインにしてもよろしいですか?
    }
download-ui-dont-go-offline-button = オンラインのままにする
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] 今すべてのプライベートウィンドウを閉じると、1 件のダウンロードがキャンセルされます。プライベートモードを終了してもよろしいですか?
       *[other] 今すべてのプライベートウィンドウを閉じると、{ $downloadsCount } 件のダウンロードがキャンセルされます。プライベートモードを終了してもよろしいですか?
    }
download-ui-dont-leave-private-browsing-button = プライベートモードを続ける
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] 1 件のダウンロードをキャンセル
       *[other] { $downloadsCount } 件のダウンロードをキャンセル
    }
download-ui-file-executable-security-warning-title = 実行ファイルを開きますか?
download-ui-file-executable-security-warning = 「{ $executable }」は実行ファイルです。実行ファイルには、コンピューターに害を及ぼすウイルスやその他の悪意のあるコードが含まれている可能性があります。このファイルを開くときは注意してください。「{ $executable }」を起動してもよろしいですか?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
