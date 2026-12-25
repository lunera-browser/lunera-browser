# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

downloads-window =
    .title = Stahování
downloads-panel =
    .aria-label = Stahování
downloads-cmd-pause =
    .label = Pozastavit
downloads-cmd-resume =
    .label = Pokračovat
downloads-cmd-cancel =
    .tooltiptext = Zrušit
downloads-cmd-cancel-panel =
    .aria-label = Zrušit
downloads-cmd-show-menuitem-2 =
    .label = Zobrazit ve složce
downloads-cmd-use-system-default =
    .label = Otevřít v systémovém prohlížeči
downloads-cmd-use-system-default-named =
    .label = Otevřít v { $handler }
downloads-cmd-always-use-system-default =
    .label = Vždy otevírat v systémovém prohlížeči
downloads-cmd-always-use-system-default-named =
    .label = Vždy otevírat v { $handler }
downloads-cmd-always-open-similar-files =
    .label = Vždy otevírat podobné soubory
downloads-cmd-show-button-2 =
    .tooltiptext = Zobrazit ve složce
downloads-cmd-show-panel-2 =
    .aria-label = Zobrazit ve složce
downloads-cmd-show-description-2 =
    .value = Zobrazit ve složce
downloads-cmd-retry =
    .tooltiptext = Zkusit znovu
downloads-cmd-retry-panel =
    .aria-label = Zkusit znovu
downloads-cmd-go-to-download-page =
    .label = Přejít na stránku stahování
downloads-cmd-copy-download-link =
    .label = Kopírovat odkaz stahování
downloads-cmd-remove-from-history =
    .label = Odebrat z historie
downloads-cmd-clear-list =
    .label = Vymazat seznam
downloads-cmd-clear-downloads =
    .label = Vymazat stahování
downloads-cmd-delete-file =
    .label = Smazat
downloads-cmd-unblock =
    .label = Povolit stažení
downloads-cmd-remove-file =
    .tooltiptext = Odstranit soubor
downloads-cmd-remove-file-panel =
    .aria-label = Odstranit soubor
downloads-cmd-choose-unblock =
    .tooltiptext = Odstranit soubor nebo povolit stažení
downloads-cmd-choose-unblock-panel =
    .aria-label = Odstranit soubor nebo povolit stažení
downloads-cmd-choose-open =
    .tooltiptext = Otevřít nebo odstranit soubor
downloads-cmd-choose-open-panel =
    .aria-label = Otevřít nebo odstranit soubor
downloads-show-more-information =
    .value = Zobrazit více informací
downloads-open-file =
    .value = Otevřít soubor
downloading-file-opens-in-hours-and-minutes-2 =
    .value = Otevře se za { $hours } h { $minutes } min…
downloading-file-opens-in-minutes-2 =
    .value = Otevře se za { $minutes } min…
downloading-file-opens-in-minutes-and-seconds-2 =
    .value = Otevře se za { $minutes } min { $seconds } s…
downloading-file-opens-in-seconds-2 =
    .value = Otevře se za { $seconds } s…
downloading-file-opens-in-some-time-2 =
    .value = Otevře se po dokončení…
downloading-file-click-to-open =
    .value = Otevřít po dokončení
downloads-retry-download =
    .value = Zkusit stáhnout znovu
downloads-cancel-download =
    .value = Zrušit stahování
downloads-history =
    .label = Zobrazit všechna stahování
downloads-details =
    .title = Podrobnosti stahování
downloads-private-browsing-details =
    .title = Soubory zůstávají ve vašem zařízení
downloads-private-browsing-message = Kdokoli, kdo používá toto zařízení, může stažené soubory vidět, i když zavřete všechna anonymní okna.
downloads-private-browsing-delete-button =
    .label = Mazat soubory automaticky
    .accesskey = M
downloads-private-browsing-accept-button =
    .label = Rozumím
    .accesskey = R
downloads-files-not-downloaded =
    { $num ->
        [one] Soubor nebyl stažen.
        [few] { $num } soubory nebyly staženy.
       *[other] { $num } souborů nebylo staženo.
    }
downloads-blocked-from-url = Stahování ze serveru { $url } bylo zablokováno.
downloads-blocked-download-detailed-info = Server { $url } se pokusil automaticky stáhnout více souborů. Stránka může být rozbitá nebo se snaží uložit do vašeho zařízení nevyžádané soubory.
downloads-clear-downloads-button =
    .label = Vymazat stahování
    .tooltiptext = Vymaže dokončená, zrušená a neúspěšná stahování
downloads-list-empty =
    .value = Žádná stahování.
downloads-panel-empty =
    .value = V této relaci nejsou žádná stahování.
downloads-more-downloading = Stahují se další soubory: { $count }
downloads-error-alert-title = Chyba stahování
downloads-error-blocked-by = Stahovaný soubor nelze uložit, protože jej blokuje rozšíření { $extension }.
downloads-error-extension = Stahovaný soubor nelze uložit, protože jej blokuje rozšíření.
downloads-error-generic =
    Stahovaný soubor nelze uložit kvůli neznámé chybě.
    
    Zkuste to prosím znovu.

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
