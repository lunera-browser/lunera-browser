# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = Alle Downloads abbrechen?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Wenn du jetzt beendest, wird 1 Download abgebrochen. Möchtest du wirklich beenden?
       *[other] Wenn du jetzt beendest, werden { $downloadsCount } Downloads abgebrochen. Möchtest du wirklich beenden?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Wenn du jetzt beendest, wird 1 Download abgebrochen. Möchtest du wirklich beenden?
       *[other] Wenn du jetzt beendest, werden { $downloadsCount } Downloads abgebrochen. Möchtest du wirklich beenden?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] Nicht beenden
       *[other] Nicht beenden
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Wenn du jetzt offline gehst, wird 1 Download abgebrochen. Möchtest du wirklich offline gehen?
       *[other] Wenn du jetzt offline gehst, werden { $downloadsCount } Downloads abgebrochen. Möchtest du wirklich offline gehen?
    }
download-ui-dont-go-offline-button = Online bleiben
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Wenn du jetzt alle privaten Fenster schließt, wird 1 Download abgebrochen. Möchtest du den privaten Modus wirklich verlassen?
       *[other] Wenn du jetzt alle privaten Fenster schließt, werden { $downloadsCount } Downloads abgebrochen. Möchtest du den privaten Modus wirklich verlassen?
    }
download-ui-dont-leave-private-browsing-button = Im privaten Modus bleiben
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] 1 Download abbrechen
       *[other] { $downloadsCount } Downloads abbrechen
    }
download-ui-file-executable-security-warning-title = Ausführbare Datei öffnen?
download-ui-file-executable-security-warning = „{ $executable }“ ist eine ausführbare Datei. Ausführbare Dateien können Viren oder anderen schädlichen Code enthalten, der deinem Computer schaden könnte. Sei beim Öffnen dieser Datei vorsichtig. Möchtest du „{ $executable }“ wirklich starten?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
