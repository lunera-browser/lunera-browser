# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

downloads-window =
    .title = Pobrane
downloads-panel =
    .aria-label = Pobrane
downloads-cmd-pause =
    .label = Wstrzymaj
downloads-cmd-resume =
    .label = Wznów
downloads-cmd-cancel =
    .tooltiptext = Anuluj
downloads-cmd-cancel-panel =
    .aria-label = Anuluj
downloads-cmd-show-menuitem-2 =
    .label = Pokaż w folderze
downloads-cmd-use-system-default =
    .label = Otwórz w programie systemowym
downloads-cmd-use-system-default-named =
    .label = Otwórz w { $handler }
downloads-cmd-always-use-system-default =
    .label = Zawsze otwieraj w programie systemowym
downloads-cmd-always-use-system-default-named =
    .label = Zawsze otwieraj w { $handler }
downloads-cmd-always-open-similar-files =
    .label = Zawsze otwieraj podobne pliki
downloads-cmd-show-button-2 =
    .tooltiptext = Pokaż w folderze
downloads-cmd-show-panel-2 =
    .aria-label = Pokaż w folderze
downloads-cmd-show-description-2 =
    .value = Pokaż w folderze
downloads-cmd-retry =
    .tooltiptext = Spróbuj ponownie
downloads-cmd-retry-panel =
    .aria-label = Spróbuj ponownie
downloads-cmd-go-to-download-page =
    .label = Przejdź do strony pobierania
downloads-cmd-copy-download-link =
    .label = Kopiuj odnośnik pobierania
downloads-cmd-remove-from-history =
    .label = Usuń z historii
downloads-cmd-clear-list =
    .label = Wyczyść listę
downloads-cmd-clear-downloads =
    .label = Wyczyść pobrane
downloads-cmd-delete-file =
    .label = Usuń
downloads-cmd-unblock =
    .label = Zezwól na pobranie
downloads-cmd-remove-file =
    .tooltiptext = Usuń plik
downloads-cmd-remove-file-panel =
    .aria-label = Usuń plik
downloads-cmd-choose-unblock =
    .tooltiptext = Usuń plik lub zezwól na pobranie
downloads-cmd-choose-unblock-panel =
    .aria-label = Usuń plik lub zezwól na pobranie
downloads-cmd-choose-open =
    .tooltiptext = Otwórz lub usuń plik
downloads-cmd-choose-open-panel =
    .aria-label = Otwórz lub usuń plik
downloads-show-more-information =
    .value = Pokaż więcej informacji
downloads-open-file =
    .value = Otwórz plik
downloading-file-opens-in-hours-and-minutes-2 =
    .value = Otwarcie za { $hours } godz. { $minutes } min…
downloading-file-opens-in-minutes-2 =
    .value = Otwarcie za { $minutes } min…
downloading-file-opens-in-minutes-and-seconds-2 =
    .value = Otwarcie za { $minutes } min { $seconds } s…
downloading-file-opens-in-seconds-2 =
    .value = Otwarcie za { $seconds } s…
downloading-file-opens-in-some-time-2 =
    .value = Otworzy się po ukończeniu…
downloading-file-click-to-open =
    .value = Otwórz po ukończeniu
downloads-retry-download =
    .value = Ponów pobieranie
downloads-cancel-download =
    .value = Anuluj pobieranie
downloads-history =
    .label = Pokaż wszystkie pobrane
downloads-details =
    .title = Szczegóły pobierania
downloads-private-browsing-details =
    .title = Pliki zostają na urządzeniu
downloads-private-browsing-message = Każdy, kto używa tego urządzenia, może zobaczyć pobrane pliki, nawet po zamknięciu wszystkich okien incognito.
downloads-private-browsing-delete-button =
    .label = Usuwaj pliki automatycznie
    .accesskey = U
downloads-private-browsing-accept-button =
    .label = Rozumiem
    .accesskey = R
downloads-files-not-downloaded =
    { $num ->
        [one] Nie pobrano pliku.
        [few] Nie pobrano { $num } plików.
       *[many] Nie pobrano { $num } plików.
    }
downloads-blocked-from-url = Zablokowano pobieranie z { $url }.
downloads-blocked-download-detailed-info = { $url } próbuje automatycznie pobrać wiele plików. Witryna może być uszkodzona albo próbować zapisać na urządzeniu niechciane pliki.
downloads-clear-downloads-button =
    .label = Wyczyść pobrane
    .tooltiptext = Usuwa ukończone, anulowane i nieudane pobierania
downloads-list-empty =
    .value = Brak pobranych plików.
downloads-panel-empty =
    .value = Brak pobranych plików w tej sesji.
downloads-more-downloading = Trwa pobieranie kolejnych plików: { $count }
downloads-error-alert-title = Błąd pobierania
downloads-error-blocked-by = Nie można zapisać pobieranego pliku, ponieważ blokuje go rozszerzenie { $extension }.
downloads-error-extension = Nie można zapisać pobieranego pliku, ponieważ blokuje go rozszerzenie.
downloads-error-generic =
    Nie można zapisać pobieranego pliku, ponieważ wystąpił nieznany błąd.
    
    Proszę spróbować ponownie.

### en-US

## The title and aria-label attributes are used by screen readers to describe
## the Downloads Panel.

##

# The style attribute has the width of the Downloads Panel expressed using
# a CSS unit. The longest labels that should fit are usually those of
# in-progress and blocked downloads.
downloads-panel-items =
  .style = width: 35em

## Displayed in the downloads context menu for files that can be opened.
## Variables:
##   $handler (String) - The name of the mime type's default file handler.
##   Example: "Notepad", "Acrobat Reader DC", "7-Zip File Manager"

##

## Displayed when the user clicked on a download in process. Indicates that the
## downloading file will be opened after certain amount of time using an app
## available in the system.
## Variables:
##   $hours (number) - Amount of hours left till the file opens.
##   $seconds (number) - Amount of seconds left till the file opens.
##   $minutes (number) - Amount of minutes till the file opens.

##

## These strings are displayed in the private browsing view of the downloads panel

## Displayed when a site attempts to automatically download many files.
## Variables:
##   $num (number) - Number of blocked downloads.
##   $url (string) - The url of the suspicious site, stripped of http, https and www prefix.

##

## Download errors
