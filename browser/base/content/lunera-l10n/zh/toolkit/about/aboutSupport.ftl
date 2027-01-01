# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

page-title = 故障排除信息
page-subtitle =
    本页面包含解决问题时可能有用的技术信息。如果您在查找有关
    { -brand-short-name } 常见问题的解答，请访问我们的<a data-l10n-name="support-link">支持网站</a>。
crashes-title = 崩溃报告
crashes-id = 报告 ID
crashes-send-date = 提交时间
crashes-all-reports = 所有崩溃报告
crashes-no-config = 此应用尚未配置为显示崩溃报告。
support-addons-title = 附加组件
support-addons-name = 名称
support-addons-type = 类型
support-addons-enabled = 已启用
support-addons-version = 版本
support-addons-location-name = 位置
legacy-user-stylesheets-title = 旧版用户样式表
legacy-user-stylesheets-enabled = 活动
legacy-user-stylesheets-stylesheet-types = 样式表
legacy-user-stylesheets-no-stylesheets-found = 未找到样式表
security-software-title = 安全软件
security-software-type = 类型
security-software-name = 名称
security-software-antivirus = 防病毒软件
security-software-antispyware = 反间谍软件
security-software-firewall = 防火墙
processes-title = 远程进程
processes-type = 类型
processes-count = 数量
app-basics-title = 应用基本信息
app-basics-name = 名称
app-basics-version = 版本
app-basics-build-id = 构建 ID
app-basics-distribution-id = 发行版 ID
app-basics-update-channel = 更新通道
app-basics-update-dir =
    { PLATFORM() ->
        [linux] 更新目录
       *[other] 更新文件夹
    }
app-basics-update-history = 更新历史
app-basics-show-update-history = 显示更新历史
app-basics-binary = 应用程序二进制文件
app-basics-profile-dir =
    { PLATFORM() ->
        [linux] 配置文件目录
       *[other] 配置文件夹
    }
app-basics-build-config = 构建配置
app-basics-user-agent = 用户代理
app-basics-os = 操作系统
app-basics-os-theme = 操作系统主题
app-basics-rosetta = Rosetta 转译
app-basics-memory-use = 内存占用
app-basics-performance = 性能
app-basics-service-workers = 已注册的 Service Worker
app-basics-third-party = 第三方模块
app-basics-profiles = 配置文件
app-basics-launcher-process-status = 启动器进程
app-basics-multi-process-support = 多进程窗口
app-basics-fission-support = Fission 窗口
app-basics-remote-processes-count = 远程进程
app-basics-enterprise-policies = 企业策略
app-basics-location-service-key-google = Google 位置服务密钥
app-basics-safebrowsing-key-google = Google 安全浏览密钥
app-basics-key-mozilla = Mozilla 位置服务密钥
app-basics-safe-mode = 安全模式
app-basics-memory-size = 内存大小（RAM）
app-basics-disk-available = 可用磁盘空间
app-basics-pointing-devices = 指针设备
show-dir-label =
    { PLATFORM() ->
        [macos] 在访达中显示
        [windows] 打开文件夹
       *[other] 打开目录
    }
