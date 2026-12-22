# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

opensearch-error-duplicate-title = Erreur d’installation
opensearch-error-duplicate-desc = { -brand-short-name } n’a pas pu installer le module de recherche depuis « { $location-url } », car un moteur portant le même nom existe déjà.
opensearch-error-format-title = Format non valide
opensearch-error-format-desc = { -brand-short-name } n’a pas pu installer le moteur de recherche depuis : { $location-url }
opensearch-error-download-title = Erreur de téléchargement
opensearch-error-download-desc = { -brand-short-name } n’a pas pu télécharger le module de recherche depuis : { $location-url }
searchbar-submit =
    .tooltiptext = Lancer la recherche
searchbar-input =
    .placeholder = Rechercher
searchbar-icon =
    .tooltiptext = Rechercher
removed-search-engine-message2 = <strong>Votre moteur de recherche par défaut a été modifié.</strong> { $oldEngine } n’est plus disponible comme moteur de recherche par défaut dans { -brand-short-name }. { $newEngine } est désormais votre moteur de recherche par défaut. Pour en choisir un autre, ouvrez les paramètres.
reset-search-settings-message = En raison d’un problème technique, votre moteur de recherche par défaut a été rétabli sur { $newEngine }. Pour le modifier, ouvrez les paramètres.
install-search-engine = Ajouter { $engineName } comme moteur de recherche ?
install-search-engine-add = Ajouter
install-search-engine-no = Non
add-engine-window =
    .title = Ajouter un moteur de recherche
    .style = min-width: 32em;
edit-engine-window =
    .title = Modifier le moteur de recherche
    .style = min-width: 32em;
add-engine-button = Ajouter un moteur personnalisé
add-engine-name = Nom du moteur de recherche
add-engine-url2 = URL avec %s à la place du terme recherché
add-engine-keyword2 = Mot-clé (facultatif)
add-engine-post-data = Données POST avec %s à la place du terme recherché (laisser vide pour GET)
add-engine-suggest-url = URL des suggestions avec %s à la place du terme recherché (facultatif)
add-engine-name-placeholder =
    .placeholder = p. ex. Recherche Exemple
add-engine-url-placeholder =
    .placeholder = p. ex. https://www.example.com/search?q=%s
add-engine-keyword-placeholder =
    .placeholder = p. ex. @mdn
add-engine-keyword-exists = Ce mot-clé est déjà utilisé. Essayez-en un autre.
add-engine-name-exists = Ce nom est déjà utilisé. Veuillez en choisir un autre.
add-engine-no-name = Veuillez ajouter un nom.
add-engine-no-url = Veuillez saisir une URL.
add-engine-invalid-url = Cette URL semble incorrecte. Vérifiez-la puis réessayez.
add-engine-invalid-protocol = Cette URL semble incorrecte. Utilisez une URL commençant par http ou https.
add-engine-missing-terms-url = Essayez d’inclure %s à la place du terme recherché.
add-engine-missing-terms-post-data = Essayez d’inclure %s à la place du terme recherché.
add-engine-dialog2 =
    .buttonlabelaccept = Ajouter le moteur
    .buttonaccesskeyaccept = A
    .buttonlabelextra1 = Avancé
edit-engine-dialog =
    .buttonlabelaccept = Enregistrer le moteur
    .buttonaccesskeyaccept = E
    .buttonlabelextra1 = Avancé

### en-US

## These strings are used for errors when installing OpenSearch engines, e.g.
## via "Add Search Engine" on the address bar or search bar.
## Variables
## $location-url (String) - the URL of the OpenSearch engine that was attempted to be installed.

##

## Infobar shown when search engine is removed and replaced.
## Variables
## $oldEngine (String) - the search engine to be removed.
## $newEngine (String) - the search engine to replace the removed search engine.

remove-search-engine-button = OK

## Infobar shown when default search engine is reset due to an issue reading the settings file.
## Variables
## $newEngine (String) - the name of the new default search engine.

reset-search-settings-button = OK

## Infobar shown when user is prompted to install search engine.
## Variables
## $engineName (String) - the name of the search engine to install.

## These strings are used for the add engine dialog when adding a custom search engine
## in settings or when adding an HTML form as a search engine.

## The following strings are used as input labels.

## The following placeholders are shown in the inputs when adding a new engine.

## The following strings are used as error messages.

## The following strings are used as labels for the dialog's buttons.
