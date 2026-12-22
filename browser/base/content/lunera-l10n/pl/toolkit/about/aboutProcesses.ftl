# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-processes-title = Menedżer procesów
about-processes-column-action =
    .title = Działania
about-processes-shutdown-process =
    .title = Usuń karty z pamięci i zakończ proces
about-processes-kill-process =
    .title = Zakończ proces
about-processes-shutdown-tab =
    .title = Zamknij kartę
about-processes-profile-process =
    .title =
        { $duration ->
            [one] Profiluj wszystkie wątki tego procesu przez { $duration } sekundę
            [few] Profiluj wszystkie wątki tego procesu przez { $duration } sekundy
           *[many] Profiluj wszystkie wątki tego procesu przez { $duration } sekund
        }
about-processes-column-name = Nazwa
about-processes-column-memory-resident = Pamięć
about-processes-web-process = Współdzielony proces WWW ({ $pid })
about-processes-file-process = Pliki ({ $pid })
about-processes-extension-process = Rozszerzenia ({ $pid })
about-processes-privilegedabout-process = Strony about ({ $pid })
about-processes-plugin-process = Wtyczki ({ $pid })
about-processes-privilegedmozilla-process = Witryny { -vendor-short-name } ({ $pid })
about-processes-gmp-plugin-process = Wtyczki multimedialne Gecko ({ $pid })
about-processes-rdd-process = Dekoder danych ({ $pid })
about-processes-socket-process = Sieć ({ $pid })
about-processes-fork-server-process = Serwer forków ({ $pid })
about-processes-preallocated-process = Wstępnie przydzielony ({ $pid })
about-processes-utility-process = Narzędziowy ({ $pid })
about-processes-inference-process = Wnioskowanie ({ $pid })
about-processes-unknown-process = Inny: { $type } ({ $pid })
about-processes-web-isolated-property-private = prywatne
about-processes-web-isolated-property-jit-disabled = JIT wyłączony
about-processes-web-isolated-property-with-coop-coep = izolacja między źródłami
about-processes-active-threads =
    { $active ->
        [one] { $active } aktywny wątek z { $number }: { $list }
        [few] { $active } aktywne wątki z { $number }: { $list }
       *[many] { $active } aktywnych wątków z { $number }: { $list }
    }
about-processes-inactive-threads =
    { $number ->
        [one] { $number } nieaktywny wątek
        [few] { $number } nieaktywne wątki
       *[many] { $number } nieaktywnych wątków
    }
about-processes-thread-name-and-id = { $name }
    .title = Identyfikator wątku: { $tid }
about-processes-tab-name = Karta: { $name }
about-processes-preloaded-tab = Wstępnie wczytana nowa karta
about-processes-frame-name-one = Ramka podrzędna: { $url }
about-processes-frame-name-many = Ramki podrzędne ({ $number }): { $shortUrl }
about-processes-utility-actor-unknown = Nieznany aktor
about-processes-utility-actor-audio-decoder-generic = Ogólny dekoder dźwięku
about-processes-utility-actor-audio-decoder-applemedia = Dekoder dźwięku Apple Media
about-processes-utility-actor-audio-decoder-wmf = Dekoder dźwięku Windows Media Framework
about-processes-utility-actor-mf-media-engine = CDM silnika multimedialnego Windows Media Foundation
about-processes-utility-actor-js-oracle = JavaScript Oracle
about-processes-utility-actor-windows-utils = Narzędzia Windows
about-processes-utility-actor-windows-file-dialog = Okno wyboru plików Windows
about-processes-utility-actor-pkcs11-module = Pomocnik modułu zabezpieczającego
about-processes-cpu = { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
    .title = Całkowity czas CPU: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-user-and-kernel-not-ready = (mierzenie)
about-processes-cpu-almost-idle = < 0,1%
    .title = Całkowity czas CPU: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-fully-idle = bezczynny
    .title = Całkowity czas CPU: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-total-memory-size-changed = { NUMBER($total, maximumFractionDigits: 0) }{ $totalUnit }
    .title = Zmiana: { $deltaSign }{ NUMBER($delta, maximumFractionDigits: 0) }{ $deltaUnit }
duration-unit-m = min
duration-unit-h = godz.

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

duration-unit-d = d

## Memory units

memory-unit-B = B
memory-unit-KB = KB
memory-unit-MB = MB
memory-unit-GB = GB
memory-unit-TB = TB
memory-unit-PB = PB
memory-unit-EB = EB