environment-variables-title = 环境变量
environment-variables-name = 名称
environment-variables-value = 值
modified-key-prefs-title = 已修改的重要首选项
modified-prefs-name = 名称
modified-prefs-value = 值
user-js-title = user.js 首选项
user-js-description = 您的配置文件夹中包含一个 <a data-l10n-name="user-js-link">user.js 文件</a>，其中的首选项并非由 { -brand-short-name } 创建。
locked-key-prefs-title = 已锁定的重要首选项
locked-prefs-name = 名称
locked-prefs-value = 值
graphics-title = 图形
graphics-features-title = 功能特性
graphics-diagnostics-title = 诊断
graphics-failure-log-title = 故障日志
graphics-decision-log-title = 决策日志
graphics-crash-guards-title = 崩溃防护禁用的功能
graphics-workarounds-title = 变通措施
graphics-device-pixel-ratios = 窗口设备像素比
graphics-window-protocol = 窗口协议
graphics-desktop-environment = 桌面环境
place-database-title = Places 数据库
place-database-stats = 统计信息
place-database-stats-show = 显示统计信息
place-database-stats-hide = 隐藏统计信息
place-database-stats-entity = 实体
place-database-stats-count = 数量
place-database-stats-size-kib = 大小（KiB）
place-database-stats-size-perc = 大小（%）
place-database-stats-efficiency-perc = 效率（%）
place-database-stats-sequentiality-perc = 连续性（%）
place-database-integrity = 完整性
place-database-verify-integrity = 验证完整性
place-database-last-idle-maintenance-data = 上次空闲维护日期
place-database-last-vacuum-date = 上次 Vacuum 整理日期
place-database-last-integrity-corruption-date = 上次完整性损坏日期
a11y-title = 无障碍环境
a11y-activated = 已激活
a11y-force-disabled = 阻止无障碍功能
a11y-handler-used = 已使用无障碍处理程序
a11y-instantiator = 无障碍实例化程序
library-version-title = 库版本
copy-text-to-clipboard-label = 复制文本到剪贴板
copy-raw-data-to-clipboard-label = 复制原始数据到剪贴板
sandbox-title = 沙盒
sandbox-sys-call-log-title = 被拒绝的系统调用
sandbox-sys-call-age = 多少秒前
sandbox-sys-call-proc-type = 进程类型
sandbox-sys-call-number = 系统调用
sandbox-sys-call-args = 参数
troubleshoot-mode-title = 诊断问题
restart-in-troubleshoot-mode-label = 排障模式…
clear-startup-cache-title = 尝试清除启动缓存
clear-startup-cache-label = 清除启动缓存…
startup-cache-dialog-title2 = 重启 { -brand-short-name } 以清除启动缓存？
startup-cache-dialog-body2 = 这不会更改您的设置或移除扩展。
restart-button-label = 重启
audio-backend = 音频后端
max-audio-channels = 最大声道数
sample-rate = 首选采样率
roundtrip-latency = 往返延迟（标准差）
media-title = 媒体
media-output-devices-title = 输出设备
media-input-devices-title = 输入设备
media-device-name = 名称
media-device-group = 组
media-device-vendor = 供应商
media-device-state = 状态
media-device-preferred = 首选
media-device-format = 格式
media-device-channels = 声道
media-device-rate = 采样率
media-device-latency = 延迟
media-capabilities-title = 媒体功能
media-codec-support-info = 编解码器支持信息
media-capabilities-enumerate = 枚举数据库
media-codec-support-sw-decoding = 软件解码
media-codec-support-hw-decoding = 硬件解码
media-codec-support-sw-encoding = 软件编码
media-codec-support-hw-encoding = 硬件编码
media-codec-support-codec-name = 编解码器名称
media-codec-support-supported = 支持
media-codec-support-unsupported = 不支持
media-codec-support-error = 编解码器支持信息不可用。请播放一个媒体文件后重试。
media-codec-support-lack-of-extension = 安装扩展
media-content-decryption-modules-title = 内容解密模块信息
media-key-system-name = 密钥系统名称
media-video-robustness = 视频稳健性
media-audio-robustness = 音频稳健性
media-cdm-capabilities = 能力
media-cdm-clear-lead = 明文前导（Clear Lead）
intl-title = 国际化与本地化
intl-app-title = 应用设置
intl-locales-requested = 请求的语言环境
intl-locales-available = 可用的语言环境
intl-locales-supported = 应用语言环境
intl-locales-default = 默认语言环境
intl-os-title = 操作系统
intl-os-prefs-system-locales = 系统语言环境
intl-regional-prefs = 区域首选项
remote-debugging-title = 远程调试（Chromium 协议）
remote-debugging-accepting-connections = 接受连接
remote-debugging-url = 网址
report-crash-for-days =
    { $days ->
       *[other] 最近 { $days } 天的崩溃报告
    }
crashes-time-minutes =
    { $minutes ->
       *[other] { $minutes } 分钟前
    }
crashes-time-hours =
    { $hours ->
       *[other] { $hours } 小时前
    }
crashes-time-days =
    { $days ->
       *[other] { $days } 天前
    }
pending-reports =
    { $reports ->
       *[other] 所有崩溃报告（包括指定时间范围内 { $reports } 个待处理的崩溃）
    }
