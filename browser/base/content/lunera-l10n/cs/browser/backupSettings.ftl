# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

backup-folder-name = Obnovení { -brand-product-name }
backup-file-name = { -brand-product-name }Záloha
settings-data-backup-header2 =
    .label = Záloha
    .description = Automaticky chraňte své záložky, historii a další data.
settings-data-backup-toggle = Spravovat zálohu
settings-data-backup-toggle-on2 =
    .label = Zapnout zálohování
settings-data-backup-toggle-off2 =
    .label = Vypnout zálohování
settings-data-backup-trigger-button = Zálohovat nyní
settings-data-backup-in-progress-button = Probíhá zálohování…
settings-data-backup-in-progress-message =
    .message = Probíhá zálohování…
settings-data-backup-last-backup-date = Poslední záloha: { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-scheduled-backups-on2 =
    .label = Zálohování je ZAPNUTÉ
settings-data-backup-scheduled-backups-off2 =
    .label = Zálohování je VYPNUTÉ
settings-data-backup-last-backup-location2 =
    .label = Umístění zálohy
settings-data-backup-last-backup-location-show-in-folder = Zobrazit ve složce
settings-data-backup-last-backup-location-edit = Upravit…
settings-data-create-backup-error = Při vytváření zálohy { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") } nastala chyba
settings-data-backup-last-backup-filename = Název souboru: { $fileName }
settings-data-backup-restore-scheduled-on =
    .label = Obnovení dat
    .description = Obnovte data aplikace { -brand-product-name } z poslední zálohy.
settings-data-backup-restore-scheduled-off =
    .label = Obnovení dat
    .description = Obnovte svá data ze zálohy aplikace { -brand-product-name } z jiného zařízení.
settings-sensitive-data =
    .label = Citlivé údaje
settings-sensitive-data-encryption-description = Zálohujte hesla a platební metody a chraňte všechna data šifrováním.
settings-data-toggle-encryption-label2 =
    .label = Zálohovat citlivé údaje
    .description = Zálohujte hesla a platební metody a chraňte všechna data šifrováním.
settings-data-toggle-encryption-support-link = Zjistit více
settings-data-change-password2 =
    .label = Změnit heslo
turn-on-scheduled-backups-header = Zapnout zálohování
turn-on-scheduled-backups-description = { -brand-short-name } bude každých 24 hodin vytvářet snímek vašich dat. Můžete ho obnovit při potížích nebo na novém zařízení.
turn-on-scheduled-backups-support-link = Co se bude zálohovat?
turn-on-scheduled-backups-location-label = Umístění
turn-on-scheduled-backups-location-default-folder =
    .value = { $recommendedFolder } (doporučeno)
turn-on-scheduled-backups-location-choose-button =
    { PLATFORM() ->
        [macos] Vybrat…
       *[other] Procházet…
    }
turn-on-scheduled-backups-encryption-label = Zálohovat citlivé údaje
turn-on-scheduled-backups-encryption-create-password-label = Heslo
turn-on-scheduled-backups-encryption-repeat-password-label = Heslo znovu
turn-on-scheduled-backups-cancel-button = Zrušit
turn-on-scheduled-backups-confirm-button = Zapnout zálohování
turn-on-scheduled-backups-error-file-system = S vybranou složkou pro zálohy je problém. Vyberte jinou složku a zkuste to znovu.
backup-error-file-system = Při zálohování aplikace { -brand-short-name } nastal problém s vybranou složkou pro zálohy.
turn-off-scheduled-backups-header = Vypnout zálohování?
turn-off-scheduled-backups-description = Smažou se tím také všechna data záloh. Tuto akci nelze vrátit zpět.
turn-off-scheduled-backups-support-link = Zjistit více
turn-off-scheduled-backups-cancel-button = Zrušit
turn-off-scheduled-backups-confirm-button = Vypnout a smazat zálohu
restore-from-backup-header = Obnovení dat
restore-from-backup-support-link1 = Co se obnoví?
restore-from-backup-filepicker-label = Soubor zálohy
restore-from-backup-filepicker-title = Vyberte soubor zálohy:
restore-from-backup-file-choose-button =
    { PLATFORM() ->
        [macos] Vybrat…
       *[other] Procházet…
    }
restore-from-backup-password-label = Heslo
restore-from-backup-password-description = Odemkne vaši šifrovanou zálohu.
restore-from-backup-cancel-button = Zrušit
restore-from-backup-confirm-button = Obnovit a restartovat
restore-from-backup-restoring-button = Obnovování…
restore-from-backup-type-group-label =
    .label = Nahradit stávající profil?
restore-from-backup-type-replace =
    .label = Nahradit všechna data touto zálohou
restore-from-backup-type-add =
    .label = Data ponechat a vytvořit nový profil
restore-from-backup-profiles-disabled-message = Všechna stávající data aplikace { -brand-short-name } se nahradí zálohou.
backup-service-error-incorrect-password = Nesprávné heslo. <a data-l10n-name="incorrect-password-support-link">Stále máte potíže?</a>
backup-service-error-corrupt-file =
    .heading = Tento soubor nefunguje
    .message = Se souborem zálohy je problém. Vyberte jiný soubor a zkuste to znovu.
backup-service-error-unsupported-version =
    .heading = Tento soubor nefunguje
    .message = Vybraný soubor není kompatibilní s touto verzí aplikace { -brand-short-name }. Vyberte jiný soubor a zkuste to znovu.
backup-service-error-unsupported-application =
    .heading = Tento soubor nefunguje
    .message = Vybraný soubor nevytvořil { -brand-short-name }. Vyberte jiný soubor a zkuste to znovu.
backup-service-error-recovery-failed =
    .heading = { -brand-short-name } nedokázal data obnovit
    .message = Restartujte { -brand-short-name } a zkuste zálohu obnovit znovu.
backup-service-error-went-wrong2 =
    .heading = Při zálohování nastal problém.
    .message = Zkuste to znovu za několik minut.
enable-backup-encryption-header = Zálohovat citlivé údaje
enable-backup-encryption-support-link = Zjistit více
enable-backup-encryption-create-password-label = Heslo
enable-backup-encryption-repeat-password-label = Heslo znovu
enable-backup-encryption-cancel-button = Zrušit
enable-backup-encryption-confirm-button = Uložit
change-backup-encryption-header = Změnit heslo zálohy
password-rules-header = Požadavky na heslo
password-rules-length-description = Alespoň 8 znaků
password-rules-email-description = Ne vaše e-mailová adresa
password-rules-disclaimer = Buďte v bezpečí — nepoužívejte hesla opakovaně. Přečtěte si další tipy, jak <a data-l10n-name="password-support-link">vytvořit silné heslo</a>.
password-validity-has-email = Nesmí to být e-mailová adresa
password-validity-do-not-match = Hesla se neshodují
password-rules-a11y-success =
    .alt = V pořádku
password-rules-a11y-warning =
    .alt = Varování
disable-backup-encryption-header = Odstranit ochranu heslem
disable-backup-encryption-description2 = Uložená hesla a platební metody se také přestanou zálohovat.
disable-backup-encryption-support-link = Co se bude zálohovat?
disable-backup-encryption-cancel-button = Zrušit
disable-backup-encryption-confirm-button = Odstranit heslo
backup-error-password-requirements = Vaše heslo nesplňuje požadavky. Zkuste jiné heslo.
backup-error-retry = Něco se pokazilo. Zkuste to prosím znovu.
backup-file-header = { -brand-short-name } je připraven k obnovení
backup-file-title = Obnovení aplikace { -brand-short-name }
backup-file-intro = Vraťte se k prohlížení a obnovte všechny záložky, historii a další data. <a data-l10n-name="backup-file-support-link">Zjistit více</a>
backup-file-path-label = Soubor zálohy:
backup-file-encryption-state-label = Šifrováno:
backup-file-encryption-state-value-encrypted = Ano
backup-file-encryption-state-value-not-encrypted = Ne
backup-file-creation-device-label = Zařízení:
backup-file-creation-date-label = Vytvořeno:
backup-file-how-to-restore-header = Jak obnovit:
backup-file-moz-browser-restore-step-1 = Otevřete nabídku aplikace ☰ a přejděte do Nastavení > Synchronizace
backup-file-moz-browser-restore-step-2-1 = Klikněte na „Obnovení dat“ a vyberte tento soubor
backup-file-moz-browser-restore-step-3 = Po výzvě { -brand-short-name } restartujte
backup-file-other-browser-restore-step-1 = Stáhněte a nainstalujte { -brand-short-name }
backup-file-download-moz-browser-button = Stáhnout
backup-file-other-browser-restore-step-2 = Spusťte { -brand-short-name }, otevřete nabídku aplikace ☰ a přejděte do Nastavení > Synchronizace
backup-file-other-browser-restore-step-3-1 = Klikněte na „Obnovení dat“ a vyberte tento soubor
backup-file-other-browser-restore-step-4 = Po výzvě { -brand-short-name } restartujte
other-backup-files-founds =
    { $numberOfOtherBackupsFound ->
        [one] <b>Poznámka:</b> nalezen { $numberOfOtherBackupsFound } další soubor zálohy
        [few] <b>Poznámka:</b> nalezeny { $numberOfOtherBackupsFound } další soubory zálohy
       *[other] <b>Poznámka:</b> nalezeno { $numberOfOtherBackupsFound } dalších souborů zálohy
    }
backup-file-creation-metadata2 = <b>{ $profileName }</b>, vytvořeno { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } na zařízení { $machineName }
backup-restored-profile-name = Obnoveno ze zařízení { $deviceName } dne { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } v { DATETIME($date, hour: "2-digit", minute: "2-digit") }
backup-file-restore-file-validation-error = Tento soubor nefunguje. Zkuste vybrat jiný. <a data-l10n-name="restore-problems">Stále máte potíže?</a>
restore-from-backup-filepicker-input =
    .placeholder = Nevybrán žádný soubor

### en-US

## These strings are displayed in a modal when users want to turn on scheduled backups.

## These strings are displayed in a modal when users want to turn off scheduled backups.

## These strings are displayed in a modal when users want restore from a backup.

## These strings are displayed in a small error message bar in the settings
## menu if there was an error when trying to restore a backed up profile

## These strings are displayed in a modal when users want to enable encryption or change the password for an existing backup.

## These strings are displayed in a tooltip showing what requirements are met while creating a password.

## These strings are only used for assistive technologies, like screen readers, in the password requirements tooltip.

## These strings are displayed in a modal when users want to disable encryption for an existing backup.

## These strings are used to tell users when errors occur when using
## the backup system

## These strings are inserted into the generated single-file backup archive.
## The single-file backup archive is a specially-crafted, static HTML file
## that is placed within a user specified directory (the Documents folder by
## default) within a folder labelled with the "backup-folder-name" string.

# Variables:
#   $date (Datetime) - The date the backup was created
backup-file-creation-date-value = { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }

## These strings are used in the about:restore and about:welcome pages
## These pages guide the user on browser startup to help them restore a backup
## if they have one on their file system.
