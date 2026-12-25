# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xpinstall-prompt = { -brand-short-name } nie pozwala tej witrynie prosić o instalację oprogramowania na komputerze.
xpinstall-prompt-header = Pozwolić { $host } na instalację dodatku?
xpinstall-prompt-message = Próbujesz zainstalować dodatek z { $host }. Przed kontynuowaniem upewnij się, że ta witryna jest godna zaufania.
xpinstall-prompt-header-unknown = Pozwolić nieznanej witrynie na instalację dodatku?
xpinstall-prompt-message-unknown = Próbujesz zainstalować dodatek z nieznanej witryny. Przed kontynuowaniem upewnij się, że ta witryna jest godna zaufania.
xpinstall-prompt-dont-allow =
    .label = Nie pozwalaj
    .accesskey = N
xpinstall-prompt-never-allow =
    .label = Nigdy nie pozwalaj
    .accesskey = g
xpinstall-prompt-never-allow-and-report =
    .label = Zgłoś podejrzaną witrynę
    .accesskey = Z
xpinstall-prompt-install =
    .label = Przejdź do instalacji
    .accesskey = P
site-permission-install-first-prompt-midi-header = Ta witryna prosi o dostęp do urządzeń MIDI (cyfrowy interfejs instrumentów muzycznych). Dostęp do urządzeń można włączyć, instalując dodatek.
site-permission-install-first-prompt-midi-message = Nie ma gwarancji, że ten dostęp jest bezpieczny. Kontynuuj tylko, jeśli ta witryna jest godna zaufania.
site-permission-install-first-prompt-serial-header = Ta witryna prosi o dostęp do urządzeń szeregowych. Dostęp do urządzeń można włączyć, instalując dodatek.
site-permission-install-first-prompt-serial-message = Nie ma gwarancji, że ten dostęp jest bezpieczny. Kontynuuj tylko, jeśli ta witryna jest godna zaufania.
xpinstall-disabled-by-policy = Instalowanie oprogramowania zostało wyłączone przez organizację.
xpinstall-disabled = Instalowanie oprogramowania jest obecnie wyłączone. Kliknij „Włącz” i spróbuj ponownie.
xpinstall-disabled-button =
    .label = Włącz
    .accesskey = W
addon-installation-blocked-by-policy = Organizacja zablokowała dodatek { $addonName } ({ $addonId }).
addon-install-domain-blocked-by-policy = Organizacja nie pozwala tej witrynie prosić o instalację oprogramowania na komputerze.
addon-install-full-screen-blocked = Instalowanie dodatków nie jest dozwolone w trybie pełnoekranowym ani tuż przed jego włączeniem.
webext-perms-sideload-menu-item = { $addonName } dodano do przeglądarki { -brand-short-name }
webext-perms-update-menu-item = { $addonName } wymaga nowych uprawnień
webext-imported-addons = Dokończ instalowanie rozszerzeń zaimportowanych do przeglądarki { -brand-short-name }
addon-removal-title = Usunąć { $name }?
addon-removal-button = Usuń
addon-removal-abuse-report-checkbox = Zgłoś to rozszerzenie organizacji { -vendor-short-name }
addon-mlmodel-removal-body = Jeśli będą używane funkcje lub rozszerzenia korzystające z tego modelu, zostanie on dodany ponownie.
addon-downloading-and-verifying =
    { $addonCount ->
        [1] Pobieranie i weryfikowanie dodatku…
        [few] Pobieranie i weryfikowanie { $addonCount } dodatków…
       *[many] Pobieranie i weryfikowanie { $addonCount } dodatków…
    }
addon-download-verifying = Weryfikowanie
addon-install-cancel-button =
    .label = Anuluj
    .accesskey = A
addon-install-accept-button =
    .label = Dodaj
    .accesskey = D
addon-confirm-install-message =
    { $addonCount ->
        [1] Ta witryna chce zainstalować dodatek w przeglądarce { -brand-short-name }:
        [few] Ta witryna chce zainstalować { $addonCount } dodatki w przeglądarce { -brand-short-name }:
       *[many] Ta witryna chce zainstalować { $addonCount } dodatków w przeglądarce { -brand-short-name }:
    }
