# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

connection-window2 =
    .title = Verbindingsinstellingen
    .style =
        { PLATFORM() ->
            [macos] min-width: 44em
           *[other] min-width: 49em
        }
connection-disable-extension =
    .label = Extensie uitschakelen
connection-proxy-configure = Proxytoegang tot het internet configureren
connection-proxy-option-no =
    .label = Geen proxy
    .accesskey = G
connection-proxy-option-system =
    .label = Proxyinstellingen van systeem gebruiken
    .accesskey = s
connection-proxy-option-wpad =
    .label = Systeeminstelling voor Web Proxy Auto-Discovery gebruiken
    .accesskey = W
connection-proxy-option-auto =
    .label = Proxyinstellingen voor dit netwerk automatisch detecteren
    .accesskey = d
connection-proxy-option-manual =
    .label = Handmatige proxyconfiguratie
    .accesskey = H
connection-proxy-http = HTTP-proxy
    .accesskey = x
connection-proxy-http-port = Poort
    .accesskey = P
connection-proxy-https-sharing =
    .label = Deze proxy ook voor HTTPS gebruiken
    .accesskey = k
connection-proxy-https = HTTPS-proxy
    .accesskey = T
connection-proxy-ssl-port = Poort
    .accesskey = o
connection-proxy-socks = SOCKS-host
    .accesskey = C
connection-proxy-socks-port = Poort
    .accesskey = t
connection-proxy-noproxy = Geen proxy voor
    .accesskey = v
connection-proxy-noproxy-desc = Voorbeeld: .mozilla.org, .net.nz, 192.168.1.0/24
connection-proxy-noproxy-localhost-desc-2 = Verbindingen met localhost, 127.0.0.1/8 en ::1 gaan nooit via een proxy.
connection-proxy-autotype =
    .label = URL voor automatische proxyconfiguratie
    .accesskey = U
connection-proxy-reload =
    .label = Vernieuwen
    .accesskey = e
connection-proxy-autologin-checkbox =
    .label = Niet om authenticatie vragen als het wachtwoord is opgeslagen
    .accesskey = i
    .tooltiptext = Met deze optie word je ongemerkt bij proxy’s geauthenticeerd als je daarvoor aanmeldgegevens hebt opgeslagen. Als de authenticatie mislukt, word je erom gevraagd.
connection-proxy-socks4-remote-dns =
    .label = DNS via proxy bij SOCKS v4
    .accesskey = 4
connection-proxy-socks-remote-dns =
    .label = DNS via proxy bij SOCKS v5
    .accesskey = D
connection-dns-over-https-url-item-default =
    .label = { $name } (standaard)
    .tooltiptext = De standaard-URL gebruiken om DNS over HTTPS op te lossen
connection-dns-over-https-url-custom =
    .label = Aangepast
    .accesskey = A
    .tooltiptext = Voer de URL van je voorkeur in om DNS over HTTPS op te lossen

### en-US

connection-close-key =
    .key = w

connection-proxy-socks4 =
    .label = SOCKS v4
    .accesskey = K
connection-proxy-socks5 =
    .label = SOCKS v5
    .accesskey = v
