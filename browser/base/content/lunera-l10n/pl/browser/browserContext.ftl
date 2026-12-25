# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

navbar-tooltip-instruction =
    .value =
        { PLATFORM() ->
            [macos] Przeciągnij w dół, aby wyświetlić historię
           *[other] Kliknij prawym przyciskiem lub przeciągnij w dół, aby wyświetlić historię
        }
main-context-menu-back-2 =
    .tooltiptext = Przejdź do poprzedniej strony ({ $shortcut })
    .aria-label = Wstecz
    .accesskey = W
main-context-menu-back-mac =
    .label = Wstecz
    .accesskey = W
navbar-tooltip-back-2 =
    .value = { main-context-menu-back-2.tooltiptext }
toolbar-button-back-2 =
    .label = { main-context-menu-back-2.aria-label }
main-context-menu-forward-2 =
    .tooltiptext = Przejdź do następnej strony ({ $shortcut })
    .aria-label = Do przodu
    .accesskey = D
main-context-menu-forward-mac =
    .label = Do przodu
    .accesskey = D
navbar-tooltip-forward-2 =
    .value = { main-context-menu-forward-2.tooltiptext }
toolbar-button-forward-2 =
    .label = { main-context-menu-forward-2.aria-label }
main-context-menu-reload =
    .aria-label = Odśwież
    .accesskey = O
main-context-menu-reload-mac =
    .label = Odśwież
    .accesskey = O
toolbar-button-reload =
    .label = { main-context-menu-reload.aria-label }
main-context-menu-stop =
    .aria-label = Zatrzymaj
    .accesskey = Z
main-context-menu-stop-mac =
    .label = Zatrzymaj
    .accesskey = Z
toolbar-button-stop =
    .label = { main-context-menu-stop.aria-label }
toolbar-button-stop-reload =
    .title = { main-context-menu-reload.aria-label }
toolbar-button-account =
    .label = Konto
    .tooltiptext = Konto
main-context-menu-page-save =
    .label = Zapisz stronę jako…
    .accesskey = s
main-context-menu-bookmark-page =
    .aria-label = Dodaj zakładkę dla strony…
    .accesskey = D
    .tooltiptext = Dodaj zakładkę dla strony
main-context-menu-bookmark-page-mac =
    .label = Dodaj zakładkę dla strony…
    .accesskey = D
main-context-menu-edit-bookmark-mac =
    .label = Edytuj zakładkę…
    .accesskey = d
main-context-menu-bookmark-page-with-shortcut =
    .aria-label = Dodaj zakładkę dla strony…
    .accesskey = D
    .tooltiptext = Dodaj zakładkę dla strony ({ $shortcut })
main-context-menu-edit-bookmark =
    .aria-label = Edytuj zakładkę…
    .accesskey = d
    .tooltiptext = Edytuj zakładkę
main-context-menu-edit-bookmark-with-shortcut =
    .aria-label = Edytuj zakładkę…
    .accesskey = d
    .tooltiptext = Edytuj zakładkę ({ $shortcut })
main-context-menu-open-link =
    .label = Otwórz odnośnik
    .accesskey = O
main-context-menu-open-link-new-tab =
    .label = Otwórz odnośnik w nowej karcie
    .accesskey = k
main-context-menu-open-link-split-view =
    .label = Otwórz odnośnik w widoku podzielonym
    .accesskey = p
main-context-menu-open-link-container-tab =
    .label = Otwórz odnośnik w nowej karcie z kontekstem
    .accesskey = x
main-context-menu-open-link-new-window =
    .label = Otwórz odnośnik w nowym oknie
    .accesskey = n
main-context-menu-open-link-new-private-window =
    .label = Otwórz odnośnik w nowym oknie incognito
    .accesskey = g
main-context-menu-bookmark-link-2 =
    .label = Dodaj zakładkę dla odnośnika…
    .accesskey = D
main-context-menu-save-link =
    .label = Zapisz element docelowy jako…
    .accesskey = Z
main-context-menu-copy-email =
    .label = Kopiuj adres e-mail
    .accesskey = i
main-context-menu-copy-link-simple =
    .label = Kopiuj odnośnik
    .accesskey = i
main-context-menu-copy-phone =
    .label = Kopiuj numer telefonu
    .accesskey = f
main-context-menu-preview-link =
    .label = Podgląd odnośnika
    .accesskey = l
main-context-menu-copy-clean-link =
    .label = Kopiuj czysty odnośnik
    .accesskey = c
