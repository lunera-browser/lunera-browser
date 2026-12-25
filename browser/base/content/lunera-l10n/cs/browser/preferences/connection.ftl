# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

connection-window2 =
    .title = Nastavení připojení
    .style =
        { PLATFORM() ->
            [macos] min-width: 44em
           *[other] min-width: 49em
        }
connection-disable-extension =
    .label = Zakázat rozšíření
connection-proxy-configure = Nastavení proxy pro přístup k internetu
connection-proxy-option-no =
    .label = Bez proxy
    .accesskey = y
connection-proxy-option-system =
    .label = Použít systémové nastavení proxy
    .accesskey = u
connection-proxy-option-wpad =
    .label = Použít systémové zjišťování proxy (WPAD)
    .accesskey = W
connection-proxy-option-auto =
    .label = Automaticky zjistit nastavení proxy v této síti
    .accesskey = j
connection-proxy-option-manual =
    .label = Ruční nastavení proxy
    .accesskey = R
connection-proxy-http = HTTP proxy
    .accesskey = x
connection-proxy-http-port = Port
    .accesskey = P
connection-proxy-https-sharing =
    .label = Použít tuto proxy i pro HTTPS
    .accesskey = i
connection-proxy-https = HTTPS proxy
    .accesskey = H
connection-proxy-ssl-port = Port
    .accesskey = o
connection-proxy-socks = Hostitel SOCKS
    .accesskey = C
connection-proxy-socks-port = Port
    .accesskey = t
connection-proxy-socks4 =
    .label = SOCKS v4
    .accesskey = K
connection-proxy-socks5 =
    .label = SOCKS v5
    .accesskey = v
connection-proxy-noproxy = Nepoužívat proxy pro
    .accesskey = N
connection-proxy-noproxy-desc = Příklad: .mozilla.org, .net.nz, 192.168.1.0/24
connection-proxy-noproxy-localhost-desc-2 = Připojení k localhost, 127.0.0.1/8 a ::1 nikdy nepoužívají proxy.
connection-proxy-autotype =
    .label = URL pro automatické nastavení proxy
    .accesskey = a
connection-proxy-reload =
    .label = Znovu načíst
    .accesskey = Z
connection-proxy-autologin-checkbox =
    .label = Nevyžadovat ověření, pokud je heslo uloženo
    .accesskey = l
    .tooltiptext = S touto volbou budete k proxy, pro které máte uložené údaje, přihlášeni bez dotazu. Pokud ověření selže, budete vyzváni.
connection-proxy-socks4-remote-dns =
    .label = DNS přes proxy při použití SOCKS v4
    .accesskey = 4
connection-proxy-socks-remote-dns =
    .label = DNS přes proxy při použití SOCKS v5
    .accesskey = D
connection-dns-over-https-url-item-default =
    .label = { $name } (výchozí)
    .tooltiptext = Použít výchozí URL pro překlad DNS přes HTTPS
connection-dns-over-https-url-custom =
    .label = Vlastní
    .accesskey = V
    .tooltiptext = Zadejte preferovanou URL pro překlad DNS přes HTTPS

### en-US

connection-close-key =
    .key = w
