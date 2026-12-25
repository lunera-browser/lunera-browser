# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

profiles-title = O profilech
profiles-subtitle = Tato stránka vám pomáhá spravovat profily. Každý profil je samostatný svět s vlastní historií, záložkami, nastavením a doplňky.
profiles-create = Vytvořit nový profil
profiles-restart-title = Restart
profiles-restart-in-safe-mode = Restartovat s vypnutými doplňky…
profiles-restart-normal = Restartovat normálně…
profiles-conflict = Jiná kopie aplikace { -brand-product-name } provedla změny v profilech. Před dalšími změnami musíte { -brand-short-name } restartovat.
profiles-flush-fail-title = Změny nebyly uloženy
profiles-flush-failed = Neočekávaná chyba zabránila uložení vašich změn.
profiles-flush-restart-button = Restartovat { -brand-short-name }
profiles-name = Profil: { $name }
profiles-is-default = Výchozí profil
profiles-rootdir = Kořenová složka
profiles-localdir = Místní složka
profiles-current-profile = Tento profil se právě používá a nelze ho smazat.
profiles-in-use-profile = Tento profil používá jiná aplikace a nelze ho smazat.
profiles-cannot-delete-profile = Profil propojený s jinými profily nelze smazat.
profiles-rename = Přejmenovat
profiles-remove = Odebrat
profiles-set-as-default = Nastavit jako výchozí profil
profiles-launch-profile = Spustit profil v novém prohlížeči
profiles-cannot-set-as-default-title = Výchozí profil nelze nastavit
profiles-cannot-set-as-default-message = Výchozí profil aplikace { -brand-short-name } nelze změnit.
profiles-yes = ano
profiles-no = ne
profiles-rename-profile-title = Přejmenování profilu
profiles-rename-profile = Přejmenovat profil { $name }
profiles-invalid-profile-name-title = Neplatný název profilu
profiles-invalid-profile-name = Název profilu „{ $name }“ není povolen.
profiles-delete-profile-title = Smazání profilu
profiles-delete-profile-confirm =
    Smazáním se profil odebere ze seznamu dostupných profilů a tuto akci nelze vrátit zpět.
    Můžete také smazat datové soubory profilu včetně nastavení, certifikátů a dalších uživatelských dat. Tato volba smaže složku „{ $dir }“ a nelze ji vrátit zpět.
    Chcete smazat datové soubory profilu?
profiles-delete-files = Smazat soubory
profiles-dont-delete-files = Nemazat soubory
profiles-delete-profile-failed-title = Chyba
profiles-delete-profile-failed-message = Při pokusu o smazání tohoto profilu nastala chyba.
profiles-opendir =
    { PLATFORM() ->
        [macos] Zobrazit ve Finderu
        [windows] Otevřít složku
       *[other] Otevřít složku
    }

### en-US

profiles-flush-conflict = { profiles-conflict }
