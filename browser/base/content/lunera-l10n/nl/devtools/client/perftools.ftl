# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

perftools-intro-title = Instellingen van profiler
perftools-intro-description =
    Opnamen openen profiler.firefox.com in een nieuw tabblad. Alle gegevens worden
    lokaal opgeslagen, maar je kunt ervoor kiezen ze te uploaden om te delen.
perftools-heading-settings = Alle instellingen
perftools-heading-buffer = Bufferinstellingen
perftools-heading-features = Functies
perftools-heading-features-default = Functies (standaard aan aanbevolen)
perftools-heading-features-disabled = Uitgeschakelde functies
perftools-heading-features-experimental = Experimenteel
perftools-heading-threads-jvm = JVM-threads
perftools-heading-local-build = Lokale build
perftools-description-intro =
    Opnamen openen <a>profiler.firefox.com</a> in een nieuw tabblad. Alle gegevens worden
    lokaal opgeslagen, maar je kunt ervoor kiezen ze te uploaden om te delen.
perftools-description-local-build =
    Als je een build profileert die je zelf op deze computer hebt gecompileerd,
    voeg dan de objdir van je build toe aan de onderstaande lijst, zodat
    deze kan worden gebruikt om symboolgegevens op te zoeken.
perftools-pick-local-build-directory = Buildmap kiezen
perftools-range-interval-label = Bemonsteringsinterval:
perftools-range-entries-label = Buffergrootte:
perftools-custom-threads-label = Aangepaste threads op naam toevoegen:
perftools-devtools-settings-label = Instellingen
perftools-status-recording-stopped-by-another-tool = De opname is door een ander hulpmiddel gestopt.
perftools-status-restart-required = De browser moet opnieuw worden gestart om deze functie in te schakelen.
perftools-request-to-stop-profiler = Opname stoppen
perftools-request-to-get-profile-and-stop-profiler = Profiel vastleggen
perftools-button-start-recording = Opname starten
perftools-button-capture-recording = Opname vastleggen
perftools-button-cancel-recording = Opname annuleren
perftools-button-save-settings = Instellingen opslaan en teruggaan
perftools-button-restart = Opnieuw starten
perftools-button-add-directory = Map toevoegen
perftools-button-remove-directory = Selectie verwijderen
perftools-button-edit-settings = Instellingen bewerken…
perftools-menu-more-actions-button =
    .title = Meer acties
perftools-menu-more-actions-restart-with-profiling = { -brand-shorter-name } opnieuw starten met profilering bij opstarten
perftools-menu-more-actions-copy-for-startup = Omgevingsvariabelen voor opstartprofilering kopiëren
perftools-menu-more-actions-copy-for-perf-tests = Parameters voor prestatietests kopiëren
perftools-thread-gecko-main =
    .title = De hoofdprocessen voor zowel het bovenliggende proces als de inhoudsprocessen
perftools-thread-compositor =
    .title = Voegt verschillende getekende elementen op de pagina samen
perftools-thread-dom-worker =
    .title = Deze verwerkt zowel webworkers als serviceworkers
perftools-thread-renderer =
    .title = Als WebRender is ingeschakeld, de thread die OpenGL-aanroepen uitvoert
perftools-thread-render-backend =
    .title = De RenderBackend-thread van WebRender
perftools-thread-timer =
    .title = De thread die timers afhandelt (setTimeout, setInterval, nsITimer)
perftools-thread-style-thread =
    .title = De stijlberekening is verdeeld over meerdere threads
pref-thread-stream-trans =
    .title = Transport van netwerkstreams
perftools-thread-socket-thread =
    .title = De thread waarin netwerkcode blokkerende socketaanroepen uitvoert
perftools-thread-img-decoder =
    .title = Threads voor het decoderen van afbeeldingen
perftools-thread-dns-resolver =
    .title = DNS-omzetting vindt plaats in deze thread
perftools-thread-task-controller =
    .title = Threads van de TaskController-threadpool
perftools-thread-jvm-gecko =
    .title = De hoofdthread van de Gecko-JVM
perftools-thread-jvm-nimbus =
    .title = De hoofdthreads van de SDK voor Nimbus-experimenten
perftools-thread-jvm-default-dispatcher =
    .title = De Default-dispatcher van de Kotlin-coroutinesbibliotheek
perftools-thread-jvm-glean =
    .title = De hoofdthreads van de Glean-telemetrie-SDK
perftools-thread-jvm-arch-disk-io =
    .title = De IO-dispatcher van de Kotlin-coroutinesbibliotheek
perftools-thread-jvm-pool =
    .title = Threads die in een naamloze threadpool zijn gemaakt
