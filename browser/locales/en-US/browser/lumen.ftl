# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

## Lunera profile area at the bottom of the vertical tabs sidebar.

lumen-sidebar-profile-private-name = Guest
lumen-sidebar-profile-private-hint = Nothing is saved
lumen-sidebar-profile-local-hint = Local profile

## Workspaces dropdown in the vertical tabs sidebar and tab context menu.

lumen-ws-none = No workspace
lumen-ws-new = New workspace…
lumen-ws-rename = Rename workspace…
lumen-ws-color = Workspace color
lumen-ws-delete = Delete workspace
lumen-ws-move = Move to workspace
lumen-ws-new-prompt = Name of the new workspace:
lumen-ws-rename-prompt = New name:
lumen-ws-delete-prompt = Delete this workspace? Its tabs move to “No workspace”.
lumen-ws-name-default = Workspace
lumen-ws-color-violet = Violet
lumen-ws-color-blue = Blue
lumen-ws-color-teal = Teal
lumen-ws-color-green = Green
lumen-ws-color-yellow = Yellow
lumen-ws-color-orange = Orange
lumen-ws-color-red = Red
lumen-ws-color-gray = Gray

## Address bar results.

lumen-urlbar-dismiss =
    .title = Remove

## App menu

lumen-appmenu-new-tab =
    .label = New tab
lumen-appmenu-new-window =
    .label = New window
lumen-appmenu-new-private-window =
    .label = New private window
lumen-appmenu-history =
    .label = History
lumen-appmenu-bookmarks =
    .label = Bookmarks
lumen-appmenu-downloads =
    .label = Downloads
lumen-appmenu-find =
    .label = Find in page
lumen-appmenu-zoom =
    .value = Zoom
lumen-appmenu-zoom-out =
    .tooltiptext = Zoom out { PLATFORM() ->
        [macos] (⌘-)
       *[other] (Ctrl+-)
    }
lumen-appmenu-zoom-reset =
    .tooltiptext = Reset { PLATFORM() ->
        [macos] (⌘0)
       *[other] (Ctrl+0)
    }
lumen-appmenu-zoom-in =
    .tooltiptext = Zoom in { PLATFORM() ->
        [macos] (⌘+)
       *[other] (Ctrl++)
    }
lumen-appmenu-fullscreen =
    .tooltiptext = Full screen { PLATFORM() ->
        [macos] (⌃⌘F)
       *[other] (F11)
    }
lumen-appmenu-print =
    .label = Print…
lumen-appmenu-tools =
    .label = Tools
lumen-appmenu-tools-view =
    .title = Tools
lumen-appmenu-appearance =
    .value = Appearance
lumen-appmenu-theme-system =
    .tooltiptext = Automatic
lumen-appmenu-theme-light =
    .tooltiptext = Light
lumen-appmenu-theme-dark =
    .tooltiptext = Dark
lumen-appmenu-settings =
    .label = Settings
lumen-appmenu-devtools =
    .label = Developer tools
lumen-appmenu-quit =
    .label = Quit { -brand-short-name }
lumen-appmenu-screenshot =
    .label = Screenshot
lumen-appmenu-reader =
    .label = Reader view
lumen-appmenu-translate =
    .label = Translate page
lumen-appmenu-pip =
    .label = Picture-in-Picture
lumen-appmenu-permissions =
    .label = Site permissions…

## Site information

lumen-siteinfo-key-connection = Connection
lumen-siteinfo-key-cert = Certificate
lumen-siteinfo-key-trackers = Trackers blocked
lumen-siteinfo-key-rules = Custom filters
lumen-siteinfo-internal = Internal page
lumen-siteinfo-encrypted = Encrypted (HTTPS)
lumen-siteinfo-unencrypted = Not encrypted
lumen-siteinfo-local = On this device, not encrypted
lumen-siteinfo-connection-local = Local connection
lumen-siteinfo-cert-issuer = { $issuer }, valid until { $date }
lumen-siteinfo-cert-until = Valid until { $date }
lumen-siteinfo-none = None
lumen-siteinfo-protection-off = Protection off
lumen-siteinfo-rules-count = { $count } blocked
lumen-siteinfo-rules-none = Nothing blocked
lumen-address-copied = Address copied
