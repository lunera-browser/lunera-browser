# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

learn-more = <span data-l10n-name="link">Meer info</span>
inactive-css-not-grid-or-flex-container = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen flexcontainer of gridcontainer is.
inactive-css-not-grid-or-flex-container-or-multicol-container = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen flexcontainer, gridcontainer of container met meerdere kolommen is.
inactive-css-not-multicol-container = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen container met meerdere kolommen is.
inactive-css-column-span = <strong>{ $property }</strong> heeft geen overspanningseffect op dit element, omdat het niet in een container met meerdere kolommen staat.
inactive-css-not-grid-or-flex-item = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen grid- of flexitem is.
inactive-css-not-grid-or-flex-or-absolutely-positioned-item = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen grid- of flexitem is en ook geen absoluut gepositioneerd element.
inactive-css-not-grid-or-absolutely-positioned-item = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen griditem is en ook geen absoluut gepositioneerd element.
inactive-css-not-absolutely-positioned-item = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen absoluut gepositioneerd element is.
inactive-css-no-default-anchor = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen standaard ankerelement heeft.
inactive-css-not-grid-item = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen griditem is.
inactive-css-not-grid-container = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen gridcontainer is.
inactive-css-not-flex-item = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen flexitem is.
inactive-css-not-flex-container = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen flexcontainer is.
inactive-css-not-inline-or-tablecell = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen inline- of table-cell-element is.
inactive-css-first-line-pseudo-element-not-supported = <strong>{ $property }</strong> wordt niet ondersteund op ::first-line-pseudo-elementen.
inactive-css-first-letter-pseudo-element-not-supported = <strong>{ $property }</strong> wordt niet ondersteund op ::first-letter-pseudo-elementen.
inactive-css-placeholder-pseudo-element-not-supported = <strong>{ $property }</strong> wordt niet ondersteund op ::placeholder-pseudo-elementen.
inactive-css-property-because-of-display = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het als display <strong>{ $display }</strong> heeft.
inactive-css-not-display-block-on-floated-2 = De waarde van <strong>display</strong> is door de engine gewijzigd in <strong>{ $display }</strong>, omdat het element <strong>floated</strong> is.
inactive-css-only-non-grid-or-flex-item = <strong>{ $property }</strong> heeft geen effect, omdat het niet op grid- of flexitems kan worden gebruikt.
inactive-css-not-block = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het alleen voor elementen op blokniveau geldt.
inactive-css-not-block-container = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het alleen voor blokcontainerelementen geldt.
inactive-css-not-block-flex-grid-container = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het alleen voor block-, flex- en gridcontainerelementen geldt.
inactive-css-not-floated = <strong>{ $property }</strong> heeft geen effect, omdat het alleen voor floated elementen geldt.
inactive-css-property-is-impossible-to-override-in-visited = <strong>{ $property }</strong> kan niet worden overschreven vanwege de beperking van <strong>:visited</strong>.
inactive-css-position-property-on-unpositioned-box = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen gepositioneerd element is.
inactive-css-only-replaced-elements = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het alleen op vervangen elementen kan worden toegepast.
inactive-text-overflow-when-no-overflow = <strong>{ $property }</strong> heeft geen effect op dit element, omdat <strong>overflow:hidden</strong> niet is ingesteld.
inactive-css-no-size-containment = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen size containment heeft.
inactive-css-not-for-internal-table-elements = <strong>{ $property }</strong> heeft geen effect op interne tabelelementen.
inactive-css-not-for-internal-table-elements-except-table-cells = <strong>{ $property }</strong> heeft geen effect op interne tabelelementen, behalve op tabelcellen.
inactive-css-not-table = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen tabel is.
inactive-css-collapsed-table-borders = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het een tabel met samengevoegde randen is.
inactive-css-not-table-cell = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen tabelcel is.
inactive-scroll-padding-when-not-scroll-container = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het niet schuift.
inactive-css-border-image = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het niet kan worden toegepast op interne tabelelementen als <strong>border-collapse</strong> op het bovenliggende tabelelement op <strong>collapse</strong> is ingesteld.
inactive-css-resize = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het alleen kan worden toegepast op elementen met een andere overflow-waarde dan visible, en op bepaalde vervangen elementen, zoals textarea’s.
inactive-css-ruby-element = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het een ruby-element is. De grootte wordt bepaald door de tekengrootte van de ruby-tekst.
inactive-css-highlight-pseudo-elements-not-supported = <strong>{ $property }</strong> wordt niet ondersteund op highlight-pseudo-elementen.
inactive-css-cue-pseudo-element-not-supported = <strong>{ $property }</strong> wordt niet ondersteund op ::cue-pseudo-elementen.
inactive-css-at-position-try-not-supported = <strong>{ $property }</strong> wordt niet ondersteund in <strong>@position-try</strong>-regels.
inactive-css-text-wrap-balance-lines-exceeded =
    { $lineCount ->
        [one] <strong>{ $property }</strong> heeft geen effect op dit element, omdat het meer dan { $lineCount } regel bevat.
       *[other] <strong>{ $property }</strong> heeft geen effect op dit element, omdat het meer dan { $lineCount } regels bevat.
    }
