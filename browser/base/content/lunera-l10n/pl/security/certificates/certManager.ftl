# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certmgr-title =
    .title = Menedżer certyfikatów
certmgr-tab-mine =
    .label = Twoje certyfikaty
certmgr-tab-remembered =
    .label = Decyzje uwierzytelniania
certmgr-tab-people =
    .label = Osoby
certmgr-tab-servers =
    .label = Serwery
certmgr-tab-ca =
    .label = Organy certyfikacji
certmgr-mine = Masz certyfikaty identyfikujące Cię, wydane przez te organizacje
certmgr-remembered = Te certyfikaty służą do identyfikowania Cię wobec witryn
certmgr-people = Masz certyfikaty identyfikujące te osoby
certmgr-server = Te wpisy określają wyjątki błędów certyfikatów serwerów
certmgr-ca = Masz certyfikaty identyfikujące te organy certyfikacji
certmgr-edit-ca-cert2 =
    .title = Edycja ustawień zaufania certyfikatu CA
    .style = min-width: 48em;
certmgr-edit-cert-edit-trust = Edytuj ustawienia zaufania:
certmgr-edit-cert-trust-ssl =
    .label = Ten certyfikat może identyfikować witryny.
certmgr-edit-cert-trust-email =
    .label = Ten certyfikat może identyfikować użytkowników poczty.
certmgr-delete-cert2 =
    .title = Usuwanie certyfikatu
    .style = min-width: 48em; min-height: 24em;
certmgr-cert-name =
    .label = Nazwa certyfikatu
certmgr-cert-server =
    .label = Serwer
certmgr-token-name =
    .label = Urządzenie zabezpieczające
certmgr-begins-label =
    .label = Ważny od
certmgr-expires-label =
    .label = Wygasa
certmgr-email =
    .label = Adres e-mail
certmgr-serial =
    .label = Numer seryjny
certmgr-fingerprint-sha-256 =
    .label = Odcisk SHA-256
certmgr-view =
    .label = Wyświetl…
    .accesskey = W
certmgr-edit =
    .label = Edytuj ustawienia zaufania…
    .accesskey = E
certmgr-export =
    .label = Eksportuj…
    .accesskey = s
certmgr-delete =
    .label = Usuń…
    .accesskey = U
certmgr-delete-builtin =
    .label = Usuń lub przestań ufać…
    .accesskey = U
certmgr-backup =
    .label = Kopia zapasowa…
    .accesskey = K
certmgr-backup-all =
    .label = Kopia zapasowa wszystkich…
    .accesskey = w
certmgr-restore =
    .label = Importuj…
    .accesskey = I
certmgr-add-exception =
    .label = Dodaj wyjątek…
    .accesskey = D
exception-mgr =
    .title = Dodawanie wyjątku bezpieczeństwa
exception-mgr-extra-button =
    .label = Potwierdź wyjątek bezpieczeństwa
    .accesskey = P
exception-mgr-supplemental-warning = Prawdziwe banki, sklepy i inne publiczne witryny nie będą prosić o takie działanie.
exception-mgr-cert-location-url =
    .value = Adres:
exception-mgr-cert-location-download =
    .label = Pobierz certyfikat
    .accesskey = c
exception-mgr-cert-status-view-cert =
    .label = Wyświetl…
    .accesskey = W
exception-mgr-permanent =
    .label = Zachowaj ten wyjątek na stałe
    .accesskey = Z
pk11-bad-password = Podane hasło jest nieprawidłowe.
pkcs12-decode-err = Nie udało się odkodować pliku. Nie jest w formacie PKCS #12, jest uszkodzony lub podane hasło jest nieprawidłowe.
pkcs12-unknown-err-restore = Nie udało się przywrócić pliku PKCS #12 z nieznanych przyczyn.
pkcs12-unknown-err-backup = Nie udało się utworzyć pliku kopii zapasowej PKCS #12 z nieznanych przyczyn.
pkcs12-unknown-err = Operacja PKCS #12 nie powiodła się z nieznanych przyczyn.
pkcs12-info-no-smartcard-backup = Nie można utworzyć kopii zapasowej certyfikatów ze sprzętowego urządzenia zabezpieczającego, np. karty inteligentnej.
pkcs12-dup-data = Certyfikat i klucz prywatny już istnieją na urządzeniu zabezpieczającym.
choose-p12-backup-file-dialog = Nazwa pliku kopii zapasowej
file-browse-pkcs12-spec = Pliki PKCS12
choose-p12-restore-file-dialog = Plik certyfikatu do zaimportowania
file-browse-certificate-spec = Pliki certyfikatów
import-ca-certs-prompt = Wybierz plik zawierający certyfikaty CA do zaimportowania
import-email-cert-prompt = Wybierz plik zawierający czyjś certyfikat e-mail do zaimportowania
edit-trust-ca = Certyfikat „{ $certName }” reprezentuje organ certyfikacji.
delete-user-cert-title =
    .title = Usuwanie Twoich certyfikatów
