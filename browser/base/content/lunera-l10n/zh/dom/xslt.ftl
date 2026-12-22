# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xslt-parse-failure = 解析 XSLT 样式表失败。
xpath-parse-failure = 解析 XPath 表达式失败。
xslt-execution-failure = XSLT 转换失败。
xpath-unknown-function = 无效的 XSLT/XPath 函数。
xslt-bad-recursion = XSLT 样式表（可能）包含递归。
xslt-bad-value = 属性值在 XSLT 1.0 中不合法。
xslt-nodeset-expected = XPath 表达式应返回 NodeSet。
xslt-aborted = XSLT 转换被 <xsl:message> 终止。
xslt-network-error = 载入 XSLT 样式表时发生网络错误：
xslt-wrong-mime-type = XSLT 样式表没有 XML MIME 类型：
xslt-load-recursion = XSLT 样式表直接或间接导入或包含了自身：
xpath-bad-argument-count = 调用 XPath 函数时参数数量错误。
xpath-bad-extension-function = 调用了未知的 XPath 扩展函数。
xpath-paren-expected = XPath 解析失败：应为“)”：
xpath-invalid-axis = XPath 解析失败：无效的轴：
xpath-no-node-type-test = XPath 解析失败：应为名称或节点类型测试：
xpath-bracket-expected = XPath 解析失败：应为“]”：
xpath-invalid-var-name = XPath 解析失败：无效的变量名：
xpath-unexpected-end = XPath 解析失败：表达式意外结束：
xpath-operator-expected = XPath 解析失败：应为运算符：
xpath-unclosed-literal = XPath 解析失败：未闭合的字面量：
xpath-bad-colon = XPath 解析失败：意外的“:”：
xpath-bad-bang = XPath 解析失败：意外的“!”，否定应使用 not()：
xpath-illegal-char = XPath 解析失败：发现非法字符：
xpath-binary-expected = XPath 解析失败：应为二元运算符：
xslt-load-blocked-error = 出于安全原因，已阻止载入 XSLT 样式表。
xpath-invalid-expression-evaluated = 正在计算无效的表达式。
xpath-unbalanced-curly-brace = 花括号不匹配。
xslt-bad-node-name = 创建元素时使用了无效的 QName。
xslt-var-already-set = 变量绑定遮蔽了同一模板内的另一个变量绑定。
xslt-call-to-key-not-allowed = 不允许调用 key 函数。
xslt-unknown-error = 发生未知错误（{ $errorCode }）
xslt-loading-error = 载入样式表时出错：{ $error }
xslt-transform-error = XSLT 转换时出错：{ $error }

### en-US

## XSLT and XPath specific errors.

## Messages for the XML error page.
##
## Variables:
##   $error (string) - the specific XSLT or XPath error (a translated string
##   from the previous section)
