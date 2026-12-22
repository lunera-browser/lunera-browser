# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

connection-window2 =
    .title = 接続設定
    .style =
        { PLATFORM() ->
            [macos] min-width: 44em
           *[other] min-width: 49em
        }
connection-disable-extension =
    .label = 拡張機能を無効にする
connection-proxy-configure = インターネット接続に使うプロキシーの設定
connection-proxy-option-no =
    .label = プロキシーを使用しない
    .accesskey = y
connection-proxy-option-system =
    .label = システムのプロキシー設定を利用する
    .accesskey = U
connection-proxy-option-wpad =
    .label = システムの Web プロキシー自動検出設定を利用する
    .accesskey = g
connection-proxy-option-auto =
    .label = このネットワークのプロキシー設定を自動検出する
    .accesskey = w
connection-proxy-option-manual =
    .label = 手動でプロキシーを設定する
    .accesskey = M
connection-proxy-http = HTTP プロキシー
    .accesskey = x
connection-proxy-http-port = ポート
    .accesskey = P
connection-proxy-https-sharing =
    .label = このプロキシーを HTTPS にも使用する
    .accesskey = s
connection-proxy-https = HTTPS プロキシー
    .accesskey = H
connection-proxy-ssl-port = ポート
    .accesskey = o
connection-proxy-socks = SOCKS ホスト
    .accesskey = C
connection-proxy-socks-port = ポート
    .accesskey = t
connection-proxy-noproxy = プロキシーを使用しないサイト
    .accesskey = N
connection-proxy-noproxy-desc = 例: .mozilla.org, .net.nz, 192.168.1.0/24
connection-proxy-noproxy-localhost-desc-2 = localhost、127.0.0.1/8、::1 への接続にはプロキシーを使用しません。
connection-proxy-autotype =
    .label = 自動プロキシー設定 URL
    .accesskey = A
connection-proxy-reload =
    .label = 再読み込み
    .accesskey = e
connection-proxy-autologin-checkbox =
    .label = パスワードを保存している場合は認証を確認しない
    .accesskey = i
    .tooltiptext = 認証情報を保存しているプロキシーには自動で認証します。認証に失敗した場合は確認されます。
connection-proxy-socks4-remote-dns =
    .label = SOCKS v4 使用時は DNS もプロキシーを経由する
    .accesskey = 4
connection-proxy-socks-remote-dns =
    .label = SOCKS v5 使用時は DNS もプロキシーを経由する
    .accesskey = D
connection-dns-over-https-url-item-default =
    .label = { $name } (既定)
    .tooltiptext = 既定の URL を使用して DNS over HTTPS で名前解決します
connection-dns-over-https-url-custom =
    .label = カスタム
    .accesskey = C
    .tooltiptext = DNS over HTTPS で名前解決する URL を入力してください

### en-US

connection-close-key =
    .key = w

connection-proxy-socks4 =
    .label = SOCKS v4
    .accesskey = K
connection-proxy-socks5 =
    .label = SOCKS v5
    .accesskey = v
