# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

recently-closed-menu-reopen-all-tabs = すべてのタブを開き直す
recently-closed-menu-reopen-all-windows = すべてのウィンドウを開き直す
recently-closed-panel-reopen-all-tabs = すべてのタブを開き直す
recently-closed-panel-reopen-all-windows = すべてのウィンドウを開き直す
recently-closed-window-panel-tooltip =
    { $tabCount ->
        [0] { $winTitle }
       *[other] { $winTitle } ({ $tabCount } 個のタブ、{ DATETIME($closedAt, dateStyle: "short", timeStyle: "short") } に閉じました)
    }

### en-US

## These strings are used in the main menu,
## and should follow the same capitalization (title case for English).
## Check menubar.ftl for reference.

## These strings are used in the app menu,
## and should follow the same capitalization (sentence case for English).
## Check appmenu.ftl for reference.

##
