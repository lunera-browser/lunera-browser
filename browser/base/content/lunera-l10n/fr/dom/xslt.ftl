# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xslt-parse-failure = Échec de l’analyse d’une feuille de style XSLT.
xpath-parse-failure = Échec de l’analyse d’une expression XPath.
xslt-execution-failure = La transformation XSLT a échoué.
xpath-unknown-function = Fonction XSLT/XPath non valide.
xslt-bad-recursion = La feuille de style XSLT contient (peut-être) une récursion.
xslt-bad-value = Valeur d’attribut non autorisée en XSLT 1.0.
xslt-nodeset-expected = Une expression XPath devait renvoyer un NodeSet.
xslt-aborted = La transformation XSLT a été interrompue par <xsl:message>.
xslt-network-error = Une erreur réseau s’est produite lors du chargement d’une feuille de style XSLT :
xslt-wrong-mime-type = Une feuille de style XSLT n’a pas un type MIME XML :
xslt-load-recursion = Une feuille de style XSLT s’importe ou s’inclut elle-même, directement ou indirectement :
xpath-bad-argument-count = Une fonction XPath a été appelée avec un nombre d’arguments incorrect.
xpath-bad-extension-function = Une fonction d’extension XPath inconnue a été appelée.
xpath-paren-expected = Échec de l’analyse XPath : « ) » attendu :
xpath-invalid-axis = Échec de l’analyse XPath : axe non valide :
xpath-no-node-type-test = Échec de l’analyse XPath : test de nom ou de type de nœud attendu :
xpath-bracket-expected = Échec de l’analyse XPath : « ] » attendu :
xpath-invalid-var-name = Échec de l’analyse XPath : nom de variable non valide :
xpath-unexpected-end = Échec de l’analyse XPath : fin d’expression inattendue :
xpath-operator-expected = Échec de l’analyse XPath : opérateur attendu :
xpath-unclosed-literal = Échec de l’analyse XPath : littéral non fermé :
xpath-bad-colon = Échec de l’analyse XPath : « : » inattendu :
xpath-bad-bang = Échec de l’analyse XPath : « ! » inattendu, la négation s’écrit not() :
xpath-illegal-char = Échec de l’analyse XPath : caractère non autorisé :
xpath-binary-expected = Échec de l’analyse XPath : opérateur binaire attendu :
xslt-load-blocked-error = Le chargement d’une feuille de style XSLT a été bloqué pour des raisons de sécurité.
xpath-invalid-expression-evaluated = Évaluation d’une expression non valide.
xpath-unbalanced-curly-brace = Accolade non appariée.
xslt-bad-node-name = Création d’un élément avec un QName non valide.
xslt-var-already-set = Une liaison de variable en masque une autre dans le même modèle.
xslt-call-to-key-not-allowed = L’appel de la fonction key n’est pas autorisé.
xslt-unknown-error = Une erreur inconnue s’est produite ({ $errorCode })
xslt-loading-error = Erreur lors du chargement de la feuille de style : { $error }
xslt-transform-error = Erreur lors de la transformation XSLT : { $error }

### en-US

## XSLT and XPath specific errors.

## Messages for the XML error page.
##
## Variables:
##   $error (string) - the specific XSLT or XPath error (a translated string
##   from the previous section)
