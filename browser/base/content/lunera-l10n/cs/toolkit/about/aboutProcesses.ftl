# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-processes-title = Správce procesů
about-processes-column-action =
    .title = Akce
about-processes-shutdown-process =
    .title = Uvolnit panely a ukončit proces
about-processes-kill-process =
    .title = Ukončit proces
about-processes-shutdown-tab =
    .title = Zavřít panel
about-processes-profile-process =
    .title =
        { $duration ->
            [one] Profilovat všechna vlákna tohoto procesu po dobu { $duration } sekundy
            [few] Profilovat všechna vlákna tohoto procesu po dobu { $duration } sekund
           *[other] Profilovat všechna vlákna tohoto procesu po dobu { $duration } sekund
        }
about-processes-column-name = Název
about-processes-column-memory-resident = Paměť
about-processes-web-process = Sdílený webový proces ({ $pid })
about-processes-file-process = Soubory ({ $pid })
about-processes-extension-process = Rozšíření ({ $pid })
about-processes-privilegedabout-process = Stránky about ({ $pid })
about-processes-plugin-process = Zásuvné moduly ({ $pid })
about-processes-privilegedmozilla-process = Servery { -vendor-short-name } ({ $pid })
about-processes-gmp-plugin-process = Mediální moduly Gecko ({ $pid })
about-processes-rdd-process = Dekodér dat ({ $pid })
about-processes-socket-process = Síť ({ $pid })
about-processes-fork-server-process = Server pro fork ({ $pid })
about-processes-preallocated-process = Předem alokovaný ({ $pid })
about-processes-utility-process = Pomocný ({ $pid })
about-processes-inference-process = Inference ({ $pid })
about-processes-unknown-process = Jiný: { $type } ({ $pid })
about-processes-web-isolated-property-private = soukromé
about-processes-web-isolated-property-jit-disabled = JIT vypnutý
about-processes-web-isolated-property-with-coop-coep = izolovaný mezi originy
about-processes-active-threads =
    { $active ->
        [one] { $active } aktivní vlákno z { $number }: { $list }
        [few] { $active } aktivní vlákna z { $number }: { $list }
       *[other] { $active } aktivních vláken z { $number }: { $list }
    }
about-processes-inactive-threads =
    { $number ->
        [one] { $number } neaktivní vlákno
        [few] { $number } neaktivní vlákna
       *[other] { $number } neaktivních vláken
    }
about-processes-thread-name-and-id = { $name }
    .title = ID vlákna: { $tid }
about-processes-tab-name = Panel: { $name }
about-processes-preloaded-tab = Přednačtený nový panel
about-processes-frame-name-one = Vnořený rámec: { $url }
about-processes-frame-name-many = Vnořené rámce ({ $number }): { $shortUrl }
about-processes-utility-actor-unknown = Neznámý aktér
about-processes-utility-actor-audio-decoder-generic = Obecný dekodér zvuku
about-processes-utility-actor-audio-decoder-applemedia = Dekodér zvuku Apple Media
about-processes-utility-actor-audio-decoder-wmf = Dekodér zvuku Windows Media Framework
about-processes-utility-actor-mf-media-engine = CDM modulu Windows Media Foundation Media Engine
about-processes-utility-actor-js-oracle = JavaScript Oracle
about-processes-utility-actor-windows-utils = Nástroje Windows
about-processes-utility-actor-windows-file-dialog = Dialog souborů Windows
about-processes-utility-actor-pkcs11-module = Pomocník bezpečnostních modulů
about-processes-cpu = { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
    .title = Celkový čas CPU: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-user-and-kernel-not-ready = (měření)
about-processes-cpu-almost-idle = < 0,1 %
    .title = Celkový čas CPU: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-fully-idle = nečinný
    .title = Celkový čas CPU: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-total-memory-size-changed = { NUMBER($total, maximumFractionDigits: 0) }{ $totalUnit }
    .title = Vývoj: { $deltaSign }{ NUMBER($delta, maximumFractionDigits: 0) }{ $deltaUnit }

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
