# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = Zrušit všechna stahování?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Pokud nyní aplikaci ukončíš, bude zrušeno 1 stahování. Opravdu ji chceš ukončit?
        [few] Pokud nyní aplikaci ukončíš, budou zrušena { $downloadsCount } stahování. Opravdu ji chceš ukončit?
       *[other] Pokud nyní aplikaci ukončíš, bude zrušeno { $downloadsCount } stahování. Opravdu ji chceš ukončit?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Pokud nyní aplikaci ukončíš, bude zrušeno 1 stahování. Opravdu ji chceš ukončit?
        [few] Pokud nyní aplikaci ukončíš, budou zrušena { $downloadsCount } stahování. Opravdu ji chceš ukončit?
       *[other] Pokud nyní aplikaci ukončíš, bude zrušeno { $downloadsCount } stahování. Opravdu ji chceš ukončit?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] Neukončovat
       *[other] Neukončovat
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Pokud nyní přejdeš do režimu offline, bude zrušeno 1 stahování. Opravdu chceš přejít do režimu offline?
        [few] Pokud nyní přejdeš do režimu offline, budou zrušena { $downloadsCount } stahování. Opravdu chceš přejít do režimu offline?
       *[other] Pokud nyní přejdeš do režimu offline, bude zrušeno { $downloadsCount } stahování. Opravdu chceš přejít do režimu offline?
    }
download-ui-dont-go-offline-button = Zůstat online
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Pokud nyní zavřeš všechna soukromá okna, bude zrušeno 1 stahování. Opravdu chceš soukromý režim opustit?
        [few] Pokud nyní zavřeš všechna soukromá okna, budou zrušena { $downloadsCount } stahování. Opravdu chceš soukromý režim opustit?
       *[other] Pokud nyní zavřeš všechna soukromá okna, bude zrušeno { $downloadsCount } stahování. Opravdu chceš soukromý režim opustit?
    }
download-ui-dont-leave-private-browsing-button = Zůstat v soukromém režimu
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] Zrušit 1 stahování
        [few] Zrušit { $downloadsCount } stahování
       *[other] Zrušit { $downloadsCount } stahování
    }
download-ui-file-executable-security-warning-title = Otevřít spustitelný soubor?
download-ui-file-executable-security-warning = „{ $executable }“ je spustitelný soubor. Spustitelné soubory mohou obsahovat viry nebo jiný škodlivý kód, který může poškodit tvůj počítač. Při otevírání tohoto souboru buď opatrný. Opravdu chceš spustit „{ $executable }“?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
