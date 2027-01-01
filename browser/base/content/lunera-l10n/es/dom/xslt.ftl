# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xslt-parse-failure = Error al analizar una hoja de estilos XSLT.
xpath-parse-failure = Error al analizar una expresión XPath.
xslt-execution-failure = La transformación XSLT ha fallado.
xpath-unknown-function = Función XSLT/XPath no válida.
xslt-bad-recursion = La hoja de estilos XSLT contiene (posiblemente) una recursión.
xslt-bad-value = Valor de atributo no permitido en XSLT 1.0.
xslt-nodeset-expected = Se esperaba que una expresión XPath devolviera un NodeSet.
xslt-aborted = <xsl:message> ha finalizado la transformación XSLT.
xslt-network-error = Se ha producido un error de red al cargar una hoja de estilos XSLT:
xslt-wrong-mime-type = Una hoja de estilos XSLT no tiene un tipo MIME XML:
xslt-load-recursion = Una hoja de estilos XSLT se importa o incluye a sí misma, directa o indirectamente:
xpath-bad-argument-count = Se ha llamado a una función XPath con un número incorrecto de argumentos.
xpath-bad-extension-function = Se ha llamado a una función de extensión XPath desconocida.
xpath-paren-expected = Error al analizar XPath: se esperaba ‘)’:
xpath-invalid-axis = Error al analizar XPath: eje no válido:
xpath-no-node-type-test = Error al analizar XPath: se esperaba una prueba de nombre o de tipo de nodo:
xpath-bracket-expected = Error al analizar XPath: se esperaba ‘]’:
xpath-invalid-var-name = Error al analizar XPath: nombre de variable no válido:
xpath-unexpected-end = Error al analizar XPath: fin inesperado de la expresión:
xpath-operator-expected = Error al analizar XPath: se esperaba un operador:
xpath-unclosed-literal = Error al analizar XPath: literal sin cerrar:
xpath-bad-colon = Error al analizar XPath: ‘:’ inesperado:
xpath-bad-bang = Error al analizar XPath: ‘!’ inesperado, la negación es not():
xpath-illegal-char = Error al analizar XPath: se ha encontrado un carácter no permitido:
xpath-binary-expected = Error al analizar XPath: se esperaba un operador binario:
xslt-load-blocked-error = Se ha bloqueado la carga de una hoja de estilos XSLT por motivos de seguridad.
xpath-invalid-expression-evaluated = Evaluación de una expresión no válida.
xpath-unbalanced-curly-brace = Llave sin emparejar.
xslt-bad-node-name = Creación de un elemento con un QName no válido.
xslt-var-already-set = Una asignación de variable oculta otra asignación de variable en la misma plantilla.
xslt-call-to-key-not-allowed = No se permite llamar a la función key.
xslt-unknown-error = Se ha producido un error desconocido ({ $errorCode })
xslt-loading-error = Error al cargar la hoja de estilos: { $error }
xslt-transform-error = Error durante la transformación XSLT: { $error }

### en-US

## XSLT and XPath specific errors.

## Messages for the XML error page.
##
## Variables:
##   $error (string) - the specific XSLT or XPath error (a translated string
##   from the previous section)
