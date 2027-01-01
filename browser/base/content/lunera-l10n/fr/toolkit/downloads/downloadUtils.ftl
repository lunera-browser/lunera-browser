# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-utils-short-minutes =
    { $timeValue ->
        [one] min
       *[other] min
    }
download-utils-short-days =
    { $timeValue ->
        [one] j
       *[other] j
    }
download-utils-status = { $timeLeft } — { $transfer } ({ $rate } { $unit }/s)
download-utils-status-infinite-rate = { $timeLeft } — { $transfer } (très rapide)
download-utils-bytes = octets
download-utils-kilobyte = Ko
download-utils-megabyte = Mo
download-utils-gigabyte = Go
download-utils-transfer-same-units = { $progress } sur { $total } { $totalUnits }
download-utils-transfer-diff-units = { $progress } { $progressUnits } sur { $total } { $totalUnits }
download-utils-time-left-single = { $time } restantes
download-utils-time-left-double = { $time1 } { $time2 } restantes
download-utils-time-few-seconds = Quelques secondes restantes
download-utils-time-unknown = Temps restant inconnu
download-utils-yesterday = Hier

### en-US

## Variables:
## $timeValue (number) - Number of units of time

# Short form for seconds
download-utils-short-seconds =
    { $timeValue ->
        [one] s
       *[other] s
    }

# Short form for hours
download-utils-short-hours =
    { $timeValue ->
        [one] h
       *[other] h
    }

##

# — is the "em dash" (long dash)
# example: 4 minutes left — 1.1 of 11.1 GB
# Variables:
#   $timeLeft (string) - Time left.
#   $transfer (string) - Transfer progress.
download-utils-status-no-rate = { $timeLeft } — { $transfer }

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
