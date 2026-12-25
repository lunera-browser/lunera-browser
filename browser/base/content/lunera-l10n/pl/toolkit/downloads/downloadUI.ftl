# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = Anulować wszystkie pobierania?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Zakończenie programu teraz spowoduje anulowanie 1 pobierania. Czy na pewno zakończyć?
        [few] Zakończenie programu teraz spowoduje anulowanie { $downloadsCount } pobierań. Czy na pewno zakończyć?
       *[many] Zakończenie programu teraz spowoduje anulowanie { $downloadsCount } pobierań. Czy na pewno zakończyć?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Zakończenie programu teraz spowoduje anulowanie 1 pobierania. Czy na pewno zakończyć?
        [few] Zakończenie programu teraz spowoduje anulowanie { $downloadsCount } pobierań. Czy na pewno zakończyć?
       *[many] Zakończenie programu teraz spowoduje anulowanie { $downloadsCount } pobierań. Czy na pewno zakończyć?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] Nie kończ
       *[other] Nie wychodź
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Przejście w tryb offline spowoduje anulowanie 1 pobierania. Czy na pewno przejść w tryb offline?
        [few] Przejście w tryb offline spowoduje anulowanie { $downloadsCount } pobierań. Czy na pewno przejść w tryb offline?
       *[many] Przejście w tryb offline spowoduje anulowanie { $downloadsCount } pobierań. Czy na pewno przejść w tryb offline?
    }
download-ui-dont-go-offline-button = Pozostań online
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Zamknięcie teraz wszystkich okien incognito spowoduje anulowanie 1 pobierania. Czy na pewno opuścić tryb incognito?
        [few] Zamknięcie teraz wszystkich okien incognito spowoduje anulowanie { $downloadsCount } pobierań. Czy na pewno opuścić tryb incognito?
       *[many] Zamknięcie teraz wszystkich okien incognito spowoduje anulowanie { $downloadsCount } pobierań. Czy na pewno opuścić tryb incognito?
    }
download-ui-dont-leave-private-browsing-button = Pozostań w trybie incognito
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] Anuluj 1 pobieranie
        [few] Anuluj { $downloadsCount } pobierania
       *[many] Anuluj { $downloadsCount } pobierań
    }
download-ui-file-executable-security-warning-title = Otworzyć plik wykonywalny?
download-ui-file-executable-security-warning = „{ $executable }” jest plikiem wykonywalnym. Pliki wykonywalne mogą zawierać wirusy lub inny szkodliwy kod, który może zaszkodzić komputerowi. Zachowaj ostrożność przy otwieraniu tego pliku. Czy na pewno uruchomić „{ $executable }”?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
