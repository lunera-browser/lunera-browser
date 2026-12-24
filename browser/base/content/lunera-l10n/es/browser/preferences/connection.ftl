# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

connection-window2 =
    .title = Configuración de conexión
    .style =
        { PLATFORM() ->
            [macos] min-width: 44em
           *[other] min-width: 49em
        }
connection-disable-extension =
    .label = Desactivar extensión
connection-proxy-configure = Configurar el acceso a Internet mediante proxy
connection-proxy-option-no =
    .label = Sin proxy
    .accesskey = y
connection-proxy-option-system =
    .label = Usar la configuración de proxy del sistema
    .accesskey = U
connection-proxy-option-wpad =
    .label = Usar la detección automática de proxy web del sistema
    .accesskey = w
connection-proxy-option-auto =
    .label = Detectar automáticamente la configuración de proxy de esta red
    .accesskey = D
connection-proxy-option-manual =
    .label = Configuración manual del proxy
    .accesskey = m
connection-proxy-http = Proxy HTTP
    .accesskey = x
connection-proxy-http-port = Puerto
    .accesskey = P
connection-proxy-https-sharing =
    .label = Usar también este proxy para HTTPS
    .accesskey = b
connection-proxy-https = Proxy HTTPS
    .accesskey = H
connection-proxy-ssl-port = Puerto
    .accesskey = o
connection-proxy-socks = Servidor SOCKS
    .accesskey = C
connection-proxy-socks-port = Puerto
    .accesskey = t
connection-proxy-socks4 =
    .label = SOCKS v4
    .accesskey = K
connection-proxy-socks5 =
    .label = SOCKS v5
    .accesskey = v
connection-proxy-noproxy = Sin proxy para
    .accesskey = n
connection-proxy-noproxy-desc = Ejemplo: .mozilla.org, .net.nz, 192.168.1.0/24
connection-proxy-noproxy-localhost-desc-2 = Las conexiones a localhost, 127.0.0.1/8 y ::1 nunca pasan por el proxy.
connection-proxy-autotype =
    .label = URL de configuración automática del proxy
    .accesskey = a
connection-proxy-reload =
    .label = Recargar
    .accesskey = e
connection-proxy-autologin-checkbox =
    .label = No pedir autenticación si la contraseña está guardada
    .accesskey = i
    .tooltiptext = Esta opción te autentica de forma silenciosa en los proxies cuando tienes credenciales guardadas para ellos. Se te pedirán si la autenticación falla.
connection-proxy-socks4-remote-dns =
    .label = DNS a través del proxy al usar SOCKS v4
    .accesskey = 4
connection-proxy-socks-remote-dns =
    .label = DNS a través del proxy al usar SOCKS v5
    .accesskey = D
connection-dns-over-https-url-item-default =
    .label = { $name } (predeterminado)
    .tooltiptext = Usar la URL predeterminada para resolver DNS sobre HTTPS
connection-dns-over-https-url-custom =
    .label = Personalizado
    .accesskey = l
    .tooltiptext = Escribe la URL que prefieras para resolver DNS sobre HTTPS

### en-US

connection-close-key =
    .key = w
