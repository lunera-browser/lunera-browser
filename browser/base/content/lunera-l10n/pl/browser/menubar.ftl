# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-application-preferences =
    .label = Preferencje
menu-application-settings =
    .label = Ustawienia…
menu-application-set-as-default =
    .label = Ustaw { -brand-shorter-name } jako domyślną przeglądarkę
menu-application-services =
    .label = Usługi
menu-application-hide-this =
    .label = Ukryj { -brand-shorter-name }
menu-application-hide-other =
    .label = Ukryj inne
menu-application-show-all =
    .label = Pokaż wszystkie
menu-application-touch-bar =
    .label = Dostosuj Touch Bar…
menu-quit =
    .label =
        { PLATFORM() ->
            [windows] Zakończ
           *[other] Zakończ
        }
    .accesskey =
        { PLATFORM() ->
            [windows] Z
           *[other] Z
        }
menu-quit-mac =
    .label = Zakończ { -brand-shorter-name }
menu-about =
    .label = O programie { -brand-shorter-name }
    .accesskey = O
menu-file =
    .label = Plik
    .accesskey = P
menu-file-new-tab =
    .label = Nowa karta
    .accesskey = k
menu-file-new-container-tab =
    .label = Nowa karta z kontekstem
    .accesskey = x
menu-file-new-window =
    .label = Nowe okno
    .accesskey = N
menu-file-new-private-window =
    .label = Nowe okno incognito
    .accesskey = i
menu-file-open-location =
    .label = Otwórz adres…
menu-file-open-file =
    .label = Otwórz plik…
    .accesskey = O
menu-file-close-tab =
    .label =
        { $tabCount ->
            [1] Zamknij kartę
            [few] Zamknij { $tabCount } karty
            [many] Zamknij { $tabCount } kart
           *[other] Zamknij { $tabCount } karty
        }
    .accesskey = m
menu-file-close-window =
    .label = Zamknij okno
    .accesskey = j
menu-file-save-page =
    .label = Zapisz stronę jako…
    .accesskey = s
menu-file-email-link =
    .label = Wyślij odnośnik e-mailem…
    .accesskey = e
menu-file-share-url =
    .label = Udostępnij
    .accesskey = U
menu-file-share-qrcode =
    .label = Wygeneruj kod QR…
    .accesskey = Q
menu-file-share-qrcode2 =
    .label = Wygeneruj kod QR
    .accesskey = Q
menu-file-print-setup =
    .label = Ustawienia strony…
    .accesskey = t
menu-file-print =
    .label = Drukuj…
    .accesskey = D
menu-file-import-from-another-browser =
    .label = Importuj z innej przeglądarki…
    .accesskey = I
menu-file-go-offline =
    .label = Pracuj w trybie offline
    .accesskey = f
menu-edit =
    .label = Edycja
    .accesskey = E
menu-edit-find-in-page =
    .label = Znajdź na stronie…
    .accesskey = Z
menu-edit-find-again =
    .label = Znajdź ponownie
    .accesskey = p
menu-edit-bidi-switch-text-direction =
    .label = Zmień kierunek tekstu
    .accesskey = k
menu-view =
    .label = Widok
    .accesskey = W
menu-view-toolbars-menu =
    .label = Paski narzędzi
    .accesskey = P
menu-view-customize-toolbar2 =
    .label = Dostosuj pasek narzędzi…
    .accesskey = D
menu-view-sidebar =
    .label = Panel boczny
    .accesskey = l
menu-view-bookmarks =
    .label = Zakładki
menu-view-history-button =
    .label = Historia
menu-view-synced-tabs-sidebar =
    .label = Karty z innych urządzeń
menu-view-full-zoom =
    .label = Powiększenie
    .accesskey = w
menu-view-full-zoom-enlarge =
    .label = Powiększ
    .accesskey = P
menu-view-full-zoom-reduce =
    .label = Pomniejsz
    .accesskey = m
menu-view-full-zoom-actual-size =
    .label = Rozmiar rzeczywisty
    .accesskey = R
menu-view-full-zoom-toggle =
    .label = Powiększaj tylko tekst
    .accesskey = t
menu-view-page-style-menu =
    .label = Styl strony
    .accesskey = S
menu-view-page-style-no-style =
    .label = Bez stylu
    .accesskey = B
menu-view-page-basic-style =
    .label = Podstawowy styl strony
    .accesskey = o
menu-view-repair-text-encoding =
    .label = Napraw kodowanie tekstu
    .accesskey = N
menu-view-enter-full-screen =
    .label = Włącz pełny ekran
    .accesskey = e
menu-view-exit-full-screen =
    .label = Wyłącz pełny ekran
    .accesskey = e
menu-view-full-screen =
    .label = Pełny ekran
    .accesskey = e
menu-view-enter-readerview =
    .label = Włącz widok czytnika
    .accesskey = c
menu-view-close-readerview =
    .label = Zamknij widok czytnika
    .accesskey = c
menu-view-show-all-tabs =
    .label = Pokaż wszystkie karty
    .accesskey = k
