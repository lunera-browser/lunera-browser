# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logins-page-title-name = Hesla
about-logins-login-filter2 =
    .placeholder = Hledat hesla
    .key = F
create-login-button =
    .title = Přidat heslo
fxaccounts-sign-in-text = Mějte svá hesla i na ostatních zařízeních
fxaccounts-sign-in-sync-button = Přihlásit se k synchronizaci
fxaccounts-avatar-button =
    .title = Správa účtu
menu =
    .title = Otevřít nabídku
about-logins-menu-menuitem-import-from-another-browser = Importovat z jiného prohlížeče…
about-logins-menu-menuitem-import-from-a-file = Importovat ze souboru…
about-logins-menu-menuitem-export-logins2 = Exportovat hesla…
about-logins-menu-menuitem-remove-all-logins2 = Odstranit všechna hesla…
menu-menuitem-preferences =
    { PLATFORM() ->
        [windows] Možnosti
       *[other] Předvolby
    }
about-logins-menu-menuitem-help = Nápověda
login-list =
    .aria-label = Přihlašovací údaje odpovídající hledání
login-list-count2 =
    { $count ->
        [one] { $count } heslo
        [few] { $count } hesla
       *[other] { $count } hesel
    }
login-list-filtered-count2 =
    { $total ->
        [one] { $count } z { $total } hesla
       *[other] { $count } z { $total } hesel
    }
login-list-sort-label-text = Řadit podle:
login-list-name-option = Názvu (A-Z)
login-list-name-reverse-option = Názvu (Z-A)
login-list-username-option = Uživatelského jména (A-Z)
login-list-username-reverse-option = Uživatelského jména (Z-A)
about-logins-login-list-alerts-option = Upozornění
login-list-last-changed-option = Poslední úpravy
login-list-last-used-option = Posledního použití
login-list-intro-title2 = Žádná uložená hesla
login-list-intro-description = Hesla uložená v aplikaci { -brand-product-name } se zobrazí zde.
about-logins-login-list-empty-search-title2 = Žádná hesla nenalezena
about-logins-login-list-empty-search-description = Vašemu hledání neodpovídají žádné výsledky.
login-list-item-title-new-login2 = Přidat heslo
login-list-item-subtitle-missing-username = (žádné uživatelské jméno)
about-logins-list-item-breach-icon =
    .title = Web s únikem dat
about-logins-list-item-vulnerable-password-icon =
    .title = Zranitelné heslo
about-logins-list-section-breach = Weby s únikem dat
about-logins-list-section-vulnerable = Zranitelná hesla
about-logins-list-section-nothing = Bez upozornění
about-logins-list-section-today = Dnes
about-logins-list-section-yesterday = Včera
about-logins-list-section-week = Posledních 7 dní
about-logins-login-intro-heading-message = Uložte si hesla na bezpečné místo
login-intro-description2 = Všechna hesla uložená v aplikaci { -brand-product-name } jsou šifrovaná. Navíc sledujeme úniky dat a upozorníme vás, pokud se vás týkají. <a data-l10n-name="breach-alert-link">Zjistit více</a>
login-intro-instructions-fxa2 = Vytvořte si účet nebo se k němu přihlaste na zařízení, kde máte přihlašovací údaje uložené.
login-intro-instructions-fxa-settings = Přejděte do Nastavení > Synchronizace > Zapnout synchronizaci… Zaškrtněte políčko Přihlašovací údaje.
login-intro-instructions-fxa-passwords-help = Další pomoc najdete v <a data-l10n-name="passwords-help-link">nápovědě k heslům</a>.
about-logins-intro-import3 = Heslo přidáte tlačítkem plus výše. Můžete také <a data-l10n-name="import-browser-link">importovat hesla z jiného prohlížeče</a> nebo <a data-l10n-name="import-file-link">ze souboru</a>.
about-logins-login-item-new-login-title = Přidat heslo
login-item-edit-button = Upravit
about-logins-login-item-remove-button = Odstranit
login-item-origin-label = Adresa webu
about-logins-origin-tooltip2 = Zadejte celou adresu a ověřte, že přesně odpovídá té, kde se přihlašujete.
about-logins-edit-password-tooltip = Ujistěte se, že ukládáte své aktuální heslo k tomuto webu. Změnou hesla zde se heslo na { $webTitle } nezmění.
about-logins-add-password-tooltip = Ujistěte se, že ukládáte své aktuální heslo k tomuto webu.
login-item-username-label = Uživatelské jméno
about-logins-login-item-username =
    .placeholder = (žádné uživatelské jméno)
login-item-copy-username-button-text = Kopírovat
login-item-copied-username-button-text = Zkopírováno
login-item-password-label = Heslo
login-item-password-reveal-checkbox =
    .aria-label = Zobrazit heslo
login-item-password-conceal-checkbox =
    .aria-label = Skrýt heslo
