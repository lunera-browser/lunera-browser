# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-unloads-page-title = Uvolňování panelů
about-unloads-intro =
    { -brand-short-name } umí automaticky uvolňovat panely,
    aby při nedostatku paměti v systému aplikace
    nespadla. Který panel se uvolní jako další, se
    určuje podle několika vlastností. Tato stránka ukazuje,
    jak { -brand-short-name } panely řadí a který panel uvolní,
    až se uvolňování spustí. Uvolnění panelu můžete spustit
    i ručně tlačítkem <em>Uvolnit</em> níže.
about-unloads-learn-more =
    Více o této funkci a stránce se dozvíte v článku
    <a data-l10n-name="doc-link">Tab Unloading</a>.
about-unloads-last-updated = Poslední aktualizace: { DATETIME($date, year: "numeric", month: "numeric", day: "numeric", hour: "numeric", minute: "numeric", second: "numeric", hour12: "false") }
about-unloads-button-unload = Uvolnit
    .title = Uvolní panel s nejvyšší prioritou
about-unloads-no-unloadable-tab = Žádné panely k uvolnění.
about-unloads-column-priority = Priorita
about-unloads-column-host = Hostitel
about-unloads-column-last-accessed = Poslední přístup
about-unloads-column-weight = Základní váha
    .title = Panely se řadí nejprve podle této hodnoty, která vychází ze zvláštních vlastností, například přehrávání zvuku, WebRTC apod.
about-unloads-column-sortweight = Druhotná váha
    .title = Je-li k dispozici, řadí se panely po základní váze ještě podle této hodnoty. Vychází z využití paměti panelem a počtu procesů.
about-unloads-column-memory = Paměť
    .title = Odhadované využití paměti panelem
about-unloads-column-processes = ID procesů
    .title = ID procesů, ve kterých běží obsah panelu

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
