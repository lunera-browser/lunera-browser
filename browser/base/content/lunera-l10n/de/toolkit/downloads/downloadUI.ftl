# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = Alle Downloads abbrechen?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Wenn Sie jetzt beenden, wird 1 Download abgebrochen. Möchten Sie wirklich beenden?
       *[other] Wenn Sie jetzt beenden, werden { $downloadsCount } Downloads abgebrochen. Möchten Sie wirklich beenden?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Wenn Sie jetzt beenden, wird 1 Download abgebrochen. Möchten Sie wirklich beenden?
       *[other] Wenn Sie jetzt beenden, werden { $downloadsCount } Downloads abgebrochen. Möchten Sie wirklich beenden?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] Nicht beenden
       *[other] Nicht beenden
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Wenn Sie jetzt offline gehen, wird 1 Download abgebrochen. Möchten Sie wirklich offline gehen?
       *[other] Wenn Sie jetzt offline gehen, werden { $downloadsCount } Downloads abgebrochen. Möchten Sie wirklich offline gehen?
    }
download-ui-dont-go-offline-button = Online bleiben
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Wenn Sie jetzt alle Inkognito-Fenster schließen, wird 1 Download abgebrochen. Möchten Sie den Inkognito-Modus wirklich verlassen?
       *[other] Wenn Sie jetzt alle Inkognito-Fenster schließen, werden { $downloadsCount } Downloads abgebrochen. Möchten Sie den Inkognito-Modus wirklich verlassen?
    }
download-ui-dont-leave-private-browsing-button = Im Inkognito-Modus bleiben
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] 1 Download abbrechen
       *[other] { $downloadsCount } Downloads abbrechen
    }
download-ui-file-executable-security-warning-title = Ausführbare Datei öffnen?
download-ui-file-executable-security-warning = „{ $executable }“ ist eine ausführbare Datei. Ausführbare Dateien können Viren oder anderen schädlichen Code enthalten, der Ihrem Computer schaden könnte. Seien Sie beim Öffnen dieser Datei vorsichtig. Möchten Sie „{ $executable }“ wirklich starten?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
