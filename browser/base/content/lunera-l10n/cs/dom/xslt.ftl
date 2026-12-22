# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xslt-parse-failure = Zpracování listu stylů XSLT selhalo.
xpath-parse-failure = Zpracování výrazu XPath selhalo.
xslt-execution-failure = Transformace XSLT selhala.
xpath-unknown-function = Neplatná funkce XSLT/XPath.
xslt-bad-recursion = List stylů XSLT (možná) obsahuje rekurzi.
xslt-bad-value = Hodnota atributu není v XSLT 1.0 povolena.
xslt-nodeset-expected = Očekávalo se, že výraz XPath vrátí NodeSet.
xslt-aborted = Transformace XSLT byla ukončena prvkem <xsl:message>.
xslt-network-error = Při načítání listu stylů XSLT nastala chyba sítě:
xslt-wrong-mime-type = List stylů XSLT nemá typ MIME pro XML:
xslt-load-recursion = List stylů XSLT přímo nebo nepřímo importuje nebo vkládá sám sebe:
xpath-bad-argument-count = Funkce XPath byla zavolána s nesprávným počtem argumentů.
xpath-bad-extension-function = Byla zavolána neznámá rozšiřující funkce XPath.
xpath-paren-expected = Chyba zpracování XPath: očekáváno ‘)’:
xpath-invalid-axis = Chyba zpracování XPath: neplatná osa:
xpath-no-node-type-test = Chyba zpracování XPath: očekáván test názvu nebo typu uzlu:
xpath-bracket-expected = Chyba zpracování XPath: očekáváno ‘]’:
xpath-invalid-var-name = Chyba zpracování XPath: neplatný název proměnné:
xpath-unexpected-end = Chyba zpracování XPath: neočekávaný konec výrazu:
xpath-operator-expected = Chyba zpracování XPath: očekáván operátor:
xpath-unclosed-literal = Chyba zpracování XPath: neuzavřený literál:
xpath-bad-colon = Chyba zpracování XPath: neočekávané ‘:’:
xpath-bad-bang = Chyba zpracování XPath: neočekávané ‘!’, negace se zapisuje not():
xpath-illegal-char = Chyba zpracování XPath: nalezen nepovolený znak:
xpath-binary-expected = Chyba zpracování XPath: očekáván binární operátor:
xslt-load-blocked-error = Načtení listu stylů XSLT bylo z bezpečnostních důvodů zablokováno.
xpath-invalid-expression-evaluated = Vyhodnocování neplatného výrazu.
xpath-unbalanced-curly-brace = Nespárovaná složená závorka.
xslt-bad-node-name = Vytváření prvku s neplatným QName.
xslt-var-already-set = Vazba proměnné zastiňuje vazbu proměnné ve stejné šabloně.
xslt-call-to-key-not-allowed = Volání funkce key není povoleno.
xslt-unknown-error = Došlo k neznámé chybě ({ $errorCode })
xslt-loading-error = Chyba při načítání listu stylů: { $error }
xslt-transform-error = Chyba během transformace XSLT: { $error }

### en-US

## XSLT and XPath specific errors.

## Messages for the XML error page.
##
## Variables:
##   $error (string) - the specific XSLT or XPath error (a translated string
##   from the previous section)
