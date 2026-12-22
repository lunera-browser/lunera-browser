# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

perftools-intro-title = Profiler-Einstellungen
perftools-intro-description =
    Aufzeichnungen öffnen profiler.firefox.com in einem neuen Tab. Alle Daten werden
    lokal gespeichert, Sie können sie aber zum Teilen hochladen.
perftools-heading-settings = Alle Einstellungen
perftools-heading-buffer = Puffer-Einstellungen
perftools-heading-features = Funktionen
perftools-heading-features-default = Funktionen (standardmäßig empfohlen)
perftools-heading-features-disabled = Deaktivierte Funktionen
perftools-heading-features-experimental = Experimentell
perftools-heading-threads-jvm = JVM-Threads
perftools-heading-local-build = Lokaler Build
perftools-description-intro =
    Aufzeichnungen öffnen <a>profiler.firefox.com</a> in einem neuen Tab. Alle Daten werden
    lokal gespeichert, Sie können sie aber zum Teilen hochladen.
perftools-description-local-build =
    Wenn Sie einen Build analysieren, den Sie selbst auf diesem Computer
    kompiliert haben, fügen Sie bitte das objdir Ihres Builds zur folgenden Liste
    hinzu, damit darin nach Symbolinformationen gesucht werden kann.
perftools-pick-local-build-directory = Build-Verzeichnis auswählen
perftools-range-interval-label = Abtastintervall:
perftools-range-entries-label = Puffergröße:
perftools-custom-threads-label = Eigene Threads nach Name hinzufügen:
perftools-devtools-interval-label = Intervall:
perftools-devtools-settings-label = Einstellungen
perftools-status-recording-stopped-by-another-tool = Die Aufzeichnung wurde durch ein anderes Werkzeug angehalten.
perftools-status-restart-required = Der Browser muss neu gestartet werden, um diese Funktion zu aktivieren.
perftools-request-to-stop-profiler = Aufzeichnung wird angehalten
perftools-request-to-get-profile-and-stop-profiler = Profil wird erfasst
perftools-button-start-recording = Aufzeichnung starten
perftools-button-capture-recording = Aufzeichnung erfassen
perftools-button-cancel-recording = Aufzeichnung abbrechen
perftools-button-save-settings = Einstellungen speichern und zurück
perftools-button-restart = Neu starten
perftools-button-add-directory = Verzeichnis hinzufügen
perftools-button-remove-directory = Ausgewähltes entfernen
perftools-button-edit-settings = Einstellungen bearbeiten…
perftools-menu-more-actions-button =
    .title = Weitere Aktionen
perftools-menu-more-actions-restart-with-profiling = { -brand-shorter-name } mit aktivierter Startanalyse neu starten
perftools-menu-more-actions-copy-for-startup = Umgebungsvariablen für Startanalyse kopieren
perftools-menu-more-actions-copy-for-perf-tests = Parameter für Leistungstests kopieren
perftools-thread-gecko-main =
    .title = Die Hauptprozesse sowohl für den Elternprozess als auch für Inhaltsprozesse
perftools-thread-compositor =
    .title = Setzt die verschiedenen gezeichneten Elemente der Seite zusammen
perftools-thread-dom-worker =
    .title = Verarbeitet sowohl Web Workers als auch Service Workers
perftools-thread-renderer =
    .title = Der Thread, der OpenGL-Aufrufe ausführt, wenn WebRender aktiviert ist
perftools-thread-render-backend =
    .title = Der RenderBackend-Thread von WebRender
perftools-thread-timer =
    .title = Der Thread zur Verarbeitung von Timern (setTimeout, setInterval, nsITimer)
perftools-thread-style-thread =
    .title = Die Stilberechnung ist auf mehrere Threads aufgeteilt
pref-thread-stream-trans =
    .title = Transport von Netzwerk-Streams
perftools-thread-socket-thread =
    .title = Der Thread, in dem der Netzwerkcode blockierende Socket-Aufrufe ausführt
perftools-thread-img-decoder =
    .title = Threads zur Bilddekodierung
perftools-thread-dns-resolver =
    .title = Die DNS-Auflösung erfolgt in diesem Thread
perftools-thread-task-controller =
    .title = Threads des TaskController-Threadpools
perftools-thread-jvm-gecko =
    .title = Der Haupt-Thread der Gecko-JVM
perftools-thread-jvm-nimbus =
    .title = Die Haupt-Threads für das Nimbus-Experimente-SDK
perftools-thread-jvm-default-dispatcher =
    .title = Der Standard-Dispatcher für die Kotlin-Coroutines-Bibliothek
perftools-thread-jvm-glean =
    .title = Die Haupt-Threads für das Glean-Telemetrie-SDK
perftools-thread-jvm-arch-disk-io =
    .title = Der E/A-Dispatcher für die Kotlin-Coroutines-Bibliothek
perftools-thread-jvm-pool =
    .title = In einem unbenannten Threadpool erstellte Threads
perftools-record-all-registered-threads = Obige Auswahl übergehen und alle registrierten Threads aufzeichnen
perftools-tools-threads-input-label =
    .title = Diese Thread-Namen sind eine kommagetrennte Liste, mit der die Analyse der Threads im Profiler aktiviert wird. Eine teilweise Übereinstimmung mit dem Thread-Namen genügt. Leerzeichen werden berücksichtigt.
perftools-onboarding-message = <b>Neu</b>: { -profiler-brand-name } ist jetzt in die Entwicklerwerkzeuge integriert. <a>Weitere Informationen</a> über dieses leistungsfähige neue Werkzeug.
perftools-onboarding-close-button =
    .aria-label = Einführungsnachricht schließen
perftools-presets-web-developer-label = Web-Entwickler
perftools-presets-web-developer-description = Empfohlene Voreinstellung für die meisten Web-App-Analysen, mit geringem Overhead.
perftools-presets-firefox-description = Empfohlene Voreinstellung zur Analyse von { -brand-shorter-name }.
perftools-presets-graphics-label = Grafik
perftools-presets-graphics-description = Voreinstellung zur Untersuchung von Grafikfehlern in { -brand-shorter-name }.
perftools-presets-media-label = Medien
perftools-presets-media-description2 = Voreinstellung zur Untersuchung von Audio- und Videofehlern in { -brand-shorter-name }.
perftools-presets-ml-label = Maschinelles Lernen
perftools-presets-ml-description2 = Voreinstellung zur Untersuchung von Fehlern beim maschinellen Lernen in { -brand-shorter-name }.
perftools-presets-networking-label = Netzwerk
perftools-presets-networking-description = Voreinstellung zur Untersuchung von Netzwerkfehlern in { -brand-shorter-name }.
perftools-presets-power-label = Energie
perftools-presets-power-description = Voreinstellung zur Untersuchung von Fehlern beim Energieverbrauch in { -brand-shorter-name }, mit geringem Overhead.
perftools-presets-debug-label = Debuggen
perftools-presets-debug-description = Voreinstellung zum Debuggen in { -brand-shorter-name }. Hoher Overhead: nicht für Leistungsanalysen geeignet, sondern um das Verhalten des Browsers zu verstehen.
perftools-presets-web-compat-label = Web-Kompatibilität
perftools-presets-web-compat-description = Empfohlene Voreinstellung zur Untersuchung von Web-Kompatibilitätsproblemen auf Websites statt zur Leistungsanalyse.
perftools-presets-custom-label = Benutzerdefiniert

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

##
