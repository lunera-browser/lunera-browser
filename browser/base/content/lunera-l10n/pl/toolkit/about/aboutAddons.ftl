# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

addons-page-title = Menedżer dodatków
search-header =
    .placeholder = Szukaj na addons.mozilla.org
    .searchbuttonlabel = Szukaj
list-empty-get-extensions-message = Rozszerzenia i motywy można pobrać z <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-get-dictionaries-message = Słowniki można pobrać z <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-get-language-packs-message = Pakiety językowe można pobrać z <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-installed =
    .value = Brak zainstalowanych dodatków tego typu
list-empty-available-updates =
    .value = Nie znaleziono aktualizacji
list-empty-recent-updates =
    .value = Żadne dodatki nie były ostatnio aktualizowane
list-empty-find-updates =
    .label = Sprawdź dostępność aktualizacji
list-empty-button =
    .label = Więcej o dodatkach
help-button = Pomoc dotycząca dodatków
sidebar-help-button-title =
    .title = Pomoc dotycząca dodatków
addons-settings-button = Ustawienia programu { -brand-short-name }
sidebar-settings-button-title =
    .title = Ustawienia programu { -brand-short-name }
show-unsigned-extensions-button =
    .label = Nie udało się zweryfikować niektórych rozszerzeń
show-all-extensions-button =
    .label = Pokaż wszystkie rozszerzenia
detail-version =
    .label = Wersja
detail-last-updated =
    .label = Ostatnia aktualizacja
addon-detail-description-expand = Pokaż więcej
addon-detail-description-collapse = Pokaż mniej
detail-contributions-description = Autor tego dodatku prosi o wsparcie jego dalszego rozwoju drobną wpłatą.
detail-contributions-button = Wesprzyj
    .title = Wesprzyj rozwój tego dodatku
    .accesskey = W
detail-update-type =
    .value = Automatyczne aktualizacje
detail-update-default =
    .label = Domyślnie
    .tooltiptext = Instaluj aktualizacje automatycznie tylko, jeśli to ustawienie domyślne
detail-update-automatic =
    .label = Włączone
    .tooltiptext = Instaluj aktualizacje automatycznie
detail-update-manual =
    .label = Wyłączone
    .tooltiptext = Nie instaluj aktualizacji automatycznie
detail-private-browsing-label = Działanie w oknach prywatnych
detail-private-disallowed-label = Niedozwolone w oknach prywatnych
detail-private-disallowed-description2 = To rozszerzenie nie działa w trybie prywatnym. <a data-l10n-name="learn-more">Więcej informacji</a>
detail-private-required-label = Wymaga dostępu do okien prywatnych
detail-private-required-description2 = To rozszerzenie ma dostęp do działań w sieci w trybie prywatnym. <a data-l10n-name="learn-more">Więcej informacji</a>
detail-private-browsing-on =
    .label = Zezwól
    .tooltiptext = Włącz w trybie prywatnym
detail-private-browsing-off =
    .label = Nie zezwalaj
    .tooltiptext = Wyłącz w trybie prywatnym
detail-home =
    .label = Strona domowa
detail-home-value =
    .value = { detail-home.label }
detail-repository =
    .label = Profil dodatku
detail-repository-value =
    .value = { detail-repository.label }
detail-check-for-updates =
    .label = Sprawdź dostępność aktualizacji
    .accesskey = S
    .tooltiptext = Sprawdź dostępność aktualizacji tego dodatku
detail-show-preferences =
    .label =
        { PLATFORM() ->
            [windows] Opcje
           *[other] Preferencje
        }
    .accesskey =
        { PLATFORM() ->
            [windows] O
           *[other] P
        }
    .tooltiptext =
        { PLATFORM() ->
            [windows] Zmień opcje tego dodatku
           *[other] Zmień preferencje tego dodatku
        }
detail-rating =
    .value = Ocena
addon-restart-now =
    .label = Uruchom ponownie teraz
disabled-unsigned-heading =
    .value = Niektóre dodatki zostały wyłączone
