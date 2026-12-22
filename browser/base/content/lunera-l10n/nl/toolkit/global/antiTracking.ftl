# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

btp-warning-tracker-classified =
    { $gracePeriodSeconds ->
       *[other] ‘{ $siteHost }’ is aangemerkt als bounce tracker. Als deze binnen de komende { $gracePeriodSeconds } seconden geen gebruikersactivatie ontvangt, wordt de status ervan gewist.
    }
btp-warning-tracker-purged = De status van ‘{ $siteHost }’ is onlangs gewist, omdat deze als bounce tracker is gedetecteerd.

### en-US


