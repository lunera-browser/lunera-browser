# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

connection-window2 =
    .title = Verbindungseinstellungen
    .style =
        { PLATFORM() ->
            [macos] min-width: 44em
           *[other] min-width: 49em
        }
connection-disable-extension =
    .label = Erweiterung deaktivieren
connection-proxy-configure = Proxy-Zugriff auf das Internet konfigurieren
connection-proxy-option-no =
    .label = Kein Proxy
    .accesskey = i
connection-proxy-option-system =
    .label = Proxy-Einstellungen des Systems verwenden
    .accesskey = s
connection-proxy-option-wpad =
    .label = Web-Proxy-Autodiscovery (WPAD) des Systems verwenden
    .accesskey = W
connection-proxy-option-auto =
    .label = Proxy-Einstellungen für dieses Netzwerk automatisch erkennen
    .accesskey = z
connection-proxy-option-manual =
    .label = Manuelle Proxy-Konfiguration
    .accesskey = M
connection-proxy-http = HTTP-Proxy
    .accesskey = x
connection-proxy-https-sharing =
    .label = Diesen Proxy auch für HTTPS verwenden
    .accesskey = D
connection-proxy-https = HTTPS-Proxy
    .accesskey = H
connection-proxy-socks = SOCKS-Host
    .accesskey = C
connection-proxy-noproxy = Kein Proxy für
    .accesskey = f
connection-proxy-noproxy-desc = Beispiel: .mozilla.org, .net.nz, 192.168.1.0/24
connection-proxy-noproxy-localhost-desc-2 = Verbindungen zu localhost, 127.0.0.1/8 und ::1 laufen nie über einen Proxy.
connection-proxy-autotype =
    .label = Adresse der automatischen Proxy-Konfiguration
    .accesskey = A
connection-proxy-reload =
    .label = Neu laden
    .accesskey = l
connection-proxy-autologin-checkbox =
    .label = Keine Anmeldeabfrage bei gespeichertem Passwort
    .accesskey = g
    .tooltiptext = Mit dieser Option werden Sie ohne Rückfrage bei Proxys angemeldet, für die Zugangsdaten gespeichert sind. Schlägt die Anmeldung fehl, werden Sie gefragt.
connection-proxy-socks4-remote-dns =
    .label = Bei SOCKS v4 den Proxy für DNS-Anfragen verwenden
    .accesskey = 4
connection-proxy-socks-remote-dns =
    .label = Bei SOCKS v5 den Proxy für DNS-Anfragen verwenden
    .accesskey = 5
connection-dns-over-https-url-item-default =
    .label = { $name } (Standard)
    .tooltiptext = Standardadresse für DNS über HTTPS verwenden
connection-dns-over-https-url-custom =
    .label = Benutzerdefiniert
    .accesskey = B
    .tooltiptext = Bevorzugte Adresse für DNS über HTTPS eingeben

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