addon-confirm-install-unsigned-message =
    { $addonCount ->
        [1] Uwaga: ta witryna chce zainstalować niezweryfikowany dodatek w przeglądarce { -brand-short-name }. Kontynuujesz na własne ryzyko.
        [few] Uwaga: ta witryna chce zainstalować { $addonCount } niezweryfikowane dodatki w przeglądarce { -brand-short-name }. Kontynuujesz na własne ryzyko.
       *[many] Uwaga: ta witryna chce zainstalować { $addonCount } niezweryfikowanych dodatków w przeglądarce { -brand-short-name }. Kontynuujesz na własne ryzyko.
    }
addon-confirm-install-some-unsigned-message =
    { $addonCount ->
        [few] Uwaga: ta witryna chce zainstalować { $addonCount } dodatki w przeglądarce { -brand-short-name }, w tym niezweryfikowane. Kontynuujesz na własne ryzyko.
       *[many] Uwaga: ta witryna chce zainstalować { $addonCount } dodatków w przeglądarce { -brand-short-name }, w tym niezweryfikowane. Kontynuujesz na własne ryzyko.
    }
addon-install-error-network-failure = Nie można pobrać dodatku z powodu błędu połączenia.
addon-install-error-incorrect-hash = Nie można zainstalować dodatku, ponieważ nie odpowiada on dodatkowi oczekiwanemu przez przeglądarkę { -brand-short-name }.
addon-install-error-corrupt-file = Nie można zainstalować dodatku pobranego z tej witryny, ponieważ wygląda na uszkodzony.
addon-install-error-file-access = Nie można zainstalować dodatku { $addonName }, ponieważ { -brand-short-name } nie może zmodyfikować wymaganego pliku.
addon-install-error-not-signed = { -brand-short-name } nie pozwala tej witrynie zainstalować niezweryfikowanego dodatku.
addon-install-error-invalid-domain = Nie można zainstalować dodatku { $addonName } z tej lokalizacji.
addon-install-error-no-addon-name-file-access = Nie można zainstalować dodatku, ponieważ { -brand-short-name } nie może zmodyfikować wymaganego pliku.
addon-local-install-error-network-failure = Nie można zainstalować tego dodatku z powodu błędu systemu plików.
addon-local-install-error-incorrect-hash = Nie można zainstalować tego dodatku, ponieważ nie odpowiada on dodatkowi oczekiwanemu przez przeglądarkę { -brand-short-name }.
addon-local-install-error-corrupt-file = Nie można zainstalować tego dodatku, ponieważ wygląda na uszkodzony.
addon-local-install-error-file-access = Nie można zainstalować dodatku { $addonName }, ponieważ { -brand-short-name } nie może zmodyfikować wymaganego pliku.
addon-local-install-error-not-signed = Nie można zainstalować tego dodatku, ponieważ nie został zweryfikowany.
addon-local-install-no-addon-name-error-file-access = Nie można zainstalować dodatku, ponieważ { -brand-short-name } nie może zmodyfikować wymaganego pliku.
addon-install-error-incompatible = Nie można zainstalować dodatku { $addonName }, ponieważ nie jest zgodny z przeglądarką { -brand-short-name } { $appVersion }.
addon-install-error-hard-blocked = Dodatek { $addonName } narusza zasady dotyczące dodatków i nie można go zainstalować w przeglądarce { -brand-short-name }.
addon-install-error-soft-blocked2 = Dodatek { $addonName } jest objęty ograniczeniem i nie można go zainstalować w przeglądarce { -brand-short-name }.
addon-install-error-admin-install-only = Użytkownik nie może samodzielnie zainstalować dodatku { $addonName }. Może to zrobić tylko organizacja za pomocą zasad korporacyjnych.

### en-US

## Variables:
##   $host (String): The hostname of the site the add-on is being installed from.

##

# These messages are shown when a website invokes navigator.requestMIDIAccess.

##

## Add-on removal warning

## Variables:
##   $addonCount (Number): the number of add-ons being installed

## Add-on install errors
## Variables:
##   $addonName (String): the add-on name.
