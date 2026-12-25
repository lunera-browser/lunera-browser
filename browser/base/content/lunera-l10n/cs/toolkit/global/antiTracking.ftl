# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

btp-warning-tracker-classified =
    { $gracePeriodSeconds ->
        [one] Server „{ $siteHost }“ byl klasifikován jako bounce tracker. Pokud během { $gracePeriodSeconds } sekundy nezaznamená aktivitu uživatele, budou jeho uložená data smazána.
        [few] Server „{ $siteHost }“ byl klasifikován jako bounce tracker. Pokud během { $gracePeriodSeconds } sekund nezaznamená aktivitu uživatele, budou jeho uložená data smazána.
       *[other] Server „{ $siteHost }“ byl klasifikován jako bounce tracker. Pokud během { $gracePeriodSeconds } sekund nezaznamená aktivitu uživatele, budou jeho uložená data smazána.
    }
btp-warning-tracker-purged = Uložená data serveru „{ $siteHost }“ byla nedávno smazána, protože byl rozpoznán jako bounce tracker.

### en-US


