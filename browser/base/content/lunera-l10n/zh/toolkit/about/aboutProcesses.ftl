# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-processes-title = 进程管理器
about-processes-column-action =
    .title = 操作
about-processes-shutdown-process =
    .title = 卸载标签页并结束进程
about-processes-kill-process =
    .title = 结束进程
about-processes-shutdown-tab =
    .title = 关闭标签页
about-processes-profile-process =
    .title =
        { $duration ->
           *[other] 对此进程的所有线程进行 { $duration } 秒性能分析
        }
about-processes-column-name = 名称
about-processes-column-memory-resident = 内存
about-processes-web-process = 共享 Web 进程（{ $pid }）
about-processes-file-process = 文件（{ $pid }）
about-processes-extension-process = 扩展（{ $pid }）
about-processes-privilegedabout-process = “关于”页面（{ $pid }）
about-processes-plugin-process = 插件（{ $pid }）
about-processes-privilegedmozilla-process = { -vendor-short-name } 网站（{ $pid }）
about-processes-gmp-plugin-process = Gecko 媒体插件（{ $pid }）
about-processes-gpu-process = GPU（{ $pid }）
about-processes-vr-process = VR（{ $pid }）
about-processes-rdd-process = 数据解码器（{ $pid }）
about-processes-socket-process = 网络（{ $pid }）
about-processes-fork-server-process = Fork 服务器（{ $pid }）
about-processes-preallocated-process = 预分配（{ $pid }）
about-processes-utility-process = 实用工具（{ $pid }）
about-processes-inference-process = 推理（{ $pid }）
about-processes-unknown-process = 其他：{ $type }（{ $pid }）
about-processes-web-isolated-property-private = 隐私浏览
about-processes-web-isolated-property-serviceworker = Service Worker
about-processes-web-isolated-property-jit-disabled = JIT 已禁用
about-processes-web-isolated-property-with-coop-coep = 跨源隔离
about-processes-active-threads =
    { $active ->
       *[other] { $number } 个线程中有 { $active } 个活动线程：{ $list }
    }
about-processes-inactive-threads =
    { $number ->
       *[other] { $number } 个非活动线程
    }
about-processes-thread-name-and-id = { $name }
    .title = 线程 ID：{ $tid }
about-processes-tab-name = 标签页：{ $name }
about-processes-preloaded-tab = 预载入的新标签页
about-processes-frame-name-one = 子框架：{ $url }
about-processes-frame-name-many = 子框架（{ $number }）：{ $shortUrl }
about-processes-utility-actor-unknown = 未知角色
about-processes-utility-actor-audio-decoder-generic = 通用音频解码器
about-processes-utility-actor-audio-decoder-applemedia = Apple Media 音频解码器
about-processes-utility-actor-audio-decoder-wmf = Windows Media Framework 音频解码器
about-processes-utility-actor-mf-media-engine = Windows Media Foundation 媒体引擎 CDM
about-processes-utility-actor-windows-utils = Windows 实用工具
about-processes-utility-actor-windows-file-dialog = Windows 文件对话框
about-processes-utility-actor-pkcs11-module = 安全模块辅助程序
about-processes-cpu = { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
    .title = CPU 总时间：{ NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-user-and-kernel-not-ready = （测量中）
about-processes-cpu-almost-idle = < 0.1%
    .title = CPU 总时间：{ NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-fully-idle = 空闲
    .title = CPU 总时间：{ NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-total-memory-size-changed = { NUMBER($total, maximumFractionDigits: 0) }{ $totalUnit }
    .title = 变化：{ $deltaSign }{ NUMBER($delta, maximumFractionDigits: 0) }{ $deltaUnit }

### en-US

## Tooltips

## Column headers

about-processes-column-cpu-total = CPU

## Process names
## Variables:
##    $pid (String) The process id of this process, assigned by the OS.

about-processes-browser-process = { -brand-short-name } ({ $pid })

## Properties of isolated web processes

## Isolated process names
## Variables:
##    $origin (String) The domain name for this process.
##    $properties (String) A formatted list of properties from the above strings.

about-processes-web-isolated-process2 = { $origin } ({ $properties })

## Details within processes

## Utility process actor names

# "Oracle" refers to an internal Firefox process and should be kept in English
about-processes-utility-actor-js-oracle = JavaScript Oracle

## Displaying CPU (percentage and total)
## Variables:
##    $percent (Number) The percentage of CPU used by the process or thread.
##                      Always > 0, generally <= 200.
##    $total (Number) The amount of time used by the process or thread since
##                    its start.
##    $unit (String) The unit in which to display $total. See the definitions
##                   of `duration-unit-*`.

## Displaying Memory (total and delta)
## Variables:
##    $total (Number) The amount of memory currently used by the process.
##    $totalUnit (String) The unit in which to display $total. See the definitions
##                        of `memory-unit-*`.
##    $delta (Number) The absolute value of the amount of memory added recently.
##    $deltaSign (String) Either "+" if the amount of memory has increased
##                        or "-" if it has decreased.
##    $deltaUnit (String) The unit in which to display $delta. See the definitions
##                        of `memory-unit-*`.

# Special case: no change.
about-processes-total-memory-size-no-change = { NUMBER($total, maximumFractionDigits:0) }{ $totalUnit }

## Duration units

duration-unit-ns = ns
duration-unit-us = µs
duration-unit-ms = ms
duration-unit-s = s
duration-unit-m = m
duration-unit-h = h
duration-unit-d = d

## Memory units

memory-unit-B = B
memory-unit-KB = KB
memory-unit-MB = MB
memory-unit-GB = GB
memory-unit-TB = TB
memory-unit-PB = PB
memory-unit-EB = EB
