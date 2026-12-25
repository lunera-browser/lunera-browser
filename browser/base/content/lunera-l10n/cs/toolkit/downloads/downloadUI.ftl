# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = Zrušit všechna stahování?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Pokud nyní aplikaci ukončíte, bude zrušeno 1 stahování. Opravdu ji chcete ukončit?
        [few] Pokud nyní aplikaci ukončíte, budou zrušena { $downloadsCount } stahování. Opravdu ji chcete ukončit?
       *[other] Pokud nyní aplikaci ukončíte, bude zrušeno { $downloadsCount } stahování. Opravdu ji chcete ukončit?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Pokud nyní aplikaci ukončíte, bude zrušeno 1 stahování. Opravdu ji chcete ukončit?
        [few] Pokud nyní aplikaci ukončíte, budou zrušena { $downloadsCount } stahování. Opravdu ji chcete ukončit?
       *[other] Pokud nyní aplikaci ukončíte, bude zrušeno { $downloadsCount } stahování. Opravdu ji chcete ukončit?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] Neukončovat
       *[other] Neukončovat
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Pokud nyní přejdete do režimu offline, bude zrušeno 1 stahování. Opravdu chcete přejít do režimu offline?
        [few] Pokud nyní přejdete do režimu offline, budou zrušena { $downloadsCount } stahování. Opravdu chcete přejít do režimu offline?
       *[other] Pokud nyní přejdete do režimu offline, bude zrušeno { $downloadsCount } stahování. Opravdu chcete přejít do režimu offline?
    }
download-ui-dont-go-offline-button = Zůstat online
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Pokud nyní zavřete všechna anonymní okna, bude zrušeno 1 stahování. Opravdu chcete anonymní režim opustit?
        [few] Pokud nyní zavřete všechna anonymní okna, budou zrušena { $downloadsCount } stahování. Opravdu chcete anonymní režim opustit?
       *[other] Pokud nyní zavřete všechna anonymní okna, bude zrušeno { $downloadsCount } stahování. Opravdu chcete anonymní režim opustit?
    }
download-ui-dont-leave-private-browsing-button = Zůstat v anonymním režimu
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] Zrušit 1 stahování
        [few] Zrušit { $downloadsCount } stahování
       *[other] Zrušit { $downloadsCount } stahování
    }
download-ui-file-executable-security-warning-title = Otevřít spustitelný soubor?
download-ui-file-executable-security-warning = „{ $executable }“ je spustitelný soubor. Spustitelné soubory mohou obsahovat viry nebo jiný škodlivý kód, který může poškodit váš počítač. Při otevírání tohoto souboru buďte opatrní. Opravdu chcete spustit „{ $executable }“?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
