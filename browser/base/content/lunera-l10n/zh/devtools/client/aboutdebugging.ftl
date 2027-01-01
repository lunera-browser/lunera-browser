# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-debugging-page-title-setup-page = 调试 - 设置
about-debugging-page-title-runtime-page = 调试 - 运行环境 / { $selectedRuntimeId }
about-debugging-this-firefox-runtime-name = 此 { -brand-shorter-name }
about-debugging-sidebar-setup =
    .name = 设置
about-debugging-sidebar-usb-enabled = USB 已启用
about-debugging-sidebar-usb-disabled = USB 已停用
aboutdebugging-sidebar-runtime-connection-status-connected = 已连接
aboutdebugging-sidebar-runtime-connection-status-disconnected = 已断开连接
about-debugging-sidebar-no-devices = 未发现设备
about-debugging-sidebar-item-connect-button = 连接
about-debugging-sidebar-item-connect-button-connecting = 正在连接…
about-debugging-sidebar-item-connect-button-connection-failed = 连接失败
about-debugging-sidebar-item-connect-button-connection-not-responding = 连接仍在等待中，请检查目标浏览器上的消息
about-debugging-sidebar-item-connect-button-connection-timeout = 连接超时
about-debugging-sidebar-runtime-item-waiting-for-browser = 正在等待浏览器…
about-debugging-sidebar-runtime-item-unplugged = 已拔出
about-debugging-sidebar-support = 调试支持
about-debugging-sidebar-support-icon =
    .alt = 帮助图标
about-debugging-refresh-usb-devices-button = 刷新设备
about-debugging-setup-title = 设置
about-debugging-setup-intro = 配置用于远程调试设备的连接方式。
about-debugging-setup-this-firefox2 = 使用<a>{ about-debugging-this-firefox-runtime-name }</a>调试此版本 { -brand-shorter-name } 上的扩展和 Service Worker。
about-debugging-setup-connect-heading = 连接设备
about-debugging-setup-usb-disabled = 启用此项将下载所需的 Android USB 调试组件并添加到 { -brand-shorter-name }。
about-debugging-setup-usb-enable-button = 启用 USB 设备
about-debugging-setup-usb-disable-button = 停用 USB 设备
about-debugging-setup-usb-updating-button = 正在更新…
about-debugging-setup-usb-status-enabled = 已启用
about-debugging-setup-usb-status-disabled = 已停用
about-debugging-setup-usb-status-updating = 正在更新…
about-debugging-setup-usb-step-enable-dev-menu2 = 在您的 Android 设备上启用开发者菜单。
about-debugging-setup-usb-step-enable-debug2 = 在 Android 开发者菜单中启用 USB 调试。
about-debugging-setup-usb-step-enable-file-transfer = 启用文件传输，并确保设备未处于仅充电模式。
about-debugging-setup-usb-step-enable-debug-firefox2 = 在 Android 设备上的 { -brand-short-name } 中启用 USB 调试。
about-debugging-setup-usb-step-plug-device = 将 Android 设备连接到计算机。
about-debugging-setup-usb-troubleshoot = 连接 USB 设备时遇到问题？<a>排查故障</a>
about-debugging-setup-network =
    .title = 网络位置
about-debugging-setup-network-troubleshoot = 通过网络位置连接时遇到问题？<a>排查故障</a>
about-debugging-network-locations-add-button = 添加
about-debugging-network-locations-host-input-label = 主机
about-debugging-network-locations-remove-button = 移除
about-debugging-network-location-form-invalid = 主机“{ $host-value }”无效。应采用“主机名:端口号”格式。
about-debugging-network-location-form-duplicate = 主机“{ $host-value }”已注册
about-debugging-runtime-temporary-extensions =
    .name = 临时扩展
about-debugging-runtime-extensions =
    .name = 扩展
about-debugging-runtime-tabs =
    .name = 标签页
about-debugging-runtime-service-workers =
    .name = Service Worker
about-debugging-runtime-shared-workers =
    .name = 共享 Worker
about-debugging-runtime-other-workers =
    .name = 其他 Worker
about-debugging-runtime-processes =
    .name = 进程