main-context-menu-media-play =
    .label = Odtwarzaj
    .accesskey = O
main-context-menu-media-pause =
    .label = Wstrzymaj
    .accesskey = W
main-context-menu-media-mute =
    .label = Wycisz
    .accesskey = c
main-context-menu-media-unmute =
    .label = Wyłącz wyciszenie
    .accesskey = c
main-context-menu-media-play-speed-2 =
    .label = Prędkość
    .accesskey = d
main-context-menu-media-loop =
    .label = Odtwarzaj w pętli
    .accesskey = t
main-context-menu-media-show-controls =
    .label = Pokaż elementy sterujące
    .accesskey = s
main-context-menu-media-hide-controls =
    .label = Ukryj elementy sterujące
    .accesskey = s
main-context-menu-media-video-fullscreen =
    .label = Pełny ekran
    .accesskey = P
main-context-menu-media-video-leave-fullscreen =
    .label = Wyłącz pełny ekran
    .accesskey = e
main-context-menu-media-watch-pip =
    .label = Oglądaj w trybie Obraz w obrazie
    .accesskey = b
main-context-menu-image-reload =
    .label = Odśwież obraz
    .accesskey = O
main-context-menu-image-view-new-tab =
    .label = Otwórz obraz w nowej karcie
    .accesskey = t
main-context-menu-video-view-new-tab =
    .label = Otwórz film w nowej karcie
    .accesskey = i
main-context-menu-image-copy =
    .label = Kopiuj obraz
    .accesskey = K
main-context-menu-image-copy-link =
    .label = Kopiuj adres obrazu
    .accesskey = a
main-context-menu-video-copy-link =
    .label = Kopiuj adres filmu
    .accesskey = a
main-context-menu-audio-copy-link =
    .label = Kopiuj adres dźwięku
    .accesskey = a
main-context-menu-image-save-as =
    .label = Zapisz obraz jako…
    .accesskey = Z
main-context-menu-image-email =
    .label = Wyślij obraz e-mailem…
    .accesskey = y
main-context-menu-image-set-image-as-background =
    .label = Ustaw obraz jako tapetę pulpitu…
    .accesskey = U
main-context-menu-image-copy-text =
    .label = Kopiuj tekst z obrazu
    .accesskey = x
main-context-menu-image-info =
    .label = Informacje o obrazie
    .accesskey = f
main-context-menu-image-desc =
    .label = Wyświetl opis
    .accesskey = p
main-context-menu-visual-search-2 =
    .label = Wyszukaj obraz w { $engine }
    .accesskey = j
main-context-menu-video-save-as =
    .label = Zapisz film jako…
    .accesskey = Z
main-context-menu-audio-save-as =
    .label = Zapisz dźwięk jako…
    .accesskey = Z
main-context-menu-video-take-snapshot =
    .label = Zrób stopklatkę…
    .accesskey = r
main-context-menu-video-email =
    .label = Wyślij film e-mailem…
    .accesskey = y
main-context-menu-audio-email =
    .label = Wyślij dźwięk e-mailem…
    .accesskey = y
main-context-menu-send-to-device-2 =
    .label = Wyślij na urządzenie
    .accesskey = n
main-context-menu-send-to-mobile-2 =
    .label = Wyślij na telefon
    .accesskey = n
main-context-menu-send-to-mobile-sign-in = Zaloguj się, aby wysyłać karty
main-context-menu-send-to-mobile-enable-sync2 = Włącz synchronizację, aby wysłać kartę
main-context-menu-send-to-mobile-connect-phone2 = Połącz telefon
main-context-menu-send-to-mobile-device-missing2 = Nie widzisz swojego urządzenia?
main-context-menu-send-to-mobile-sign-in-from-link = Zaloguj się, aby wysłać odnośnik
main-context-menu-send-to-mobile-sign-in-from-page = Zaloguj się, aby wysłać stronę
main-context-menu-send-to-mobile-enable-sync3 = Włącz synchronizację, aby wysyłać karty
main-context-menu-send-to-mobile-enable-sync-from-link = Włącz synchronizację, aby wysłać odnośnik
main-context-menu-send-to-mobile-enable-sync-from-page = Włącz synchronizację, aby wysłać stronę
main-context-menu-send-to-mobile-connect-phone3 = Połącz urządzenie, aby wysyłać karty
main-context-menu-send-to-mobile-connect-phone-from-link = Połącz urządzenie, aby wysłać odnośnik
main-context-menu-send-to-mobile-connect-phone-from-page = Połącz urządzenie, aby wysłać stronę
main-context-menu-use-saved-password =
    .label = Użyj zachowanego hasła
    .accesskey = U
