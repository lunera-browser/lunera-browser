# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

backup-folder-name = Przywróć { -brand-product-name }
backup-file-name = { -brand-product-name }Kopia
settings-data-backup-header2 =
    .label = Kopia zapasowa
    .description = Automatycznie chroń zakładki, historię i inne dane.
settings-data-backup-toggle = Zarządzaj kopią zapasową
settings-data-backup-toggle-on2 =
    .label = Włącz tworzenie kopii zapasowej
settings-data-backup-toggle-off2 =
    .label = Wyłącz tworzenie kopii zapasowej
settings-data-backup-trigger-button = Utwórz kopię teraz
settings-data-backup-in-progress-button = Tworzenie kopii…
settings-data-backup-in-progress-message =
    .message = Tworzenie kopii zapasowej…
settings-data-backup-last-backup-date = Ostatnia kopia zapasowa: { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-scheduled-backups-on2 =
    .label = Kopia zapasowa jest WŁĄCZONA
settings-data-backup-scheduled-backups-off2 =
    .label = Kopia zapasowa jest WYŁĄCZONA
settings-data-backup-last-backup-location2 =
    .label = Położenie kopii zapasowej
settings-data-backup-last-backup-location-show-in-folder = Pokaż w katalogu
settings-data-backup-last-backup-location-edit = Edytuj…
settings-data-create-backup-error = Wystąpił błąd podczas tworzenia kopii zapasowej: { DATETIME($date, timeStyle: "short") }, { DATETIME($date, dateStyle: "short") }
settings-data-backup-last-backup-filename = Nazwa pliku: { $fileName }
settings-data-backup-restore-scheduled-on =
    .label = Przywróć dane
    .description = Odzyskaj dane programu { -brand-product-name } z ostatniej kopii zapasowej.
settings-data-backup-restore-scheduled-off =
    .label = Przywróć dane
    .description = Użyj kopii zapasowej programu { -brand-product-name } z innego urządzenia, aby przywrócić dane.
settings-sensitive-data =
    .label = Dane poufne
settings-sensitive-data-encryption-description = Uwzględniaj w kopii hasła i metody płatności, a wszystkie dane zabezpiecz szyfrowaniem.
settings-data-toggle-encryption-label2 =
    .label = Twórz kopię danych poufnych
    .description = Uwzględniaj w kopii hasła i metody płatności, a wszystkie dane zabezpiecz szyfrowaniem.
settings-data-toggle-encryption-support-link = Więcej informacji
settings-data-change-password2 =
    .label = Zmień hasło
turn-on-scheduled-backups-header = Włącz tworzenie kopii zapasowej
turn-on-scheduled-backups-description = { -brand-short-name } będzie co 24 godziny tworzyć migawkę danych. Można ją przywrócić w razie problemu lub na nowym urządzeniu.
turn-on-scheduled-backups-support-link = Co znajdzie się w kopii?
turn-on-scheduled-backups-location-label = Położenie
turn-on-scheduled-backups-location-default-folder =
    .value = { $recommendedFolder } (zalecane)
turn-on-scheduled-backups-location-choose-button =
    { PLATFORM() ->
        [macos] Wybierz…
       *[other] Przeglądaj…
    }
turn-on-scheduled-backups-encryption-label = Twórz kopię danych poufnych
turn-on-scheduled-backups-encryption-create-password-label = Hasło
turn-on-scheduled-backups-encryption-repeat-password-label = Powtórz hasło
turn-on-scheduled-backups-cancel-button = Anuluj
turn-on-scheduled-backups-confirm-button = Włącz tworzenie kopii
turn-on-scheduled-backups-error-file-system = Wystąpił problem z wybranym katalogiem kopii zapasowej. Wybierz inny katalog i spróbuj ponownie.
backup-error-file-system = Podczas tworzenia kopii zapasowej programu { -brand-short-name } wystąpił problem z wybranym katalogiem.
turn-off-scheduled-backups-header = Wyłączyć tworzenie kopii zapasowej?
turn-off-scheduled-backups-description = Spowoduje to także usunięcie wszystkich danych kopii zapasowej. Tego nie można cofnąć.
turn-off-scheduled-backups-support-link = Więcej informacji
turn-off-scheduled-backups-cancel-button = Anuluj
turn-off-scheduled-backups-confirm-button = Wyłącz i usuń kopię
restore-from-backup-header = Przywróć dane
restore-from-backup-support-link1 = Co zostanie przywrócone?
restore-from-backup-filepicker-label = Plik kopii zapasowej
restore-from-backup-filepicker-title = Wybierz plik kopii zapasowej:
restore-from-backup-file-choose-button =
    { PLATFORM() ->
        [macos] Wybierz…
       *[other] Przeglądaj…
    }
restore-from-backup-password-label = Hasło
restore-from-backup-password-description = Odblokowuje zaszyfrowaną kopię zapasową.
restore-from-backup-cancel-button = Anuluj
restore-from-backup-confirm-button = Przywróć i uruchom ponownie
restore-from-backup-restoring-button = Przywracanie…
restore-from-backup-type-group-label =
    .label = Zastąpić obecny profil?
restore-from-backup-type-replace =
    .label = Zastąp wszystkie dane tą kopią
restore-from-backup-type-add =
    .label = Zachowaj dane i utwórz nowy profil
restore-from-backup-profiles-disabled-message = Spowoduje to zastąpienie wszystkich obecnych danych programu { -brand-short-name } danymi z kopii zapasowej.
backup-service-error-incorrect-password = Niepoprawne hasło. <a data-l10n-name="incorrect-password-support-link">Nadal masz problemy?</a>
backup-service-error-corrupt-file =
    .heading = Ten plik nie działa
    .message = Wystąpił problem z plikiem kopii zapasowej. Wybierz inny plik i spróbuj ponownie.
backup-service-error-unsupported-version =
    .heading = Ten plik nie działa
    .message = Wybrany plik nie jest zgodny z tą wersją programu { -brand-short-name }. Wybierz inny plik i spróbuj ponownie.
backup-service-error-unsupported-application =
    .heading = Ten plik nie działa
    .message = Wybrany plik nie został utworzony przez { -brand-short-name }. Wybierz inny plik i spróbuj ponownie.
backup-service-error-recovery-failed =
    .heading = { -brand-short-name } nie mógł przywrócić danych
    .message = Uruchom ponownie { -brand-short-name } i spróbuj jeszcze raz przywrócić kopię.
backup-service-error-went-wrong2 =
    .heading = Wystąpił problem podczas tworzenia kopii.
    .message = Spróbuj ponownie za kilka minut.
enable-backup-encryption-header = Twórz kopię danych poufnych
enable-backup-encryption-support-link = Więcej informacji
enable-backup-encryption-create-password-label = Hasło
enable-backup-encryption-repeat-password-label = Powtórz hasło
enable-backup-encryption-cancel-button = Anuluj
enable-backup-encryption-confirm-button = Zachowaj
change-backup-encryption-header = Zmiana hasła kopii zapasowej
password-rules-header = Wymagania dotyczące hasła
password-rules-length-description = Co najmniej 8 znaków
password-rules-email-description = Inne niż adres e-mail
password-rules-disclaimer = Dla bezpieczeństwa nie używaj tych samych haseł w wielu miejscach. Zobacz porady, jak <a data-l10n-name="password-support-link">tworzyć silne hasła</a>.
password-validity-has-email = Nie może być adresem e-mail
password-validity-do-not-match = Hasła nie są zgodne
password-rules-a11y-success =
    .alt = Powodzenie
password-rules-a11y-warning =
    .alt = Ostrzeżenie
disable-backup-encryption-header = Usuń ochronę hasłem
disable-backup-encryption-description2 = Zachowane hasła i metody płatności nie będą już uwzględniane w kopii.
disable-backup-encryption-support-link = Co znajdzie się w kopii?
disable-backup-encryption-cancel-button = Anuluj
disable-backup-encryption-confirm-button = Usuń hasło
backup-error-password-requirements = Hasło nie spełnia wymagań. Spróbuj użyć innego.
backup-error-retry = Coś się nie powiodło. Spróbuj ponownie.
backup-file-header = { -brand-short-name } jest gotowy do przywrócenia
backup-file-title = Przywracanie programu { -brand-short-name }
backup-file-intro = Wróć do przeglądania i odzyskaj zakładki, historię i inne dane. <a data-l10n-name="backup-file-support-link">Więcej informacji</a>
backup-file-path-label = Plik kopii zapasowej:
backup-file-encryption-state-label = Zaszyfrowana:
backup-file-encryption-state-value-encrypted = Tak
backup-file-encryption-state-value-not-encrypted = Nie
backup-file-creation-device-label = Urządzenie:
backup-file-creation-date-label = Utworzona:
backup-file-how-to-restore-header = Jak przywrócić:
backup-file-moz-browser-restore-step-1 = Otwórz menu aplikacji ☰ i przejdź do Ustawienia > Synchronizacja
backup-file-moz-browser-restore-step-2-1 = Kliknij „Przywróć dane” i wybierz ten plik
backup-file-moz-browser-restore-step-3 = Uruchom ponownie { -brand-short-name } po wyświetleniu prośby
backup-file-other-browser-restore-step-1 = Pobierz i zainstaluj { -brand-short-name }
backup-file-download-moz-browser-button = Pobierz
backup-file-other-browser-restore-step-2 = Uruchom { -brand-short-name }, otwórz menu aplikacji ☰ i przejdź do Ustawienia > Synchronizacja
backup-file-other-browser-restore-step-3-1 = Kliknij „Przywróć dane” i wybierz ten plik
backup-file-other-browser-restore-step-4 = Uruchom ponownie { -brand-short-name } po wyświetleniu prośby
other-backup-files-founds =
    { $numberOfOtherBackupsFound ->
        [one] <b>Uwaga:</b> znaleziono { $numberOfOtherBackupsFound } inny plik kopii zapasowej
        [few] <b>Uwaga:</b> znaleziono { $numberOfOtherBackupsFound } inne pliki kopii zapasowej
       *[many] <b>Uwaga:</b> znaleziono { $numberOfOtherBackupsFound } innych plików kopii zapasowej
    }
backup-file-creation-metadata2 = <b>{ $profileName }</b> — utworzono { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } na urządzeniu { $machineName }
backup-restored-profile-name = Przywrócono z { $deviceName } dnia { DATETIME($date, year: "numeric", month: "numeric", day: "numeric") } o { DATETIME($date, hour: "2-digit", minute: "2-digit") }
backup-file-restore-file-validation-error = Ten plik nie działa. Spróbuj wybrać inny. <a data-l10n-name="restore-problems">Nadal masz problemy?</a>
restore-from-backup-filepicker-input =
    .placeholder = Nie wybrano pliku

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
