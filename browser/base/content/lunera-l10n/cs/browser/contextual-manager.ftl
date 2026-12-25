# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

contextual-manager-filter-input =
    .placeholder = Hledat hesla
    .key = F
    .aria-label = Hledat hesla
contextual-manager-menu-more-options-button =
    .title = Další možnosti
contextual-manager-more-options-popup =
    .aria-label = Další možnosti
contextual-manager-passwords-title = Hesla
contextual-manager-passwords-command-create = Přidat heslo
contextual-manager-passwords-command-import-from-browser = Importovat z jiného prohlížeče…
contextual-manager-passwords-command-import = Importovat ze souboru…
contextual-manager-passwords-command-export = Exportovat hesla
contextual-manager-passwords-command-remove-all = Odstranit všechna hesla
contextual-manager-passwords-command-options = Možnosti
contextual-manager-passwords-command-help = Nápověda
contextual-manager-passwords-export-os-auth-dialog-message-win = Chcete-li exportovat hesla, zadejte své přihlašovací údaje do Windows. Pomáhá to chránit vaše účty.
contextual-manager-passwords-export-os-auth-dialog-message-macosx = exportovat uložená hesla
contextual-manager-passwords-reveal-password-os-auth-dialog-message-win = Chcete-li zobrazit heslo, zadejte své přihlašovací údaje do Windows. Pomáhá to chránit vaše účty.
contextual-manager-passwords-reveal-password-os-auth-dialog-message-macosx = zobrazit uložené heslo
contextual-manager-passwords-edit-password-os-auth-dialog-message-win = Chcete-li upravit heslo, zadejte své přihlašovací údaje do Windows. Pomáhá to chránit vaše účty.
contextual-manager-passwords-edit-password-os-auth-dialog-message-macosx = upravit uložené heslo
contextual-manager-passwords-copy-password-os-auth-dialog-message-win = Chcete-li zkopírovat heslo, zadejte své přihlašovací údaje do Windows. Pomáhá to chránit vaše účty.
contextual-manager-passwords-copy-password-os-auth-dialog-message-macosx = zkopírovat uložené heslo
contextual-manager-passwords-import-file-picker-title = Import hesel
contextual-manager-passwords-import-file-picker-import-button = Importovat
contextual-manager-passwords-import-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Dokument CSV
       *[other] Soubor CSV
    }
contextual-manager-passwords-import-file-picker-tsv-filter-title =
    { PLATFORM() ->
        [macos] Dokument TSV
       *[other] Soubor TSV
    }
contextual-manager-passwords-import-success-heading =
    .heading = Hesla importována
contextual-manager-passwords-import-success-message-2 = Nová: { $added }, aktualizovaná: { $modified }, duplicity: { $no_change }, chyby: { $error }
contextual-manager-passwords-import-detailed-report = Zobrazit podrobnou zprávu
contextual-manager-passwords-import-success-button = Hotovo
contextual-manager-passwords-import-error-heading-and-message =
    .heading = Hesla se nepodařilo importovat
    .message = Ověřte, že soubor obsahuje sloupce pro weby, uživatelská jména a hesla.
contextual-manager-passwords-import-error-button-try-again = Zkusit znovu
contextual-manager-passwords-import-error-button-cancel = Zrušit
contextual-manager-passwords-import-learn-more = Více o importu hesel
contextual-manager-passwords-export-success-heading =
    .heading = Hesla exportována
contextual-manager-passwords-export-success-button = Hotovo
contextual-manager-export-passwords-dialog-title = Exportovat hesla do souboru?
contextual-manager-export-passwords-dialog-message = Po exportu doporučujeme soubor smazat, aby vaše hesla neviděli další uživatelé tohoto zařízení.
contextual-manager-export-passwords-dialog-confirm-button = Pokračovat v exportu
contextual-manager-passwords-export-file-picker-title = Export hesel z aplikace { -brand-short-name }
contextual-manager-passwords-export-file-picker-default-filename = hesla
contextual-manager-passwords-export-file-picker-export-button = Exportovat
contextual-manager-passwords-export-file-picker-csv-filter-title =
    { PLATFORM() ->
        [macos] Dokument CSV
       *[other] Soubor CSV
    }
