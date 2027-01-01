# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

btp-warning-tracker-classified =
    { $gracePeriodSeconds ->
       *[other] «{ $siteHost }» se ha clasificado como «bounce tracker». Si no recibe una activación del usuario en los próximos { $gracePeriodSeconds } segundos, se purgará su estado.
    }
btp-warning-tracker-purged = El estado de «{ $siteHost }» se ha purgado recientemente porque se ha detectado como «bounce tracker».

### en-US


