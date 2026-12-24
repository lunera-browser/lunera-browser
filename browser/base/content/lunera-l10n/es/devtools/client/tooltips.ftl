# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

learn-more = <span data-l10n-name="link">Más información</span>
inactive-css-not-grid-or-flex-container = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un contenedor flex ni un contenedor grid.
inactive-css-not-grid-or-flex-container-or-multicol-container = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un contenedor flex, un contenedor grid ni un contenedor de varias columnas.
inactive-css-not-multicol-container = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un contenedor de varias columnas.
inactive-css-column-span = <strong>{ $property }</strong> no abarca ninguna columna en este elemento porque no está dentro de un contenedor de varias columnas.
inactive-css-not-grid-or-flex-item = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un elemento grid ni flex.
inactive-css-not-grid-or-flex-or-absolutely-positioned-item = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un elemento grid o flex, ni un elemento con posición absoluta.
inactive-css-not-grid-or-absolutely-positioned-item = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un elemento grid ni un elemento con posición absoluta.
inactive-css-not-absolutely-positioned-item = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un elemento con posición absoluta.
inactive-css-no-default-anchor = <strong>{ $property }</strong> no tiene efecto en este elemento porque no tiene un elemento de anclaje predeterminado.
inactive-css-not-grid-item = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un elemento grid.
inactive-css-not-grid-container = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un contenedor grid.
inactive-css-not-flex-item = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un elemento flex.
inactive-css-not-flex-container = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un contenedor flex.
inactive-css-not-inline-or-tablecell = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un elemento en línea ni una celda de tabla.
inactive-css-first-line-pseudo-element-not-supported = <strong>{ $property }</strong> no se admite en pseudoelementos ::first-line.
inactive-css-first-letter-pseudo-element-not-supported = <strong>{ $property }</strong> no se admite en pseudoelementos ::first-letter.
inactive-css-placeholder-pseudo-element-not-supported = <strong>{ $property }</strong> no se admite en pseudoelementos ::placeholder.
inactive-css-property-because-of-display = <strong>{ $property }</strong> no tiene efecto en este elemento porque tiene un display de <strong>{ $display }</strong>.
inactive-css-not-display-block-on-floated-2 = El motor ha cambiado el valor de <strong>display</strong> a <strong>{ $display }</strong> porque el elemento es <strong>flotante</strong>.
inactive-css-only-non-grid-or-flex-item = <strong>{ $property }</strong> no tiene efecto porque no se puede usar en elementos grid o flex.
inactive-css-not-block = <strong>{ $property }</strong> no tiene efecto en este elemento porque solo se aplica a elementos de bloque.
inactive-css-not-block-container = <strong>{ $property }</strong> no tiene efecto en este elemento porque solo se aplica a contenedores de bloque.
inactive-css-not-block-flex-grid-container = <strong>{ $property }</strong> no tiene efecto en este elemento porque solo se aplica a contenedores de bloque, flex y grid.
inactive-css-not-floated = <strong>{ $property }</strong> no tiene efecto porque solo se aplica a elementos flotantes.
inactive-css-property-is-impossible-to-override-in-visited = No es posible anular <strong>{ $property }</strong> debido a la restricción de <strong>:visited</strong>.
inactive-css-position-property-on-unpositioned-box = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es un elemento posicionado.
inactive-css-only-replaced-elements = <strong>{ $property }</strong> no tiene efecto en este elemento porque solo se puede aplicar a elementos reemplazados.
inactive-text-overflow-when-no-overflow = <strong>{ $property }</strong> no tiene efecto en este elemento porque no se ha definido <strong>overflow:hidden</strong>.
inactive-css-no-size-containment = <strong>{ $property }</strong> no tiene efecto en este elemento porque no tiene contención de tamaño.
inactive-css-not-for-internal-table-elements = <strong>{ $property }</strong> no tiene efecto en los elementos internos de tabla.
inactive-css-not-for-internal-table-elements-except-table-cells = <strong>{ $property }</strong> no tiene efecto en los elementos internos de tabla, salvo en las celdas.
inactive-css-not-table = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es una tabla.
inactive-css-collapsed-table-borders = <strong>{ $property }</strong> no tiene efecto en este elemento porque es una tabla con bordes colapsados.
inactive-css-not-table-cell = <strong>{ $property }</strong> no tiene efecto en este elemento porque no es una celda de tabla.
inactive-scroll-padding-when-not-scroll-container = <strong>{ $property }</strong> no tiene efecto en este elemento porque no tiene desplazamiento.
inactive-css-border-image = <strong>{ $property }</strong> no tiene efecto en este elemento porque no se puede aplicar a elementos internos de tabla cuando <strong>border-collapse</strong> está definido como <strong>collapse</strong> en la tabla padre.
inactive-css-resize = <strong>{ $property }</strong> no tiene efecto en este elemento porque solo se puede aplicar a elementos con un valor de overflow distinto de visible y a ciertos elementos reemplazados, como las áreas de texto.
inactive-css-ruby-element = <strong>{ $property }</strong> no tiene efecto en este elemento porque es un elemento ruby. Su tamaño lo determina el tamaño de fuente del texto ruby.
inactive-css-highlight-pseudo-elements-not-supported = <strong>{ $property }</strong> no se admite en pseudoelementos de resaltado.
inactive-css-cue-pseudo-element-not-supported = <strong>{ $property }</strong> no se admite en pseudoelementos ::cue.
inactive-css-at-position-try-not-supported = <strong>{ $property }</strong> no se admite en reglas <strong>@position-try</strong>.
inactive-css-text-wrap-balance-lines-exceeded =
    { $lineCount ->
        [one] <strong>{ $property }</strong> no tiene efecto en este elemento porque tiene más de { $lineCount } línea.
       *[other] <strong>{ $property }</strong> no tiene efecto en este elemento porque tiene más de { $lineCount } líneas.
    }
