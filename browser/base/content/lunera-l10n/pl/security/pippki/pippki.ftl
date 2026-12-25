# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

password-quality-meter = Miernik jakości hasła
change-device-password-window =
    .title = Zmiana hasła
change-password-token = Urządzenie zabezpieczające: { $tokenName }
change-password-old = Obecne hasło:
change-password-new = Nowe hasło:
change-password-reenter = Nowe hasło (ponownie):
pippki-failed-pw-change = Nie można zmienić hasła.
pippki-incorrect-pw = Nie podano prawidłowego obecnego hasła. Spróbuj ponownie.
pippki-pw-change-ok = Hasło zostało zmienione.
pippki-pw-empty-warning = Zachowane hasła i klucze prywatne nie będą chronione.
pippki-pw-erased-ok = Usunięto hasło. { pippki-pw-empty-warning }
pippki-pw-not-wanted = Ostrzeżenie: wybrano nieużywanie hasła. { pippki-pw-empty-warning }
pippki-pw-change2empty-in-fips-mode = Obecnie działa tryb FIPS. FIPS wymaga niepustego hasła.
reset-primary-password-window2 =
    .title = Resetowanie hasła głównego
    .style = min-width: 40em
reset-password-button-label =
    .label = Resetuj
reset-primary-password-text = Po zresetowaniu hasła głównego wszystkie zachowane hasła do witryn i poczty, certyfikaty osobiste i klucze prywatne zostaną zapomniane. Czy na pewno zresetować hasło główne?
pippki-reset-password-confirmation-title = Resetowanie hasła głównego
pippki-reset-password-confirmation-message = Hasło główne zostało zresetowane.
download-cert-window2 =
    .title = Pobieranie certyfikatu
    .style = min-width: 46em
download-cert-message = Pojawiła się prośba o zaufanie nowemu organowi certyfikacji (CA).
download-cert-trust-ssl =
    .label = Zaufaj temu CA przy identyfikowaniu witryn.
download-cert-trust-email =
    .label = Zaufaj temu CA przy identyfikowaniu użytkowników poczty.
download-cert-message-desc = Przed zaufaniem temu CA w jakimkolwiek celu należy sprawdzić jego certyfikat oraz politykę i procedury (jeśli są dostępne).
download-cert-view-cert =
    .label = Wyświetl
download-cert-view-text = Sprawdź certyfikat CA
client-auth-window =
    .title = Żądanie identyfikacji użytkownika
client-auth-send-no-certificate =
    .label = Nie wysyłaj certyfikatu
client-auth-site-identification = „{ $hostname }” prosi o potwierdzenie tożsamości certyfikatem:
client-auth-cert-details = Szczegóły wybranego certyfikatu:
client-auth-cert-details-issued-to = Wystawiony dla: { $issuedTo }
client-auth-cert-details-serial-number = Numer seryjny: { $serialNumber }
client-auth-cert-details-validity-period = Ważny od { $notBefore } do { $notAfter }
client-auth-cert-details-key-usages = Zastosowania klucza: { $keyUsages }
client-auth-cert-details-email-addresses = Adresy e-mail: { $emailAddresses }
client-auth-cert-details-issued-by = Wystawca: { $issuedBy }
client-auth-cert-details-stored-on = Przechowywany w: { $storedOn }
client-auth-cert-remember-label = Zapamiętaj tę decyzję:
client-auth-cert-remember-never =
    .label = Jednorazowo
client-auth-cert-remember-always =
    .label = Na stałe
client-auth-cert-remember-temporarily =
    .label = Na tę sesję
set-password-window =
    .title = Wybierz hasło kopii zapasowej certyfikatu
set-password-message = Ustawione tutaj hasło chroni plik kopii zapasowej, który zostanie utworzony. Aby kontynuować, należy je ustawić.
set-password-backup-pw =
    .value = Hasło kopii zapasowej certyfikatu:
set-password-repeat-backup-pw =
    .value = Hasło kopii zapasowej certyfikatu (ponownie):
set-password-reminder = Ważne: bez hasła kopii zapasowej certyfikatu nie będzie można jej później przywrócić. Zapisz je w bezpiecznym miejscu.
protected-auth-window =
    .title = Chronione uwierzytelnianie
protected-auth-prompt = Uwierzytelnij się w urządzeniu zabezpieczającym ({ $tokenName }). Sposób zależy od urządzenia (np. czytnik linii papilarnych lub wpisanie kodu na klawiaturze).

### en-US

## Change Password dialog

## Reset Primary Password dialog

## Downloading cert dialog

## Client Authentication Ask dialog

## Set password (p12) dialog

## Protected authentication dialog
