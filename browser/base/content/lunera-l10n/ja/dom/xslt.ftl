# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xslt-parse-failure = XSLT スタイルシートの解析に失敗しました。
xpath-parse-failure = XPath 式の解析に失敗しました。
xslt-execution-failure = XSLT 変換に失敗しました。
xpath-unknown-function = 無効な XSLT/XPath 関数です。
xslt-bad-recursion = XSLT スタイルシートに再帰が含まれている可能性があります。
xslt-bad-value = XSLT 1.0 では不正な属性値です。
xslt-nodeset-expected = XPath 式は NodeSet を返す必要があります。
xslt-aborted = XSLT 変換は <xsl:message> によって終了されました。
xslt-network-error = XSLT スタイルシートの読み込み中にネットワークエラーが発生しました:
xslt-wrong-mime-type = XSLT スタイルシートの MIME タイプが XML ではありません:
xslt-load-recursion = XSLT スタイルシートが直接または間接的に自身を import または include しています:
xpath-bad-argument-count = XPath 関数が誤った数の引数で呼び出されました。
xpath-bad-extension-function = 不明な XPath 拡張関数が呼び出されました。
xpath-paren-expected = XPath の解析に失敗しました: ‘)’ が必要です:
xpath-invalid-axis = XPath の解析に失敗しました: 軸が無効です:
xpath-no-node-type-test = XPath の解析に失敗しました: 名前またはノードタイプテストが必要です:
xpath-bracket-expected = XPath の解析に失敗しました: ‘]’ が必要です:
xpath-invalid-var-name = XPath の解析に失敗しました: 変数名が無効です:
xpath-unexpected-end = XPath の解析に失敗しました: 式が予期せず終了しました:
xpath-operator-expected = XPath の解析に失敗しました: 演算子が必要です:
xpath-unclosed-literal = XPath の解析に失敗しました: リテラルが閉じられていません:
xpath-bad-colon = XPath の解析に失敗しました: 予期しない ‘:’ があります:
xpath-bad-bang = XPath の解析に失敗しました: 予期しない ‘!’ があります (否定は not() です):
xpath-illegal-char = XPath の解析に失敗しました: 不正な文字があります:
xpath-binary-expected = XPath の解析に失敗しました: 二項演算子が必要です:
xslt-load-blocked-error = セキュリティ上の理由で XSLT スタイルシートの読み込みがブロックされました。
xpath-invalid-expression-evaluated = 無効な式を評価しています。
xpath-unbalanced-curly-brace = 波括弧の対応が取れていません。
xslt-bad-node-name = 無効な QName で要素を作成しています。
xslt-var-already-set = 同じテンプレート内で変数バインディングが別の変数バインディングを隠しています。
xslt-call-to-key-not-allowed = key 関数の呼び出しは許可されていません。
xslt-unknown-error = 不明なエラーが発生しました ({ $errorCode })
xslt-loading-error = スタイルシートの読み込みエラー: { $error }
xslt-transform-error = XSLT 変換中のエラー: { $error }

### en-US

## XSLT and XPath specific errors.

## Messages for the XML error page.
##
## Variables:
##   $error (string) - the specific XSLT or XPath error (a translated string
##   from the previous section)