inactive-css-text-wrap-balance-fragmented = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het gefragmenteerd is, d.w.z. de inhoud is verdeeld over meerdere kolommen of pagina’s.
inactive-css-no-width-height = <strong>{ $property }</strong> heeft geen effect op dit element, omdat de breedte en hoogte niet kunnen worden ingesteld.
inactive-css-no-principal-box = <strong>{ $property }</strong> heeft geen effect op dit element, omdat het geen hoofdbox maakt.
inactive-css-not-grid-or-flex-container-fix = Voeg <strong>display:grid</strong> of <strong>display:flex</strong> toe. { learn-more }
inactive-css-not-grid-or-flex-or-block-container-fix = Voeg <strong>display:grid</strong>, <strong>display:flex</strong> of <strong>display:block</strong> toe. { learn-more }
inactive-css-not-grid-or-flex-container-or-multicol-container-fix = Voeg <strong>display:grid</strong>, <strong>display:flex</strong> of <strong>columns:2</strong> toe. { learn-more }
inactive-css-not-multicol-container-fix = Voeg <strong>column-count</strong> of <strong>column-width</strong> toe. { learn-more }
inactive-css-column-span-fix = Voeg <strong>column-count</strong> of <strong>column-width</strong> toe aan een van de bovenliggende elementen. { learn-more }
inactive-css-not-grid-or-flex-or-absolutely-positioned-item-fix = Voeg <strong>position:absolute</strong> toe aan het element, of <strong>display:grid</strong>, <strong>display:flex</strong>, <strong>display:inline-grid</strong> of <strong>display:inline-flex</strong> aan het bovenliggende element. { learn-more }
inactive-css-not-grid-or-absolutely-positioned-item-fix = Voeg <strong>position:absolute</strong> toe aan het element, of <strong>display:grid</strong> of <strong>display:inline-grid</strong> aan het bovenliggende element. { learn-more }
inactive-css-not-absolutely-positioned-item-fix = Voeg <strong>position:absolute</strong> toe aan het element. { learn-more }
inactive-css-no-default-anchor-fix = Voeg <strong>position-anchor</strong> toe met een geldige ankernaam. { learn-more }
inactive-css-not-grid-or-flex-item-fix-3 = Voeg <strong>display:grid</strong>, <strong>display:flex</strong>, <strong>display:inline-grid</strong> of <strong>display:inline-flex</strong> toe aan het bovenliggende element. { learn-more }
inactive-css-not-grid-item-fix-2 = Voeg <strong>display:grid</strong> of <strong>display:inline-grid</strong> toe aan het bovenliggende element. { learn-more }
inactive-css-not-grid-container-fix = Voeg <strong>display:grid</strong> of <strong>display:inline-grid</strong> toe. { learn-more }
inactive-css-not-flex-item-fix-2 = Voeg <strong>display:flex</strong> of <strong>display:inline-flex</strong> toe aan het bovenliggende element. { learn-more }
inactive-css-not-flex-container-fix = Voeg <strong>display:flex</strong> of <strong>display:inline-flex</strong> toe. { learn-more }
inactive-css-not-inline-or-tablecell-fix = Voeg <strong>display:inline</strong> of <strong>display:table-cell</strong> toe. { learn-more }
inactive-css-non-replaced-inline-or-table-row-or-row-group-fix = Voeg <strong>display:inline-block</strong> of <strong>display:block</strong> toe. { learn-more }
inactive-css-non-replaced-inline-or-table-column-or-column-group-fix = Voeg <strong>display:inline-block</strong> toe. { learn-more }
inactive-css-not-display-block-on-floated-fix = Verwijder <strong>float</strong> of voeg <strong>display:block</strong> toe. { learn-more }
inactive-css-only-non-grid-or-flex-item-fix = Wijzig de waarde van <strong>display</strong> van de container van het element in iets anders dan <strong>flex</strong>, <strong>grid</strong>, <strong>inline-flex</strong> of <strong>inline-grid</strong>, of verwijder <strong>float</strong>. { learn-more }
inactive-css-not-block-fix = Voeg eigenschappen toe zoals <strong>display:block</strong> of <strong>float:left</strong>. { learn-more }
inactive-css-not-block-container-fix = Voeg <strong>display:block</strong>, <strong>display:inline-block</strong> of <strong>display:flow-root</strong> toe. { learn-more }
inactive-css-not-block-flex-grid-container-fix = Voeg <strong>display:block</strong>, <strong>display:inline-block</strong>, <strong>display:flex</strong>, <strong>display:inline-flex</strong>, <strong>display:grid</strong>, <strong>display:inline-grid</strong> of <strong>display:flow-root</strong> toe. { learn-more }
inactive-css-not-floated-fix = Voeg de eigenschap <strong>float</strong> toe met een andere waarde dan <strong>none</strong>. { learn-more }
inactive-css-position-property-on-unpositioned-box-fix = Stel de eigenschap <strong>position</strong> in op iets anders dan <strong>static</strong>. { learn-more }
inactive-css-only-replaced-elements-fix = Zorg dat je de eigenschap aan een vervangen element toevoegt. { learn-more }
inactive-text-overflow-when-no-overflow-fix = Voeg <strong>overflow:hidden</strong> toe. { learn-more }
inactive-css-no-size-containment-fix = Stel de eigenschap <strong>display</strong> in op iets anders dan <strong>none</strong>, <strong>contents</strong>, <strong>table</strong> of <strong>inline-table</strong> en zorg dat het element niet in een tabel of ruby-segment staat. { learn-more }
inactive-css-not-for-internal-table-elements-fix = Stel de eigenschap <strong>display</strong> in op iets anders dan <strong>table-cell</strong>, <strong>table-column</strong>, <strong>table-row</strong>, <strong>table-column-group</strong>, <strong>table-row-group</strong> of <strong>table-footer-group</strong>. { learn-more }
inactive-css-not-for-internal-table-elements-except-table-cells-fix = Stel de eigenschap <strong>display</strong> in op iets anders dan <strong>table-column</strong>, <strong>table-row</strong>, <strong>table-column-group</strong>, <strong>table-row-group</strong> of <strong>table-footer-group</strong>. { learn-more }
inactive-css-not-table-fix = Voeg <strong>display:table</strong> of <strong>display:inline-table</strong> toe. { learn-more }
inactive-css-collapsed-table-borders-fix = Voeg <strong>border-collapse:separate</strong> toe. { learn-more }
inactive-css-not-table-cell-fix = Voeg <strong>display:table-cell</strong> toe. { learn-more }
inactive-scroll-padding-when-not-scroll-container-fix = Voeg <strong>overflow:auto</strong>, <strong>overflow:scroll</strong> of <strong>overflow:hidden</strong> toe. { learn-more }
inactive-css-border-image-fix = Verwijder op het bovenliggende tabelelement de eigenschap of wijzig de waarde van <strong>border-collapse</strong> in een andere waarde dan <strong>collapse</strong>. { learn-more }
inactive-css-resize-fix = Stel <strong>overflow</strong> in op een andere waarde dan <strong>visible</strong> of richt je op een vervangen element dat dit ondersteunt. { learn-more }
inactive-css-ruby-element-fix = Wijzig de <strong>font-size</strong> van de ruby-tekst. { learn-more }
inactive-css-text-wrap-balance-lines-exceeded-fix = Verminder het aantal regels. { learn-more }
inactive-css-text-wrap-balance-fragmented-fix = Voorkom dat de inhoud van het element wordt opgesplitst, bijv. door de kolommen te verwijderen of door <strong>page-break-inside:avoid</strong> te gebruiken. { learn-more }
inactive-css-no-principal-box-fix = Voeg een <strong>display</strong>-waarde toe die een hoofdbox maakt, zoals <strong>block</strong>, <strong>inline-block</strong>, <strong>flex</strong> of <strong>grid</strong>. { learn-more }
css-compatibility-default-message = <strong>{ $property }</strong> wordt niet ondersteund in de volgende browsers:
css-compatibility-deprecated-experimental-message = <strong>{ $property }</strong> was een experimentele eigenschap die nu volgens de W3C-standaarden is verouderd. Deze wordt niet ondersteund in de volgende browsers:
css-compatibility-deprecated-experimental-supported-message = <strong>{ $property }</strong> was een experimentele eigenschap die nu volgens de W3C-standaarden is verouderd.
css-compatibility-deprecated-message = <strong>{ $property }</strong> is volgens de W3C-standaarden verouderd. Deze wordt niet ondersteund in de volgende browsers:
css-compatibility-deprecated-supported-message = <strong>{ $property }</strong> is volgens de W3C-standaarden verouderd.
css-compatibility-experimental-message = <strong>{ $property }</strong> is een experimentele eigenschap. Deze wordt niet ondersteund in de volgende browsers:
css-compatibility-experimental-supported-message = <strong>{ $property }</strong> is een experimentele eigenschap.
css-compatibility-learn-more-message = <span data-l10n-name="link">Meer info</span> over <strong>{ $rootProperty }</strong>
css-selector-warning-unconstrained-has = Deze selector gebruikt een onbegrensde <strong>:has()</strong>, wat traag kan zijn
css-selector-warning-sibling-combinator-after-scope = Selectors voor verwante elementen na <strong>:scope</strong> komen nooit ergens mee overeen
css-selector-container-query-condition-no-container = Geen container ‘{ $name }’ gevonden

