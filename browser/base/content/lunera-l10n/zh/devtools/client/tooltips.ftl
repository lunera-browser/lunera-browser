# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

learn-more = <span data-l10n-name="link">详细了解</span>
inactive-css-not-grid-or-flex-container = <strong>{ $property }</strong> 对此元素无效，因为它既不是弹性容器，也不是网格容器。
inactive-css-not-grid-or-flex-container-or-multicol-container = <strong>{ $property }</strong> 对此元素无效，因为它不是弹性容器、网格容器或多列容器。
inactive-css-not-multicol-container = <strong>{ $property }</strong> 对此元素无效，因为它不是多列容器。
inactive-css-column-span = <strong>{ $property }</strong> 对此元素没有跨列效果，因为它不在多列容器内。
inactive-css-not-grid-or-flex-item = <strong>{ $property }</strong> 对此元素无效，因为它不是网格项目或弹性项目。
inactive-css-not-grid-or-flex-or-absolutely-positioned-item = <strong>{ $property }</strong> 对此元素无效，因为它不是网格项目或弹性项目，也不是绝对定位元素。
inactive-css-not-grid-or-absolutely-positioned-item = <strong>{ $property }</strong> 对此元素无效，因为它不是网格项目，也不是绝对定位元素。
inactive-css-not-absolutely-positioned-item = <strong>{ $property }</strong> 对此元素无效，因为它不是绝对定位元素。
inactive-css-no-default-anchor = <strong>{ $property }</strong> 对此元素无效，因为它没有默认锚点元素。
inactive-css-not-grid-item = <strong>{ $property }</strong> 对此元素无效，因为它不是网格项目。
inactive-css-not-grid-container = <strong>{ $property }</strong> 对此元素无效，因为它不是网格容器。
inactive-css-not-flex-item = <strong>{ $property }</strong> 对此元素无效，因为它不是弹性项目。
inactive-css-not-flex-container = <strong>{ $property }</strong> 对此元素无效，因为它不是弹性容器。
inactive-css-not-inline-or-tablecell = <strong>{ $property }</strong> 对此元素无效，因为它不是行内元素或表格单元格元素。
inactive-css-first-line-pseudo-element-not-supported = ::first-line 伪元素不支持 <strong>{ $property }</strong>。
inactive-css-first-letter-pseudo-element-not-supported = ::first-letter 伪元素不支持 <strong>{ $property }</strong>。
inactive-css-placeholder-pseudo-element-not-supported = ::placeholder 伪元素不支持 <strong>{ $property }</strong>。
inactive-css-property-because-of-display = <strong>{ $property }</strong> 对此元素无效，因为它的 display 值为 <strong>{ $display }</strong>。
inactive-css-not-display-block-on-floated-2 = 由于该元素为<strong>浮动</strong>元素，引擎已将 <strong>display</strong> 值改为 <strong>{ $display }</strong>。
inactive-css-only-non-grid-or-flex-item = <strong>{ $property }</strong> 无效，因为它不能用于网格项目或弹性项目。
inactive-css-not-block = <strong>{ $property }</strong> 对此元素无效，因为它仅适用于块级元素。
inactive-css-not-block-container = <strong>{ $property }</strong> 对此元素无效，因为它仅适用于块容器元素。
inactive-css-not-block-flex-grid-container = <strong>{ $property }</strong> 对此元素无效，因为它仅适用于块、弹性和网格容器元素。
inactive-css-not-floated = <strong>{ $property }</strong> 无效，因为它仅适用于浮动元素。
inactive-css-property-is-impossible-to-override-in-visited = 由于 <strong>:visited</strong> 限制，无法覆盖 <strong>{ $property }</strong>。
inactive-css-position-property-on-unpositioned-box = <strong>{ $property }</strong> 对此元素无效，因为它不是定位元素。
inactive-css-only-replaced-elements = <strong>{ $property }</strong> 对此元素无效，因为它仅能应用于替换元素。
inactive-text-overflow-when-no-overflow = <strong>{ $property }</strong> 对此元素无效，因为未设置 <strong>overflow:hidden</strong>。
inactive-css-no-size-containment = <strong>{ $property }</strong> 对此元素无效，因为它没有尺寸局限（size containment）。
inactive-css-not-for-internal-table-elements = <strong>{ $property }</strong> 对表格内部元素无效。
inactive-css-not-for-internal-table-elements-except-table-cells = <strong>{ $property }</strong> 对表格内部元素无效（表格单元格除外）。
inactive-css-not-table = <strong>{ $property }</strong> 对此元素无效，因为它不是表格。
inactive-css-collapsed-table-borders = <strong>{ $property }</strong> 对此元素无效，因为它是边框合并的表格。
inactive-css-not-table-cell = <strong>{ $property }</strong> 对此元素无效，因为它不是表格单元格。
inactive-scroll-padding-when-not-scroll-container = <strong>{ $property }</strong> 对此元素无效，因为它不会滚动。
inactive-css-border-image = <strong>{ $property }</strong> 对此元素无效，因为当父级表格元素的 <strong>border-collapse</strong> 设为 <strong>collapse</strong> 时，它无法应用于表格内部元素。
inactive-css-resize = <strong>{ $property }</strong> 对此元素无效，因为它仅能应用于 overflow 值不为 visible 的元素，以及某些替换元素（如 textarea）。
inactive-css-ruby-element = <strong>{ $property }</strong> 对此元素无效，因为它是 ruby 元素，其尺寸由注音文本的字体大小决定。
inactive-css-highlight-pseudo-elements-not-supported = 高亮伪元素不支持 <strong>{ $property }</strong>。
inactive-css-cue-pseudo-element-not-supported = ::cue 伪元素不支持 <strong>{ $property }</strong>。
inactive-css-at-position-try-not-supported = <strong>@position-try</strong> 规则不支持 <strong>{ $property }</strong>。
inactive-css-text-wrap-balance-lines-exceeded =
    { $lineCount ->
       *[other] <strong>{ $property }</strong> 对此元素无效，因为它超过了 { $lineCount } 行。
    }
