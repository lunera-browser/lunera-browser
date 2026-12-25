# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = Průvodce vytvořením profilu
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] Úvod
       *[other] { create-profile-window2.title } – vítejte
    }
profile-creation-explanation-1 = { -brand-short-name } ukládá informace o vašem nastavení a předvolbách do vašeho osobního profilu.
profile-creation-explanation-2 = Pokud tuto kopii aplikace { -brand-short-name } sdílíte s dalšími uživateli, můžete pomocí profilů oddělit údaje jednotlivých uživatelů. Každý uživatel by si k tomu měl vytvořit vlastní profil.
profile-creation-explanation-3 = Pokud tuto kopii aplikace { -brand-short-name } používáte sami, musíte mít alespoň jeden profil. Chcete-li, můžete si vytvořit několik profilů pro různé sady nastavení a předvoleb. Můžete mít například oddělené profily pro pracovní a osobní použití.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Vytváření profilu zahájíte klepnutím na Pokračovat.
       *[other] Vytváření profilu zahájíte klepnutím na Další.
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Závěr
       *[other] { create-profile-window2.title } – dokončení
    }
profile-creation-intro = Pokud vytvoříte několik profilů, rozlišíte je podle názvů. Můžete použít zde uvedený název, nebo zadat vlastní.
profile-prompt = Zadejte název nového profilu:
    .accesskey = n
profile-default-name =
    .value = Výchozí uživatel
profile-directory-explanation = Vaše uživatelská nastavení, předvolby a další uživatelská data budou uložena v:
create-profile-choose-folder =
    .label = Vybrat složku…
    .accesskey = V
create-profile-use-default =
    .label = Použít výchozí složku
    .accesskey = P

### en-US

## First wizard page

## Second wizard page
