# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-processes-title = Administrador de procesos
about-processes-column-action =
    .title = Acciones
about-processes-shutdown-process =
    .title = Descargar pestañas y finalizar proceso
about-processes-kill-process =
    .title = Finalizar proceso
about-processes-shutdown-tab =
    .title = Cerrar pestaña
about-processes-profile-process =
    .title =
        { $duration ->
            [one] Perfilar todos los hilos de este proceso durante { $duration } segundo
           *[other] Perfilar todos los hilos de este proceso durante { $duration } segundos
        }
about-processes-column-name = Nombre
about-processes-column-memory-resident = Memoria
about-processes-web-process = Proceso web compartido ({ $pid })
about-processes-file-process = Archivos ({ $pid })
about-processes-extension-process = Extensiones ({ $pid })
about-processes-privilegedabout-process = Páginas about ({ $pid })
about-processes-plugin-process = Plugins ({ $pid })
about-processes-privilegedmozilla-process = Sitios de { -vendor-short-name } ({ $pid })
about-processes-gmp-plugin-process = Plugins multimedia de Gecko ({ $pid })
about-processes-rdd-process = Descodificador de datos ({ $pid })
about-processes-socket-process = Red ({ $pid })
about-processes-fork-server-process = Servidor fork ({ $pid })
about-processes-preallocated-process = Preasignado ({ $pid })
about-processes-utility-process = Utilidad ({ $pid })
about-processes-inference-process = Inferencia ({ $pid })
about-processes-unknown-process = Otro: { $type } ({ $pid })
about-processes-web-isolated-property-private = privado
about-processes-web-isolated-property-jit-disabled = JIT desactivado
about-processes-web-isolated-property-with-coop-coep = aislado entre orígenes
about-processes-active-threads =
    { $active ->
        [one] { $active } hilo activo de { $number }: { $list }
       *[other] { $active } hilos activos de { $number }: { $list }
    }
about-processes-inactive-threads =
    { $number ->
        [one] { $number } hilo inactivo
       *[other] { $number } hilos inactivos
    }
about-processes-thread-name-and-id = { $name }
    .title = ID del hilo: { $tid }
about-processes-tab-name = Pestaña: { $name }
about-processes-preloaded-tab = Nueva pestaña precargada
about-processes-frame-name-one = Submarco: { $url }
about-processes-frame-name-many = Submarcos ({ $number }): { $shortUrl }
about-processes-utility-actor-unknown = Actor desconocido
about-processes-utility-actor-audio-decoder-generic = Descodificador de audio genérico
about-processes-utility-actor-audio-decoder-applemedia = Descodificador de audio Apple Media
about-processes-utility-actor-audio-decoder-wmf = Descodificador de audio de Windows Media Framework
about-processes-utility-actor-mf-media-engine = CDM de Media Engine de Windows Media Foundation
about-processes-utility-actor-js-oracle = Oracle de JavaScript
about-processes-utility-actor-windows-utils = Utilidades de Windows
about-processes-utility-actor-windows-file-dialog = Cuadro de diálogo de archivos de Windows
about-processes-utility-actor-pkcs11-module = Asistente del módulo de seguridad
about-processes-cpu = { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
    .title = Tiempo total de CPU: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-user-and-kernel-not-ready = (midiendo)
about-processes-cpu-almost-idle = < 0,1 %
    .title = Tiempo total de CPU: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-fully-idle = inactivo
    .title = Tiempo total de CPU: { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-total-memory-size-changed = { NUMBER($total, maximumFractionDigits: 0) }{ $totalUnit }
    .title = Evolución: { $deltaSign }{ NUMBER($delta, maximumFractionDigits: 0) }{ $deltaUnit }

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