inactive-css-text-wrap-balance-fragmented = <strong>{ $property }</strong> 对此元素无效，因为它已分片，即内容被拆分到多个列或页面中。
inactive-css-no-width-height = <strong>{ $property }</strong> 对此元素无效，因为无法设置它的宽度和高度。
inactive-css-no-principal-box = <strong>{ $property }</strong> 对此元素无效，因为它不会生成主框。
inactive-css-not-grid-or-flex-container-fix = 尝试添加 <strong>display:grid</strong> 或 <strong>display:flex</strong>。{ learn-more }
inactive-css-not-grid-or-flex-or-block-container-fix = 尝试添加 <strong>display:grid</strong>、<strong>display:flex</strong> 或 <strong>display:block</strong>。{ learn-more }
inactive-css-not-grid-or-flex-container-or-multicol-container-fix = 尝试添加 <strong>display:grid</strong>、<strong>display:flex</strong> 或 <strong>columns:2</strong>。{ learn-more }
inactive-css-not-multicol-container-fix = 尝试添加 <strong>column-count</strong> 或 <strong>column-width</strong>。{ learn-more }
inactive-css-column-span-fix = 尝试为其某个祖先元素添加 <strong>column-count</strong> 或 <strong>column-width</strong>。{ learn-more }
inactive-css-not-grid-or-flex-or-absolutely-positioned-item-fix = 尝试为该元素添加 <strong>position:absolute</strong>，或为其父元素添加 <strong>display:grid</strong>、<strong>display:flex</strong>、<strong>display:inline-grid</strong> 或 <strong>display:inline-flex</strong>。{ learn-more }
inactive-css-not-grid-or-absolutely-positioned-item-fix = 尝试为该元素添加 <strong>position:absolute</strong>，或为其父元素添加 <strong>display:grid</strong> 或 <strong>display:inline-grid</strong>。{ learn-more }
inactive-css-not-absolutely-positioned-item-fix = 尝试为该元素添加 <strong>position:absolute</strong>。{ learn-more }
inactive-css-no-default-anchor-fix = 尝试添加 <strong>position-anchor</strong> 并指定有效的锚点名称。{ learn-more }
inactive-css-not-grid-or-flex-item-fix-3 = 尝试为该元素的父元素添加 <strong>display:grid</strong>、<strong>display:flex</strong>、<strong>display:inline-grid</strong> 或 <strong>display:inline-flex</strong>。{ learn-more }
inactive-css-not-grid-item-fix-2 = 尝试为该元素的父元素添加 <strong>display:grid</strong> 或 <strong>display:inline-grid</strong>。{ learn-more }
inactive-css-not-grid-container-fix = 尝试添加 <strong>display:grid</strong> 或 <strong>display:inline-grid</strong>。{ learn-more }
inactive-css-not-flex-item-fix-2 = 尝试为该元素的父元素添加 <strong>display:flex</strong> 或 <strong>display:inline-flex</strong>。{ learn-more }
inactive-css-not-flex-container-fix = 尝试添加 <strong>display:flex</strong> 或 <strong>display:inline-flex</strong>。{ learn-more }
inactive-css-not-inline-or-tablecell-fix = 尝试添加 <strong>display:inline</strong> 或 <strong>display:table-cell</strong>。{ learn-more }
inactive-css-non-replaced-inline-or-table-row-or-row-group-fix = 尝试添加 <strong>display:inline-block</strong> 或 <strong>display:block</strong>。{ learn-more }
inactive-css-non-replaced-inline-or-table-column-or-column-group-fix = 尝试添加 <strong>display:inline-block</strong>。{ learn-more }
inactive-css-not-display-block-on-floated-fix = 尝试移除 <strong>float</strong> 或添加 <strong>display:block</strong>。{ learn-more }
inactive-css-only-non-grid-or-flex-item-fix = 尝试将该元素容器的 <strong>display</strong> 值改为 <strong>flex</strong>、<strong>grid</strong>、<strong>inline-flex</strong> 或 <strong>inline-grid</strong> 以外的值，或移除 <strong>float</strong>。{ learn-more }
inactive-css-not-block-fix = 尝试添加 <strong>display:block</strong> 或 <strong>float:left</strong> 之类的属性。{ learn-more }
inactive-css-not-block-container-fix = 尝试添加 <strong>display:block</strong>、<strong>display:inline-block</strong> 或 <strong>display:flow-root</strong>。{ learn-more }
inactive-css-not-block-flex-grid-container-fix = 尝试添加 <strong>display:block</strong>、<strong>display:inline-block</strong>、<strong>display:flex</strong>、<strong>display:inline-flex</strong>、<strong>display:grid</strong>、<strong>display:inline-grid</strong> 或 <strong>display:flow-root</strong>。{ learn-more }
inactive-css-not-floated-fix = 尝试添加 <strong>float</strong> 属性，且值不为 <strong>none</strong>。{ learn-more }
inactive-css-position-property-on-unpositioned-box-fix = 尝试将其 <strong>position</strong> 属性设为 <strong>static</strong> 以外的值。{ learn-more }
inactive-css-only-replaced-elements-fix = 请确保将该属性添加到替换元素上。{ learn-more }
inactive-text-overflow-when-no-overflow-fix = 尝试添加 <strong>overflow:hidden</strong>。{ learn-more }
inactive-css-no-size-containment-fix = 尝试将其 <strong>display</strong> 属性设为 <strong>none</strong>、<strong>contents</strong>、<strong>table</strong> 或 <strong>inline-table</strong> 以外的值，并确保它不在表格或 ruby 片段内。{ learn-more }
inactive-css-not-for-internal-table-elements-fix = 尝试将其 <strong>display</strong> 属性设为 <strong>table-cell</strong>、<strong>table-column</strong>、<strong>table-row</strong>、<strong>table-column-group</strong>、<strong>table-row-group</strong> 或 <strong>table-footer-group</strong> 以外的值。{ learn-more }
inactive-css-not-for-internal-table-elements-except-table-cells-fix = 尝试将其 <strong>display</strong> 属性设为 <strong>table-column</strong>、<strong>table-row</strong>、<strong>table-column-group</strong>、<strong>table-row-group</strong> 或 <strong>table-footer-group</strong> 以外的值。{ learn-more }
inactive-css-not-table-fix = 尝试添加 <strong>display:table</strong> 或 <strong>display:inline-table</strong>。{ learn-more }
inactive-css-collapsed-table-borders-fix = 尝试添加 <strong>border-collapse:separate</strong>。{ learn-more }
inactive-css-not-table-cell-fix = 尝试添加 <strong>display:table-cell</strong>。{ learn-more }
inactive-scroll-padding-when-not-scroll-container-fix = 尝试添加 <strong>overflow:auto</strong>、<strong>overflow:scroll</strong> 或 <strong>overflow:hidden</strong>。{ learn-more }
inactive-css-border-image-fix = 在父级表格元素上移除该属性，或将 <strong>border-collapse</strong> 的值改为 <strong>collapse</strong> 以外的值。{ learn-more }
inactive-css-resize-fix = 尝试将 <strong>overflow</strong> 设为 <strong>visible</strong> 以外的值，或指向支持它的替换元素。{ learn-more }
inactive-css-ruby-element-fix = 尝试更改注音文本的 <strong>font-size</strong>。{ learn-more }
inactive-css-text-wrap-balance-lines-exceeded-fix = 尝试减少行数。{ learn-more }
inactive-css-text-wrap-balance-fragmented-fix = 避免拆分元素内容，例如移除分列或使用 <strong>page-break-inside:avoid</strong>。{ learn-more }
inactive-css-no-principal-box-fix = 尝试添加会生成主框的 <strong>display</strong> 值，例如 <strong>block</strong>、<strong>inline-block</strong>、<strong>flex</strong> 或 <strong>grid</strong>。{ learn-more }
css-compatibility-default-message = 以下浏览器不支持 <strong>{ $property }</strong>：
css-compatibility-deprecated-experimental-message = <strong>{ $property }</strong> 曾是实验性属性，现已被 W3C 标准弃用。以下浏览器不支持此属性：
css-compatibility-deprecated-experimental-supported-message = <strong>{ $property }</strong> 曾是实验性属性，现已被 W3C 标准弃用。
css-compatibility-deprecated-message = <strong>{ $property }</strong> 已被 W3C 标准弃用。以下浏览器不支持此属性：
css-compatibility-deprecated-supported-message = <strong>{ $property }</strong> 已被 W3C 标准弃用。
css-compatibility-experimental-message = <strong>{ $property }</strong> 是实验性属性。以下浏览器不支持此属性：
css-compatibility-experimental-supported-message = <strong>{ $property }</strong> 是实验性属性。
css-compatibility-learn-more-message = <span data-l10n-name="link">详细了解</span> <strong>{ $rootProperty }</strong>
css-selector-warning-unconstrained-has = 此选择器使用了未加约束的 <strong>:has()</strong>，可能会很慢
css-selector-warning-sibling-combinator-after-scope = <strong>:scope</strong> 之后的兄弟选择器永远不会匹配任何元素
css-selector-container-query-condition-no-container = 未找到“{ $name }”容器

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
