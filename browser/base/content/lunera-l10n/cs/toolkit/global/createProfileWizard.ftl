# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = Průvodce vytvořením profilu
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] Úvod
       *[other] { create-profile-window2.title } – vítej
    }
profile-creation-explanation-1 = { -brand-short-name } ukládá informace o tvém nastavení a předvolbách do tvého osobního profilu.
profile-creation-explanation-2 = Pokud tuto kopii aplikace { -brand-short-name } sdílíš s dalšími uživateli, můžeš pomocí profilů oddělit údaje jednotlivých uživatelů. Každý uživatel by si k tomu měl vytvořit vlastní profil.
profile-creation-explanation-3 = Pokud tuto kopii aplikace { -brand-short-name } používáš sám, musíš mít alespoň jeden profil. Chceš-li, můžeš si vytvořit několik profilů pro různé sady nastavení a předvoleb. Můžeš mít například oddělené profily pro pracovní a osobní použití.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Vytváření profilu zahájíš klepnutím na Pokračovat.
       *[other] Vytváření profilu zahájíš klepnutím na Další.
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Závěr
       *[other] { create-profile-window2.title } – dokončení
    }
profile-creation-intro = Pokud vytvoříš několik profilů, rozlišíš je podle názvů. Můžeš použít zde uvedený název, nebo zadat vlastní.
profile-prompt = Zadej název nového profilu:
    .accesskey = n
profile-default-name =
    .value = Výchozí uživatel
profile-directory-explanation = Tvoje uživatelská nastavení, předvolby a další uživatelská data budou uložena v:
create-profile-choose-folder =
    .label = Vybrat složku…
    .accesskey = V
create-profile-use-default =
    .label = Použít výchozí složku
    .accesskey = P

### en-US

## First wizard page

## Second wizard page
