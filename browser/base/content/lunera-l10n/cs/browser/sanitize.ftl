# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

sanitize-prefs2 =
    .title = Nastavení mazání historie
    .style = min-width: 34em
sanitize-dialog-title2 =
    .title = Vymazání dat o prohlížení a cookies
    .style = min-width: 34em
sanitize-dialog-title =
    .title = Vymazání nedávné historie
    .style = min-width: 34em
sanitize-dialog-title-everything =
    .title = Vymazání celé historie
    .style = min-width: 34em
clear-data-settings-label = Při zavření má { -brand-short-name } automaticky vymazat vše
sanitize-on-shutdown-description = Při zavření aplikace { -brand-short-name } automaticky vymazat všechny zaškrtnuté položky.
clear-time-duration-prefix =
    .value = Vymazat za období:{ " " }
    .accesskey = o
clear-time-duration-prefix2 =
    .value = Kdy:
    .accesskey = K
clear-time-duration-value-last-hour =
    .label = Poslední hodina
clear-time-duration-value-last-2-hours =
    .label = Poslední dvě hodiny
clear-time-duration-value-last-4-hours =
    .label = Poslední čtyři hodiny
clear-time-duration-value-since-midnight =
    .label = Od { $midnightTime }
clear-time-duration-value-today =
    .label = Dnes
clear-time-duration-value-everything =
    .label = Vše
history-section-label = Historie
item-history-and-downloads =
    .label = Historie prohlížení a stahování
    .accesskey = H
item-history-and-downloads-description2 = Vymaže historii stránek a stahování
item-cookies-site-data-with-size =
    .label = Cookies a data stránek ({ $amount } { $unit })
    .accesskey = d
item-cookies-site-data =
    .label = Cookies a data stránek
    .accesskey = d
item-cookies-site-data-description = Může vás odhlásit z webů nebo vyprázdnit nákupní košík
item-active-logins =
    .label = Aktivní přihlášení
    .accesskey = A
item-cache =
    .label = Mezipaměť
    .accesskey = M
item-cached-content-with-size =
    .label = Dočasné soubory a stránky v mezipaměti ({ $amount } { $unit })
    .accesskey = s
item-cached-content =
    .label = Dočasné soubory a stránky v mezipaměti
    .accesskey = s
item-cached-content-description = Vymaže položky, které pomáhají stránkám rychleji se načítat
item-form-search-history =
    .label = Historie formulářů a vyhledávání
    .accesskey = f
item-site-prefs =
    .label = Nastavení stránek
    .accesskey = N
item-formdata-prefs =
    .label = Uložené údaje z formulářů
    .accesskey = U
item-formdata-description = Vymaže údaje, které zadáváte do formulářů, například jména a e-maily
item-site-prefs-description = Obnoví oprávnění a předvolby stránek na původní nastavení
data-section-label = Data
item-site-settings =
    .label = Nastavení stránek
    .accesskey = N
item-offline-apps =
    .label = Data stránek pro režim offline
    .accesskey = o
sanitize-everything-undo-warning = Tuto akci nelze vrátit zpět.
sanitize-button-ok =
    .label = Vymazat nyní
sanitize-button-ok2 =
    .label = Vymazat
sanitize-button-ok-on-shutdown =
    .label = Uložit změny
sanitize-button-clearing =
    .label = Mazání
sanitize-everything-warning = Veškerá historie bude vymazána.
sanitize-selected-warning = Všechny vybrané položky budou vymazány.
sanitize-calculating-size = Počítání…

### en-US

sanitize-prefs-style =
    .style = width: 17em

## clear-time-duration-prefix is followed by a dropdown list, with
## values localized using clear-time-duration-value-* messages.
## clear-time-duration-suffix is left empty in English, but can be
## used in other languages to change the structure of the message.
##
## This results in English:
## Time range to clear: (Last Hour, Today, etc.)

clear-time-duration-suffix =
    .value = { "" }

## These strings are used as section comments and checkboxes
## to select the items to remove

item-cookies =
    .label = Cookies
    .accesskey = C

window-close =
    .key = w
