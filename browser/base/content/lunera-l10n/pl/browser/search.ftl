# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

opensearch-error-duplicate-title = Błąd instalacji
opensearch-error-duplicate-desc = { -brand-short-name } nie może zainstalować wtyczki wyszukiwania z „{ $location-url }”, ponieważ wyszukiwarka o tej nazwie już istnieje.
opensearch-error-format-title = Nieprawidłowy format
opensearch-error-format-desc = { -brand-short-name } nie może zainstalować wyszukiwarki z: { $location-url }
opensearch-error-download-title = Błąd pobierania
opensearch-error-download-desc = { -brand-short-name } nie może pobrać wtyczki wyszukiwania z: { $location-url }
searchbar-submit =
    .tooltiptext = Wyszukaj
searchbar-input =
    .placeholder = Szukaj
searchbar-icon =
    .tooltiptext = Szukaj
removed-search-engine-message2 = <strong>Zmieniono domyślną wyszukiwarkę.</strong> { $oldEngine } nie jest już dostępna jako domyślna wyszukiwarka w przeglądarce { -brand-short-name }. Domyślną wyszukiwarką jest teraz { $newEngine }. Inną domyślną wyszukiwarkę można wybrać w ustawieniach.
reset-search-settings-message = Z powodu problemu technicznego przywrócono domyślną wyszukiwarkę { $newEngine }. Domyślną wyszukiwarkę można zmienić w ustawieniach.
install-search-engine = Dodać { $engineName } jako wyszukiwarkę?
install-search-engine-add = Dodaj
install-search-engine-no = Nie
add-engine-window =
    .title = Dodawanie wyszukiwarki
    .style = min-width: 32em;
edit-engine-window =
    .title = Edycja wyszukiwarki
    .style = min-width: 32em;
add-engine-button = Dodaj własną wyszukiwarkę
add-engine-name = Nazwa wyszukiwarki
add-engine-url2 = Adres URL z %s zamiast szukanej frazy
add-engine-keyword2 = Słowo kluczowe (opcjonalnie)
add-engine-post-data = Dane POST z %s zamiast szukanej frazy (dla GET zostaw puste)
add-engine-suggest-url = Adres URL podpowiedzi z %s zamiast szukanej frazy (opcjonalnie)
add-engine-name-placeholder =
    .placeholder = np. Przykładowa wyszukiwarka
add-engine-url-placeholder =
    .placeholder = np. https://www.example.com/search?q=%s
add-engine-keyword-placeholder =
    .placeholder = np. @mdn
add-engine-keyword-exists = To słowo kluczowe jest już używane. Spróbuj innego.
add-engine-name-exists = Ta nazwa jest już używana. Proszę wybrać inną.
add-engine-no-name = Proszę podać nazwę.
add-engine-no-url = Proszę wpisać adres URL.
add-engine-invalid-url = Ten adres URL wygląda na nieprawidłowy. Sprawdź go i spróbuj ponownie.
add-engine-invalid-protocol = Ten adres URL wygląda na nieprawidłowy. Użyj adresu zaczynającego się od http lub https.
add-engine-missing-terms-url = Spróbuj wstawić %s zamiast szukanej frazy.
add-engine-missing-terms-post-data = Spróbuj wstawić %s zamiast szukanej frazy.
add-engine-dialog2 =
    .buttonlabelaccept = Dodaj wyszukiwarkę
    .buttonaccesskeyaccept = D
    .buttonlabelextra1 = Zaawansowane
edit-engine-dialog =
    .buttonlabelaccept = Zapisz wyszukiwarkę
    .buttonaccesskeyaccept = Z
    .buttonlabelextra1 = Zaawansowane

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
