# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-utils-short-seconds =
    { $timeValue ->
       *[other] 秒
    }
download-utils-short-minutes =
    { $timeValue ->
       *[other] 分
    }
download-utils-short-hours =
    { $timeValue ->
       *[other] 時間
    }
download-utils-short-days =
    { $timeValue ->
       *[other] 日
    }
download-utils-status = { $timeLeft } — { $transfer } ({ $rate } { $unit }/秒)
download-utils-status-infinite-rate = { $timeLeft } — { $transfer } (非常に高速)
download-utils-bytes = バイト
download-utils-transfer-same-units = { $progress } / { $total } { $totalUnits }
download-utils-transfer-diff-units = { $progress } { $progressUnits } / { $total } { $totalUnits }
download-utils-time-left-single = 残り { $time }
download-utils-time-left-double = 残り { $time1 } { $time2 }
download-utils-time-few-seconds = 残り数秒
download-utils-time-unknown = 残り時間不明
download-utils-yesterday = 昨日

### en-US

## Variables:
## $timeValue (number) - Number of units of time

##

# — is the "em dash" (long dash)
# example: 4 minutes left — 1.1 of 11.1 GB
# Variables:
#   $timeLeft (string) - Time left.
#   $transfer (string) - Transfer progress.
download-utils-status-no-rate = { $timeLeft } — { $transfer }

download-utils-kilobyte = KB
download-utils-megabyte = MB
download-utils-gigabyte = GB

# example: 111 KB
# Variables:
#   $progress (string) - Progress number.
#   $progressUnits (string) - Unit.
download-utils-transfer-no-total = { $progress } { $progressUnits }

# examples: 1m; 11h
# Variables:
#   $time (string) - Time number.
#   $unit (string) - Time unit.
download-utils-time-pair = { $time }{ $unit }