contextual-manager-passwords-remove-all-title =
    { $total ->
        [1] Odstranit heslo?
        [few] Odstranit všechna { $total } hesla?
       *[other] Odstranit všech { $total } hesel?
    }
contextual-manager-passwords-remove-all-confirm =
    { $total ->
        [1] Ano, odstranit heslo
       *[other] Ano, odstranit hesla
    }
contextual-manager-passwords-remove-all-confirm-button =
    { $total ->
        [1] Odstranit
       *[other] Odstranit vše
    }
contextual-manager-passwords-remove-all-message =
    { $total ->
        [1] Odstraní se heslo uložené v aplikaci { -brand-short-name } a všechna upozornění na úniky. Tuto akci nelze vrátit zpět.
       *[other] Odstraní se hesla uložená v aplikaci { -brand-short-name } a všechna upozornění na úniky. Tuto akci nelze vrátit zpět.
    }
contextual-manager-passwords-remove-all-message-sync =
    { $total ->
        [1] Heslo uložené v aplikaci { -brand-short-name } se odstraní na všech synchronizovaných zařízeních, stejně jako upozornění na úniky. Tuto akci nelze vrátit zpět.
       *[other] Všechna hesla uložená v aplikaci { -brand-short-name } se odstraní na všech synchronizovaných zařízeních, stejně jako upozornění na úniky. Tuto akci nelze vrátit zpět.
    }
contextual-manager-passwords-origin-label = Web
contextual-manager-passwords-username-label = Uživatelské jméno
    .data-after = Zkopírováno
contextual-manager-passwords-password-label = Heslo
    .data-after = Zkopírováno
contextual-manager-passwords-radiogroup-label =
    .aria-label = Filtrovat hesla
contextual-manager-passwords-add-password-success-heading =
    .heading = Heslo pro { $url } přidáno
contextual-manager-passwords-add-password-success-button = Zobrazit
contextual-manager-passwords-password-already-exists-error-heading =
    .heading = Heslo a uživatelské jméno pro { $url } už existují
contextual-manager-passwords-password-already-exists-error-button = Přejít na heslo
contextual-manager-passwords-update-password-success-heading =
    .heading = Heslo uloženo
contextual-manager-passwords-update-password-success-button = Hotovo
contextual-manager-passwords-update-username-success-heading-3 =
    .heading = Uživatelské jméno uloženo
contextual-manager-passwords-delete-password-success-heading =
    .heading =
        { $total ->
            [1] Heslo odstraněno
           *[other] Hesla odstraněna
        }
contextual-manager-passwords-delete-password-success-button = Hotovo
contextual-manager-passwords-radiobutton-all = Vše ({ $total })
contextual-manager-passwords-radiobutton-alerts = Upozornění ({ $total })
contextual-manager-passwords-remove-login-card-title = Odstranit heslo?
contextual-manager-passwords-remove-login-card-message = Tuto akci nelze vrátit zpět.
contextual-manager-passwords-remove-login-card-back-message = Zpět
contextual-manager-passwords-remove-login-card-remove-button = Odstranit
contextual-manager-passwords-remove-login-card-cancel-button = Zrušit
contextual-manager-passwords-alert-card =
    .aria-label = Upozornění k heslům
contextual-manager-passwords-alert-back-button =
    .label = Zpět
contextual-manager-passwords-alert-list =
    .aria-label = Seznam upozornění
contextual-manager-passwords-breached-origin-heading-and-message =
    .heading = Doporučujeme změnit heslo
    .message = Hesla z tohoto webu byla nahlášena jako ukradená nebo uniklá. Změňte si heslo a ochraňte svůj účet.
contextual-manager-passwords-breached-origin-link-message = Jak { -brand-product-name } ví o únicích dat?
contextual-manager-passwords-change-password-button = Změnit heslo
contextual-manager-passwords-vulnerable-password-heading-and-message =
    .heading = Doporučujeme změnit heslo
    .message = Toto heslo lze snadno uhodnout. Změňte ho a ochraňte svůj účet.
contextual-manager-passwords-vulnerable-password-link-message = Jak { -brand-product-name } ví o slabých heslech?
contextual-manager-passwords-no-username-heading-and-message =
    .heading = Přidejte uživatelské jméno
    .message = S ním se přihlásíte rychleji.