disabled-unsigned-description =
    Następujące dodatki nie zostały zweryfikowane do użytku w programie { -brand-short-name }. Można
    <label data-l10n-name="find-addons">znaleźć zamienniki</label> lub poprosić autora o ich weryfikację.
disabled-unsigned-learn-more = Więcej o naszych działaniach na rzecz bezpieczeństwa w sieci.
disabled-unsigned-devinfo =
    Autorzy zainteresowani weryfikacją swoich dodatków mogą przeczytać nasz
    <label data-l10n-name="learn-more">podręcznik</label>.
plugin-deprecation-description = Czegoś brakuje? Niektóre wtyczki nie są już obsługiwane przez program { -brand-short-name }. <label data-l10n-name="learn-more">Więcej informacji.</label>
legacy-warning-show-legacy = Pokaż przestarzałe rozszerzenia
legacy-extensions =
    .value = Przestarzałe rozszerzenia
legacy-extensions-description = Te rozszerzenia nie spełniają obecnych standardów programu { -brand-short-name }, więc zostały dezaktywowane. <label data-l10n-name="legacy-learn-more">Więcej o zmianach w dodatkach</label>
private-browsing-description2 =
    { -brand-short-name } zmienia sposób działania rozszerzeń w trybie prywatnym. Nowo dodawane rozszerzenia
    domyślnie nie będą działać w oknach prywatnych. Bez zezwolenia w ustawieniach
    rozszerzenie nie będzie działać w trybie prywatnym ani nie będzie mieć dostępu do działań w sieci
    w tym trybie. Ta zmiana chroni prywatność przeglądania w trybie prywatnym.
    <label data-l10n-name="private-browsing-learn-more">Jak zarządzać ustawieniami rozszerzeń</label>
aboutaddons-sidebar =
    .heading = Dodatki
addon-category-discover = Rekomendacje
addon-category-discover-title =
    .title = Rekomendacje
addon-category-extension = Rozszerzenia
addon-category-extension-title =
    .title = Rozszerzenia
addon-category-theme = Motywy
addon-category-theme-title =
    .title = Motywy
addon-category-plugin = Wtyczki
addon-category-plugin-title =
    .title = Wtyczki
addon-category-dictionary = Słowniki
addon-category-dictionary-title =
    .title = Słowniki
addon-category-locale = Języki
addon-category-locale-title =
    .title = Języki
addon-category-available-updates = Dostępne aktualizacje
addon-category-available-updates-title =
    .title = Dostępne aktualizacje
addon-category-recent-updates = Ostatnie aktualizacje
addon-category-recent-updates-title =
    .title = Ostatnie aktualizacje
addon-category-sitepermission = Uprawnienia witryn
addon-category-sitepermission-title =
    .title = Uprawnienia witryn
addon-sitepermission-host = Uprawnienia witryny { $host }
extensions-warning-safe-mode3 =
    .message = Wszystkie dodatki zostały wyłączone przez tryb rozwiązywania problemów.
extensions-warning-check-compatibility2 =
    .message = Sprawdzanie zgodności dodatków jest wyłączone. Niektóre dodatki mogą być niezgodne.
extensions-warning-check-compatibility-button = Włącz
    .title = Włącz sprawdzanie zgodności dodatków
extensions-warning-update-security2 =
    .message = Sprawdzanie bezpieczeństwa aktualizacji dodatków jest wyłączone. Aktualizacje mogą stanowić zagrożenie.
extensions-warning-update-security-button = Włącz
    .title = Włącz sprawdzanie bezpieczeństwa aktualizacji dodatków
extensions-warning-imported-addons2 =
    .message = Dokończ instalację rozszerzeń zaimportowanych do programu { -brand-short-name }.
extensions-warning-imported-addons-button = Zainstaluj rozszerzenia
addon-updates-check-for-updates = Sprawdź dostępność aktualizacji
    .accesskey = S
addon-updates-view-updates = Wyświetl ostatnie aktualizacje
    .accesskey = W
addon-updates-update-addons-automatically = Aktualizuj dodatki automatycznie
    .accesskey = A
