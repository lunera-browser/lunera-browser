# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-unloads-page-title = Tabbladen uit geheugen halen
about-unloads-intro =
    { -brand-short-name } heeft een functie die tabbladen automatisch uit het geheugen haalt
    om te voorkomen dat de toepassing door onvoldoende geheugen crasht
    wanneer het beschikbare systeemgeheugen laag is. Welk tabblad als volgende wordt ontladen,
    wordt bepaald op basis van meerdere kenmerken. Deze pagina toont hoe
    { -brand-short-name } tabbladen prioriteert en welk tabblad wordt ontladen
    wanneer het ontladen wordt geactiveerd. Je kunt dit handmatig activeren
    door op de onderstaande knop <em>Ontladen</em> te klikken.
about-unloads-learn-more =
    Zie <a data-l10n-name="doc-link">Tab Unloading</a> voor meer informatie over
    deze functie en pagina.
about-unloads-last-updated = Laatst bijgewerkt: { DATETIME($date, year: "numeric", month: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric", hour12: "false") }
about-unloads-button-unload = Ontladen
    .title = Tabblad met de hoogste prioriteit ontladen
about-unloads-no-unloadable-tab = Er zijn geen tabbladen die ontladen kunnen worden.
about-unloads-column-priority = Prioriteit
about-unloads-column-last-accessed = Laatst geopend
about-unloads-column-weight = Basisgewicht
    .title = Tabbladen worden eerst op deze waarde gesorteerd, die is afgeleid van speciale kenmerken zoals geluid afspelen, WebRTC, enz.
about-unloads-column-sortweight = Secundair gewicht
    .title = Indien beschikbaar worden tabbladen na het basisgewicht op deze waarde gesorteerd. De waarde is afgeleid van het geheugengebruik van het tabblad en het aantal processen.
about-unloads-column-memory = Geheugen
    .title = Geschat geheugengebruik van het tabblad
about-unloads-column-processes = Proces-ID’s
    .title = ID’s van de processen die de inhoud van het tabblad hosten

### en-US

### Strings used in about:unloads, allowing users to manage the "tab unloading"
### feature.

about-unloads-column-host = Host

about-unloads-last-accessed = { DATETIME($date,
        year: "numeric", month: "numeric", day: "numeric",
        hour: "numeric", minute: "numeric", second: "numeric",
        hour12: "false") }
about-unloads-memory-in-mb = { NUMBER($mem, maxFractionalUnits: 2) } MB
about-unloads-memory-in-mb-tooltip =
  .title = { NUMBER($mem, maxFractionalUnits: 2) } MB
