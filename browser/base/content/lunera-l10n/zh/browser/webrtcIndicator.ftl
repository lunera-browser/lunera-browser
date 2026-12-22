# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webrtc-indicator-title = { -brand-short-name } — 共享指示器
webrtc-item-camera = 摄像头
webrtc-item-microphone = 麦克风
webrtc-item-audio-capture = 标签页音频
webrtc-item-application = 应用程序
webrtc-item-screen = 屏幕
webrtc-item-window = 窗口
webrtc-item-browser = 标签页
webrtc-sharing-menuitem-unknown-host = 未知来源
webrtc-sharing-menuitem =
    .label = { $origin }（{ $itemList }）
webrtc-sharing-menu =
    .label = 正在共享设备的标签页
    .accesskey = d
webrtc-sharing-window = 您正在共享另一个应用程序窗口。
webrtc-sharing-browser-window = 您正在共享 { -brand-short-name }。
webrtc-sharing-screen = 您正在共享整个屏幕。
webrtc-stop-sharing-button = 停止共享
webrtc-microphone-unmuted =
    .title = 关闭麦克风
webrtc-microphone-muted =
    .title = 开启麦克风
webrtc-camera-unmuted =
    .title = 关闭摄像头
webrtc-camera-muted =
    .title = 开启摄像头
webrtc-minimize =
    .title = 最小化指示器
webrtc-camera-system-menu =
    .label = 您正在共享摄像头。点击控制共享。
webrtc-microphone-system-menu =
    .label = 您正在共享麦克风。点击控制共享。
webrtc-screen-system-menu =
    .label = 您正在共享窗口或屏幕。点击控制共享。
webrtc-indicator-menuitem-control-sharing =
    .label = 控制共享
webrtc-indicator-menuitem-control-sharing-on =
    .label = 控制“{ $streamTitle }”上的共享
webrtc-indicator-menuitem-sharing-camera-with =
    .label = 正在与“{ $streamTitle }”共享摄像头
webrtc-indicator-menuitem-sharing-camera-with-n-tabs =
    .label =
        { $tabCount ->
           *[other] 正在与 { $tabCount } 个标签页共享摄像头
        }
webrtc-indicator-menuitem-sharing-microphone-with =
    .label = 正在与“{ $streamTitle }”共享麦克风
webrtc-indicator-menuitem-sharing-microphone-with-n-tabs =
    .label =
        { $tabCount ->
           *[other] 正在与 { $tabCount } 个标签页共享麦克风
        }
webrtc-indicator-menuitem-sharing-application-with =
    .label = 正在与“{ $streamTitle }”共享应用程序
webrtc-indicator-menuitem-sharing-application-with-n-tabs =
    .label =
        { $tabCount ->
           *[other] 正在与 { $tabCount } 个标签页共享应用程序
        }
webrtc-indicator-menuitem-sharing-screen-with =
    .label = 正在与“{ $streamTitle }”共享屏幕
webrtc-indicator-menuitem-sharing-screen-with-n-tabs =
    .label =
        { $tabCount ->
           *[other] 正在与 { $tabCount } 个标签页共享屏幕
        }
webrtc-indicator-menuitem-sharing-window-with =
    .label = 正在与“{ $streamTitle }”共享窗口
webrtc-indicator-menuitem-sharing-window-with-n-tabs =
    .label =
        { $tabCount ->
           *[other] 正在与 { $tabCount } 个标签页共享窗口
        }
webrtc-indicator-menuitem-sharing-browser-with =
    .label = 正在与“{ $streamTitle }”共享标签页
webrtc-indicator-menuitem-sharing-browser-with-n-tabs =
    .label =
        { $tabCount ->
           *[other] 正在与 { $tabCount } 个标签页共享标签页
        }
