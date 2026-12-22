# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xslt-parse-failure = Das Parsen eines XSLT-Stylesheets ist fehlgeschlagen.
xpath-parse-failure = Das Parsen eines XPath-Ausdrucks ist fehlgeschlagen.
xslt-execution-failure = Die XSLT-Transformation ist fehlgeschlagen.
xpath-unknown-function = Ungültige XSLT-/XPath-Funktion.
xslt-bad-recursion = Das XSLT-Stylesheet enthält (möglicherweise) eine Rekursion.
xslt-bad-value = Attributwert in XSLT 1.0 nicht zulässig.
xslt-nodeset-expected = Ein XPath-Ausdruck hätte ein NodeSet zurückgeben sollen.
xslt-aborted = Die XSLT-Transformation wurde durch <xsl:message> beendet.
xslt-network-error = Beim Laden eines XSLT-Stylesheets ist ein Netzwerkfehler aufgetreten:
xslt-wrong-mime-type = Ein XSLT-Stylesheet hat keinen XML-MIME-Typ:
xslt-load-recursion = Ein XSLT-Stylesheet importiert oder enthält sich direkt oder indirekt selbst:
xpath-bad-argument-count = Eine XPath-Funktion wurde mit der falschen Anzahl von Argumenten aufgerufen.
xpath-bad-extension-function = Eine unbekannte XPath-Erweiterungsfunktion wurde aufgerufen.
xpath-paren-expected = XPath-Parserfehler: ‚)‘ erwartet:
xpath-invalid-axis = XPath-Parserfehler: ungültige Achse:
xpath-no-node-type-test = XPath-Parserfehler: Name oder Test auf Knotentyp erwartet:
xpath-bracket-expected = XPath-Parserfehler: ‚]‘ erwartet:
xpath-invalid-var-name = XPath-Parserfehler: ungültiger Variablenname:
xpath-unexpected-end = XPath-Parserfehler: unerwartetes Ende des Ausdrucks:
xpath-operator-expected = XPath-Parserfehler: Operator erwartet:
xpath-unclosed-literal = XPath-Parserfehler: nicht geschlossenes Literal:
xpath-bad-colon = XPath-Parserfehler: ‚:‘ unerwartet:
xpath-bad-bang = XPath-Parserfehler: ‚!‘ unerwartet, Negation lautet not():
xpath-illegal-char = XPath-Parserfehler: unzulässiges Zeichen gefunden:
xpath-binary-expected = XPath-Parserfehler: binärer Operator erwartet:
xslt-load-blocked-error = Das Laden eines XSLT-Stylesheets wurde aus Sicherheitsgründen blockiert.
xpath-invalid-expression-evaluated = Ein ungültiger Ausdruck wird ausgewertet.
xpath-unbalanced-curly-brace = Geschweifte Klammer ohne Gegenstück.
xslt-bad-node-name = Es wird ein Element mit ungültigem QName erstellt.
xslt-var-already-set = Variablenbindung verdeckt eine Variablenbindung innerhalb derselben Vorlage.
xslt-call-to-key-not-allowed = Aufruf der Funktion key nicht erlaubt.
xslt-unknown-error = Ein unbekannter Fehler ist aufgetreten ({ $errorCode })
xslt-loading-error = Fehler beim Laden des Stylesheets: { $error }
xslt-transform-error = Fehler bei der XSLT-Transformation: { $error }

### en-US

## XSLT and XPath specific errors.

## Messages for the XML error page.
##
## Variables:
##   $error (string) - the specific XSLT or XPath error (a translated string
##   from the previous section)
