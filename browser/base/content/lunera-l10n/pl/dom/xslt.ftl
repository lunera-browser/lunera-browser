# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xslt-parse-failure = Przetwarzanie arkusza XSLT się nie powiodło.
xpath-parse-failure = Przetwarzanie wyrażenia XPath się nie powiodło.
xslt-execution-failure = Transformacja XSLT się nie powiodła.
xpath-unknown-function = Nieprawidłowa funkcja XSLT/XPath.
xslt-bad-recursion = Arkusz XSLT (prawdopodobnie) zawiera rekurencję.
xslt-bad-value = Wartość atrybutu niedozwolona w XSLT 1.0.
xslt-nodeset-expected = Oczekiwano, że wyrażenie XPath zwróci NodeSet.
xslt-aborted = Transformacja XSLT została przerwana przez <xsl:message>.
xslt-network-error = Podczas wczytywania arkusza XSLT wystąpił błąd sieci:
xslt-wrong-mime-type = Arkusz XSLT nie ma typu MIME XML:
xslt-load-recursion = Arkusz XSLT bezpośrednio lub pośrednio importuje lub dołącza sam siebie:
xpath-bad-argument-count = Funkcję XPath wywołano z nieprawidłową liczbą argumentów.
xpath-bad-extension-function = Wywołano nieznaną funkcję rozszerzenia XPath.
xpath-paren-expected = Błąd przetwarzania XPath: oczekiwano „)”:
xpath-invalid-axis = Błąd przetwarzania XPath: nieprawidłowa oś:
xpath-no-node-type-test = Błąd przetwarzania XPath: oczekiwano testu nazwy lub typu węzła:
xpath-bracket-expected = Błąd przetwarzania XPath: oczekiwano „]”:
xpath-invalid-var-name = Błąd przetwarzania XPath: nieprawidłowa nazwa zmiennej:
xpath-unexpected-end = Błąd przetwarzania XPath: nieoczekiwany koniec wyrażenia:
xpath-operator-expected = Błąd przetwarzania XPath: oczekiwano operatora:
xpath-unclosed-literal = Błąd przetwarzania XPath: niezamknięty literał:
xpath-bad-colon = Błąd przetwarzania XPath: nieoczekiwany „:”:
xpath-bad-bang = Błąd przetwarzania XPath: nieoczekiwany „!”, negacja to not():
xpath-illegal-char = Błąd przetwarzania XPath: znaleziono niedozwolony znak:
xpath-binary-expected = Błąd przetwarzania XPath: oczekiwano operatora dwuargumentowego:
xslt-load-blocked-error = Wczytanie arkusza XSLT zostało zablokowane ze względów bezpieczeństwa.
xpath-invalid-expression-evaluated = Obliczanie nieprawidłowego wyrażenia.
xpath-unbalanced-curly-brace = Niesparowany nawias klamrowy.
xslt-bad-node-name = Tworzenie elementu o nieprawidłowej nazwie QName.
xslt-var-already-set = Przypisanie zmiennej przesłania inne przypisanie zmiennej w tym samym szablonie.
xslt-call-to-key-not-allowed = Wywołanie funkcji key jest niedozwolone.
xslt-unknown-error = Wystąpił nieznany błąd ({ $errorCode })
xslt-loading-error = Błąd wczytywania arkusza stylów: { $error }
xslt-transform-error = Błąd podczas transformacji XSLT: { $error }

### en-US

## XSLT and XPath specific errors.

## Messages for the XML error page.
##
## Variables:
##   $error (string) - the specific XSLT or XPath error (a translated string
##   from the previous section)
