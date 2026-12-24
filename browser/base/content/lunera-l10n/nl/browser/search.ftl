# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

opensearch-error-duplicate-title = Installatiefout
opensearch-error-duplicate-desc = { -brand-short-name } kon de zoekplug-in van ‘{ $location-url }’ niet installeren, omdat er al een zoekmachine met dezelfde naam bestaat.
opensearch-error-format-title = Ongeldige indeling
opensearch-error-format-desc = { -brand-short-name } kon de zoekmachine niet installeren van: { $location-url }
opensearch-error-download-title = Downloadfout
opensearch-error-download-desc = { -brand-short-name } kon de zoekplug-in niet downloaden van: { $location-url }
searchbar-submit =
    .tooltiptext = Zoekopdracht verzenden
searchbar-input =
    .placeholder = Zoeken
searchbar-icon =
    .tooltiptext = Zoeken
removed-search-engine-message2 = <strong>Je standaardzoekmachine is gewijzigd.</strong> { $oldEngine } is niet meer beschikbaar als standaardzoekmachine in { -brand-short-name }. { $newEngine } is nu je standaardzoekmachine. Ga naar instellingen om een andere standaardzoekmachine te kiezen.
reset-search-settings-message = Vanwege een technisch probleem is je standaardzoekmachine teruggezet naar { $newEngine }. Ga naar instellingen om de standaardzoekmachine te wijzigen.
install-search-engine = { $engineName } als zoekmachine toevoegen?
install-search-engine-add = Toevoegen
install-search-engine-no = Nee
add-engine-window =
    .title = Zoekmachine toevoegen
    .style = min-width: 32em;
edit-engine-window =
    .title = Zoekmachine bewerken
    .style = min-width: 32em;
add-engine-button = Aangepaste zoekmachine toevoegen
add-engine-name = Naam van zoekmachine
add-engine-url2 = URL met %s op de plaats van de zoekterm
add-engine-keyword2 = Trefwoord (optioneel)
add-engine-post-data = POST-gegevens met %s op de plaats van de zoekterm (leeg laten voor GET)
add-engine-suggest-url = URL voor suggesties met %s op de plaats van de zoekterm (optioneel)
add-engine-name-placeholder =
    .placeholder = bv. Voorbeeldzoeker
add-engine-url-placeholder =
    .placeholder = bv. https://www.example.com/search?q=%s
add-engine-keyword-placeholder =
    .placeholder = bv. @mdn
add-engine-keyword-exists = Dat trefwoord is al in gebruik. Probeer een ander.
add-engine-name-exists = Die naam is al in gebruik. Kies een andere.
add-engine-no-name = Voeg een naam toe.
add-engine-no-url = Voer een URL in.
add-engine-invalid-url = Die URL lijkt niet te kloppen. Controleer deze en probeer het opnieuw.
add-engine-invalid-protocol = Die URL lijkt niet te kloppen. Gebruik een URL die begint met http of https.
add-engine-missing-terms-url = Zet %s op de plaats van de zoekterm.
add-engine-missing-terms-post-data = Zet %s op de plaats van de zoekterm.
add-engine-dialog2 =
    .buttonlabelaccept = Zoekmachine toevoegen
    .buttonaccesskeyaccept = t
    .buttonlabelextra1 = Geavanceerd
edit-engine-dialog =
    .buttonlabelaccept = Zoekmachine opslaan
    .buttonaccesskeyaccept = s
    .buttonlabelextra1 = Geavanceerd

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