### en-US

### Localization for Developer Tools tooltips.

## In the Rule View when a CSS property cannot be successfully applied we display
## an icon. When this icon is hovered this message is displayed to explain why
## the property is not applied.
## The variables are all passed from the same place, in `InactiveCssTooltipHelper#getTemplate`
## (devtools/client/shared/widgets/tooltip/inactive-css-tooltip-helper.js#95)
## Variables:
##   $property (string) - A CSS property name e.g. "color".
##   $display (string) - A CSS display value e.g. "inline-block".

## In the Rule View when a CSS property cannot be successfully applied we display
## an icon. When this icon is hovered this message is displayed to explain how
## the problem can be solved. CSS properties and values in <strong> tags should
## not be translated.

## In the Rule View when a CSS property may have compatibility issues with other browsers
## we display an icon. When this icon is hovered this message is displayed to explain why
## the property is incompatible and the platforms it is incompatible on.
## Variables:
##   $property (string) - A CSS declaration name e.g. "-moz-user-select" that can be a platform specific alias.
##   $rootProperty (string) - A raw CSS property name e.g. "user-select" that is not a platform specific alias.

## In the Rule View when a rule selector can causes issues, we display an icon.
## When this icon is hovered one or more of those messages are displayed to explain what
## the issue are.

## In the Rule View we display a tooltip when a @container condition is hovered.
## We want to show a specific message if the condition doesn't match a container for the
## currently selected element
## Variables:
##   $name (string) - The condition name.