inactive-css-text-wrap-balance-fragmented = <strong>{ $property }</strong> no tiene efecto en este elemento porque está fragmentado, es decir, su contenido está repartido en varias columnas o páginas.
inactive-css-no-width-height = <strong>{ $property }</strong> no tiene efecto en este elemento porque no se pueden definir su ancho ni su alto.
inactive-css-no-principal-box = <strong>{ $property }</strong> no tiene efecto en este elemento porque no crea una caja principal.
inactive-css-not-grid-or-flex-container-fix = Prueba a añadir <strong>display:grid</strong> o <strong>display:flex</strong>. { learn-more }
inactive-css-not-grid-or-flex-or-block-container-fix = Prueba a añadir <strong>display:grid</strong>, <strong>display:flex</strong> o <strong>display:block</strong>. { learn-more }
inactive-css-not-grid-or-flex-container-or-multicol-container-fix = Prueba a añadir <strong>display:grid</strong>, <strong>display:flex</strong> o <strong>columns:2</strong>. { learn-more }
inactive-css-not-multicol-container-fix = Prueba a añadir <strong>column-count</strong> o <strong>column-width</strong>. { learn-more }
inactive-css-column-span-fix = Prueba a añadir <strong>column-count</strong> o <strong>column-width</strong> a uno de sus elementos antecesores. { learn-more }
inactive-css-not-grid-or-flex-or-absolutely-positioned-item-fix = Prueba a añadir <strong>position:absolute</strong> al elemento, o <strong>display:grid</strong>, <strong>display:flex</strong>, <strong>display:inline-grid</strong> o <strong>display:inline-flex</strong> al elemento padre. { learn-more }
inactive-css-not-grid-or-absolutely-positioned-item-fix = Prueba a añadir <strong>position:absolute</strong> al elemento, o <strong>display:grid</strong> o <strong>display:inline-grid</strong> al elemento padre. { learn-more }
inactive-css-not-absolutely-positioned-item-fix = Prueba a añadir <strong>position:absolute</strong> al elemento. { learn-more }
inactive-css-no-default-anchor-fix = Prueba a añadir <strong>position-anchor</strong> con un nombre de anclaje válido. { learn-more }
inactive-css-not-grid-or-flex-item-fix-3 = Prueba a añadir <strong>display:grid</strong>, <strong>display:flex</strong>, <strong>display:inline-grid</strong> o <strong>display:inline-flex</strong> al elemento padre. { learn-more }
inactive-css-not-grid-item-fix-2 = Prueba a añadir <strong>display:grid</strong> o <strong>display:inline-grid</strong> al elemento padre. { learn-more }
inactive-css-not-grid-container-fix = Prueba a añadir <strong>display:grid</strong> o <strong>display:inline-grid</strong>. { learn-more }
inactive-css-not-flex-item-fix-2 = Prueba a añadir <strong>display:flex</strong> o <strong>display:inline-flex</strong> al elemento padre. { learn-more }
inactive-css-not-flex-container-fix = Prueba a añadir <strong>display:flex</strong> o <strong>display:inline-flex</strong>. { learn-more }
inactive-css-not-inline-or-tablecell-fix = Prueba a añadir <strong>display:inline</strong> o <strong>display:table-cell</strong>. { learn-more }
inactive-css-non-replaced-inline-or-table-row-or-row-group-fix = Prueba a añadir <strong>display:inline-block</strong> o <strong>display:block</strong>. { learn-more }
inactive-css-non-replaced-inline-or-table-column-or-column-group-fix = Prueba a añadir <strong>display:inline-block</strong>. { learn-more }
inactive-css-not-display-block-on-floated-fix = Prueba a quitar <strong>float</strong> o a añadir <strong>display:block</strong>. { learn-more }
inactive-css-only-non-grid-or-flex-item-fix = Prueba a cambiar el valor de <strong>display</strong> del contenedor del elemento por otro distinto de <strong>flex</strong>, <strong>grid</strong>, <strong>inline-flex</strong> o <strong>inline-grid</strong>, o a quitar <strong>float</strong>. { learn-more }
inactive-css-not-block-fix = Prueba a añadir propiedades como <strong>display:block</strong> o <strong>float:left</strong>. { learn-more }
inactive-css-not-block-container-fix = Prueba a añadir <strong>display:block</strong>, <strong>display:inline-block</strong> o <strong>display:flow-root</strong>. { learn-more }
inactive-css-not-block-flex-grid-container-fix = Prueba a añadir <strong>display:block</strong>, <strong>display:inline-block</strong>, <strong>display:flex</strong>, <strong>display:inline-flex</strong>, <strong>display:grid</strong>, <strong>display:inline-grid</strong> o <strong>display:flow-root</strong>. { learn-more }
inactive-css-not-floated-fix = Prueba a añadir la propiedad <strong>float</strong> con un valor distinto de <strong>none</strong>. { learn-more }
inactive-css-position-property-on-unpositioned-box-fix = Prueba a definir su propiedad <strong>position</strong> con un valor distinto de <strong>static</strong>. { learn-more }
inactive-css-only-replaced-elements-fix = Asegúrate de añadir la propiedad a un elemento reemplazado. { learn-more }
inactive-text-overflow-when-no-overflow-fix = Prueba a añadir <strong>overflow:hidden</strong>. { learn-more }
inactive-css-no-size-containment-fix = Prueba a definir su propiedad <strong>display</strong> con un valor distinto de <strong>none</strong>, <strong>contents</strong>, <strong>table</strong> o <strong>inline-table</strong> y asegúrate de que no esté dentro de una tabla o de un segmento ruby. { learn-more }
inactive-css-not-for-internal-table-elements-fix = Prueba a definir su propiedad <strong>display</strong> con un valor distinto de <strong>table-cell</strong>, <strong>table-column</strong>, <strong>table-row</strong>, <strong>table-column-group</strong>, <strong>table-row-group</strong> o <strong>table-footer-group</strong>. { learn-more }
inactive-css-not-for-internal-table-elements-except-table-cells-fix = Prueba a definir su propiedad <strong>display</strong> con un valor distinto de <strong>table-column</strong>, <strong>table-row</strong>, <strong>table-column-group</strong>, <strong>table-row-group</strong> o <strong>table-footer-group</strong>. { learn-more }
inactive-css-not-table-fix = Prueba a añadir <strong>display:table</strong> o <strong>display:inline-table</strong>. { learn-more }
inactive-css-collapsed-table-borders-fix = Prueba a añadir <strong>border-collapse:separate</strong>. { learn-more }
inactive-css-not-table-cell-fix = Prueba a añadir <strong>display:table-cell</strong>. { learn-more }
inactive-scroll-padding-when-not-scroll-container-fix = Prueba a añadir <strong>overflow:auto</strong>, <strong>overflow:scroll</strong> o <strong>overflow:hidden</strong>. { learn-more }
inactive-css-border-image-fix = En el elemento de tabla padre, quita la propiedad o cambia el valor de <strong>border-collapse</strong> por otro distinto de <strong>collapse</strong>. { learn-more }
inactive-css-resize-fix = Prueba a definir <strong>overflow</strong> con un valor distinto de <strong>visible</strong> o a aplicarla a un elemento reemplazado que la admita. { learn-more }
inactive-css-ruby-element-fix = Prueba a cambiar el <strong>font-size</strong> del texto ruby. { learn-more }
inactive-css-text-wrap-balance-lines-exceeded-fix = Prueba a reducir el número de líneas. { learn-more }
inactive-css-text-wrap-balance-fragmented-fix = Evita dividir el contenido del elemento, por ejemplo, quitando las columnas o usando <strong>page-break-inside:avoid</strong>. { learn-more }
inactive-css-no-principal-box-fix = Prueba a añadir un valor de <strong>display</strong> que cree una caja principal, como <strong>block</strong>, <strong>inline-block</strong>, <strong>flex</strong> o <strong>grid</strong>. { learn-more }
css-compatibility-default-message = <strong>{ $property }</strong> no se admite en los siguientes navegadores:
css-compatibility-deprecated-experimental-message = <strong>{ $property }</strong> era una propiedad experimental que los estándares del W3C ya consideran obsoleta. No se admite en los siguientes navegadores:
css-compatibility-deprecated-experimental-supported-message = <strong>{ $property }</strong> era una propiedad experimental que los estándares del W3C ya consideran obsoleta.
css-compatibility-deprecated-message = <strong>{ $property }</strong> es obsoleta según los estándares del W3C. No se admite en los siguientes navegadores:
css-compatibility-deprecated-supported-message = <strong>{ $property }</strong> es obsoleta según los estándares del W3C.
css-compatibility-experimental-message = <strong>{ $property }</strong> es una propiedad experimental. No se admite en los siguientes navegadores:
css-compatibility-experimental-supported-message = <strong>{ $property }</strong> es una propiedad experimental.
css-compatibility-learn-more-message = <span data-l10n-name="link">Más información</span> sobre <strong>{ $rootProperty }</strong>
css-selector-warning-unconstrained-has = Este selector usa <strong>:has()</strong> sin restricciones, lo que puede ser lento
css-selector-warning-sibling-combinator-after-scope = Los selectores de hermanos después de <strong>:scope</strong> nunca coincidirán con nada
css-selector-container-query-condition-no-container = No se ha encontrado el contenedor ‘{ $name }’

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
