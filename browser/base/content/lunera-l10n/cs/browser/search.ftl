# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

opensearch-error-duplicate-title = Chyba instalace
opensearch-error-duplicate-desc = { -brand-short-name } nemůže nainstalovat vyhledávací modul z „{ $location-url }“, protože vyhledávač se stejným názvem už existuje.
opensearch-error-format-title = Neplatný formát
opensearch-error-format-desc = { -brand-short-name } nemůže nainstalovat vyhledávač z adresy: { $location-url }
opensearch-error-download-title = Chyba stahování
opensearch-error-download-desc = { -brand-short-name } nemůže stáhnout vyhledávací modul z adresy: { $location-url }
searchbar-submit =
    .tooltiptext = Vyhledat
searchbar-input =
    .placeholder = Vyhledat
searchbar-icon =
    .tooltiptext = Vyhledat
removed-search-engine-message2 = <strong>Váš výchozí vyhledávač byl změněn.</strong> { $oldEngine } už není v aplikaci { -brand-short-name } dostupný jako výchozí vyhledávač. Vaším výchozím vyhledávačem je nyní { $newEngine }. Jiný výchozí vyhledávač můžete zvolit v nastavení.
reset-search-settings-message = Kvůli technické chybě byl váš výchozí vyhledávač změněn zpět na { $newEngine }. Výchozí vyhledávač můžete změnit v nastavení.
install-search-engine = Přidat { $engineName } jako vyhledávač?
install-search-engine-add = Přidat
install-search-engine-no = Ne
add-engine-window =
    .title = Přidání vyhledávače
    .style = min-width: 32em;
edit-engine-window =
    .title = Úprava vyhledávače
    .style = min-width: 32em;
add-engine-button = Přidat vlastní vyhledávač
add-engine-name = Název vyhledávače
add-engine-url2 = Adresa URL s %s místo hledaného výrazu
add-engine-keyword2 = Klíčové slovo (volitelné)
add-engine-post-data = Data POST s %s místo hledaného výrazu (pro GET ponechte prázdné)
add-engine-suggest-url = Adresa URL pro našeptávač s %s místo hledaného výrazu (volitelné)
add-engine-name-placeholder =
    .placeholder = např. Example Search
add-engine-url-placeholder =
    .placeholder = např. https://www.example.com/search?q=%s
add-engine-keyword-placeholder =
    .placeholder = např. @mdn
add-engine-keyword-exists = Toto klíčové slovo už se používá. Zkuste jiné.
add-engine-name-exists = Tento název už se používá. Zvolte prosím jiný.
add-engine-no-name = Zadejte prosím název.
add-engine-no-url = Zadejte prosím adresu URL.
add-engine-invalid-url = Tato adresa URL nevypadá správně. Zkontrolujte ji a zkuste to znovu.
add-engine-invalid-protocol = Tato adresa URL nevypadá správně. Použijte adresu začínající na http nebo https.
add-engine-missing-terms-url = Zkuste místo hledaného výrazu vložit %s.
add-engine-missing-terms-post-data = Zkuste místo hledaného výrazu vložit %s.
add-engine-dialog2 =
    .buttonlabelaccept = Přidat vyhledávač
    .buttonaccesskeyaccept = P
    .buttonlabelextra1 = Rozšířené
edit-engine-dialog =
    .buttonlabelaccept = Uložit vyhledávač
    .buttonaccesskeyaccept = U
    .buttonlabelextra1 = Rozšířené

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
