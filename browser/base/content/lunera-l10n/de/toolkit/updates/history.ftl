# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

history-title = Update-Verlauf
history-intro = Die folgenden Updates wurden installiert
close-button-label =
    .buttonlabelcancel = Schließen
    .title = Update-Verlauf
no-updates-label = Noch keine Updates installiert
name-header = Name des Updates
date-header = Installationsdatum
type-header = Typ
state-header = Status
update-installed-on = Installiert am: { $date }

### en-US

# Used to display update history
#
# Variables:
#   $name (string) - Name of the update
#   $buildID (string) - Build identifier from the local updates.xml
update-full-build-name = { $name } ({ $buildID })

update-details = Details

# Variables:
#   $status (string) - Status of the last update
update-status = Status: { $status }