login-item-copy-password-button-text = Kopírovat
login-item-copied-password-button-text = Zkopírováno
about-logins-login-item-save-changes-button = Uložit
login-item-save-new-button = Uložit
login-item-cancel-button = Zrušit
login-item-timeline-action-created = Vytvořeno
login-item-timeline-action-updated = Aktualizováno
login-item-timeline-action-used = Použito
about-logins-os-auth-dialog-message =
    { PLATFORM() ->
        [macos] změnit nastavení hesel
       *[other] { -brand-short-name } se pokouší změnit nastavení hesel. Povolte to přihlášením do zařízení.
    }
about-logins-edit-login-os-auth-dialog-message2-win = Chcete-li upravit heslo, zadejte své přihlašovací údaje do Windows. Pomáhá to chránit vaše účty.
about-logins-edit-login-os-auth-dialog-message2-macosx = upravit uložené heslo
about-logins-reveal-password-os-auth-dialog-message-win = Chcete-li zobrazit heslo, zadejte své přihlašovací údaje do Windows. Pomáhá to chránit vaše účty.
about-logins-reveal-password-os-auth-dialog-message-macosx = zobrazit uložené heslo
about-logins-copy-password-os-auth-dialog-message-win = Chcete-li zkopírovat heslo, zadejte své přihlašovací údaje do Windows. Pomáhá to chránit vaše účty.
about-logins-copy-password-os-auth-dialog-message-macosx = zkopírovat uložené heslo
about-logins-export-password-os-auth-dialog-message2-win = Chcete-li exportovat hesla, zadejte své přihlašovací údaje do Windows. Pomáhá to chránit vaše účty.
about-logins-export-password-os-auth-dialog-message2-macosx = exportovat uložená hesla
about-logins-primary-password-notification-message = Pro zobrazení uložených přihlašovacích údajů a hesel zadejte hlavní heslo
master-password-reload-button =
    .label = Přihlásit se
    .accesskey = P
confirmation-dialog-cancel-button = Zrušit
confirmation-dialog-dismiss-button =
    .title = Zrušit
about-logins-confirm-delete-dialog-title = Odstranit heslo?
about-logins-confirm-delete-dialog-message = Tuto akci nelze vrátit zpět.
about-logins-confirm-remove-dialog-confirm-button = Odstranit
about-logins-confirm-remove-all-dialog-confirm-button-label =
    { $count ->
        [1] Odstranit
       *[other] Odstranit vše
    }
about-logins-confirm-remove-all-dialog-checkbox-label2 =
    { $count ->
        [1] Ano, odstranit heslo
       *[other] Ano, odstranit hesla
    }
about-logins-confirm-remove-all-dialog-title2 =
    { $count ->
        [one] Odstranit { $count } heslo?
        [few] Odstranit všechna { $count } hesla?
       *[other] Odstranit všech { $count } hesel?
    }
about-logins-confirm-remove-all-dialog-message2 =
    { $count ->
        [1] Odstraní se heslo uložené v aplikaci { -brand-short-name } a všechna upozornění na úniky. Tuto akci nelze vrátit zpět.
       *[other] Odstraní se hesla uložená v aplikaci { -brand-short-name } a všechna upozornění na úniky. Tuto akci nelze vrátit zpět.
    }
about-logins-confirm-remove-all-sync-dialog-title2 =
    { $count ->
        [one] Odstranit { $count } heslo ze všech zařízení?
        [few] Odstranit všechna { $count } hesla ze všech zařízení?
       *[other] Odstranit všech { $count } hesel ze všech zařízení?
    }
about-logins-confirm-remove-all-sync-dialog-message3 =
    { $count ->
        [1] Heslo uložené v aplikaci { -brand-short-name } se odstraní na všech synchronizovaných zařízeních. Odstraní se také všechna zde zobrazená upozornění na úniky. Tuto akci nelze vrátit zpět.
       *[other] Všechna hesla uložená v aplikaci { -brand-short-name } se odstraní na všech synchronizovaných zařízeních. Odstraní se také všechna zde zobrazená upozornění na úniky. Tuto akci nelze vrátit zpět.
    }
about-logins-confirm-export-dialog-title2 = Poznámka k exportu hesel
about-logins-confirm-export-dialog-message2 =
    Při exportu se hesla uloží do souboru v čitelné podobě.
    Až soubor nebudete potřebovat, doporučujeme ho smazat, aby vaše hesla neviděli ostatní uživatelé tohoto zařízení.