addon-updates-reset-updates-to-automatic = Przywróć automatyczne aktualizowanie wszystkich dodatków
    .accesskey = P
addon-updates-reset-updates-to-manual = Przywróć ręczne aktualizowanie wszystkich dodatków
    .accesskey = r
addon-updates-updating = Aktualizowanie dodatków
addon-updates-installed = Dodatki zostały zaktualizowane.
addon-updates-none-found = Nie znaleziono aktualizacji
addon-updates-manual-updates-found = Wyświetl dostępne aktualizacje
addon-install-from-file = Zainstaluj dodatek z pliku…
    .accesskey = Z
addon-install-or-update-from-file = Zainstaluj lub zaktualizuj dodatek z pliku…
    .accesskey = Z
addon-install-from-file-dialog-title = Wybierz dodatek do instalacji
addon-install-from-file-filter-name = Dodatki
addon-open-about-debugging = Debuguj dodatki
    .accesskey = b
addon-manage-extensions-shortcuts = Zarządzaj skrótami rozszerzeń
    .accesskey = k
shortcuts-no-addons = Żadne rozszerzenia nie są włączone.
shortcuts-no-commands = Następujące rozszerzenia nie mają skrótów:
shortcuts-input =
    .placeholder = Wpisz skrót
shortcuts-remove-button =
    .aria-label = Usuń skrót
shortcuts-browserAction2 = Aktywacja przycisku na pasku narzędzi
shortcuts-pageAction = Aktywacja działania na stronie
shortcuts-sidebarAction = Przełączenie panelu bocznego
shortcuts-modifier-mac = Użyj Ctrl, Alt lub ⌘
shortcuts-modifier-other = Użyj Ctrl lub Alt
shortcuts-invalid = Nieprawidłowa kombinacja
shortcuts-letter = Wpisz literę
shortcuts-system = Nie można zastąpić skrótu programu { -brand-short-name }
shortcuts-duplicate = Powtórzony skrót
shortcuts-duplicate-warning-message2 =
    .message = { $shortcut } jest używany jako skrót więcej niż raz. Powtórzone skróty mogą powodować nieoczekiwane zachowanie.
shortcuts-exists = Używany już przez { $addon }
shortcuts-card-expand-button =
    { $numberToShow ->
       *[other] Pokaż więcej ({ $numberToShow })
    }
shortcuts-card-collapse-button = Pokaż mniej
header-back-button =
    .title = Wróć
discopane-intro3 =
    Rozszerzenia i motywy pozwalają dostosować program { -brand-product-name }. Mogą zwiększać prywatność,
    poprawiać produktywność, ulepszać multimedia, zmieniać wygląd programu { -brand-product-name }
    i wiele więcej. Te małe programy często tworzą osoby trzecie. Oto wybór, który
    { -brand-short-name } <a data-l10n-name="learn-more-trigger">poleca</a> ze względu na
    wyjątkowe bezpieczeństwo, wydajność i funkcjonalność.
discopane-notice-recommendations2 =
    .message =
        Niektóre z tych rekomendacji są spersonalizowane. Opierają się na innych
        zainstalowanych rozszerzeniach, preferencjach profilu i statystykach użytkowania.
discopane-notice-learn-more = Więcej informacji
colorway-removal-notice-message =
    .heading = Usunięto motywy kolorystyczne.
    .message =
        { -brand-product-name } zaktualizował kolekcję kolorystyk. Stare wersje
        usunięto z listy „Zapisane motywy”. Nowe wersje można pobrać
        ze strony z dodatkami.
colorway-removal-notice-learn-more = Więcej informacji
colorway-removal-notice-button = Pobierz zaktualizowane motywy kolorystyczne
forced-colors-theme-notice =
    .message = Ustawienia kontrastu systemu Windows zastępują motywy programu { -brand-short-name }. Wyłącz je, aby korzystać z motywów w programie { -brand-short-name }.