raw-data-copied = 原始数据已复制到剪贴板
text-copied = 文本已复制到剪贴板
blocked-driver = 已针对您的显卡驱动版本进行屏蔽。
blocked-gfx-card = 由于尚未解决的驱动问题，已针对您的显卡进行屏蔽。
blocked-os-version = 已针对您的操作系统版本进行屏蔽。
blocked-mismatched-version = 由于注册表与 DLL 中的显卡驱动版本不一致，已进行屏蔽。
try-newer-driver = 已针对您的显卡驱动版本进行屏蔽。请尝试将显卡驱动更新到 { $driverVersion } 或更高版本。
clear-type-parameters = ClearType 参数
compositing = 合成
support-font-determination = 字体可见性调试信息
hardware-h264 = H264 硬件解码
main-thread-no-omtc = 主线程，无 OMTC
yes = 是
no = 否
unknown = 未知
virtual-monitor-disp = 虚拟显示器
found = 已找到
missing = 缺失
gpu-description = 描述
gpu-vendor-id = 供应商 ID
gpu-device-id = 设备 ID
gpu-subsys-id = 子系统 ID
gpu-drivers = 驱动程序
gpu-driver-vendor = 驱动供应商
gpu-driver-version = 驱动版本
gpu-driver-date = 驱动日期
gpu-active = 活动
webgl1-wsiinfo = WebGL 1 驱动 WSI 信息
webgl1-renderer = WebGL 1 驱动渲染器
webgl1-version = WebGL 1 驱动版本
webgl1-driver-extensions = WebGL 1 驱动扩展
webgl1-extensions = WebGL 1 扩展
webgl2-wsiinfo = WebGL 2 驱动 WSI 信息
webgl2-renderer = WebGL 2 驱动渲染器
webgl2-version = WebGL 2 驱动版本
webgl2-driver-extensions = WebGL 2 驱动扩展
webgl2-extensions = WebGL 2 扩展
webgpu-default-adapter = WebGPU 默认适配器
webgpu-fallback-adapter = WebGPU 后备适配器
support-blocklisted-bug = 由于已知问题被列入屏蔽清单：<a data-l10n-name="bug-link">bug { $bugNumber }</a>
unknown-failure = 已列入屏蔽清单；故障代码 { $failureCode }
d3d11layers-crash-guard = D3D11 合成器
wmfvpxvideo-crash-guard = WMF VPX 视频解码器
reset-on-next-restart = 下次重启时重置
gpu-process-kill-button = 终止 GPU 进程
gpu-device-reset = 设备重置
gpu-device-reset-button = 触发设备重置
uses-tiling = 使用分块渲染
content-uses-tiling = 使用分块渲染（内容）
off-main-thread-paint-enabled = 已启用主线程外绘制
off-main-thread-paint-worker-count = 主线程外绘制 Worker 数量
target-frame-rate = 目标帧率
min-lib-versions = 预期最低版本
loaded-lib-versions = 使用中的版本
has-seccomp-bpf = Seccomp-BPF（系统调用过滤）
has-seccomp-tsync = Seccomp 线程同步
has-user-namespaces = 用户命名空间
has-privileged-user-namespaces = 特权进程的用户命名空间
support-user-namespaces-unavailable = { $status } — 您的系统不允许使用此功能。这可能会限制 { -brand-short-name } 的安全特性。
can-sandbox-content = 内容进程沙盒
can-sandbox-media = 媒体插件沙盒
content-sandbox-level = 内容进程沙盒级别
effective-content-sandbox-level = 有效内容进程沙盒级别
content-win32k-lockdown-state = 内容进程的 Win32k 锁定状态
support-sandbox-gpu-level = GPU 进程沙盒级别
sandbox-proc-type-content = 内容
sandbox-proc-type-file = 文件内容
sandbox-proc-type-media-plugin = 媒体插件
sandbox-proc-type-data-decoder = 数据解码器
startup-cache-title = 启动缓存
startup-cache-disk-cache-path = 磁盘缓存路径
startup-cache-ignore-disk-cache = 忽略磁盘缓存
startup-cache-found-disk-cache-on-init = 初始化时找到磁盘缓存
startup-cache-wrote-to-disk-cache = 已写入磁盘缓存
launcher-process-status-0 = 已启用
launcher-process-status-1 = 因故障而禁用
launcher-process-status-2 = 被强制禁用
launcher-process-status-unknown = 状态未知
fission-status-disabled-by-e10s-env = 被环境变量禁用
fission-status-enabled-by-env = 由环境变量启用
fission-status-disabled-by-env = 被环境变量禁用
fission-status-enabled-by-default = 默认启用
fission-status-disabled-by-default = 默认禁用
fission-status-enabled-by-user-pref = 由用户启用
fission-status-disabled-by-user-pref = 被用户禁用
fission-status-disabled-by-e10s-other = E10s 已禁用
async-pan-zoom = 异步平移/缩放
apz-none = 无
wheel-enabled = 滚轮输入已启用
touch-enabled = 触摸输入已启用
drag-enabled = 滚动条拖动已启用
keyboard-enabled = 键盘已启用
autoscroll-enabled = 自动滚动已启用
zooming-enabled = 平滑双指缩放已启用
wheel-warning = 异步滚轮输入因不支持的首选项而禁用:{ $preferenceKey }
touch-warning = 异步触摸输入因不支持的首选项而禁用:{ $preferenceKey }
policies-inactive = 未启用
policies-active = 已启用
policies-error = 错误
support-printing-title = 打印
support-printing-troubleshoot = 故障排查
support-printing-clear-settings-button = 清除已保存的打印设置
support-printing-modified-settings = 已修改的打印设置
support-printing-prefs-name = 名称
support-printing-prefs-value = 值
support-remote-settings-title = 远程设置
support-remote-settings-status = 状态
support-remote-settings-status-ok = 正常
support-remote-settings-status-broken = 无法正常工作
support-remote-settings-last-check = 上次检查
support-remote-settings-local-timestamp = 本地时间戳
support-remote-settings-sync-history = 历史记录
support-remote-settings-sync-history-status = 状态
support-remote-settings-sync-history-datetime = 日期
support-remote-settings-sync-history-infos = 信息
support-remote-experiments-title = 远程实验
support-remote-experiments-name = 名称
support-remote-experiments-branch = 实验分支
support-remote-experiments-see-about-studies = 详情请参阅 <a data-l10n-name="support-about-studies-link">about:studies</a>,其中说明了如何停用单项实验,或禁止 { -brand-short-name } 今后运行此类实验。
support-remote-features-title = 远程功能
support-remote-features-name = 名称
support-remote-features-status = 状态
pointing-device-mouse = 鼠标
pointing-device-touchscreen = 触摸屏
pointing-device-pen-digitizer = 手写笔数位板
pointing-device-none = 无指针设备
content-analysis-title = 内容分析(DLP)
content-analysis-active = 已启用
content-analysis-connected-to-agent = 已连接到代理程序
content-analysis-agent-path = 代理程序路径
content-analysis-agent-failed-signature-verification = 代理程序签名验证失败
content-analysis-request-count = 请求数

