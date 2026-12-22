# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

downloads-window =
    .title = Downloads
downloads-panel =
    .aria-label = Downloads
downloads-cmd-pause =
    .label = Pauzeren
downloads-cmd-resume =
    .label = Hervatten
downloads-cmd-cancel =
    .tooltiptext = Annuleren
downloads-cmd-cancel-panel =
    .aria-label = Annuleren
downloads-cmd-show-menuitem-2 =
    .label = In map tonen
downloads-cmd-use-system-default =
    .label = Openen in systeemviewer
downloads-cmd-use-system-default-named =
    .label = Openen in { $handler }
downloads-cmd-always-use-system-default =
    .label = Altijd openen in systeemviewer
downloads-cmd-always-use-system-default-named =
    .label = Altijd openen in { $handler }
downloads-cmd-always-open-similar-files =
    .label = Soortgelijke bestanden altijd openen
downloads-cmd-show-button-2 =
    .tooltiptext = In map tonen
downloads-cmd-show-panel-2 =
    .aria-label = In map tonen
downloads-cmd-show-description-2 =
    .value = In map tonen
downloads-cmd-retry =
    .tooltiptext = Opnieuw proberen
downloads-cmd-retry-panel =
    .aria-label = Opnieuw proberen
downloads-cmd-go-to-download-page =
    .label = Naar downloadpagina
downloads-cmd-copy-download-link =
    .label = Downloadkoppeling kopiëren
downloads-cmd-remove-from-history =
    .label = Verwijderen uit geschiedenis
downloads-cmd-clear-list =
    .label = Lijst wissen
downloads-cmd-clear-downloads =
    .label = Downloads wissen
downloads-cmd-delete-file =
    .label = Verwijderen
downloads-cmd-unblock =
    .label = Download toestaan
downloads-cmd-remove-file =
    .tooltiptext = Bestand verwijderen
downloads-cmd-remove-file-panel =
    .aria-label = Bestand verwijderen
downloads-cmd-choose-unblock =
    .tooltiptext = Bestand verwijderen of download toestaan
downloads-cmd-choose-unblock-panel =
    .aria-label = Bestand verwijderen of download toestaan
downloads-cmd-choose-open =
    .tooltiptext = Bestand openen of verwijderen
downloads-cmd-choose-open-panel =
    .aria-label = Bestand openen of verwijderen
downloads-show-more-information =
    .value = Meer informatie tonen
downloads-open-file =
    .value = Bestand openen
downloading-file-opens-in-hours-and-minutes-2 =
    .value = Openen over { $hours }u { $minutes }m…
downloading-file-opens-in-minutes-2 =
    .value = Openen over { $minutes }m…
downloading-file-opens-in-minutes-and-seconds-2 =
    .value = Openen over { $minutes }m { $seconds }s…
downloading-file-opens-in-seconds-2 =
    .value = Openen over { $seconds }s…
downloading-file-opens-in-some-time-2 =
    .value = Wordt geopend na voltooiing…
downloading-file-click-to-open =
    .value = Openen na voltooiing
downloads-retry-download =
    .value = Download opnieuw proberen
downloads-cancel-download =
    .value = Download annuleren
downloads-history =
    .label = Alle downloads tonen
downloads-details =
    .title = Downloaddetails
downloads-private-browsing-details =
    .title = Bestanden blijven op uw apparaat
downloads-private-browsing-message = Iedereen die dit apparaat gebruikt, kan downloads zien, ook nadat u alle incognitovensters hebt gesloten.
downloads-private-browsing-delete-button =
    .label = Bestanden automatisch verwijderen
    .accesskey = v
downloads-private-browsing-accept-button =
    .label = Begrepen
    .accesskey = B
downloads-files-not-downloaded =
    { $num ->
        [one] Bestand niet gedownload.
       *[other] { $num } bestanden niet gedownload.
    }
downloads-blocked-from-url = Downloads van { $url } geblokkeerd.
downloads-blocked-download-detailed-info = { $url } probeerde automatisch meerdere bestanden te downloaden. De website kan defect zijn of proberen spambestanden op uw apparaat op te slaan.
downloads-clear-downloads-button =
    .label = Downloads wissen
    .tooltiptext = Wist voltooide, geannuleerde en mislukte downloads
downloads-list-empty =
    .value = Geen downloads.
downloads-panel-empty =
    .value = Geen downloads in deze sessie.
downloads-more-downloading = Nog { $count } downloads bezig
downloads-error-alert-title = Downloadfout
downloads-error-blocked-by = De download kan niet worden opgeslagen, omdat deze door { $extension } wordt geblokkeerd.
downloads-error-extension = De download kan niet worden opgeslagen, omdat deze door een extensie wordt geblokkeerd.
downloads-error-generic =
    De download kan niet worden opgeslagen, omdat er een onbekende fout is opgetreden.
    
    Probeer het opnieuw.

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
