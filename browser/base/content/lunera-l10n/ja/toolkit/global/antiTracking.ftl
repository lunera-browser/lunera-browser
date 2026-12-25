# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

btp-warning-tracker-classified =
    { $gracePeriodSeconds ->
       *[other] 「{ $siteHost }」は bounce tracker に分類されました。今後 { $gracePeriodSeconds } 秒以内にユーザーの操作がない場合、保存された状態は消去されます。
    }
btp-warning-tracker-purged = 「{ $siteHost }」は bounce tracker として検出されたため、保存された状態が最近消去されました。

### en-US


