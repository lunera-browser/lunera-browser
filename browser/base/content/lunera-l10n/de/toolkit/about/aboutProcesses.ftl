# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-processes-title = Prozessverwaltung
about-processes-column-action =
    .title = Aktionen
about-processes-shutdown-process =
    .title = Tabs entladen und Prozess beenden
about-processes-kill-process =
    .title = Prozess beenden
about-processes-shutdown-tab =
    .title = Tab schließen
about-processes-profile-process =
    .title =
        { $duration ->
            [one] Alle Threads dieses Prozesses { $duration } Sekunde lang analysieren
           *[other] Alle Threads dieses Prozesses { $duration } Sekunden lang analysieren
        }
about-processes-column-memory-resident = Speicher
about-processes-web-process = Gemeinsamer Web-Prozess ({ $pid })
about-processes-file-process = Dateien ({ $pid })
about-processes-extension-process = Erweiterungen ({ $pid })
about-processes-privilegedabout-process = About-Seiten ({ $pid })
about-processes-privilegedmozilla-process = Websites von { -vendor-short-name } ({ $pid })
about-processes-gmp-plugin-process = Gecko-Medien-Plugins ({ $pid })
about-processes-rdd-process = Daten-Decoder ({ $pid })
about-processes-socket-process = Netzwerk ({ $pid })
about-processes-fork-server-process = Fork-Server ({ $pid })
about-processes-preallocated-process = Vorab zugewiesen ({ $pid })
about-processes-utility-process = Hilfsprozess ({ $pid })
about-processes-inference-process = Inferenz ({ $pid })
about-processes-unknown-process = Andere: { $type } ({ $pid })
about-processes-web-isolated-property-private = privat
about-processes-web-isolated-property-serviceworker = Service Worker
about-processes-web-isolated-property-jit-disabled = JIT deaktiviert
about-processes-web-isolated-property-with-coop-coep = ursprungsübergreifend isoliert
about-processes-active-threads =
    { $active ->
        [one] { $active } aktiver Thread von { $number }: { $list }
       *[other] { $active } aktive Threads von { $number }: { $list }
    }
about-processes-inactive-threads =
    { $number ->
        [one] { $number } inaktiver Thread
       *[other] { $number } inaktive Threads
    }
about-processes-thread-name-and-id = { $name }
    .title = Thread-ID: { $tid }
about-processes-preloaded-tab = Vorab geladener neuer Tab
about-processes-frame-name-one = Unterframe: { $url }
about-processes-frame-name-many = Unterframes ({ $number }): { $shortUrl }
about-processes-utility-actor-unknown = Unbekannter Akteur
about-processes-utility-actor-audio-decoder-generic = Allgemeiner Audio-Decoder
about-processes-utility-actor-audio-decoder-applemedia = Apple-Media-Audio-Decoder
about-processes-utility-actor-audio-decoder-wmf = Audio-Decoder des Windows Media Framework
about-processes-utility-actor-mf-media-engine = CDM der Windows Media Foundation Media Engine
about-processes-utility-actor-windows-utils = Windows-Hilfsprogramme
about-processes-utility-actor-windows-file-dialog = Windows-Dateidialog
about-processes-utility-actor-pkcs11-module = Hilfsprozess für Kryptographie-Module
about-processes-cpu = { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
    .title = CPU-Zeit insgesamt: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-user-and-kernel-not-ready = (wird gemessen)
about-processes-cpu-almost-idle = < 0,1 %
    .title = CPU-Zeit insgesamt: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-fully-idle = inaktiv
    .title = CPU-Zeit insgesamt: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-total-memory-size-changed = { NUMBER($total, maximumFractionDigits: 0) }{ $totalUnit }
    .title = Entwicklung: { $deltaSign }{ NUMBER($delta, maximumFractionDigits: 0) }{ $deltaUnit }

### en-US

## Tooltips

## Column headers

about-processes-column-name = Name

about-processes-column-cpu-total = CPU

## Process names
## Variables:
##    $pid (String) The process id of this process, assigned by the OS.

about-processes-browser-process = { -brand-short-name } ({ $pid })

about-processes-plugin-process = Plugins ({ $pid })

about-processes-gpu-process = GPU ({ $pid })
about-processes-vr-process = VR ({ $pid })

## Properties of isolated web processes

## Isolated process names
## Variables:
##    $origin (String) The domain name for this process.
##    $properties (String) A formatted list of properties from the above strings.

about-processes-web-isolated-process2 = { $origin } ({ $properties })

## Details within processes

# Tab
# Variables:
#   $name (String) The name of the tab (typically the title of the page, might be the url while the page is loading).
about-processes-tab-name = Tab: { $name }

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