### en-US

support-addons-id = ID

# Variables:
#   $value (number) - Amount of data being stored
#   $unit (string) - The unit of data being stored (e.g. MB)
app-basics-data-size = { $value } { $unit }

graphics-gpu1-title = GPU #1
graphics-gpu2-title = GPU #2

sandbox-sys-call-index = #

sandbox-sys-call-pid = PID
sandbox-sys-call-tid = TID

## Media titles

## Codec support table

## Media Content Decryption Modules (CDM)
## See EME Spec for more explanation for following technical terms
## https://w3c.github.io/encrypted-media/

##

## Remote Debugging
##
## The Firefox remote protocol provides low-level debugging interfaces
## used to inspect state and control execution of documents,
## browser instrumentation, user interaction simulation,
## and for subscribing to browser-internal events.
##
## See also https://firefox-source-docs.mozilla.org/remote/

##

## The verb "blocked" here refers to a graphics feature such as "Direct2D" or "OpenGL layers".

## The following strings indicate if an API key has been found.
## In some development versions, it's expected for some API keys that they are
## not found.

gpu-process-pid = GPUProcessPid
gpu-process = GPUProcess

gpu-ram = RAM

glcontext-crash-guard = OpenGL

# Variables
# $remoteWindows (integer) - Number of remote windows
# $totalWindows (integer) - Number of total windows
multi-process-windows = { $remoteWindows }/{ $totalWindows }
# Variables
# $fissionWindows (integer) - Number of remote windows
# $totalWindows (integer) - Number of total windows
fission-windows = { $fissionWindows }/{ $totalWindows }

## Variables
## $preferenceKey (string) - String ID of preference

## Strings representing the status of the Enterprise Policies engine.

## Printing section

## Remote Settings sections

## Normandy sections

## Pointing devices

## Content Analysis (DLP)
