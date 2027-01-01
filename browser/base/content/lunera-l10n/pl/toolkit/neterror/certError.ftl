# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

cert-error-intro = { $hostname } używa nieprawidłowego certyfikatu bezpieczeństwa.
cert-error-mitm-intro = Witryny potwierdzają swoją tożsamość za pomocą certyfikatów wydawanych przez organy certyfikacji.
cert-error-mitm-mozilla = { -brand-short-name } korzysta ze wsparcia organizacji non-profit Mozilla, która prowadzi w pełni otwarty magazyn organów certyfikacji (CA). Magazyn ten pomaga zapewnić, że organy certyfikacji przestrzegają najlepszych praktyk bezpieczeństwa użytkowników.
cert-error-mitm-connection = Do sprawdzania, czy połączenie jest zabezpieczone, { -brand-short-name } używa magazynu organów certyfikacji Mozilli zamiast certyfikatów dostarczanych przez system operacyjny. Jeśli więc program antywirusowy lub sieć przechwytują połączenie za pomocą certyfikatu wydanego przez organ certyfikacji spoza tego magazynu, połączenie jest uznawane za niebezpieczne.
cert-error-trust-unknown-issuer-intro = Ktoś może próbować podszyć się pod tę witrynę i nie należy kontynuować.
cert-error-trust-unknown-issuer = Witryny potwierdzają swoją tożsamość za pomocą certyfikatów. { -brand-short-name } nie ufa witrynie { $hostname }, ponieważ wystawca jej certyfikatu jest nieznany, certyfikat został podpisany samodzielnie lub serwer nie przesyła właściwych certyfikatów pośrednich.
cert-error-trust-cert-invalid = Certyfikat nie jest zaufany, ponieważ został wydany przez nieprawidłowy certyfikat CA.
cert-error-trust-untrusted-issuer = Certyfikat nie jest zaufany, ponieważ certyfikat wystawcy nie jest zaufany.
cert-error-trust-signature-algorithm-disabled = Certyfikat nie jest zaufany, ponieważ został podpisany algorytmem wyłączonym z powodu braku bezpieczeństwa.
cert-error-trust-expired-issuer = Certyfikat nie jest zaufany, ponieważ certyfikat wystawcy wygasł.
cert-error-trust-self-signed = Certyfikat nie jest zaufany, ponieważ jest samodzielnie podpisany.
cert-error-trust-certificate-transparency = { -brand-short-name } nie ufa witrynie { $hostname }, ponieważ nie mogła ona wykazać, że spełnia publiczne wymagania przejrzystości certyfikatów.
cert-error-revoked-certificate = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } został unieważniony i nie jest już zaufany.
cert-error-bad-signature = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ podpis certyfikatu dostarczonego dla { $hostname } jest nieprawidłowy.
cert-error-key-pinning-failure = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } używa innego klucza publicznego niż oczekiwany.
cert-error-bad-der = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } nie jest poprawnie zakodowany.
cert-error-cert-not-in-name-space = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } nie spełnia ograniczeń nazw certyfikatu, który go wydał.
cert-error-inadequate-cert-type = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikatu dostarczonego dla { $hostname } nie wolno używać na serwerze WWW.
cert-error-path-len-constraint-invalid = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } ma zbyt wiele certyfikatów pośrednich w ścieżce do certyfikatu głównego.
cert-error-invalid-key = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } ma nieprawidłowy klucz. Najprawdopodobniej jest on zbyt krótki, aby był bezpieczny.
cert-error-unknown-critical-extension = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } zawiera nieobsługiwane rozszerzenie krytyczne.
cert-error-extension-value-invalid = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } zawiera nieprawidłowe rozszerzenie.
cert-error-untrusted-issuer = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } wydał organ certyfikacji, który nie jest już zaufany.
cert-error-untrusted-cert = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } jest oznaczony jako niezaufany.
cert-error-invalid-integer-encoding = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } zawiera nieprawidłowo zakodowaną liczbę całkowitą. Częste przyczyny to ujemne numery seryjne, ujemne moduły RSA i kodowania dłuższe niż potrzeba.
cert-error-unsupported-keyalg = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ certyfikat dostarczony dla { $hostname } ma nieobsługiwany typ klucza.
cert-error-issuer-no-longer-trusted = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ organ certyfikacji, który wydał certyfikat dla { $hostname }, nie jest już zaufany.
cert-error-signature-algorithm-mismatch = { -brand-short-name } zablokował otwarcie tej witryny, ponieważ algorytm podpisu certyfikatu dostarczonego dla { $hostname } nie zgadza się z polem algorytmu podpisu.
cert-error-untrusted-default = Certyfikat nie pochodzi z zaufanego źródła.
cert-error-domain-mismatch = Witryny potwierdzają swoją tożsamość za pomocą certyfikatów. { -brand-short-name } nie ufa tej witrynie, ponieważ używa ona certyfikatu nieważnego dla { $hostname }.
cert-error-domain-mismatch-single = Witryny potwierdzają swoją tożsamość za pomocą certyfikatów. { -brand-short-name } nie ufa tej witrynie, ponieważ używa ona certyfikatu nieważnego dla { $hostname }. Certyfikat jest ważny tylko dla <a data-l10n-name="domain-mismatch-link">{ $alt-name }</a>.
cert-error-domain-mismatch-single-nolink = Witryny potwierdzają swoją tożsamość za pomocą certyfikatów. { -brand-short-name } nie ufa tej witrynie, ponieważ używa ona certyfikatu nieważnego dla { $hostname }. Certyfikat jest ważny tylko dla { $alt-name }.
cert-error-domain-mismatch-multiple = Witryny potwierdzają swoją tożsamość za pomocą certyfikatów. { -brand-short-name } nie ufa tej witrynie, ponieważ używa ona certyfikatu nieważnego dla { $hostname }. Certyfikat jest ważny tylko dla następujących nazw: { $subject-alt-names }
cert-error-expired-now = Witryny potwierdzają swoją tożsamość za pomocą certyfikatów ważnych przez określony czas. Certyfikat dla { $hostname } wygasł { $not-after-local-time }.
cert-error-not-yet-valid-now = Witryny potwierdzają swoją tożsamość za pomocą certyfikatów ważnych przez określony czas. Certyfikat dla { $hostname } będzie ważny dopiero od { $not-before-local-time }.
cert-error-code-prefix = Kod błędu: { $error }
cert-error-code-prefix-link = Kod błędu: <a data-l10n-name="error-code-link">{ $error }</a>
cert-error-ssl-connection-error = Wystąpił błąd podczas połączenia z { $hostname }. { $errorMessage }
cert-error-old-tls-version = Ta witryna może nie obsługiwać protokołu TLS 1.2, który jest najstarszą wersją obsługiwaną przez program { -brand-short-name }.
cert-error-details-hsts-label = HTTP Strict Transport Security: { $hasHSTS }
cert-error-details-key-pinning-label = HTTP Public Key Pinning: { $hasHPKP }
cert-error-details-cert-chain-label = Łańcuch certyfikatów:
csp-xfo-blocked-long-desc = Dla bezpieczeństwa { $hostname } nie pozwala, aby { -brand-short-name } wyświetlił stronę osadzoną przez inną witrynę. Aby zobaczyć tę stronę, należy otworzyć ją w nowym oknie.
connectionFailure-title = Nie można się połączyć
deniedPortAccess-title = Ten adres jest zastrzeżony
dnsNotFound-title = Hmm. Nie można odnaleźć tej witryny.
internet-connection-offline-title = Wygląda na to, że jest problem z połączeniem internetowym.
fileNotFound-title = Nie odnaleziono pliku
fileAccessDenied-title = Odmówiono dostępu do pliku
generic-title = Ups.
captivePortal-title = Zaloguj się do sieci
malformedURI-title = Hmm. Ten adres wygląda na nieprawidłowy.
netInterrupt-title = Połączenie zostało przerwane
notCached-title = Dokument wygasł
netOffline-title = Tryb offline
contentEncodingError-title = Błąd kodowania treści
unsafeContentType-title = Niebezpieczny typ pliku
netReset-title = Połączenie zostało zresetowane
netTimeout-title = Upłynął limit czasu połączenia
httpErrorPage-title = Wygląda na to, że z tą witryną jest problem
serverError-title = Wygląda na to, że z tą witryną jest problem
unknownProtocolFound-title = Nie rozpoznano adresu
proxyConnectFailure-title = Serwer proxy odrzuca połączenia
proxyResolveFailure-title = Nie można odnaleźć serwera proxy
redirectLoop-title = Strona nieprawidłowo przekierowuje
unknownSocketType-title = Nieoczekiwana odpowiedź serwera
nssFailure2-title = Nie udało się nawiązać bezpiecznego połączenia
csp-xfo-error-title = { -brand-short-name } nie może otworzyć tej strony
corruptedContentErrorv2-title = Błąd uszkodzonej treści
sslv3Used-title = Nie można bezpiecznie się połączyć
inadequateSecurityError-title = Połączenie nie jest zabezpieczone
blockedByPolicy-title = Zablokowana strona
clockSkewError-title = Zegar komputera jest źle ustawiony
networkProtocolError-title = Błąd protokołu sieciowego
nssBadCert-title = Ostrzeżenie: potencjalne zagrożenie bezpieczeństwa
nssBadCert-sts-title = Nie połączono: potencjalny problem z zabezpieczeniami
certerror-mitm-title = Oprogramowanie uniemożliwia programowi { -brand-short-name } bezpieczne połączenie z tą witryną
fp-certerror-page-title = Ostrzeżenie: zagrożenie bezpieczeństwa
fp-certerror-body-title = Uwaga. Coś tu jest nie tak.
fp-certerror-why-site-dangerous = Dlaczego ta witryna wygląda na niebezpieczną?
fp-certerror-what-can-you-do = Co można z tym zrobić?
fp-certerror-advanced-title = Zaawansowane
fp-certerror-advanced-button = Zaawansowane
fp-certerror-hide-advanced-button = Ukryj zaawansowane
fp-certerror-override-exception-button-2 = Przejdź do { $hostname } (ryzykowne)
    .accesskey = P