privacy-policy = Zasady ochrony prywatności
created-by-author = autor: <a data-l10n-name="author">{ $author }</a>
user-count = Użytkownicy: { $dailyUsers }
install-extension-button = Dodaj do programu { -brand-product-name }
install-theme-button = Zainstaluj motyw
manage-addon-button = Zarządzaj
find-more-addons = Znajdź więcej dodatków
find-more-themes = Znajdź więcej motywów
addon-options-button =
    .aria-label = Więcej opcji
report-addon-button = Zgłoś
remove-addon-button = Usuń
remove-addon-disabled-button = Nie można usunąć <a data-l10n-name="link">Dlaczego?</a>
disable-addon-button = Wyłącz
enable-addon-button = Włącz
extension-enable-addon-button-label =
    .aria-label = Włącz
preferences-addon-button =
    { PLATFORM() ->
        [windows] Opcje
       *[other] Preferencje
    }
details-addon-button = Szczegóły
release-notes-addon-button = Informacje o wydaniu
permissions-addon-button = Uprawnienia
extension-enabled-heading = Włączone
extension-disabled-heading = Wyłączone
theme-enabled-heading = Włączone
theme-disabled-heading2 = Zapisane motywy
plugin-enabled-heading = Włączone
plugin-disabled-heading = Wyłączone
dictionary-enabled-heading = Włączone
dictionary-disabled-heading = Wyłączone
locale-enabled-heading = Włączone
locale-disabled-heading = Wyłączone
sitepermission-enabled-heading = Włączone
sitepermission-disabled-heading = Wyłączone
always-activate-button = Zawsze aktywuj
never-activate-button = Nigdy nie aktywuj
addon-detail-author-label = Autor
addon-detail-version-label = Wersja
addon-detail-last-updated-label = Ostatnia aktualizacja
addon-detail-homepage-label = Strona domowa
addon-detail-rating-label = Ocena
install-postponed-message2 =
    .message = To rozszerzenie zostanie zaktualizowane po ponownym uruchomieniu programu { -brand-short-name }.
install-postponed-button = Zaktualizuj teraz
addon-name-disabled = { $name } (wyłączony)
addon-detail-reviews-link =
    { $numberOfReviews ->
        [one] { $numberOfReviews } recenzja
        [few] { $numberOfReviews } recenzje
       *[many] { $numberOfReviews } recenzji
    }
pending-uninstall-description2 =
    .message = Usunięto { $addon }.
pending-uninstall-undo-button = Cofnij
addon-detail-updates-label = Zezwalaj na automatyczne aktualizacje
addon-detail-updates-radio-default = Domyślnie
addon-detail-updates-radio-on = Włączone
addon-detail-updates-radio-off = Wyłączone
addon-detail-update-check-label = Sprawdź dostępność aktualizacji
install-update-button = Zaktualizuj
addon-detail-group-label-updates =
    .aria-label = { addon-detail-updates-label }
addon-badge-private-browsing-allowed3 =
    .title = Dozwolone w oknach prywatnych
addon-detail-private-browsing-help = Po zezwoleniu rozszerzenie będzie mieć dostęp do działań w sieci w trybie prywatnym. <a data-l10n-name="learn-more">Więcej informacji</a>
addon-detail-private-browsing-allow = Zezwól
addon-detail-private-browsing-disallow = Nie zezwalaj
addon-detail-group-label-private-browsing =
    .aria-label = { detail-private-browsing-label }
addon-detail-quarantined-domains-label = Działanie na witrynach z ograniczeniami
addon-detail-quarantined-domains-help = Po zezwoleniu rozszerzenie będzie mieć dostęp do witryn objętych ograniczeniami przez { -vendor-short-name }. Zezwól tylko, jeśli ufasz temu rozszerzeniu.
addon-detail-quarantined-domains-allow = Zezwól
addon-detail-quarantined-domains-disallow = Nie zezwalaj
addon-detail-group-label-quarantined-domains =
    .aria-label = { addon-detail-quarantined-domains-label }
addon-badge-recommended4 =
    .title = { -brand-short-name } poleca tylko rozszerzenia spełniające standardy bezpieczeństwa i wydajności
addon-badge-line4 =
    .title = Oficjalne rozszerzenie. Spełnia standardy bezpieczeństwa i wydajności
