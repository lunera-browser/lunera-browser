# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-copy =
    .label = Kopírovat
    .accesskey = K
menu-select-all =
    .label = Vybrat vše
    .accesskey = V
general-tab =
    .label = Obecné
    .accesskey = O
general-title =
    .value = Název:
general-url =
    .value = Adresa:
general-type =
    .value = Typ:
general-mode =
    .value = Režim vykreslování:
general-size =
    .value = Velikost:
general-referrer =
    .value = Odkazující adresa URL:
general-modified =
    .value = Změněno:
general-encoding =
    .value = Kódování textu:
general-meta-name =
    .label = Název
general-meta-content =
    .label = Obsah
media-tab =
    .label = Média
    .accesskey = M
media-location =
    .value = Umístění:
media-text =
    .value = Související text:
media-alt-header =
    .label = Alternativní text
media-address =
    .label = Adresa
media-type =
    .label = Typ
media-size =
    .label = Velikost
media-count =
    .label = Počet
media-dimension =
    .value = Rozměry:
media-long-desc =
    .value = Dlouhý popis:
media-select-all =
    .label = Vybrat vše
    .accesskey = b
media-save-as =
    .label = Uložit jako…
    .accesskey = U
media-save-image-as =
    .label = Uložit jako…
    .accesskey = j
perm-tab =
    .label = Oprávnění
    .accesskey = p
permissions-for =
    .value = Oprávnění pro:
security-tab =
    .label = Zabezpečení
    .accesskey = Z
security-view =
    .label = Zobrazit certifikát
    .accesskey = c
security-view-unknown = Neznámé
    .value = Neznámé
security-view-identity =
    .value = Identita serveru
security-view-identity-owner =
    .value = Vlastník:
security-view-identity-domain =
    .value = Server:
security-view-identity-verifier =
    .value = Ověřil:
security-view-identity-validity =
    .value = Platnost vyprší:
security-view-privacy =
    .value = Soukromí a historie
security-view-qwac =
    .label = Zobrazit kvalifikovaný certifikát
    .accesskey = k
security-view-privacy-history-value = Navštívili jste tento web už před dneškem?
security-view-privacy-sitedata-value = Ukládá tento web informace do vašeho počítače?
security-view-privacy-clearsitedata =
    .label = Vymazat cookies a data stránky
    .accesskey = y
security-view-privacy-passwords-value = Máte pro tento web uložená hesla?
security-view-privacy-viewpasswords =
    .label = Zobrazit uložená hesla
    .accesskey = h
security-view-technical =
    .value = Technické podrobnosti
help-button =
    .label = Nápověda
security-site-data-cookies = Ano, cookies a { $value } { $unit } dat stránky
security-site-data-only = Ano, { $value } { $unit } dat stránky
security-site-data-cookies-only = Ano, cookies
security-site-data-no = Ne
image-size-unknown = Neznámá
page-info-not-specified =
    .value = Neuvedeno
not-set-alternative-text = Neuvedeno
not-set-date = Neuvedeno
media-img = Obrázek
media-bg-img = Pozadí
media-border-img = Okraj
media-list-img = Odrážka
media-cursor = Kurzor
media-object = Objekt
media-embed = Vložený obsah
media-link = Ikona
media-input = Vstup
media-video = Video
media-audio = Zvuk
saved-passwords-yes = Ano
saved-passwords-no = Ne
no-page-title =
    .value = Stránka bez názvu:
general-quirks-mode =
    .value = Zpětně kompatibilní režim (quirks)
general-strict-mode =
    .value = Režim dodržování standardů
page-info-security-no-owner =
    .value = Tento web neposkytuje informace o svém vlastníkovi.
media-select-folder = Vyberte složku pro uložení obrázků
media-unknown-not-cached =
    .value = Neznámá (není v mezipaměti)
permissions-use-default =
    .label = Použít výchozí
general-meta-tags =
    .value =
        { $tags ->
            [one] Meta (1 značka)
            [few] Meta ({ $tags } značky)
           *[other] Meta ({ $tags } značek)
        }
security-visits-number =
    { $visits ->
        [0] Ne
        [one] Ano, jednou
        [few] Ano, { $visits }krát
       *[other] Ano, { $visits }krát
    }
properties-general-size =
    .value =
        { $bytes ->
            [one] { $kb } KB ({ $bytes } bajt)
            [few] { $kb } KB ({ $bytes } bajty)
           *[other] { $kb } KB ({ $bytes } bajtů)
        }
media-animated-image-type =
    .value =
        { $frames ->
            [one] Obrázek { $type } (animovaný, { $frames } snímek)
            [few] Obrázek { $type } (animovaný, { $frames } snímky)
           *[other] Obrázek { $type } (animovaný, { $frames } snímků)
        }
media-image-type =
    .value = Obrázek { $type }
media-dimensions-scaled =
    .value = { $dimx }px × { $dimy }px (zmenšeno nebo zvětšeno na { $scaledx }px × { $scaledy }px)
media-dimensions =
    .value = { $dimx }px × { $dimy }px
page-info-page =
    .title = Informace o stránce — { $website }
page-info-frame =
    .title = Informace o rámu — { $website }

### en-US

page-info-window =
    .style = width: 600px; min-height: 550px;

copy =
    .key = C

select-all =
    .key = A

close-dialog =
    .key = w

## These strings are used to tell the user if the website is storing cookies
## and data on the users computer in the security tab of pageInfo
## Variables:
##   $value (number) - Amount of data being stored
##   $unit (string) - The unit of data being stored (Usually KB)

##

# This string is used to display the size of a media
# file in kilobytes
# Variables:
#   $size (number) - The size of the media file in kilobytes
media-file-size = { $size } KB

## Variables:
##   $website (string) — The url of the website pageInfo is getting info for
