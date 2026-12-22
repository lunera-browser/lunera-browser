# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

opensearch-error-duplicate-title = Installationsfehler
opensearch-error-duplicate-desc = { -brand-short-name } konnte das Suchmaschinen-Plugin von „{ $location-url }“ nicht installieren, da bereits eine Suchmaschine mit diesem Namen existiert.
opensearch-error-format-title = Ungültiges Format
opensearch-error-format-desc = { -brand-short-name } konnte die Suchmaschine nicht installieren von: { $location-url }
opensearch-error-download-title = Download-Fehler
opensearch-error-download-desc = { -brand-short-name } konnte das Suchmaschinen-Plugin nicht herunterladen von: { $location-url }
searchbar-submit =
    .tooltiptext = Suche starten
searchbar-input =
    .placeholder = Suchen
searchbar-icon =
    .tooltiptext = Suchen
removed-search-engine-message2 = <strong>Ihre Standardsuchmaschine wurde geändert.</strong> { $oldEngine } ist in { -brand-short-name } nicht mehr als Standardsuchmaschine verfügbar. { $newEngine } ist jetzt Ihre Standardsuchmaschine. In den Einstellungen können Sie eine andere Standardsuchmaschine festlegen.
remove-search-engine-button = OK
reset-search-settings-message = Aufgrund eines technischen Problems wurde Ihre Standardsuchmaschine auf { $newEngine } zurückgesetzt. In den Einstellungen können Sie die Standardsuchmaschine ändern.
reset-search-settings-button = OK
install-search-engine = { $engineName } als Suchmaschine hinzufügen?
install-search-engine-add = Hinzufügen
install-search-engine-no = Nein
add-engine-window =
    .title = Suchmaschine hinzufügen
    .style = min-width: 32em;
edit-engine-window =
    .title = Suchmaschine bearbeiten
    .style = min-width: 32em;
add-engine-button = Eigene Suchmaschine hinzufügen
add-engine-name = Name der Suchmaschine
add-engine-url2 = URL mit %s anstelle des Suchbegriffs
add-engine-keyword2 = Kürzel (optional)
add-engine-post-data = POST-Daten mit %s anstelle des Suchbegriffs (für GET leer lassen)
add-engine-suggest-url = URL für Vorschläge mit %s anstelle des Suchbegriffs (optional)
add-engine-name-placeholder =
    .placeholder = z. B. Beispielsuche
add-engine-url-placeholder =
    .placeholder = z. B. https://www.example.com/search?q=%s
add-engine-keyword-placeholder =
    .placeholder = z. B. @mdn
add-engine-keyword-exists = Dieses Kürzel wird bereits verwendet. Versuchen Sie ein anderes.
add-engine-name-exists = Dieser Name wird bereits verwendet. Bitte wählen Sie einen anderen.
add-engine-no-name = Bitte geben Sie einen Namen ein.
add-engine-no-url = Bitte geben Sie eine URL ein.
add-engine-invalid-url = Diese URL scheint nicht zu stimmen. Bitte überprüfen Sie sie und versuchen Sie es erneut.
add-engine-invalid-protocol = Diese URL scheint nicht zu stimmen. Verwenden Sie eine URL, die mit http oder https beginnt.
add-engine-missing-terms-url = Fügen Sie %s anstelle des Suchbegriffs ein.
add-engine-missing-terms-post-data = Fügen Sie %s anstelle des Suchbegriffs ein.
add-engine-dialog2 =
    .buttonlabelaccept = Suchmaschine hinzufügen
    .buttonaccesskeyaccept = h
    .buttonlabelextra1 = Erweitert
edit-engine-dialog =
    .buttonlabelaccept = Suchmaschine speichern
    .buttonaccesskeyaccept = s
    .buttonlabelextra1 = Erweitert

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

## Infobar shown when default search engine is reset due to an issue reading the settings file.
## Variables
## $newEngine (String) - the name of the new default search engine.

## Infobar shown when user is prompted to install search engine.
## Variables
## $engineName (String) - the name of the search engine to install.

## These strings are used for the add engine dialog when adding a custom search engine
## in settings or when adding an HTML form as a search engine.

## The following strings are used as input labels.

## The following placeholders are shown in the inputs when adding a new engine.

## The following strings are used as error messages.

## The following strings are used as labels for the dialog's buttons.