addon-badge-verified4 =
    .title = To rozszerzenie zostało sprawdzone pod kątem standardów bezpieczeństwa i wydajności
available-updates-heading = Dostępne aktualizacje
recent-updates-heading = Ostatnie aktualizacje
release-notes-loading = Wczytywanie…
release-notes-error = Niestety wystąpił błąd podczas wczytywania informacji o wydaniu.
addon-permissions-heading = Uprawnienia
addon-permissions-empty2 = To rozszerzenie nie wymaga żadnych uprawnień.
addon-permissions-required-label = Wymagane:
addon-permissions-optional-label = Opcjonalne:
addon-permissions-learnmore = Więcej o uprawnieniach
addon-permissions-managed-by-policy = Niektórymi uprawnieniami zarządza organizacja.
recommended-extensions-heading = Polecane rozszerzenia
recommended-themes-heading = Polecane motywy
addon-sitepermissions-required = Przyznaje witrynie <span data-l10n-name="hostname">{ $hostname }</span> następujące możliwości:
recommended-theme-1 = Masz ochotę na coś kreatywnego? <a data-l10n-name="link">Stwórz własny motyw.</a>
extension-heading = Zarządzanie rozszerzeniami
theme-heading = Zarządzanie motywami
plugin-heading = Zarządzanie wtyczkami
dictionary-heading = Zarządzanie słownikami
locale-heading = Zarządzanie językami
updates-heading = Zarządzanie aktualizacjami
sitepermission-heading = Zarządzanie uprawnieniami witryn
discover-heading = Personalizacja programu { -brand-short-name }
shortcuts-heading = Zarządzanie skrótami rozszerzeń
default-heading-search-label = Znajdź więcej dodatków
addons-heading-search-input =
    .placeholder = Szukaj na addons.mozilla.org
addons-heading-search-button =
    .title = Szukaj na addons.mozilla.org
    .aria-label = Szukaj na addons.mozilla.org
addon-page-options-button =
    .title = Narzędzia do wszystkich dodatków
details-notification-incompatible2 =
    .message = { $name } nie jest zgodny z programem { -brand-short-name } { $version }.
details-notification-unsigned-and-disabled2 =
    .message = Nie udało się zweryfikować dodatku { $name } do użytku w programie { -brand-short-name }, więc został wyłączony.
details-notification-unsigned2 =
    .message = Nie udało się zweryfikować dodatku { $name } do użytku w programie { -brand-short-name }. Zachowaj ostrożność.
details-notification-hard-blocked-extension =
    .message = To rozszerzenie zostało zablokowane za naruszenie zasad dotyczących dodatków i wyłączone.
details-notification-hard-blocked-other =
    .message = Ten dodatek został zablokowany za naruszenie zasad dotyczących dodatków i wyłączony.
details-notification-blocked-link2 = Zobacz szczegóły
details-notification-soft-blocked-extension-disabled2 =
    .message = To rozszerzenie jest objęte ograniczeniami i zostało wyłączone. Można je włączyć, ale może to być ryzykowne.
details-notification-soft-blocked-extension-enabled2 =
    .message = To rozszerzenie jest objęte ograniczeniami. Korzystanie z niego może być ryzykowne.
details-notification-soft-blocked-other-disabled2 =
    .message = Ten dodatek jest objęty ograniczeniami i został wyłączony. Można go włączyć, ale może to być ryzykowne.
details-notification-soft-blocked-other-enabled2 =
    .message = Ten dodatek jest objęty ograniczeniami. Korzystanie z niego może być ryzykowne.
details-notification-softblocked-link2 = Zobacz szczegóły
details-notification-gmp-pending2 =
    .message = { $name } zostanie wkrótce zainstalowany.
