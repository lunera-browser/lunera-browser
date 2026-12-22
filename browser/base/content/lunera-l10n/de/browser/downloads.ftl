# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

downloads-window =
    .title = Downloads
downloads-panel =
    .aria-label = Downloads
downloads-cmd-pause =
    .label = Anhalten
downloads-cmd-resume =
    .label = Fortsetzen
downloads-cmd-cancel =
    .tooltiptext = Abbrechen
downloads-cmd-cancel-panel =
    .aria-label = Abbrechen
downloads-cmd-show-menuitem-2 =
    .label = Im Ordner zeigen
downloads-cmd-use-system-default =
    .label = Im Standardprogramm öffnen
downloads-cmd-use-system-default-named =
    .label = Mit { $handler } öffnen
downloads-cmd-always-use-system-default =
    .label = Immer im Standardprogramm öffnen
downloads-cmd-always-use-system-default-named =
    .label = Immer mit { $handler } öffnen
downloads-cmd-always-open-similar-files =
    .label = Ähnliche Dateien immer öffnen
downloads-cmd-show-button-2 =
    .tooltiptext = Im Ordner zeigen
downloads-cmd-show-panel-2 =
    .aria-label = Im Ordner zeigen
downloads-cmd-show-description-2 =
    .value = Im Ordner zeigen
downloads-cmd-retry =
    .tooltiptext = Erneut versuchen
downloads-cmd-retry-panel =
    .aria-label = Erneut versuchen
downloads-cmd-go-to-download-page =
    .label = Download-Seite aufrufen
downloads-cmd-copy-download-link =
    .label = Download-Adresse kopieren
downloads-cmd-remove-from-history =
    .label = Aus Verlauf entfernen
downloads-cmd-clear-list =
    .label = Liste leeren
downloads-cmd-clear-downloads =
    .label = Downloads leeren
downloads-cmd-delete-file =
    .label = Löschen
downloads-cmd-unblock =
    .label = Download erlauben
downloads-cmd-remove-file =
    .tooltiptext = Datei entfernen
downloads-cmd-remove-file-panel =
    .aria-label = Datei entfernen
downloads-cmd-choose-unblock =
    .tooltiptext = Datei entfernen oder Download erlauben
downloads-cmd-choose-unblock-panel =
    .aria-label = Datei entfernen oder Download erlauben
downloads-cmd-choose-open =
    .tooltiptext = Datei öffnen oder entfernen
downloads-cmd-choose-open-panel =
    .aria-label = Datei öffnen oder entfernen
downloads-show-more-information =
    .value = Mehr anzeigen
downloads-open-file =
    .value = Datei öffnen
downloading-file-opens-in-hours-and-minutes-2 =
    .value = Wird in { $hours } h { $minutes } min geöffnet…
downloading-file-opens-in-minutes-2 =
    .value = Wird in { $minutes } min geöffnet…
downloading-file-opens-in-minutes-and-seconds-2 =
    .value = Wird in { $minutes } min { $seconds } s geöffnet…
downloading-file-opens-in-seconds-2 =
    .value = Wird in { $seconds } s geöffnet…
downloading-file-opens-in-some-time-2 =
    .value = Wird nach Abschluss geöffnet …
downloading-file-click-to-open =
    .value = Nach Abschluss öffnen
downloads-retry-download =
    .value = Download erneut versuchen
downloads-cancel-download =
    .value = Download abbrechen
downloads-history =
    .label = Alle Downloads anzeigen
downloads-details =
    .title = Download-Details
downloads-private-browsing-details =
    .title = Dateien bleiben auf Ihrem Gerät
downloads-private-browsing-message = Alle Personen, die dieses Gerät verwenden, können Downloads sehen, auch wenn Sie alle Inkognito-Fenster schließen.
downloads-private-browsing-delete-button =
    .label = Dateien automatisch löschen
    .accesskey = D
downloads-private-browsing-accept-button =
    .label = Verstanden
    .accesskey = V
downloads-files-not-downloaded =
    { $num ->
        [one] Datei nicht heruntergeladen.
       *[other] { $num } Dateien nicht heruntergeladen.
    }
downloads-blocked-from-url = Downloads von { $url } blockiert.
downloads-blocked-download-detailed-info = { $url } hat versucht, automatisch mehrere Dateien herunterzuladen. Möglicherweise ist die Website fehlerhaft oder versucht, unerwünschte Dateien auf Ihrem Gerät zu speichern.
downloads-clear-downloads-button =
    .label = Downloads leeren
    .tooltiptext = Entfernt abgeschlossene, abgebrochene und fehlgeschlagene Downloads
downloads-list-empty =
    .value = Keine Downloads.
downloads-panel-empty =
    .value = Keine Downloads in dieser Sitzung.
downloads-more-downloading = { $count } weitere Downloads laufen
downloads-error-alert-title = Download-Fehler
downloads-error-blocked-by = Der Download kann nicht gespeichert werden, da er durch { $extension } blockiert wird.
downloads-error-extension = Der Download kann nicht gespeichert werden, da er durch eine Erweiterung blockiert wird.
downloads-error-generic =
    Der Download kann nicht gespeichert werden, da ein unbekannter Fehler aufgetreten ist.
    
    Bitte versuchen Sie es erneut.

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
