# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = Alle downloads annuleren?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Als u nu afsluit, wordt 1 download geannuleerd. Weet u zeker dat u wilt afsluiten?
       *[other] Als u nu afsluit, worden { $downloadsCount } downloads geannuleerd. Weet u zeker dat u wilt afsluiten?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Als u nu stopt, wordt 1 download geannuleerd. Weet u zeker dat u wilt stoppen?
       *[other] Als u nu stopt, worden { $downloadsCount } downloads geannuleerd. Weet u zeker dat u wilt stoppen?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] Niet stoppen
       *[other] Niet afsluiten
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Als u nu offline gaat, wordt 1 download geannuleerd. Weet u zeker dat u offline wilt gaan?
       *[other] Als u nu offline gaat, worden { $downloadsCount } downloads geannuleerd. Weet u zeker dat u offline wilt gaan?
    }
download-ui-dont-go-offline-button = Online blijven
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Als u nu alle incognitovensters sluit, wordt 1 download geannuleerd. Weet u zeker dat u de incognitomodus wilt verlaten?
       *[other] Als u nu alle incognitovensters sluit, worden { $downloadsCount } downloads geannuleerd. Weet u zeker dat u de incognitomodus wilt verlaten?
    }
download-ui-dont-leave-private-browsing-button = In incognitomodus blijven
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] 1 download annuleren
       *[other] { $downloadsCount } downloads annuleren
    }
download-ui-file-executable-security-warning-title = Uitvoerbaar bestand openen?
download-ui-file-executable-security-warning = ‘{ $executable }’ is een uitvoerbaar bestand. Uitvoerbare bestanden kunnen virussen of andere schadelijke code bevatten die uw computer kunnen beschadigen. Wees voorzichtig bij het openen van dit bestand. Weet u zeker dat u ‘{ $executable }’ wilt starten?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