about-logins-confirm-export-dialog-confirm-button2 = Pokračovat v exportu
about-logins-alert-import-message = Zobrazit podrobný souhrn importu
confirm-discard-changes-dialog-title = Zahodit neuložené změny?
confirm-discard-changes-dialog-message = Všechny neuložené změny budou ztraceny.
confirm-discard-changes-dialog-confirm-button = Zahodit
about-logins-breach-alert-title = Únik dat z webu
breach-alert-text = Od poslední aktualizace vašich přihlašovacích údajů z tohoto webu unikla nebo byla ukradena hesla. Změňte si heslo a ochraňte svůj účet.
about-logins-breach-alert-date = K tomuto úniku došlo { DATETIME($date, day: "numeric", month: "long", year: "numeric") }
about-logins-breach-alert-link = Přejít na { $hostname }
about-logins-vulnerable-alert-title = Zranitelné heslo
about-logins-vulnerable-alert-text2 = Toto heslo bylo použito u jiného účtu, který byl pravděpodobně součástí úniku dat. Opakované používání stejných údajů ohrožuje všechny vaše účty. Změňte toto heslo.
about-logins-vulnerable-alert-link = Přejít na { $hostname }
about-logins-vulnerable-alert-learn-more-link = Zjistit více
about-logins-error-message-duplicate-login-with-link = Záznam pro { $loginTitle } s tímto uživatelským jménem už existuje. <a data-l10n-name="duplicate-link">Přejít na existující záznam?</a>
about-logins-error-message-default = Při ukládání hesla nastala chyba.
about-logins-export-file-picker-title2 = Export hesel z aplikace { -brand-short-name }
about-logins-export-file-picker-default-filename2 = hesla.csv
about-logins-export-file-picker-export-button = Exportovat
about-logins-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Dokument CSV
       *[other] Soubor CSV
    }
about-logins-import-file-picker-title2 = Import hesel do aplikace { -brand-short-name }
about-logins-import-file-picker-import-button = Importovat
about-logins-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Dokument CSV
       *[other] Soubor CSV
    }
about-logins-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] Dokument TSV
       *[other] Soubor TSV
    }
about-logins-import-dialog-title = Import dokončen
about-logins-import-dialog-items-added2 =
    { $count ->
       *[other] <span>Přidaná nová hesla:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-modified2 =
    { $count ->
       *[other] <span>Aktualizované záznamy:</span> <span data-l10n-name="count">{ $count }</span>
    }
about-logins-import-dialog-items-no-change2 =
    { $count ->
       *[other] <span>Nalezené duplicitní záznamy:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(neimportováno)</span>
    }
about-logins-import-dialog-items-error =
    { $count ->
       *[other] <span>Chyby:</span> <span data-l10n-name="count">{ $count }</span> <span data-l10n-name="meta">(neimportováno)</span>
    }
about-logins-import-dialog-done = Hotovo
about-logins-import-dialog-error-title = Chyba importu
about-logins-import-dialog-error-conflicting-values-title = Několik protichůdných hodnot u jednoho přihlášení
about-logins-import-dialog-error-conflicting-values-description = Například více uživatelských jmen, hesel, adres URL apod. u jednoho přihlášení.
about-logins-import-dialog-error-file-format-title = Problém s formátem souboru
about-logins-import-dialog-error-file-format-description = Nesprávná nebo chybějící záhlaví sloupců. Ověřte, že soubor obsahuje sloupce pro uživatelské jméno, heslo a URL.
about-logins-import-dialog-error-file-permission-title = Soubor nelze přečíst
about-logins-import-dialog-error-file-permission-description = { -brand-short-name } nemá oprávnění číst tento soubor. Zkuste změnit oprávnění k souboru.
about-logins-import-dialog-error-unable-to-read-title = Soubor nelze zpracovat
about-logins-import-dialog-error-unable-to-read-description = Ověřte, že jste vybrali soubor CSV nebo TSV.
about-logins-import-dialog-error-no-logins-imported = Žádné přihlašovací údaje nebyly importovány
about-logins-import-dialog-error-learn-more = Zjistit více
about-logins-import-dialog-error-try-import-again = Zkusit import znovu…
about-logins-import-dialog-error-cancel = Zrušit
about-logins-import-report-title = Souhrn importu
about-logins-import-report-description2 = Hesla importovaná do aplikace { -brand-short-name }.
about-logins-import-report-row-index = Řádek { $number }
about-logins-import-report-row-description-no-change2 = Duplicita: přesná shoda s existujícím záznamem
about-logins-import-report-row-description-modified2 = Existující záznam aktualizován
about-logins-import-report-row-description-added2 = Přidáno nové heslo
about-logins-import-report-row-description-error = Chyba: chybějící pole
about-logins-import-report-row-description-error-multiple-values = Chyba: více hodnot pro { $field }
about-logins-import-report-row-description-error-missing-field = Chyba: chybí { $field }
about-logins-import-report-added2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Přidaná nová hesla</div>
    }
about-logins-import-report-modified2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Aktualizované záznamy</div>
    }
about-logins-import-report-no-change2 =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Duplicitní záznamy</div> <div data-l10n-name="not-imported">(neimportováno)</div>
    }
about-logins-import-report-error =
    { $count ->
       *[other] <div data-l10n-name="count">{ $count }</div> <div data-l10n-name="details">Chyby</div> <div data-l10n-name="not-imported">(neimportováno)</div>
    }
about-logins-import-report-page-title = Zpráva o importu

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
