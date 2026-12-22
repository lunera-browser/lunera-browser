# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-processes-title = プロセスマネージャー
about-processes-column-action =
    .title = 操作
about-processes-shutdown-process =
    .title = タブを解放してプロセスを強制終了
about-processes-kill-process =
    .title = プロセスを強制終了
about-processes-shutdown-tab =
    .title = タブを閉じる
about-processes-profile-process =
    .title =
        { $duration ->
           *[other] このプロセスの全スレッドを { $duration } 秒間プロファイル
        }
about-processes-column-name = 名前
about-processes-column-memory-resident = メモリー
about-processes-web-process = 共有ウェブプロセス ({ $pid })
about-processes-file-process = ファイル ({ $pid })
about-processes-extension-process = 拡張機能 ({ $pid })
about-processes-privilegedabout-process = About ページ ({ $pid })
about-processes-plugin-process = プラグイン ({ $pid })
about-processes-privilegedmozilla-process = { -vendor-short-name } のサイト ({ $pid })
about-processes-gmp-plugin-process = Gecko メディアプラグイン ({ $pid })
about-processes-rdd-process = データデコーダー ({ $pid })
about-processes-socket-process = ネットワーク ({ $pid })
about-processes-fork-server-process = フォークサーバー ({ $pid })
about-processes-preallocated-process = 事前割り当て ({ $pid })
about-processes-utility-process = ユーティリティ ({ $pid })
about-processes-inference-process = 推論 ({ $pid })
about-processes-unknown-process = その他: { $type } ({ $pid })
about-processes-web-isolated-property-private = プライベート
about-processes-web-isolated-property-jit-disabled = JIT 無効
about-processes-web-isolated-property-with-coop-coep = クロスオリジン分離
about-processes-active-threads =
    { $active ->
       *[other] アクティブなスレッド { $active }/{ $number }: { $list }
    }
about-processes-inactive-threads =
    { $number ->
       *[other] 非アクティブなスレッド { $number }
    }
about-processes-thread-name-and-id = { $name }
    .title = スレッド ID: { $tid }
about-processes-tab-name = タブ: { $name }
about-processes-preloaded-tab = 先読みされた新しいタブ
about-processes-frame-name-one = サブフレーム: { $url }
about-processes-frame-name-many = サブフレーム ({ $number }): { $shortUrl }
about-processes-utility-actor-unknown = 不明なアクター
about-processes-utility-actor-audio-decoder-generic = 汎用音声デコーダー
about-processes-utility-actor-audio-decoder-applemedia = Apple Media 音声デコーダー
about-processes-utility-actor-audio-decoder-wmf = Windows Media Framework 音声デコーダー
about-processes-utility-actor-mf-media-engine = Windows Media Foundation Media Engine CDM
about-processes-utility-actor-js-oracle = JavaScript Oracle
about-processes-utility-actor-windows-utils = Windows ユーティリティ
about-processes-utility-actor-windows-file-dialog = Windows ファイルダイアログ
about-processes-utility-actor-pkcs11-module = セキュリティモジュールヘルパー
about-processes-cpu = { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
    .title = CPU 時間の合計: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-user-and-kernel-not-ready = (計測中)
about-processes-cpu-almost-idle = < 0.1%
    .title = CPU 時間の合計: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-fully-idle = アイドル
    .title = CPU 時間の合計: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-total-memory-size-changed = { NUMBER($total, maximumFractionDigits: 0) }{ $totalUnit }
    .title = 増減: { $deltaSign }{ NUMBER($delta, maximumFractionDigits: 0) }{ $deltaUnit }

### en-US

## Tooltips

## Column headers

about-processes-column-cpu-total = CPU

## Process names
## Variables:
##    $pid (String) The process id of this process, assigned by the OS.

about-processes-browser-process = { -brand-short-name } ({ $pid })

about-processes-gpu-process = GPU ({ $pid })
about-processes-vr-process = VR ({ $pid })

## Properties of isolated web processes

about-processes-web-isolated-property-serviceworker = serviceworker

## Isolated process names
## Variables:
##    $origin (String) The domain name for this process.
##    $properties (String) A formatted list of properties from the above strings.

about-processes-web-isolated-process2 = { $origin } ({ $properties })

## Details within processes

## Utility process actor names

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
