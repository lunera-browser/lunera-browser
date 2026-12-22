# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xslt-parse-failure = Het parseren van een XSLT-stylesheet is mislukt.
xpath-parse-failure = Het parseren van een XPath-expressie is mislukt.
xslt-execution-failure = XSLT-transformatie mislukt.
xpath-unknown-function = Ongeldige XSLT/XPath-functie.
xslt-bad-recursion = XSLT-stylesheet bevat (mogelijk) een recursie.
xslt-bad-value = Attribuutwaarde niet toegestaan in XSLT 1.0.
xslt-nodeset-expected = Van een XPath-expressie werd verwacht dat deze een NodeSet zou retourneren.
xslt-aborted = XSLT-transformatie is beëindigd door <xsl:message>.
xslt-network-error = Er is een netwerkfout opgetreden bij het laden van een XSLT-stylesheet:
xslt-wrong-mime-type = Een XSLT-stylesheet heeft geen XML-mimetype:
xslt-load-recursion = Een XSLT-stylesheet importeert of bevat zichzelf direct of indirect:
xpath-bad-argument-count = Een XPath-functie is met het verkeerde aantal argumenten aangeroepen.
xpath-bad-extension-function = Er is een onbekende XPath-extensiefunctie aangeroepen.
xpath-paren-expected = Fout bij parseren van XPath: ‘)’ verwacht:
xpath-invalid-axis = Fout bij parseren van XPath: ongeldige as:
xpath-no-node-type-test = Fout bij parseren van XPath: naam- of knooppunttypetest verwacht:
xpath-bracket-expected = Fout bij parseren van XPath: ‘]’ verwacht:
xpath-invalid-var-name = Fout bij parseren van XPath: ongeldige variabelenaam:
xpath-unexpected-end = Fout bij parseren van XPath: onverwacht einde van expressie:
xpath-operator-expected = Fout bij parseren van XPath: operator verwacht:
xpath-unclosed-literal = Fout bij parseren van XPath: niet-afgesloten literal:
xpath-bad-colon = Fout bij parseren van XPath: ‘:’ niet verwacht:
xpath-bad-bang = Fout bij parseren van XPath: ‘!’ niet verwacht, ontkenning is not():
xpath-illegal-char = Fout bij parseren van XPath: ongeldig teken gevonden:
xpath-binary-expected = Fout bij parseren van XPath: binaire operator verwacht:
xslt-load-blocked-error = Het laden van een XSLT-stylesheet is om veiligheidsredenen geblokkeerd.
xpath-invalid-expression-evaluated = Evaluatie van een ongeldige expressie.
xpath-unbalanced-curly-brace = Accolades zijn niet in evenwicht.
xslt-bad-node-name = Er wordt een element met een ongeldige QName gemaakt.
xslt-var-already-set = Een variabelebinding overschaduwt een variabelebinding binnen dezelfde sjabloon.
xslt-call-to-key-not-allowed = Aanroep van de functie key is niet toegestaan.
xslt-unknown-error = Er is een onbekende fout opgetreden ({ $errorCode })
xslt-loading-error = Fout bij laden van stylesheet: { $error }
xslt-transform-error = Fout tijdens XSLT-transformatie: { $error }

### en-US

## XSLT and XPath specific errors.

## Messages for the XML error page.
##
## Variables:
##   $error (string) - the specific XSLT or XPath error (a translated string
##   from the previous section)
