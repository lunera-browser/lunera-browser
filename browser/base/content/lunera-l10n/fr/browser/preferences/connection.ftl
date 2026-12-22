# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

connection-window2 =
    .title = Paramètres de connexion
    .style =
        { PLATFORM() ->
            [macos] min-width: 44em
           *[other] min-width: 49em
        }
connection-disable-extension =
    .label = Désactiver l’extension
connection-proxy-configure = Configurer l’accès à Internet via un proxy
connection-proxy-option-no =
    .label = Pas de proxy
    .accesskey = y
connection-proxy-option-system =
    .label = Utiliser les paramètres proxy du système
    .accesskey = U
connection-proxy-option-wpad =
    .label = Utiliser le réglage système de découverte automatique du proxy web
    .accesskey = g
connection-proxy-option-auto =
    .label = Détection automatique des paramètres de proxy pour ce réseau
    .accesskey = c
connection-proxy-option-manual =
    .label = Configuration manuelle du proxy
    .accesskey = M
connection-proxy-http = Proxy HTTP
    .accesskey = x
connection-proxy-http-port = Port
    .accesskey = P
connection-proxy-https-sharing =
    .label = Utiliser aussi ce proxy pour HTTPS
    .accesskey = s
connection-proxy-https = Proxy HTTPS
    .accesskey = H
connection-proxy-ssl-port = Port
    .accesskey = o
connection-proxy-socks = Hôte SOCKS
    .accesskey = C
connection-proxy-socks-port = Port
    .accesskey = t
connection-proxy-socks4 =
    .label = SOCKS v4
    .accesskey = K
connection-proxy-socks5 =
    .label = SOCKS v5
    .accesskey = v
connection-proxy-noproxy = Aucun proxy pour
    .accesskey = n
connection-proxy-noproxy-desc = Exemple : .mozilla.org, .net.nz, 192.168.1.0/24
connection-proxy-noproxy-localhost-desc-2 = Les connexions à localhost, 127.0.0.1/8 et ::1 ne passent jamais par un proxy.
connection-proxy-autotype =
    .label = Adresse de configuration automatique du proxy
    .accesskey = A
connection-proxy-reload =
    .label = Actualiser
    .accesskey = e
connection-proxy-autologin-checkbox =
    .label = Ne pas demander d’authentification si le mot de passe est enregistré
    .accesskey = i
    .tooltiptext = Cette option vous authentifie silencieusement auprès des proxys dont vous avez enregistré les identifiants. Une demande s’affichera si l’authentification échoue.
connection-proxy-socks4-remote-dns =
    .label = Proxy DNS avec SOCKS v4
    .accesskey = 4
connection-proxy-socks-remote-dns =
    .label = Proxy DNS avec SOCKS v5
    .accesskey = D
connection-dns-over-https-url-item-default =
    .label = { $name } (par défaut)
    .tooltiptext = Utiliser l’URL par défaut pour la résolution DNS via HTTPS
connection-dns-over-https-url-custom =
    .label = Personnalisé
    .accesskey = P
    .tooltiptext = Saisissez l’URL de votre choix pour la résolution DNS via HTTPS

### en-US

connection-close-key =
    .key = w