fp-certerror-intro = { -brand-short-name } wykrył potencjalnie poważny problem z bezpieczeństwem witryny <strong>{ $hostname }</strong>. Ktoś podszywający się pod nią może próbować wykraść dane, takie jak dane kart płatniczych, hasła czy adresy e-mail.
fp-certerror-expired-into = { -brand-short-name } wykrył problem z bezpieczeństwem witryny <strong>{ $hostname }</strong>. Witryna jest błędnie skonfigurowana albo zegar urządzenia wskazuje niewłaściwą datę lub godzinę.
fp-certerror-transparency-intro = Ktoś podszywający się pod <strong>{ $hostname }</strong> może próbować wykraść dane, takie jak dane kart płatniczych, hasła czy adresy e-mail.
fp-certerror-view-certificate-link = Wyświetl certyfikat witryny
fp-certerror-return-to-previous-page-recommended-button-2 = Wróć (zalecane)
    .accesskey = W
fp-certerror-revoked-why-dangerous-body = { -brand-short-name } ostrzega przed tą witryną, ponieważ certyfikat dostarczony dla { $hostname } został unieważniony i nie jest już zaufany.
fp-certerror-revoked-what-can-you-do-body = Prawdopodobnie nic, ponieważ problem leży zapewne po stronie samej witryny. Można zapytać jej właściciela, czy pracuje nad rozwiązaniem problemu.
fp-certerror-bad-domain-why-dangerous-body = Witryna zezwala tylko na zabezpieczone połączenia, ale jest problem z jej certyfikatem. Możliwe, że ktoś o złych zamiarach próbuje się pod nią podszyć. Witryny używają certyfikatów wydanych przez organy certyfikacji, aby potwierdzić, że są tym, za co się podają. { -brand-short-name } nie ufa tej witrynie, ponieważ jej certyfikat nie jest ważny dla { $hostname }. Certyfikat jest ważny tylko dla: { $validHosts }.
fp-certerror-bad-domain-what-can-you-do-body = Prawdopodobnie nic, ponieważ problem leży zapewne po stronie samej witryny. Witryny używają certyfikatów wydanych przez organy certyfikacji, aby potwierdzić, że są tym, za co się podają. W przypadku sieci firmowej dział wsparcia może mieć więcej informacji. W przypadku korzystania z programu antywirusowego warto poszukać informacji o możliwych konfliktach lub znanych problemach.
fp-certerror-untrusted-issuer-why-dangerous-body = { -brand-short-name } ostrzega przed tą witryną, ponieważ certyfikat dostarczony dla { $hostname } wydał organ certyfikacji, który nie jest już zaufany.
fp-certerror-untrusted-issuer-what-can-you-do-body = Prawdopodobnie nic, ponieważ problem leży zapewne po stronie samej witryny. Można zapytać jej właściciela, czy pracuje nad rozwiązaniem problemu.
fp-certerror-unknown-issuer-why-dangerous-body = Jest problem z certyfikatem witryny. Możliwe, że ktoś o złych zamiarach próbuje się pod nią podszyć. Witryny używają certyfikatów wydanych przez organy certyfikacji, aby potwierdzić, że są tym, za co się podają. { -brand-short-name } nie ufa tej witrynie, ponieważ nie można ustalić, kto wydał certyfikat, jest on samodzielnie podpisany albo witryna nie przesyła zaufanych certyfikatów pośrednich.
fp-certerror-unknown-issuer-what-can-you-do-body = Prawdopodobnie nic, ponieważ problem leży zapewne po stronie samej witryny. W przypadku sieci firmowej dział wsparcia może mieć więcej informacji. Program antywirusowy może wymagać skonfigurowania do współpracy z programem { -brand-short-name }.
fp-certerror-self-signed-why-dangerous-body = Ponieważ jest problem z certyfikatem witryny. Witryny używają certyfikatów wydanych przez organy certyfikacji, aby potwierdzić, że są tym, za co się podają. Certyfikat tej witryny jest samodzielnie podpisany. Nie wydał go uznany organ certyfikacji, więc domyślnie nie jest zaufany.
fp-certerror-self-signed-what-can-you-do-body = Niewiele. Problem leży prawdopodobnie po stronie samej witryny.
fp-certerror-self-signed-important-note = WAŻNA UWAGA: w przypadku próby odwiedzenia tej witryny w firmowej sieci wewnętrznej dział IT może używać samodzielnie podpisanych certyfikatów. Może on pomóc w sprawdzeniu ich autentyczności.
fp-certerror-expired-why-dangerous-body = Witryny używają certyfikatów wydanych przez organy certyfikacji, aby potwierdzić, że są tym, za co się podają. { -brand-short-name } nie ufa tej witrynie, ponieważ wygląda na to, że certyfikat wygasł { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-not-yet-valid-why-dangerous-body = Witryny używają certyfikatów wydanych przez organy certyfikacji, aby potwierdzić, że są tym, za co się podają. { -brand-short-name } nie ufa tej witrynie, ponieważ wygląda na to, że certyfikat będzie ważny dopiero od { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-expired-what-can-you-do-body = Zegar urządzenia wskazuje { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Jeśli to prawidłowa data, problem z bezpieczeństwem leży prawdopodobnie po stronie witryny. Jeśli nie, można ją zmienić w ustawieniach systemowych urządzenia.
fp-cert-error-code = Kod błędu: { $error }
fp-certerror-transparency-why-dangerous-body = { -brand-short-name } nie ufa witrynie { $hostname }, ponieważ nie mogła ona wykazać, że spełnia publiczne wymagania przejrzystości certyfikatów.
fp-certerror-transparency-what-can-you-do-body = Prawdopodobnie nic, ponieważ problem leży zapewne po stronie samej witryny.
fp-learn-more-about-secure-connection-failures = Więcej o błędach bezpiecznego połączenia
fp-learn-more-about-cert-issues = Więcej o tego rodzaju problemach z certyfikatami
fp-learn-more-about-time-related-errors = Więcej o rozwiązywaniu błędów związanych z czasem
fp-certerror-pkix-not-yet-valid-why-dangerous-body = { -brand-short-name } nie ufa tej witrynie, ponieważ wygląda na to, że dostarczony certyfikat będzie ważny dopiero od godziny { DATETIME($date, timeStyle: "short") } dnia { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-pkix-not-yet-valid-what-can-you-do-body = Zegar urządzenia wskazuje { DATETIME($date, timeStyle: "short") } { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Jeśli to prawidłowy czas, problem z bezpieczeństwem leży prawdopodobnie po stronie witryny. Jeśli nie, można go zmienić w ustawieniach systemowych urządzenia.
fp-certerror-invalid-cert-why-dangerous = Właściciel witryny { $hostname } źle ją skonfigurował i nie można nawiązać zabezpieczonego połączenia.
fp-certerror-clock-skew-intro = Zegar komputera wskazuje { DATETIME($now, dateStyle: "medium") }, przez co { -brand-short-name } nie może nawiązać zabezpieczonego połączenia. Aby odwiedzić <strong>{ $hostname }</strong>, ustaw w ustawieniach systemowych właściwą datę, czas i strefę czasową, a następnie odśwież stronę.
fp-certerror-clock-skew-what-can-you-do-body = Ustaw w ustawieniach systemowych właściwą datę, czas i strefę czasową. Zegar komputera wskazuje { DATETIME($now, dateStyle: "medium") }.

### en-US

## Variables:
##   $hostname (string) - Hostname of the website with cert error.

## Messages used for certificate error titles

## Felt Privacy V1 Strings

## Variables:
##   $hostname (String) - Hostname of the website to which the user was trying to connect.

##

# Variables:
#   $datetime (Date) - Current datetime.
fp-datetime = { DATETIME($datetime, month: "short", year: "numeric", day: "numeric") } { DATETIME($datetime, timeStyle: "long") }