main-context-menu-use-relay-mask =
    .label = Użyj maski e-mail { -relay-brand-short-name }
    .accesskey = m
main-context-menu-suggest-strong-password =
    .label = Zaproponuj silne hasło…
    .accesskey = s
main-context-menu-manage-passwords =
    .label = Zarządzaj hasłami
    .accesskey = Z
main-context-menu-add-engine =
    .label = Dodaj wyszukiwarkę
    .accesskey = D
main-context-menu-link-send-to-device =
    .label = Wyślij odnośnik na urządzenie
    .accesskey = n
main-context-menu-link-send-to-mobile =
    .label = Wyślij odnośnik na telefon
    .accesskey = n
main-context-menu-frame =
    .label = Ta ramka
    .accesskey = r
main-context-menu-frame-show-this =
    .label = Pokaż tylko tę ramkę
    .accesskey = P
main-context-menu-frame-open-tab =
    .label = Otwórz ramkę w nowej karcie
    .accesskey = k
main-context-menu-frame-open-window =
    .label = Otwórz ramkę w nowym oknie
    .accesskey = n
main-context-menu-frame-reload =
    .label = Odśwież ramkę
    .accesskey = O
main-context-menu-frame-add-bookmark =
    .label = Dodaj zakładkę dla ramki…
    .accesskey = D
main-context-menu-frame-save-as =
    .label = Zapisz ramkę jako…
    .accesskey = Z
main-context-menu-frame-print =
    .label = Drukuj ramkę…
    .accesskey = u
main-context-menu-frame-view-source =
    .label = Pokaż źródło ramki
    .accesskey = d
main-context-menu-frame-view-info =
    .label = Informacje o ramce
    .accesskey = I
main-context-menu-print-selection-2 =
    .label = Drukuj zaznaczenie…
    .accesskey = r
main-context-menu-view-selection-source =
    .label = Pokaż źródło zaznaczenia
    .accesskey = e
main-context-menu-take-screenshot =
    .label = Zrób zrzut ekranu
    .accesskey = n
main-context-menu-view-page-source =
    .label = Pokaż źródło strony
    .accesskey = d
main-context-menu-bidi-switch-text =
    .label = Zmień kierunek tekstu
    .accesskey = k
main-context-menu-bidi-switch-page =
    .label = Zmień kierunek strony
    .accesskey = Z
main-context-menu-inspect =
    .label = Zbadaj element
    .accesskey = b
main-context-menu-inspect-a11y-properties =
    .label = Zbadaj właściwości dostępności
main-context-menu-eme-learn-more =
    .label = Więcej o DRM…
    .accesskey = D
main-context-menu-open-link-in-container-tab =
    .label = Otwórz odnośnik w nowej karcie „{ $containerName }”
    .accesskey = k
main-context-menu-reveal-password =
    .label = Odsłoń hasło
    .accesskey = s
main-context-menu-new-feature-badge = Nowość
main-context-menu-pdfjs-copy-page =
    .label = Kopiuj stronę
main-context-menu-pdfjs-cut-page =
    .label = Wytnij stronę
main-context-menu-pdfjs-delete-page =
    .label = Usuń stronę
main-context-menu-pdfjs-save-page =
    .label = Zapisz zaznaczenie jako…

### en-US

## Back

## Forward

## Reload

## Stop

## Stop-Reload Button

## Account toolbar Button

## Save Page

## Simple menu items

## The access keys for "Copy Link" and "Copy Email Address"
## should be the same if possible; the two context menu items
## are mutually exclusive.

##

## Media (video/audio) controls
##
## The accesskey for "Play" and "Pause" are the
## same because the two context-menu items are
## mutually exclusive.

##

main-context-menu-media-play-speed-slow-2 =
    .label = 0.5×

main-context-menu-media-play-speed-normal-2 =
    .label = 1.0×

main-context-menu-media-play-speed-fast-2 =
    .label = 1.25×

main-context-menu-media-play-speed-faster-2 =
    .label = 1.5×

main-context-menu-media-play-speed-fastest-2 =
    .label = 2×

## The access keys for "Show Controls" and "Hide Controls" are the same
## because the two context-menu items are mutually exclusive.

##

## Displayed within the send tab submenu to prompt users to sign in, enable sync, pair a device, or troubleshoot device issues.

##
