# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

taskbar-tab-urlbar-button-open =
    .tooltiptext = Tab zur Taskleiste hinzufügen
taskbar-tab-urlbar-button-close =
    .tooltiptext = Tab von der Taskleiste entfernen
taskbar-tab-urlbar-button-show = Web-App-Seitenaktion anzeigen
taskbar-tab-urlbar-button-hide = Web-App-Seitenaktion ausblenden
taskbar-tab-shortcut-description = Web-App { $name }
taskbar-tab-shortcut-folder = { -brand-short-name } Web-Apps
taskbar-tab-audio-mute =
    .tooltiptext = Tab stummschalten
taskbar-tab-audio-unmute =
    .tooltiptext = Stummschaltung des Tabs aufheben

### en-US

## Taskbar Tab urlbar button, will appear if
## browser.taskbarTabs.enabled = true and the user
## navigates to a website.

## These strings are used as the tooltip for the mute/unmute button.

## These are used as part of the window title, possibly after the content's
## title.
##
## Variables:
##  $name (String): The name of the installed web app.
##  $container (String): The name of the user's container (e.g. 'Work',
##  'Personal').
##  $profile (String): The name of the user's current profile.

taskbar-tab-title-default = { $name } in { -brand-full-name }
taskbar-tab-title-container = { $name } ({ $container }) in { -brand-full-name }
taskbar-tab-title-profile = { $name } in { $profile } — { -brand-full-name }
taskbar-tab-title-container-profile = { $name } ({ $container }) in { $profile } — { -brand-full-name }
