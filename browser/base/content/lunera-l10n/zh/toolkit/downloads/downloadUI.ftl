# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = 要取消所有下载吗？
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] 如果现在退出，将取消 1 项下载。确定要退出吗？
       *[other] 如果现在退出，将取消 { $downloadsCount } 项下载。确定要退出吗？
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] 如果现在退出，将取消 1 项下载。确定要退出吗？
       *[other] 如果现在退出，将取消 { $downloadsCount } 项下载。确定要退出吗？
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] 不退出
       *[other] 不退出
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] 如果现在脱机，将取消 1 项下载。确定要脱机吗？
       *[other] 如果现在脱机，将取消 { $downloadsCount } 项下载。确定要脱机吗？
    }
download-ui-dont-go-offline-button = 保持联机
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] 如果现在关闭所有无痕窗口，将取消 1 项下载。确定要退出无痕模式吗？
       *[other] 如果现在关闭所有无痕窗口，将取消 { $downloadsCount } 项下载。确定要退出无痕模式吗？
    }
download-ui-dont-leave-private-browsing-button = 留在无痕模式
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] 取消 1 项下载
       *[other] 取消 { $downloadsCount } 项下载
    }
download-ui-file-executable-security-warning-title = 要打开可执行文件吗？
download-ui-file-executable-security-warning = “{ $executable }”是可执行文件。可执行文件可能包含病毒或其他会危害计算机的恶意代码。打开此文件时请务必小心。确定要运行“{ $executable }”吗？

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