perftools-record-all-registered-threads = Bovenstaande selecties negeren en alle geregistreerde threads opnemen
perftools-tools-threads-input-label =
    .title = Deze threadnamen vormen een door komma’s gescheiden lijst waarmee profilering van de threads in de profiler wordt ingeschakeld. De naam hoeft maar gedeeltelijk overeen te komen met de threadnaam om te worden opgenomen. Spaties tellen mee.
perftools-onboarding-message = <b>Nieuw</b>: { -profiler-brand-name } is nu geïntegreerd in de ontwikkelhulpmiddelen. <a>Meer info</a> over dit krachtige nieuwe hulpmiddel.
perftools-onboarding-close-button =
    .aria-label = Introductiebericht sluiten
perftools-presets-web-developer-label = Webontwikkelaar
perftools-presets-web-developer-description = Aanbevolen voorinstelling voor het debuggen van de meeste web-apps, met weinig overhead.
perftools-presets-firefox-description = Aanbevolen voorinstelling voor het profileren van { -brand-shorter-name }.
perftools-presets-graphics-label = Grafisch
perftools-presets-graphics-description = Voorinstelling voor het onderzoeken van grafische bugs in { -brand-shorter-name }.
perftools-presets-media-description2 = Voorinstelling voor het onderzoeken van audio- en videobugs in { -brand-shorter-name }.
perftools-presets-ml-description2 = Voorinstelling voor het onderzoeken van bugs in machine learning in { -brand-shorter-name }.
perftools-presets-networking-label = Netwerk
perftools-presets-networking-description = Voorinstelling voor het onderzoeken van netwerkbugs in { -brand-shorter-name }.
perftools-presets-power-label = Energie
perftools-presets-power-description = Voorinstelling voor het onderzoeken van bugs in energieverbruik in { -brand-shorter-name }, met weinig overhead.
perftools-presets-debug-label = Foutopsporing
perftools-presets-debug-description = Voorinstelling voor foutopsporing in { -brand-shorter-name }. Veel overhead; gebruik deze niet voor prestatiewerk, maar om het gedrag van de browser te begrijpen.
perftools-presets-web-compat-label = Webcompatibiliteit
perftools-presets-web-compat-description = Aanbevolen voorinstelling voor het debuggen van compatibiliteitsproblemen op websites, niet voor het volgen van prestaties.
perftools-presets-custom-label = Aangepast

### en-US

### These strings are used in DevTools’ performance-new panel, about:profiling, and
### the remote profiling panel. There are additional profiler strings in the appmenu.ftl
### file that are used for the profiler popup.

## All of the headings for the various sections.

perftools-heading-threads = Threads

##

## The controls for the interval at which the profiler samples the code.

perftools-range-interval-milliseconds = {NUMBER($interval, maxFractionalUnits: 2)} ms

## Generic memory units that can be used in various places, eg for the buffer size.

# Byte
perftools-memory-unit-b = { NUMBER($num, maxFractionalUnits: 2) } B
# Kibibyte
perftools-memory-unit-kib = { NUMBER($num, maxFractionalUnits: 2) } KiB
# Mebibyte
perftools-memory-unit-mib = { NUMBER($num, maxFractionalUnits: 2) } MiB
# Gibibyte
perftools-memory-unit-gib = { NUMBER($num, maxFractionalUnits: 2) } GiB
# Tebibyte
perftools-memory-unit-tib = { NUMBER($num, maxFractionalUnits: 2) } TiB
# Pebibyte
perftools-memory-unit-pib = { NUMBER($num, maxFractionalUnits: 2) } PiB
# Exbibyte
perftools-memory-unit-eib = { NUMBER($num, maxFractionalUnits: 2) } EiB
# Zebibyte
perftools-memory-unit-zib = { NUMBER($num, maxFractionalUnits: 2) } ZiB
# Yobibyte
perftools-memory-unit-yib = { NUMBER($num, maxFractionalUnits: 2) } YiB

##

perftools-devtools-interval-label = Interval:
perftools-devtools-threads-label = Threads:

## Various statuses that affect the current state of profiling, not typically displayed.

## These are shown briefly when the user is waiting for the profiler to respond.

##

## More actions menu

## These messages are descriptions of the threads that can be enabled for the profiler.

##

## Onboarding UI labels. These labels are displayed in the new performance panel UI, when
## devtools.performance.new-panel-onboarding preference is true.

## Profiler presets

# Presets and their l10n IDs are defined in the file
# devtools/client/performance-new/shared/background.sys.mjs
# The same labels and descriptions are also defined in appmenu.ftl.

perftools-presets-firefox-label = { -brand-shorter-name }

perftools-presets-media-label = Media

perftools-presets-ml-label = Machine Learning

##
