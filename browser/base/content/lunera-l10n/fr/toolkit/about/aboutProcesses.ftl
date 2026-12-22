# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-processes-title = Gestionnaire de processus
about-processes-shutdown-process =
    .title = Décharger les onglets et arrêter le processus
about-processes-kill-process =
    .title = Arrêter le processus
about-processes-shutdown-tab =
    .title = Fermer l’onglet
about-processes-profile-process =
    .title =
        { $duration ->
            [one] Profiler tous les fils d’exécution de ce processus pendant { $duration } seconde
           *[other] Profiler tous les fils d’exécution de ce processus pendant { $duration } secondes
        }
about-processes-column-name = Nom
about-processes-column-memory-resident = Mémoire
about-processes-web-process = Processus web partagé ({ $pid })
about-processes-file-process = Fichiers ({ $pid })
about-processes-privilegedabout-process = Pages « about » ({ $pid })
about-processes-privilegedmozilla-process = Sites { -vendor-short-name } ({ $pid })
about-processes-gmp-plugin-process = Plugins multimédias Gecko ({ $pid })
about-processes-rdd-process = Décodeur de données ({ $pid })
about-processes-socket-process = Réseau ({ $pid })
about-processes-fork-server-process = Serveur de fork ({ $pid })
about-processes-preallocated-process = Préalloué ({ $pid })
about-processes-utility-process = Utilitaire ({ $pid })
about-processes-inference-process = Inférence ({ $pid })
about-processes-unknown-process = Autre : { $type } ({ $pid })
about-processes-web-isolated-property-private = privé
about-processes-web-isolated-property-jit-disabled = JIT désactivé
about-processes-web-isolated-property-with-coop-coep = isolé entre origines
about-processes-active-threads =
    { $active ->
        [one] { $active } fil d’exécution actif sur { $number } : { $list }
       *[other] { $active } fils d’exécution actifs sur { $number } : { $list }
    }
about-processes-inactive-threads =
    { $number ->
        [one] { $number } fil d’exécution inactif
       *[other] { $number } fils d’exécution inactifs
    }
about-processes-thread-name-and-id = { $name }
    .title = Identifiant du fil : { $tid }
about-processes-tab-name = Onglet : { $name }
about-processes-preloaded-tab = Nouvel onglet préchargé
about-processes-frame-name-one = Sous-document : { $url }
about-processes-frame-name-many = Sous-documents ({ $number }) : { $shortUrl }
about-processes-utility-actor-unknown = Acteur inconnu
about-processes-utility-actor-audio-decoder-generic = Décodeur audio générique
about-processes-utility-actor-audio-decoder-applemedia = Décodeur audio Apple Media
about-processes-utility-actor-audio-decoder-wmf = Décodeur audio Windows Media Framework
about-processes-utility-actor-mf-media-engine = CDM Media Engine de Windows Media Foundation
about-processes-utility-actor-js-oracle = Oracle JavaScript
about-processes-utility-actor-windows-utils = Utilitaires Windows
about-processes-utility-actor-windows-file-dialog = Boîte de dialogue de fichiers Windows
about-processes-utility-actor-pkcs11-module = Assistant de module de sécurité
about-processes-cpu = { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
    .title = Temps processeur total : { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-user-and-kernel-not-ready = (mesure en cours)
about-processes-cpu-almost-idle = < 0,1 %
    .title = Temps processeur total : { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-cpu-fully-idle = inactif
    .title = Temps processeur total : { NUMBER($total, maximumFractionDigits: 0) }{ $unit }
about-processes-total-memory-size-changed = { NUMBER($total, maximumFractionDigits: 0) }{ $totalUnit }
    .title = Évolution : { $deltaSign }{ NUMBER($delta, maximumFractionDigits: 0) }{ $deltaUnit }
duration-unit-m = min
duration-unit-d = j
memory-unit-B = o
memory-unit-KB = Ko
memory-unit-MB = Mo
memory-unit-GB = Go
memory-unit-TB = To
memory-unit-PB = Po
memory-unit-EB = Eo

### en-US

# The Actions column
about-processes-column-action =
    .title = Actions

## Tooltips

## Column headers

about-processes-column-cpu-total = CPU

## Process names
## Variables:
##    $pid (String) The process id of this process, assigned by the OS.

about-processes-browser-process = { -brand-short-name } ({ $pid })

about-processes-extension-process = Extensions ({ $pid })

about-processes-plugin-process = Plugins ({ $pid })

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

duration-unit-h = h

## Memory units