contextual-manager-passwords-add-username-button = Přidat uživatelské jméno
contextual-manager-passwords-create-label =
    .label = Přidat heslo
contextual-manager-passwords-update-label =
    .label = Aktualizovat heslo
contextual-manager-passwords-remove-label =
    .title = Odstranit heslo
contextual-manager-passwords-origin-tooltip = Zadejte přesnou adresu, na které se k tomuto webu přihlašujete.
contextual-manager-passwords-username-tooltip = Zadejte uživatelské jméno, e-mailovou adresu nebo číslo účtu, kterým se přihlašujete.
contextual-manager-passwords-password-tooltip-2 = Zadejte heslo pro přihlášení k tomuto účtu.
contextual-manager-passwords-list-label =
    .aria-label = Hesla
contextual-manager-website-icon =
    .alt = Ikona webu
contextual-manager-copy-icon =
    .alt = Kopírovat
contextual-manager-check-icon-username =
    .alt = Zkopírováno
contextual-manager-check-icon-password =
    .alt = Zkopírováno
contextual-manager-alert-icon =
    .alt = Varování
contextual-manager-origin-login-line =
    .aria-label = Navštívit { $url }
    .title = Navštívit { $url }
contextual-manager-origin-login-line-with-alert =
    .aria-label = Navštívit { $url } (varování)
    .title = Navštívit { $url } (varování)
contextual-manager-username-login-line =
    .aria-label = Kopírovat uživatelské jméno { $username }
    .title = Kopírovat uživatelské jméno { $username }
contextual-manager-username-login-line-with-alert =
    .aria-label = Kopírovat uživatelské jméno { $username } (varování)
    .title = Kopírovat uživatelské jméno { $username } (varování)
contextual-manager-password-login-line =
    .aria-label = Kopírovat heslo
    .title = Kopírovat heslo
contextual-manager-password-login-line-with-alert =
    .aria-label = Kopírovat heslo (varování)
    .title = Kopírovat heslo (varování)
contextual-manager-edit-login-button = Upravit
    .tooltiptext = Upravit heslo
contextual-manager-view-alert-heading-2 =
    .heading =
        { $count ->
            [1] Zobrazit upozornění
           *[other] Zobrazit upozornění
        }
contextual-manager-view-alert-button-2 =
    .tooltiptext =
        { $count ->
            [1] Zkontrolovat upozornění
           *[other] Zkontrolovat upozornění
        }
contextual-manager-show-password-button =
    .aria-label = Zobrazit heslo
    .title = Zobrazit heslo
contextual-manager-hide-password-button =
    .aria-label = Skrýt heslo
    .title = Skrýt heslo
contextual-manager-passwords-no-passwords-found-header =
    .heading = Žádná hesla nenalezena
contextual-manager-passwords-no-passwords-found-message-2 = Zkuste hledat jiný výraz.
contextual-manager-passwords-no-passwords-header-2 = Uložte si hesla na bezpečné místo
contextual-manager-passwords-no-passwords-message = Všechna hesla jsou šifrovaná. Sledujeme úniky dat a upozorníme vás, pokud se vás týkají.
contextual-manager-passwords-no-passwords-get-started-message = Začněte jejich přidáním sem.
contextual-manager-passwords-add-manually = Přidat ručně
contextual-manager-passwords-discard-changes-heading-and-message =
    .heading = Zavřít bez uložení?
    .message = Vaše změny se neuloží.
contextual-manager-passwords-discard-changes-close-button = Zavřít
contextual-manager-passwords-discard-changes-go-back-button = Zpět
contextual-manager-passwords-remove-all-passwords-checkbox =
    { $total ->
        [1] Ano, odstranit heslo
       *[other] Ano, odstranit hesla
    }
contextual-manager-primary-password-reauth-header = Pro zobrazení uložených hesel zadejte hlavní heslo.
contextual-manager-primary-password-reauth-button = Zadat hlavní heslo
contextual-manager-primary-password-learn-more-link = Zjistit více

### en-US

## Passwords

contextual-manager-passwords-os-auth-dialog-caption = { -brand-full-name }

## Login Form

## Password Card

## When the user has no saved passwords, we display the following messages to inform the user they can save
## their passwords safely and securely in Firefox:

## When the user cancels a login that's currently being edited, we display a message to confirm whether
## or not the user wants to discard their current edits to the login.
