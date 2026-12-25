# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logins-page-title-name = Hasła
about-logins-login-filter2 =
    .placeholder = Szukaj haseł
    .key = F
create-login-button =
    .title = Dodaj hasło
fxaccounts-sign-in-text = Korzystaj z haseł na innych urządzeniach
fxaccounts-sign-in-sync-button = Zaloguj się, by synchronizować
fxaccounts-avatar-button =
    .title = Zarządzaj kontem
menu =
    .title = Otwórz menu
about-logins-menu-menuitem-import-from-another-browser = Importuj z innej przeglądarki…
about-logins-menu-menuitem-import-from-a-file = Importuj z pliku…
about-logins-menu-menuitem-export-logins2 = Eksportuj hasła…
about-logins-menu-menuitem-remove-all-logins2 = Usuń wszystkie hasła…
menu-menuitem-preferences =
    { PLATFORM() ->
        [windows] Opcje
       *[other] Preferencje
    }
about-logins-menu-menuitem-help = Pomoc
login-list =
    .aria-label = Dane logowania pasujące do wyszukiwania
login-list-count2 =
    { $count ->
        [one] { $count } hasło
        [few] { $count } hasła
       *[many] { $count } haseł
    }
login-list-filtered-count2 =
    { $total ->
        [one] { $count } z { $total } hasła
        [few] { $count } z { $total } haseł
       *[many] { $count } z { $total } haseł
    }
login-list-sort-label-text = Sortuj według:
login-list-name-option = Nazwa (A-Z)
login-list-name-reverse-option = Nazwa (Z-A)
login-list-username-option = Nazwa użytkownika (A-Z)
login-list-username-reverse-option = Nazwa użytkownika (Z-A)
about-logins-login-list-alerts-option = Ostrzeżenia
login-list-last-changed-option = Ostatnia modyfikacja
login-list-last-used-option = Ostatnie użycie
login-list-intro-title2 = Brak zachowanych haseł
login-list-intro-description = Hasła zachowane w programie { -brand-product-name } pojawią się tutaj.
about-logins-login-list-empty-search-title2 = Nie znaleziono haseł
about-logins-login-list-empty-search-description = Brak wyników pasujących do wyszukiwania.
login-list-item-title-new-login2 = Dodaj hasło
login-list-item-subtitle-missing-username = (brak nazwy użytkownika)
about-logins-list-item-breach-icon =
    .title = Witryna, z której wyciekły dane
about-logins-list-item-vulnerable-password-icon =
    .title = Hasło podatne na atak
about-logins-list-section-breach = Witryny, z których wyciekły dane
about-logins-list-section-vulnerable = Hasła podatne na atak
about-logins-list-section-nothing = Brak ostrzeżeń
about-logins-list-section-today = Dzisiaj
about-logins-list-section-yesterday = Wczoraj
about-logins-list-section-week = Ostatnie 7 dni
about-logins-login-intro-heading-message = Zachowaj hasła w bezpiecznym miejscu
login-intro-description2 = Wszystkie hasła zachowane w programie { -brand-product-name } są szyfrowane. Ponadto śledzimy wycieki danych i ostrzegamy, jeśli Cię dotyczą. <a data-l10n-name="breach-alert-link">Więcej informacji</a>
login-intro-instructions-fxa2 = Utwórz konto lub zaloguj się na nie na urządzeniu, na którym są zachowane dane logowania.
login-intro-instructions-fxa-settings = Otwórz Ustawienia > Synchronizacja > Włącz synchronizację… Zaznacz pole „Dane logowania i hasła”.
login-intro-instructions-fxa-passwords-help = Odwiedź <a data-l10n-name="passwords-help-link">pomoc dotyczącą haseł</a>, aby dowiedzieć się więcej.
about-logins-intro-import3 = Wybierz przycisk ze znakiem plus powyżej, aby dodać hasło. Możesz także <a data-l10n-name="import-browser-link">zaimportować hasła z innej przeglądarki</a> lub <a data-l10n-name="import-file-link">z pliku</a>.
about-logins-login-item-new-login-title = Dodaj hasło
login-item-edit-button = Edytuj
about-logins-login-item-remove-button = Usuń
login-item-origin-label = Adres witryny
about-logins-origin-tooltip2 = Wpisz pełny adres i upewnij się, że dokładnie odpowiada miejscu, w którym się logujesz.
about-logins-edit-password-tooltip = Upewnij się, że zachowujesz obecne hasło do tej witryny. Zmiana hasła tutaj nie zmienia go w witrynie { $webTitle }.
about-logins-add-password-tooltip = Upewnij się, że zachowujesz obecne hasło do tej witryny.
login-item-username-label = Nazwa użytkownika
about-logins-login-item-username =
    .placeholder = (brak nazwy użytkownika)
