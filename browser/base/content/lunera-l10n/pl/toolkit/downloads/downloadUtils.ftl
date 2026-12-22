# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-utils-short-minutes =
    { $timeValue ->
        [one] min
        [few] min
       *[many] min
    }
download-utils-short-hours =
    { $timeValue ->
        [one] godz.
        [few] godz.
       *[many] godz.
    }
download-utils-short-days =
    { $timeValue ->
        [one] dzień
        [few] dni
       *[many] dni
    }
download-utils-status = { $timeLeft } — { $transfer } ({ $rate } { $unit }/s)
download-utils-status-infinite-rate = { $timeLeft } — { $transfer } (bardzo szybko)
download-utils-bytes = B
download-utils-transfer-same-units = { $progress } z { $total } { $totalUnits }
download-utils-transfer-diff-units = { $progress } { $progressUnits } z { $total } { $totalUnits }
download-utils-time-pair = { $time } { $unit }
download-utils-time-left-single = Pozostało { $time }
download-utils-time-left-double = Pozostało { $time1 } { $time2 }
download-utils-time-few-seconds = Pozostało kilka sekund
download-utils-time-unknown = Nieznany pozostały czas
download-utils-yesterday = Wczoraj

### en-US

## Variables:
## $timeValue (number) - Number of units of time

# Short form for seconds
download-utils-short-seconds =
    { $timeValue ->
        [one] s
       *[other] s
    }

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
