# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

btp-warning-tracker-classified =
    { $gracePeriodSeconds ->
       *[other] « { $siteHost } » a été classé comme bounce tracker. Sans interaction de l’utilisateur dans les { $gracePeriodSeconds } prochaines secondes, ses données seront purgées.
    }
btp-warning-tracker-purged = Les données de « { $siteHost } » ont récemment été purgées, car ce site a été détecté comme bounce tracker.

### en-US