about-debugging-runtime-profile-button2 = 分析性能
about-debugging-runtime-service-workers-not-compatible = 您的浏览器配置与 Service Worker 不兼容。<a>详细了解</a>
about-debugging-browser-version-too-old = 所连接浏览器的版本过旧（{ $runtimeVersion }）。支持的最低版本为（{ $minVersion }）。这是不受支持的配置，可能导致开发者工具出错。请更新所连接的浏览器。<a>故障排查</a>
about-debugging-browser-version-too-old-fennec = 此版本的 { -brand-short-name } 无法调试 Android 版 { -brand-short-name }（68）。建议在手机上安装 Android 版 { -brand-short-name } Nightly 进行测试。<a>更多详情</a>
about-debugging-browser-version-too-recent = 所连接浏览器（{ $runtimeVersion }，buildID { $runtimeID }）比您的 { -brand-shorter-name }（{ $localVersion }，buildID { $localID }）新。这是不受支持的配置，可能导致开发者工具出错。请更新 { -brand-short-name }。<a>故障排查</a>
about-debugging-runtime-disconnect-button = 断开连接
about-debugging-connection-prompt-enable-button = 启用连接提示
about-debugging-connection-prompt-disable-button = 停用连接提示
about-debugging-profiler-dialog-title2 = 性能分析器
about-debugging-collapse-expand-debug-targets = 折叠/展开
about-debugging-debug-target-list-empty = 暂无内容。
about-debugging-debug-target-inspect-button = 检查
about-debugging-tmp-extension-install-button = 临时载入附加组件…
about-debugging-tmp-extension-install-error = 安装临时附加组件时出错。
about-debugging-tmp-extension-reload-button = 重新载入
about-debugging-tmp-extension-remove-button = 移除
about-debugging-tmp-extension-terminate-bgscript-button = 终止后台脚本
about-debugging-tmp-extension-install-message = 选择 manifest.json 文件或 .xpi/.zip 压缩包
about-debugging-tmp-extension-temporary-id = 此 WebExtension 使用临时 ID。<a>详细了解</a>
about-debugging-extension-manifest-url =
    .label = 清单网址
about-debugging-extension-uuid =
    .label = 内部 UUID
about-debugging-extension-location =
    .label = 位置
about-debugging-extension-id =
    .label = 扩展 ID
about-debugging-extension-backgroundscript =
    .label = 后台脚本
about-debugging-extension-backgroundscript-status-running = 正在运行
about-debugging-extension-backgroundscript-status-stopped = 已停止
about-debugging-worker-action-push2 = 推送
    .disabledTitle = 多进程 { -brand-shorter-name } 目前已停用 Service Worker 推送
about-debugging-worker-action-start2 = 启动
    .disabledTitle = 多进程 { -brand-shorter-name } 目前已停用 Service Worker 启动
about-debugging-worker-action-unregister = 注销
about-debugging-worker-fetch-listening =
    .label = Fetch
    .value = 正在监听 fetch 事件
about-debugging-worker-fetch-not-listening =
    .label = Fetch
    .value = 未监听 fetch 事件
about-debugging-worker-status-running = 正在运行
about-debugging-worker-status-stopped = 已停止
about-debugging-worker-status-registering = 正在注册
about-debugging-worker-scope =
    .label = 作用域
about-debugging-worker-push-service =
    .label = 推送服务
about-debugging-worker-origin =
    .label = 来源
about-debugging-worker-inspect-action-disabled =
    .title = 多进程 { -brand-shorter-name } 目前已停用 Service Worker 检查
about-debugging-zombie-tab-inspect-action-disabled =
    .title = 标签页未完全载入，无法检查
about-debugging-multiprocess-toolbox-name = 多进程工具箱
about-debugging-multiprocess-toolbox-description = 目标浏览器的主进程和内容进程
about-debugging-message-close-icon =
    .alt = 关闭消息
about-debugging-message-details-label-error = 错误详情
about-debugging-message-details-label-warning = 警告详情
about-debugging-message-details-label = 详情

### en-US

### These strings are used inside the about:debugging UI.

# Page Title strings

# Sidebar strings

# Sidebar heading for selecting the currently running instance of Firefox
# .name is processed by fluent-react / SidebarFixedItem
about-debugging-sidebar-this-firefox =
  .name = { about-debugging-this-firefox-runtime-name }

# Title for runtime sidebar items that are related to a specific device (USB, WiFi).
# Variables:
#   $displayName (string) - Displayed name
#   $deviceName (string) - Name of the device
about-debugging-sidebar-runtime-item-name =
  .title = { $displayName } ({ $deviceName })
# Title for runtime sidebar items where we cannot get device information (network
# locations).
# Variables:
#   $displayName (string) - Displayed name
about-debugging-sidebar-runtime-item-name-no-device =
  .title = { $displayName }

# Setup Page strings

# USB section of the Setup page
about-debugging-setup-usb-title = USB

# Runtime Page strings

# Displayed for runtime info in runtime pages.
# { $name } is brand name such as "Firefox Nightly"
# { $version } is version such as "64.0a1"
about-debugging-runtime-name = { $name } ({ $version })

# Debug Targets strings