login-item-copy-username-button-text = Kopiuj
login-item-copied-username-button-text = Skopiowano
login-item-password-label = Hasło
login-item-password-reveal-checkbox =
    .aria-label = Pokaż hasło
login-item-password-conceal-checkbox =
    .aria-label = Ukryj hasło
login-item-copy-password-button-text = Kopiuj
login-item-copied-password-button-text = Skopiowano
about-logins-login-item-save-changes-button = Zachowaj
login-item-save-new-button = Zachowaj
login-item-cancel-button = Anuluj
login-item-timeline-action-created = Utworzono
login-item-timeline-action-updated = Zmieniono
login-item-timeline-action-used = Użyto
about-logins-os-auth-dialog-message =
    { PLATFORM() ->
        [macos] zmienić ustawienia haseł
       *[other] { -brand-short-name } próbuje zmienić ustawienia haseł. Użyj danych logowania do urządzenia, aby na to zezwolić.
    }
about-logins-edit-login-os-auth-dialog-message2-win = Aby edytować hasło, wpisz swoje dane logowania do systemu Windows. Pomaga to chronić bezpieczeństwo Twoich kont.
about-logins-edit-login-os-auth-dialog-message2-macosx = edytować zachowane hasło
about-logins-reveal-password-os-auth-dialog-message-win = Aby wyświetlić hasło, wpisz swoje dane logowania do systemu Windows. Pomaga to chronić bezpieczeństwo Twoich kont.
about-logins-reveal-password-os-auth-dialog-message-macosx = odsłonić zachowane hasło
about-logins-copy-password-os-auth-dialog-message-win = Aby skopiować hasło, wpisz swoje dane logowania do systemu Windows. Pomaga to chronić bezpieczeństwo Twoich kont.
about-logins-copy-password-os-auth-dialog-message-macosx = skopiować zachowane hasło
about-logins-export-password-os-auth-dialog-message2-win = Aby wyeksportować hasła, wpisz swoje dane logowania do systemu Windows. Pomaga to chronić bezpieczeństwo Twoich kont.
about-logins-export-password-os-auth-dialog-message2-macosx = wyeksportować zachowane hasła
about-logins-primary-password-notification-message = Wpisz hasło główne, aby wyświetlić zachowane dane logowania i hasła
master-password-reload-button =
    .label = Zaloguj się
    .accesskey = Z
confirmation-dialog-cancel-button = Anuluj
confirmation-dialog-dismiss-button =
    .title = Anuluj
about-logins-confirm-delete-dialog-title = Usunąć hasło?
about-logins-confirm-delete-dialog-message = Tego działania nie można cofnąć.
about-logins-confirm-remove-dialog-confirm-button = Usuń
about-logins-confirm-remove-all-dialog-confirm-button-label =
    { $count ->
        [1] Usuń
       *[other] Usuń wszystkie
    }
about-logins-confirm-remove-all-dialog-checkbox-label2 =
    { $count ->
        [1] Tak, usuń hasło
       *[other] Tak, usuń hasła
    }
about-logins-confirm-remove-all-dialog-title2 =
    { $count ->
        [one] Usunąć { $count } hasło?
        [few] Usunąć wszystkie { $count } hasła?
       *[many] Usunąć wszystkie { $count } haseł?
    }
