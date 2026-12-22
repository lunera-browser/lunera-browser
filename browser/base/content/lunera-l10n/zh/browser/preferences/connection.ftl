# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

connection-window2 =
    .title = 连接设置
    .style =
        { PLATFORM() ->
            [macos] min-width: 44em
           *[other] min-width: 49em
        }
connection-disable-extension =
    .label = 禁用扩展
connection-proxy-configure = 配置访问互联网的代理
connection-proxy-option-no =
    .label = 不使用代理
    .accesskey = y
connection-proxy-option-system =
    .label = 使用系统代理设置
    .accesskey = U
connection-proxy-option-wpad =
    .label = 使用系统的 Web 代理自动发现设置
    .accesskey = g
connection-proxy-option-auto =
    .label = 自动检测此网络的代理设置
    .accesskey = w
connection-proxy-option-manual =
    .label = 手动配置代理
    .accesskey = M
connection-proxy-http = HTTP 代理
    .accesskey = x
connection-proxy-http-port = 端口
    .accesskey = P
connection-proxy-https-sharing =
    .label = 也将此代理用于 HTTPS
    .accesskey = s
connection-proxy-https = HTTPS 代理
    .accesskey = H
connection-proxy-ssl-port = 端口
    .accesskey = o
connection-proxy-socks = SOCKS 主机
    .accesskey = C
connection-proxy-socks-port = 端口
    .accesskey = t
connection-proxy-socks4 =
    .label = SOCKS v4
    .accesskey = K
connection-proxy-socks5 =
    .label = SOCKS v5
    .accesskey = v
connection-proxy-noproxy = 不使用代理
    .accesskey = N
connection-proxy-noproxy-desc = 示例：.mozilla.org, .net.nz, 192.168.1.0/24
connection-proxy-noproxy-localhost-desc-2 = 与 localhost、127.0.0.1/8 和 ::1 的连接永远不经过代理。
connection-proxy-autotype =
    .label = 自动代理配置网址
    .accesskey = A
connection-proxy-reload =
    .label = 重新载入
    .accesskey = e
connection-proxy-autologin-checkbox =
    .label = 如果密码已保存，则不提示身份验证
    .accesskey = i
    .tooltiptext = 当您保存了代理的登录凭据时，此选项会自动向代理验证身份。验证失败时会提示您。
connection-proxy-socks4-remote-dns =
    .label = 使用 SOCKS v4 时代理 DNS 查询
    .accesskey = 4
connection-proxy-socks-remote-dns =
    .label = 使用 SOCKS v5 时代理 DNS 查询
    .accesskey = D
connection-dns-over-https-url-item-default =
    .label = { $name }（默认）
    .tooltiptext = 使用默认网址通过 HTTPS 解析 DNS
connection-dns-over-https-url-custom =
    .label = 自定义
    .accesskey = C
    .tooltiptext = 输入您偏好的通过 HTTPS 解析 DNS 的网址

### en-US

connection-close-key =
    .key = w
