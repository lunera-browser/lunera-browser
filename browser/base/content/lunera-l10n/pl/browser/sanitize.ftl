# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

sanitize-prefs2 =
    .title = Ustawienia czyszczenia historii
    .style = min-width: 34em
sanitize-dialog-title2 =
    .title = Czyszczenie danych przeglądania i ciasteczek
    .style = min-width: 34em
sanitize-dialog-title =
    .title = Czyszczenie ostatniej historii
    .style = min-width: 34em
sanitize-dialog-title-everything =
    .title = Czyszczenie całej historii
    .style = min-width: 34em
clear-data-settings-label = Przy zamykaniu { -brand-short-name } automatycznie czyści wszystkie
sanitize-on-shutdown-description = Automatycznie czyść wszystkie zaznaczone elementy przy zamykaniu przeglądarki { -brand-short-name }.
clear-time-duration-prefix =
    .value = Okres do wyczyszczenia:{ " " }
    .accesskey = O
clear-time-duration-prefix2 =
    .value = Kiedy:
    .accesskey = K
clear-time-duration-value-last-hour =
    .label = Ostatnia godzina
clear-time-duration-value-last-2-hours =
    .label = Ostatnie dwie godziny
clear-time-duration-value-last-4-hours =
    .label = Ostatnie cztery godziny
clear-time-duration-value-since-midnight =
    .label = Od { $midnightTime }
clear-time-duration-value-today =
    .label = Dzisiaj
clear-time-duration-value-everything =
    .label = Wszystko
history-section-label = Historia
item-history-and-downloads =
    .label = Historia przeglądania i pobierania
    .accesskey = H
item-history-and-downloads-description2 = Czyści historię odwiedzonych witryn i pobierania
item-cookies =
    .label = Ciasteczka
    .accesskey = C
item-cookies-site-data-with-size =
    .label = Ciasteczka i dane witryn ({ $amount } { $unit })
    .accesskey = d
item-cookies-site-data =
    .label = Ciasteczka i dane witryn
    .accesskey = d
item-cookies-site-data-description = Może spowodować wylogowanie z witryn lub opróżnienie koszyków
item-active-logins =
    .label = Aktywne zalogowania
    .accesskey = l
item-cache =
    .label = Pamięć podręczna
    .accesskey = P
item-cached-content-with-size =
    .label = Tymczasowe pliki i strony w pamięci podręcznej ({ $amount } { $unit })
    .accesskey = y
item-cached-content =
    .label = Tymczasowe pliki i strony w pamięci podręcznej
    .accesskey = y
item-cached-content-description = Czyści elementy przyspieszające wczytywanie witryn
item-form-search-history =
    .label = Historia formularzy i wyszukiwania
    .accesskey = f
item-site-prefs =
    .label = Ustawienia witryn
    .accesskey = U
item-formdata-prefs =
    .label = Zapisane dane formularzy
    .accesskey = Z
item-formdata-description = Czyści m.in. imiona i nazwiska, adresy e-mail i inne dane wpisywane w formularzach
item-site-prefs-description = Przywraca domyślne uprawnienia i preferencje witryn
data-section-label = Dane
item-site-settings =
    .label = Ustawienia witryn
    .accesskey = U
item-offline-apps =
    .label = Dane witryn do trybu offline
    .accesskey = o
sanitize-everything-undo-warning = Tej czynności nie można cofnąć.
sanitize-button-ok =
    .label = Wyczyść teraz
sanitize-button-ok2 =
    .label = Wyczyść
sanitize-button-ok-on-shutdown =
    .label = Zapisz zmiany
sanitize-button-clearing =
    .label = Czyszczenie
sanitize-everything-warning = Cała historia zostanie wyczyszczona.
sanitize-selected-warning = Wszystkie zaznaczone elementy zostaną wyczyszczone.
sanitize-calculating-size = Obliczanie…

### en-US

sanitize-prefs-style =
    .style = width: 17em

## clear-time-duration-prefix is followed by a dropdown list, with
## values localized using clear-time-duration-value-* messages.
## clear-time-duration-suffix is left empty in English, but can be
## used in other languages to change the structure of the message.
##
## This results in English:
## Time range to clear: (Last Hour, Today, etc.)

clear-time-duration-suffix =
    .value = { "" }

## These strings are used as section comments and checkboxes
## to select the items to remove

window-close =
    .key = w