about-logins-confirm-remove-all-dialog-message2 =
    { $count ->
        [1] Spowoduje to usunięcie hasła zachowanego w programie { -brand-short-name } oraz wszystkich ostrzeżeń o wyciekach. Tego działania nie można cofnąć.
       *[other] Spowoduje to usunięcie haseł zachowanych w programie { -brand-short-name } oraz wszystkich ostrzeżeń o wyciekach. Tego działania nie można cofnąć.
    }
about-logins-confirm-remove-all-sync-dialog-title2 =
    { $count ->
        [one] Usunąć { $count } hasło ze wszystkich urządzeń?
        [few] Usunąć wszystkie { $count } hasła ze wszystkich urządzeń?
       *[many] Usunąć wszystkie { $count } haseł ze wszystkich urządzeń?
    }
about-logins-confirm-remove-all-sync-dialog-message3 =
    { $count ->
        [1] Spowoduje to usunięcie hasła zachowanego w programie { -brand-short-name } na wszystkich synchronizowanych urządzeniach. Usunięte zostaną także wyświetlane tu ostrzeżenia o wyciekach. Tego działania nie można cofnąć.
       *[other] Spowoduje to usunięcie wszystkich haseł zachowanych w programie { -brand-short-name } na wszystkich synchronizowanych urządzeniach. Usunięte zostaną także wyświetlane tu ostrzeżenia o wyciekach. Tego działania nie można cofnąć.
    }
about-logins-confirm-export-dialog-title2 = Uwaga dotycząca eksportu haseł
about-logins-confirm-export-dialog-message2 =
    Podczas eksportu hasła są zapisywane w pliku jako czytelny tekst.
    Po skorzystaniu z pliku zalecamy go usunąć, aby inne osoby używające tego urządzenia nie mogły zobaczyć haseł.
about-logins-confirm-export-dialog-confirm-button2 = Kontynuuj eksport
about-logins-alert-import-message = Wyświetl szczegółowe podsumowanie importu
confirm-discard-changes-dialog-title = Odrzucić niezachowane zmiany?
confirm-discard-changes-dialog-message = Wszystkie niezachowane zmiany zostaną utracone.
confirm-discard-changes-dialog-confirm-button = Odrzuć
about-logins-breach-alert-title = Wyciek danych z witryny
breach-alert-text = Od czasu ostatniej aktualizacji danych logowania hasła z tej witryny wyciekły lub zostały wykradzione. Zmień hasło, aby chronić swoje konto.
about-logins-breach-alert-date = Ten wyciek nastąpił { DATETIME($date, day: "numeric", month: "long", year: "numeric") }
about-logins-breach-alert-link = Przejdź do { $hostname }
about-logins-vulnerable-alert-title = Hasło podatne na atak
about-logins-vulnerable-alert-text2 = To hasło zostało użyte na innym koncie, którego dane prawdopodobnie wyciekły. Powtarzanie haseł naraża wszystkie Twoje konta. Zmień to hasło.
about-logins-vulnerable-alert-link = Przejdź do { $hostname }
about-logins-vulnerable-alert-learn-more-link = Więcej informacji
about-logins-error-message-duplicate-login-with-link = Wpis dla { $loginTitle } z tą nazwą użytkownika już istnieje. <a data-l10n-name="duplicate-link">Przejść do niego?</a>
about-logins-error-message-default = Wystąpił błąd podczas próby zachowania tego hasła.
about-logins-export-file-picker-title2 = Eksport haseł z programu { -brand-short-name }
about-logins-export-file-picker-default-filename2 = hasła.csv
about-logins-export-file-picker-export-button = Eksportuj
about-logins-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Dokument CSV
       *[other] Plik CSV
    }
about-logins-import-file-picker-title2 = Import haseł do programu { -brand-short-name }
about-logins-import-file-picker-import-button = Importuj
about-logins-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Dokument CSV
       *[other] Plik CSV
    }
about-logins-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] Dokument TSV
       *[other] Plik TSV
    }
