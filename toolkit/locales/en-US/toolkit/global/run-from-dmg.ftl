# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

## Strings for a dialog that may open on macOS before the app's main window
## opens. The dialog prompts the user to allow the app to install itself in an
## appropriate location before relaunching itself from that location if the
## user accepts.

prompt-to-install-title = Move { -brand-short-name } to the Applications folder?
prompt-to-install-message = { -brand-short-name } is running from the disk image. The copy in the Applications folder stays on your Mac after you eject it.
prompt-to-install-yes-button = Move to Applications
prompt-to-install-no-button = Not Now

## Strings for a dialog that opens if the installation failed.

install-failed-title = { -brand-short-name } could not be moved.
install-failed-message = Drag { -brand-short-name } to the Applications folder yourself. Until then, it keeps running from here.

## Strings for a dialog that recommends to the user to start an existing
## installation of the app in the Applications directory if one is detected,
## rather than the app that was double-clicked in a .dmg.

prompt-to-launch-existing-app-title = Open { -brand-short-name } from the Applications folder?
prompt-to-launch-existing-app-message = { -brand-short-name } is already in your Applications folder. To replace it with this version, quit { -brand-short-name } and drag it to Applications in the disk image window.
prompt-to-launch-existing-app-yes-button = Open Installed App
prompt-to-launch-existing-app-no-button = Continue Here
