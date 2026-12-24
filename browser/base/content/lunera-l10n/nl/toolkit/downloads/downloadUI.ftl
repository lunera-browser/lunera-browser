# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = Alle downloads annuleren?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Als je nu afsluit, wordt 1 download geannuleerd. Weet je zeker dat je wilt afsluiten?
       *[other] Als je nu afsluit, worden { $downloadsCount } downloads geannuleerd. Weet je zeker dat je wilt afsluiten?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Als je nu stopt, wordt 1 download geannuleerd. Weet je zeker dat je wilt stoppen?
       *[other] Als je nu stopt, worden { $downloadsCount } downloads geannuleerd. Weet je zeker dat je wilt stoppen?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] Niet stoppen
       *[other] Niet afsluiten
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Als je nu offline gaat, wordt 1 download geannuleerd. Weet je zeker dat je offline wilt gaan?
       *[other] Als je nu offline gaat, worden { $downloadsCount } downloads geannuleerd. Weet je zeker dat je offline wilt gaan?
    }
download-ui-dont-go-offline-button = Online blijven
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Als je nu alle privévensters sluit, wordt 1 download geannuleerd. Weet je zeker dat je de privémodus wilt verlaten?
       *[other] Als je nu alle privévensters sluit, worden { $downloadsCount } downloads geannuleerd. Weet je zeker dat je de privémodus wilt verlaten?
    }
download-ui-dont-leave-private-browsing-button = In privémodus blijven
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] 1 download annuleren
       *[other] { $downloadsCount } downloads annuleren
    }
download-ui-file-executable-security-warning-title = Uitvoerbaar bestand openen?
download-ui-file-executable-security-warning = ‘{ $executable }’ is een uitvoerbaar bestand. Uitvoerbare bestanden kunnen virussen of andere schadelijke code bevatten die je computer kunnen beschadigen. Wees voorzichtig bij het openen van dit bestand. Weet je zeker dat je ‘{ $executable }’ wilt starten?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