plugins-gmp-license-info = Informacje o licencji
plugins-gmp-privacy-info = Informacje o prywatności
plugins-openh264-name = Kodek wideo OpenH264 dostarczany przez Cisco Systems, Inc.
plugins-openh264-description = Ta wtyczka jest instalowana automatycznie, aby zapewnić zgodność ze specyfikacją WebRTC i umożliwić połączenia WebRTC z urządzeniami wymagającymi kodeka wideo H.264. Na stronie https://www.openh264.org/ można zobaczyć kod źródłowy kodeka i dowiedzieć się więcej o implementacji.
plugins-widevine-name = Moduł odszyfrowywania treści Widevine dostarczany przez Google Inc.
plugins-widevine-description = Ta wtyczka umożliwia odtwarzanie zaszyfrowanych multimediów zgodnie ze specyfikacją Encrypted Media Extensions. Zaszyfrowane multimedia są zwykle używane przez witryny do ochrony płatnych treści przed kopiowaniem. Więcej informacji o Encrypted Media Extensions: https://www.w3.org/TR/encrypted-media/.
addon-permissions-data-collection-heading = Zbieranie danych
addon-permissions-data-collection-empty = Autor deklaruje, że to rozszerzenie nie wymaga zbierania danych.
addon-data-collection-provided = Informacje od autora rozszerzenia
addon-data-collection-learnmore = Więcej o zbieraniu danych
permissions-data-addon-button = Uprawnienia i dane
mlmodel-extension-label = Używany przez rozszerzenie { $extensionName }
mlmodel-about-inference = { -brand-short-name } używa go na stronie about:inference
mlmodel-link-preview = { -brand-short-name } używa go do tworzenia najważniejszych punktów w podglądzie odnośników
mlmodel-pdfjs = { -brand-short-name } używa go do tworzenia tekstu alternatywnego obrazów dodawanych do dokumentów PDF
mlmodel-smart-tab-topic-engine = { -brand-short-name } używa go do podpowiadania nazw folderów
mlmodel-smart-tab-embedding-engine = { -brand-short-name } używa go do podpowiadania kart do folderów
mlmodel-formfill-engine = { -brand-short-name } używa go do pomocy w wypełnianiu formularzy adresowych
addon-category-mlmodel = SI na urządzeniu
addon-category-mlmodel-title =
    .title = SI na urządzeniu
mlmodel-heading = Zarządzanie modelami SI na urządzeniu
mlmodel-description = Niektóre funkcje i rozszerzenia w programie { -brand-short-name } korzystają z modeli SI działających lokalnie na urządzeniu. Chroni to prywatność i często przyspiesza działanie. <a data-l10n-name="learn-more">Więcej informacji</a>
mlmodel-remove-addon-button =
    .aria-label = Usuń
mlmodel-addon-detail-totalsize-label = Rozmiar pliku
mlmodel-addon-detail-last-used-label = Ostatnio używany
mlmodel-addon-detail-used-by-label = Używany przez
mlmodel-addon-detail-model-card = Karta modelu
mlmodel-addon-detail-model-card-link-label = Zobacz na Hugging Face

### en-US

## Variables
##   $domain - Domain name where add-ons are available (e.g. addons.mozilla.org)

##

## These are global warnings

## Strings connected to add-on updates

# This menu item is a checkbox that toggles the default global behavior for
# add-on update checking.

## Specific add-ons can have custom update checking behaviors ("Manually",
## "Automatically", "Use default global behavior"). These menu items reset the
## update checking behavior for all add-ons to the default global behavior
## (which itself is either "Automatically" or "Manually", controlled by the
## extensions-updates-update-addons-automatically.label menu item).

## Status messages displayed when updating add-ons

## Add-on install/debug strings for page options menu

## Extension shortcut management

## Recommended add-ons page

## Add-on actions

## Pending uninstall message bar

## "sites with restrictions" (internally called "quarantined") are special domains
## where add-ons are normally blocked for security reasons.

## This is the tooltip text for the recommended badges for an extension in about:addons. The
## badge is a small icon displayed next to an extension when it is recommended on AMO.

##

## Page headings

## Detail notifications
## Variables:
##   $name (string) - Name of the add-on.

## Gecko Media Plugins (GMPs)

## Headings for the Permissions tab in `about:addons` when the data collection
## feature is enabled.

## Mapping Engine IDs from AI models to how that feature represented by the engine Id is described in the used by section in local model management