webrtc-allow-share-audio-capture = 要允许 { $origin } 收听此标签页的音频吗？
webrtc-allow-share-camera = 要允许 { $origin } 使用您的摄像头吗？
webrtc-allow-share-microphone = 要允许 { $origin } 使用您的麦克风吗？
webrtc-allow-share-screen = 要允许 { $origin } 查看您的屏幕吗？
webrtc-allow-share-speaker = 要允许 { $origin } 使用其他扬声器吗？
webrtc-allow-share-camera-and-microphone = 要允许 { $origin } 使用您的摄像头和麦克风吗？
webrtc-allow-share-camera-and-audio-capture = 要允许 { $origin } 使用您的摄像头并收听此标签页的音频吗？
webrtc-allow-share-screen-and-microphone = 要允许 { $origin } 使用您的麦克风并查看您的屏幕吗？
webrtc-allow-share-screen-and-audio-capture = 要允许 { $origin } 收听此标签页的音频并查看您的屏幕吗？
webrtc-allow-share-audio-capture-with-file = 要允许此本地文件收听此标签页的音频吗？
webrtc-allow-share-camera-with-file = 要允许此本地文件使用您的摄像头吗？
webrtc-allow-share-microphone-with-file = 要允许此本地文件使用您的麦克风吗？
webrtc-allow-share-screen-with-file = 要允许此本地文件查看您的屏幕吗？
webrtc-allow-share-speaker-with-file = 要允许此本地文件使用其他扬声器吗？
webrtc-allow-share-camera-and-microphone-with-file = 要允许此本地文件使用您的摄像头和麦克风吗？
webrtc-allow-share-camera-and-audio-capture-with-file = 要允许此本地文件使用您的摄像头并收听此标签页的音频吗？
webrtc-allow-share-screen-and-microphone-with-file = 要允许此本地文件使用您的麦克风并查看您的屏幕吗？
webrtc-allow-share-screen-and-audio-capture-with-file = 要允许此本地文件收听此标签页的音频并查看您的屏幕吗？
webrtc-allow-share-audio-capture-unsafe-delegation = 要允许 { $origin } 授权 { $thirdParty } 收听此标签页的音频吗？
webrtc-allow-share-camera-unsafe-delegation = 要允许 { $origin } 授权 { $thirdParty } 访问您的摄像头吗？
webrtc-allow-share-microphone-unsafe-delegation = 要允许 { $origin } 授权 { $thirdParty } 访问您的麦克风吗？
webrtc-allow-share-screen-unsafe-delegation = 要允许 { $origin } 授权 { $thirdParty } 查看您的屏幕吗？
webrtc-allow-share-speaker-unsafe-delegation = 要允许 { $origin } 授权 { $thirdParty } 访问其他扬声器吗？
webrtc-allow-share-camera-and-microphone-unsafe-delegation = 要允许 { $origin } 授权 { $thirdParty } 访问您的摄像头和麦克风吗？
webrtc-allow-share-camera-and-audio-capture-unsafe-delegation = 要允许 { $origin } 授权 { $thirdParty } 访问您的摄像头并收听此标签页的音频吗？
webrtc-allow-share-screen-and-microphone-unsafe-delegation = 要允许 { $origin } 授权 { $thirdParty } 访问您的麦克风并查看您的屏幕吗？
webrtc-allow-share-screen-and-audio-capture-unsafe-delegation = 要允许 { $origin } 授权 { $thirdParty } 收听此标签页的音频并查看您的屏幕吗？
webrtc-share-screen-warning = 仅与您信任的网站共享屏幕。共享可能让欺诈网站以您的身份浏览并窃取您的私人数据。
webrtc-share-browser-warning = 仅与您信任的网站共享 { -brand-short-name }。共享可能让欺诈网站以您的身份浏览并窃取您的私人数据。
webrtc-pick-window-or-screen = 选择窗口或屏幕
webrtc-share-entire-screen = 整个屏幕
webrtc-share-pipe-wire-portal = 使用操作系统设置
webrtc-share-monitor = 屏幕 { $monitorIndex }
webrtc-share-application =
    { $windowCount ->
       *[other] { $appName }（{ $windowCount } 个窗口）
    }
webrtc-action-allow =
    .label = 允许
    .accesskey = A
webrtc-action-block =
    .label = 阻止
    .accesskey = B
webrtc-action-always-block =
    .label = 总是阻止
    .accesskey = w
webrtc-action-not-now =
    .label = 暂不
    .accesskey = N
webrtc-remember-allow-checkbox = 记住此决定
webrtc-remember-allow-checkbox-camera = 对所有摄像头记住
webrtc-remember-allow-checkbox-microphone = 对所有麦克风记住
webrtc-remember-allow-checkbox-camera-and-microphone = 对所有摄像头和麦克风记住
webrtc-mute-notifications-checkbox = 共享时将网站通知静音
webrtc-reason-for-no-permanent-allow-screen = { -brand-short-name } 无法允许永久访问您的屏幕。
webrtc-reason-for-no-permanent-allow-audio = 在不询问要共享哪个标签页的情况下，{ -brand-short-name } 无法允许永久访问标签页音频。
webrtc-reason-for-no-permanent-allow-insecure = 您与此网站的连接不安全。为保护您，{ -brand-short-name } 仅允许在本次会话中访问。

### en-US

## These strings are used so that the window has a title in tools that
## enumerate/look for window titles. It is not normally visible anywhere.

## Used as list items in sharing menu

##

## These strings will display as a tooltip on supported systems where we show
## device sharing state in the OS notification area. We do not use these strings
## on macOS, as global menu bar items do not have native tooltips.

## These strings are only used on Mac for menus attached to icons
## near the clock on the mac menubar.
## Variables:
##   $streamTitle (String): the host of the tab using the share.
##   $tabCount (Number): the title of the tab using the share.

## Variables:
##   $origin (String): the website origin (e.g. www.mozilla.org).

## Special phrasing for sharing devices when the origin is a file url.

## Variables:
##   $origin (String): the first party origin.
##   $thirdParty (String): the third party origin.

##

## These buttons are the possible answers to the various prompts in the "webrtc-allow-share-*" strings.

##
