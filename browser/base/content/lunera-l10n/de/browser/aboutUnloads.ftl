# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-unloads-page-title = Entladen von Tabs
about-unloads-intro =
    { -brand-short-name } kann Tabs automatisch entladen, um Abstürze
    durch unzureichenden Arbeitsspeicher zu verhindern, wenn auf dem System
    nur noch wenig Speicher verfügbar ist. Welcher Tab als Nächstes entladen
    wird, hängt von mehreren Eigenschaften ab. Diese Seite zeigt, wie
    { -brand-short-name } Tabs priorisiert und welcher Tab beim nächsten
    Entladen betroffen ist. Mit der Schaltfläche <em>Entladen</em> unten
    können Sie das Entladen von Tabs manuell auslösen.
about-unloads-learn-more =
    Weitere Informationen über die Funktion und diese Seite finden Sie unter
    <a data-l10n-name="doc-link">Entladen von Tabs</a>.
about-unloads-last-updated = Letzte Aktualisierung: { DATETIME($date, year: "numeric", month: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric", hour12: "false") }
about-unloads-button-unload = Entladen
    .title = Tab mit der höchsten Priorität entladen
about-unloads-no-unloadable-tab = Es gibt keine Tabs, die entladen werden können.
about-unloads-column-priority = Priorität
about-unloads-column-host = Host
about-unloads-column-last-accessed = Letzter Zugriff
about-unloads-column-weight = Grundgewichtung
    .title = Tabs werden zuerst nach diesem Wert sortiert, der sich aus besonderen Eigenschaften wie Tonwiedergabe, WebRTC usw. ergibt.
about-unloads-column-sortweight = Sekundäre Gewichtung
    .title = Falls verfügbar, werden Tabs nach der Grundgewichtung nach diesem Wert sortiert. Er ergibt sich aus der Speichernutzung des Tabs und der Anzahl der Prozesse.
about-unloads-column-memory = Speicher
    .title = Geschätzte Speichernutzung des Tabs
about-unloads-column-processes = Prozess-IDs
    .title = IDs der Prozesse, die den Inhalt des Tabs bereitstellen

### en-US

### Strings used in about:unloads, allowing users to manage the "tab unloading"
### feature.

about-unloads-last-accessed = { DATETIME($date,
        year: "numeric", month: "numeric", day: "numeric",
        hour: "numeric", minute: "numeric", second: "numeric",
        hour12: "false") }
about-unloads-memory-in-mb = { NUMBER($mem, maxFractionalUnits: 2) } MB
about-unloads-memory-in-mb-tooltip =
  .title = { NUMBER($mem, maxFractionalUnits: 2) } MB
