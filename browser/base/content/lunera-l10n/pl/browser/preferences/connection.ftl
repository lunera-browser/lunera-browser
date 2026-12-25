# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

connection-window2 =
    .title = Ustawienia połączenia
    .style =
        { PLATFORM() ->
            [macos] min-width: 44em
           *[other] min-width: 49em
        }
connection-disable-extension =
    .label = Wyłącz rozszerzenie
connection-proxy-configure = Konfiguracja dostępu do Internetu przez serwer proxy
connection-proxy-option-no =
    .label = Bez serwera proxy
    .accesskey = y
connection-proxy-option-system =
    .label = Użyj systemowych ustawień proxy
    .accesskey = U
connection-proxy-option-wpad =
    .label = Użyj systemowego automatycznego wykrywania proxy (WPAD)
    .accesskey = g
connection-proxy-option-auto =
    .label = Automatycznie wykrywaj ustawienia proxy dla tej sieci
    .accesskey = w
connection-proxy-option-manual =
    .label = Ręczna konfiguracja proxy
    .accesskey = R
connection-proxy-http = Proxy HTTP
    .accesskey = x
connection-proxy-https-sharing =
    .label = Używaj tego proxy także dla HTTPS
    .accesskey = S
connection-proxy-https = Proxy HTTPS
    .accesskey = H
connection-proxy-socks = Host SOCKS
    .accesskey = C
connection-proxy-noproxy = Nie używaj proxy dla
    .accesskey = N
connection-proxy-noproxy-desc = Przykład: .mozilla.org, .net.nz, 192.168.1.0/24
connection-proxy-noproxy-localhost-desc-2 = Połączenia z localhost, 127.0.0.1/8 i ::1 nigdy nie korzystają z proxy.
connection-proxy-autotype =
    .label = Adres URL automatycznej konfiguracji proxy
    .accesskey = A
connection-proxy-reload =
    .label = Odśwież
    .accesskey = e
connection-proxy-autologin-checkbox =
    .label = Nie pytaj o uwierzytelnienie, jeśli hasło jest zachowane
    .accesskey = i
    .tooltiptext = Ta opcja po cichu uwierzytelnia na serwerach proxy, jeśli zachowano dane logowania. Pytanie pojawi się, gdy uwierzytelnienie się nie powiedzie.
connection-proxy-socks4-remote-dns =
    .label = Proxy DNS przy użyciu SOCKS v4
    .accesskey = 4
connection-proxy-socks-remote-dns =
    .label = Proxy DNS przy użyciu SOCKS v5
    .accesskey = D
connection-dns-over-https-url-item-default =
    .label = { $name } (domyślny)
    .tooltiptext = Używaj domyślnego adresu URL do rozwiązywania DNS poprzez HTTPS
connection-dns-over-https-url-custom =
    .label = Własny
    .accesskey = W
    .tooltiptext = Wpisz preferowany adres URL do rozwiązywania DNS poprzez HTTPS

### en-US

connection-close-key =
    .key = w

connection-proxy-http-port = Port
    .accesskey = P

connection-proxy-ssl-port = Port
    .accesskey = o

connection-proxy-socks-port = Port
    .accesskey = t

connection-proxy-socks4 =
    .label = SOCKS v4
    .accesskey = K
connection-proxy-socks5 =
    .label = SOCKS v5
    .accesskey = v
