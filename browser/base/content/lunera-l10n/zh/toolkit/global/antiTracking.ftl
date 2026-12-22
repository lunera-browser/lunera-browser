# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

btp-warning-tracker-classified =
    { $gracePeriodSeconds ->
       *[other] “{ $siteHost }”已被归类为跳转跟踪器。如果它在接下来的 { $gracePeriodSeconds } 秒内未获得用户激活，其状态将被清除。
    }
btp-warning-tracker-purged = “{ $siteHost }”被检测为跳转跟踪器，其状态近期已被清除。

### en-US


