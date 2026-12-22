# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logging-title = 关于日志记录
about-logging-page-title = 日志记录管理器
about-logging-current-log-file = 当前日志文件：
about-logging-new-log-file = 新日志文件：
about-logging-currently-enabled-log-modules = 当前启用的日志模块：
about-logging-log-tutorial =
    有关此工具的使用说明，请参阅
    <a data-l10n-name="logging">HTTP 日志记录</a>。
about-logging-open-log-file-dir = 打开目录
about-logging-set-log-file = 设置日志文件
about-logging-set-log-modules = 设置日志模块
about-logging-start-logging = 开始记录
about-logging-stop-logging = 停止记录
about-logging-copy-as-url = 将当前设置复制为网址
about-logging-url-copied = 日志设置已作为预设网址复制到剪贴板
about-logging-buttons-disabled = 日志记录已通过环境变量配置，无法动态配置。
about-logging-some-elements-disabled = 日志记录已通过网址配置，部分配置选项不可用
about-logging-info = 信息：
about-logging-log-modules-selection = 日志模块选择
about-logging-new-log-modules = 新日志模块：
about-logging-logging-output-selection = 日志输出
about-logging-logging-to-file = 记录到文件
about-logging-logging-to-profiler = 记录到 { -profiler-brand-name }
about-logging-no-log-modules = 无
about-logging-no-log-file = 无
about-logging-logging-preset-selector-text = 日志预设：
about-logging-with-profiler-stacks-checkbox = 为日志消息启用堆栈跟踪
about-logging-with-javascript-tracing-checkbox = 启用 JavaScript 跟踪
about-logging-menu =
    .title = 高级选项
about-logging-preset-networking-label = 网络
about-logging-preset-networking-description = 用于诊断网络问题的日志模块
about-logging-preset-networking-cookie-label = Cookie
about-logging-preset-networking-cookie-description = 用于诊断 Cookie 问题的日志模块
about-logging-preset-networking-websocket-description = 用于诊断 WebSocket 问题的日志模块
about-logging-preset-networking-http3-description = 用于诊断 HTTP/3 和 QUIC 问题的日志模块
about-logging-preset-networking-http3-upload-speed-label = HTTP/3 上传速度
about-logging-preset-networking-http3-upload-speed-description = 用于诊断 HTTP/3 上传速度问题的日志模块
about-logging-preset-media-playback-label = 媒体播放
about-logging-preset-media-playback-description = 用于诊断媒体播放问题（不含视频会议问题）的日志模块
about-logging-preset-webrtc-description = 用于诊断 WebRTC 通话的日志模块
about-logging-preset-webcodecs-description = 用于诊断 WebCodecs 音频/视频解码器与编码器以及图像解码器问题的日志模块
about-logging-preset-ml-label = 机器学习
about-logging-preset-ml-description = 用于诊断机器学习问题的日志模块
about-logging-preset-web-compat-label = Web 兼容性
about-logging-preset-web-compat-description = 用于诊断 Web 兼容性问题的日志模块
about-logging-preset-navigation = 导航
about-logging-preset-navigation-description = 用于诊断导航和会话历史问题的日志模块
about-logging-preset-webgpu-description = 用于诊断 WebGPU 问题的日志模块
about-logging-preset-gfx-label = 图形
about-logging-preset-gfx-description = 用于诊断图形问题的日志模块
about-logging-preset-windows-description = 用于诊断 Microsoft Windows 特有问题的日志模块
about-logging-preset-custom-label = 自定义
about-logging-preset-custom-description = 手动选择的日志模块
about-logging-error = 错误：
about-logging-invalid-output = 键“{ $k }”的值“{ $v }”无效
about-logging-unknown-logging-preset = 未知的日志预设“{ $v }”
about-logging-unknown-profiler-preset = 未知的分析器预设“{ $v }”
about-logging-unknown-option = 未知的 about:logging 选项“{ $k }”
about-logging-configuration-url-ignored = 已忽略配置网址
about-logging-file-and-profiler-override = 无法同时强制输出到文件并覆盖分析器选项
about-logging-unknown-error = 发生错误：{ $errorText }
about-logging-configured-via-url = 选项已通过网址配置
about-logging-upload-question = 分析数据已捕获。要保存还是上传？
about-logging-save-button = 保存
about-logging-upload-button = 上传
about-logging-saved = 已保存到 { $path }
about-logging-uploading-progress = 正在上传分析数据：{ NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
about-logging-uploaded = 已上传到 <a data-l10n-name="uploaded-message-url">{ $url }</a>
about-logging-share-uploaded-url = <img data-l10n-name="share-image"/> 分享网址
about-logging-upload-error = 上传分析数据时出错：{ $errorText }
about-logging-profile-storage-error = 存储已上传的分析数据时出错：{ $errorText }
about-logging-save-error = 保存文件时出错：{ $errorText }
about-logging-uploaded-profile-name = 分析记录 { DATETIME($date, dateStyle: "short", timeStyle: "medium") }
about-logging-uploaded-profiles-title = 已上传的分析记录
about-logging-no-uploaded-profiles = 尚未上传任何分析记录。
about-logging-delete-uploaded-profile = 删除
about-logging-view-uploaded-profile = 查看分析记录
about-logging-delete-profile-confirm-title = 删除分析记录
about-logging-delete-profile-confirm = 确定要删除分析记录“{ $profileName }”吗？此操作无法撤销。
about-logging-deleting-profile = 正在删除…

### en-US

## Logging presets

about-logging-preset-networking-websocket-label = WebSockets

about-logging-preset-networking-http3-label = HTTP/3

about-logging-preset-webrtc-label = WebRTC

about-logging-preset-webcodecs-label = WebCodecs

about-logging-preset-webgpu-label = WebGPU

# This is specifically "Microsoft Windows". Microsoft normally doesn't localize it, and we should follow their convention here.
about-logging-preset-windows-label = Windows

## Variables:
##   $k (String) - Variable name
##   $v (String) - Variable value

##

## The upload interface is shown only with the preference toolkit.aboutLogging.uploadProfileToCloud
## set to true. It is false by default, except on Android.

## Uploaded Profiles section
