# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

btp-warning-tracker-classified =
    { $gracePeriodSeconds ->
       *[other] „{ $siteHost }“ wurde als bounce tracker eingestuft. Wenn innerhalb der nächsten { $gracePeriodSeconds } Sekunden keine Benutzeraktivierung erfolgt, werden die gespeicherten Daten gelöscht.
    }
btp-warning-tracker-purged = Die gespeicherten Daten von „{ $siteHost }“ wurden kürzlich gelöscht, da die Website als bounce tracker erkannt wurde.

### en-US