about-logins-import-dialog-title = Ukończono import
about-logins-import-dialog-items-added2 =
    { $count ->
       *[other] <span>Dodane nowe hasła:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-modified2 =
    { $count ->
       *[other] <span>Zaktualizowane wpisy:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-no-change2 =
    { $count ->
       *[other] <span>Znalezione duplikaty:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(nie zaimportowano)</span>
    }
about-logins-import-dialog-items-error =
    { $count ->
       *[other] <span>Błędy:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(nie zaimportowano)</span>
    }
about-logins-import-dialog-done = Gotowe
about-logins-import-dialog-error-title = Błąd importu
about-logins-import-dialog-error-conflicting-values-title = Kilka sprzecznych wartości dla jednych danych logowania
about-logins-import-dialog-error-conflicting-values-description = Na przykład: wiele nazw użytkownika, haseł, adresów URL itp. dla jednych danych logowania.
about-logins-import-dialog-error-file-format-title = Problem z formatem pliku
about-logins-import-dialog-error-file-format-description = Niepoprawne lub brakujące nagłówki kolumn. Upewnij się, że plik zawiera kolumny z nazwą użytkownika, hasłem i adresem URL.
about-logins-import-dialog-error-file-permission-title = Nie można odczytać pliku
about-logins-import-dialog-error-file-permission-description = { -brand-short-name } nie ma uprawnień do odczytu pliku. Spróbuj zmienić uprawnienia pliku.
about-logins-import-dialog-error-unable-to-read-title = Nie można przetworzyć pliku
about-logins-import-dialog-error-unable-to-read-description = Upewnij się, że wybrano plik CSV lub TSV.
about-logins-import-dialog-error-no-logins-imported = Nie zaimportowano żadnych danych logowania
about-logins-import-dialog-error-learn-more = Więcej informacji
about-logins-import-dialog-error-try-import-again = Spróbuj zaimportować ponownie…
about-logins-import-dialog-error-cancel = Anuluj
about-logins-import-report-title = Podsumowanie importu
about-logins-import-report-description2 = Hasła zaimportowane do programu { -brand-short-name }.
about-logins-import-report-row-index = Wiersz { $number }
about-logins-import-report-row-description-no-change2 = Duplikat: dokładnie odpowiada istniejącemu wpisowi
about-logins-import-report-row-description-modified2 = Zaktualizowano istniejący wpis
about-logins-import-report-row-description-added2 = Dodano nowe hasło
about-logins-import-report-row-description-error = Błąd: brak pola
about-logins-import-report-row-description-error-multiple-values = Błąd: wiele wartości pola { $field }
about-logins-import-report-row-description-error-missing-field = Błąd: brak pola { $field }
about-logins-import-report-added2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Dodane nowe hasła</div>
    }
about-logins-import-report-modified2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Zaktualizowane wpisy</div>
    }
about-logins-import-report-no-change2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Zduplikowane wpisy</div> <div data-l10n-name="not-imported">(nie zaimportowano)</div>
    }
about-logins-import-report-error =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Błędy</div> <div data-l10n-name="not-imported">(nie zaimportowano)</div>
    }
about-logins-import-report-page-title = Raport podsumowujący import

### en-US

# NOTE: New strings should use the about-logins- prefix.

## The ⋯ menu that is in the top corner of the page

## Login List

## Introduction screen

## Login

login-item-origin =
  .placeholder = https://www.example.com

## The date is displayed in a timeline showing the password evolution.
## A label is displayed under the date to describe the type of change.
## (e.g. updated, created, etc.)

# Variables
#   $datetime (date) - Event date
login-item-timeline-point-date = { DATETIME($datetime, day: "numeric", month: "short", year: "numeric") }

## OS Authentication dialog

about-logins-os-auth-dialog-caption = { -brand-full-name }

## The macOS strings are preceded by the operating system with "Firefox is trying to "
## and includes subtitle of "Enter password for the user "xxx" to allow this." These
## notes are only valid for English. Please test in your respected locale.

## Primary Password notification

## Dialogs

## Variables
##   $count (number) - Number of items

##

## Breach Alert notification

## Vulnerable Password notification

## Error Messages

## Login Export Dialog

## Login Import Dialog

##
## Variables:
##  $count (number) - The number of affected elements

##
## Variables:
##  $field (String) - The name of the field from the CSV file for example url, username or password

##
## Variables:
##  $count (number) - The number of affected elements

## Logins import report page