menu-view-bidi-switch-page-direction =
    .label = Zmień kierunek strony
    .accesskey = Z
menu-history =
    .label = Historia
    .accesskey = H
menu-history-show-all-history =
    .label = Pokaż całą historię
menu-history-clear-recent-history =
    .label = Wyczyść ostatnią historię…
menu-history-synced-tabs =
    .label = Karty z innych urządzeń
menu-history-restore-last-session =
    .label = Przywróć poprzednią sesję
menu-history-hidden-tabs =
    .label = Ukryte karty
menu-history-undo-menu =
    .label = Ostatnio zamknięte karty
menu-history-undo-window-menu =
    .label = Ostatnio zamknięte okna
menu-history-search =
    .label = Przeszukaj historię
menu-bookmarks-menu =
    .label = Zakładki
    .accesskey = Z
menu-bookmarks-manage =
    .label = Zarządzaj zakładkami
menu-bookmark-tab =
    .label = Dodaj zakładkę dla bieżącej karty…
menu-edit-bookmark =
    .label = Edytuj tę zakładkę…
menu-bookmarks-search =
    .label = Przeszukaj zakładki
menu-bookmarks-all-tabs =
    .label = Dodaj zakładki dla wszystkich kart…
menu-bookmarks-toolbar =
    .label = Pasek zakładek
menu-bookmarks-other =
    .label = Pozostałe zakładki
menu-bookmarks-mobile =
    .label = Zakładki z telefonu
menu-profiles-menu =
    .label = Profile
    .accesskey = o
menu-profiles-manage-profiles =
    .label = Zarządzaj profilami
menu-profiles-new-profile =
    .label = Nowy profil
menu-profiles-current =
    .label = { $profileName } (bieżący)
menu-tools =
    .label = Narzędzia
    .accesskey = N
menu-tools-downloads =
    .label = Pobrane pliki
    .accesskey = P
menu-tools-extensions-and-themes =
    .label = Rozszerzenia i motywy
    .accesskey = R
menu-tools-fxa-sign-in2 =
    .label = Zaloguj się
    .accesskey = Z
menu-tools-turn-on-sync2 =
    .label = Włącz synchronizację…
    .accesskey = W
menu-tools-sync-now =
    .label = Synchronizuj teraz
    .accesskey = S
menu-tools-fxa-re-auth =
    .label = Połącz ponownie z { -brand-product-name }…
    .accesskey = o
menu-tools-browser-tools =
    .label = Narzędzia przeglądarki
    .accesskey = N
menu-tools-task-manager =
    .label = Menedżer zadań
    .accesskey = M
menu-tools-page-source =
    .label = Źródło strony
    .accesskey = d
menu-tools-page-info =
    .label = Informacje o stronie
    .accesskey = I
menu-settings =
    .label = Ustawienia
    .accesskey =
        { PLATFORM() ->
            [windows] U
           *[other] U
        }
menu-tools-layout-debugger =
    .label = Debuger układu
    .accesskey = D
menu-window-menu =
    .label = Okno
menu-window-bring-all-to-front =
    .label = Przenieś wszystko na wierzch
menu-help =
    .label = Pomoc
    .accesskey = c
menu-get-help =
    .label = Uzyskaj pomoc
    .accesskey = U
menu-help-more-troubleshooting-info =
    .label = Więcej informacji dla pomocy technicznej
    .accesskey = W
menu-help-share-ideas =
    .label = Podziel się pomysłami i opiniami…
    .accesskey = P
menu-help-enter-troubleshoot-mode2 =
    .label = Tryb rozwiązywania problemów…
    .accesskey = T
menu-help-exit-troubleshoot-mode =
    .label = Wyłącz tryb rozwiązywania problemów
    .accesskey = t
menu-help-switch-device =
    .label = Przenoszenie na nowe urządzenie
    .accesskey = r
menu-help-report-deceptive-site =
    .label = Zgłoś oszukańczą witrynę…
    .accesskey = Z
menu-help-not-deceptive =
    .label = To nie jest oszukańcza witryna…
    .accesskey = n
menu-report-broken-site =
    .label = Zgłoś problem z witryną

### en-US

# NOTE: For English locales, strings in this file should be in APA-style Title Case.
# See https://apastyle.apa.org/style-grammar-guidelines/capitalization/title-case
#
# NOTE: For Engineers, please don't reuse these strings outside of the menubar.

## Application Menu (macOS only)

##

## File Menu

## Edit Menu

## View Menu

## These should match what Safari and other Apple applications
## use on macOS.

## These menu items may use the same accesskey.

##

## History Menu

## Bookmarks Menu

## Profiles Menu

## Tools Menu

## Window Menu

## Help Menu

# NOTE: For Engineers, any additions or changes to Help menu strings should
# also be reflected in the related strings in appmenu.ftl. Those strings, by
# convention, will have the same ID as these, but prefixed with "app".
# Example: appmenu-get-help
#
# These strings are duplicated to allow for different casing depending on
# where the strings appear.