delete-user-cert-confirm = Czy na pewno usunąć te certyfikaty?
delete-user-cert-impact = Po usunięciu własnego certyfikatu nie można już używać go do potwierdzania tożsamości.
delete-ssl-override-title =
    .title = Usuwanie wyjątku certyfikatu serwera
delete-ssl-override-confirm = Czy na pewno usunąć ten wyjątek serwera?
delete-ssl-override-impact = Usunięcie wyjątku przywraca zwykłe sprawdzanie zabezpieczeń tego serwera i wymaga od niego prawidłowego certyfikatu.
delete-ca-cert-title =
    .title = Usuwanie lub cofanie zaufania certyfikatów CA
delete-ca-cert-confirm = Wybrano usunięcie tych certyfikatów CA. W przypadku certyfikatów wbudowanych zostanie cofnięte wszelkie zaufanie, co daje ten sam skutek. Czy na pewno usunąć lub przestać ufać?
delete-ca-cert-impact = Po usunięciu certyfikatu organu certyfikacji (CA) lub cofnięciu zaufania program nie będzie już ufać żadnym certyfikatom wydanym przez ten organ.
delete-email-cert-title =
    .title = Usuwanie certyfikatów e-mail
delete-email-cert-confirm = Czy na pewno usunąć certyfikaty e-mail tych osób?
delete-email-cert-impact = Po usunięciu certyfikatu e-mail danej osoby nie można już wysyłać do niej zaszyfrowanych wiadomości.
cert-with-serial =
    .value = Certyfikat o numerze seryjnym: { $serialNumber }
send-no-client-certificate = Nie wysyłaj certyfikatu klienta
no-cert-stored-for-override = (nie zachowano)
certificate-not-available = (niedostępny)
permanent-override = Stały
temporary-override = Tymczasowy
add-exception-branded-warning = Zamierzasz zmienić sposób, w jaki { -brand-short-name } identyfikuje tę witrynę.
add-exception-invalid-header = Ta witryna próbuje przedstawić się za pomocą nieprawidłowych informacji.
add-exception-domain-mismatch-short = Niewłaściwa witryna
add-exception-domain-mismatch-long = Certyfikat należy do innej witryny, co może oznaczać, że ktoś próbuje się pod nią podszyć.
add-exception-expired-short = Nieaktualne informacje
add-exception-expired-long = Certyfikat nie jest obecnie ważny. Mógł zostać skradziony lub zgubiony i ktoś może go użyć, by podszyć się pod tę witrynę.
add-exception-unverified-or-bad-signature-short = Nieznana tożsamość
add-exception-unverified-or-bad-signature-long = Certyfikat nie jest zaufany, ponieważ nie potwierdzono, że wydał go zaufany organ z użyciem bezpiecznego podpisu.
add-exception-valid-short = Prawidłowy certyfikat
add-exception-valid-long = Ta witryna przedstawia prawidłową, zweryfikowaną identyfikację. Nie trzeba dodawać wyjątku.
add-exception-checking-short = Sprawdzanie informacji
add-exception-checking-long = Próba zidentyfikowania tej witryny…
add-exception-no-cert-short = Brak dostępnych informacji
add-exception-no-cert-long = Nie można uzyskać stanu identyfikacji tej witryny.
save-cert-as = Zapisz certyfikat do pliku
cert-format-base64 = Certyfikat X.509 (PEM)
cert-format-base64-chain = Certyfikat X.509 z łańcuchem (PEM)
cert-format-der = Certyfikat X.509 (DER)
cert-format-pkcs7 = Certyfikat X.509 (PKCS#7)
cert-format-pkcs7-chain = Certyfikat X.509 z łańcuchem (PKCS#7)
write-file-failure = Błąd pliku

### en-US

certmgr-cert-host =
    .label = Host

## PKCS#12 file dialogs

## Import certificate(s) file dialog

## For editing certificates trust

## For Deleting Certificates

## Used to show whether an override is temporary or permanent

## Add Security Exception dialog

## Certificate export "Save as" and error dialogs
