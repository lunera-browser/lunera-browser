# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

cert-error-intro = { $hostname } verwendet ein ungültiges Sicherheitszertifikat.
cert-error-mitm-intro = Websites bestätigen ihre Identität mit Zertifikaten, die von Zertifizierungsstellen ausgestellt werden.
cert-error-mitm-mozilla = { -brand-short-name } verwendet einen vollständig offen verwalteten Speicher für Zertifizierungsstellen (CA). Der CA-Speicher hilft sicherzustellen, dass Zertifizierungsstellen bewährte Verfahren für die Sicherheit der Benutzer einhalten.
cert-error-mitm-connection = { -brand-short-name } überprüft die Sicherheit einer Verbindung mit dem eigenen CA-Speicher statt mit den Zertifikaten des Betriebssystems. Wenn also ein Antivirenprogramm oder ein Netzwerk eine Verbindung mit einem Sicherheitszertifikat abfängt, dessen Zertifizierungsstelle nicht in diesem CA-Speicher enthalten ist, gilt die Verbindung als unsicher.
cert-error-trust-unknown-issuer-intro = Jemand könnte versuchen, sich als diese Website auszugeben. Sie sollten nicht fortfahren.
cert-error-trust-unknown-issuer = Websites bestätigen ihre Identität mit Zertifikaten. { -brand-short-name } vertraut { $hostname } nicht, weil der Aussteller des Zertifikats unbekannt ist, das Zertifikat selbstsigniert ist oder der Server nicht die richtigen Zwischenzertifikate sendet.
cert-error-trust-cert-invalid = Dem Zertifikat wird nicht vertraut, weil es von einem ungültigen CA-Zertifikat ausgestellt wurde.
cert-error-trust-untrusted-issuer = Dem Zertifikat wird nicht vertraut, weil dem Ausstellerzertifikat nicht vertraut wird.
cert-error-trust-signature-algorithm-disabled = Dem Zertifikat wird nicht vertraut, weil es mit einem Signaturalgorithmus signiert wurde, der wegen mangelnder Sicherheit deaktiviert wurde.
cert-error-trust-expired-issuer = Dem Zertifikat wird nicht vertraut, weil das Ausstellerzertifikat abgelaufen ist.
cert-error-trust-self-signed = Dem Zertifikat wird nicht vertraut, weil es selbstsigniert ist.
cert-error-trust-certificate-transparency = { -brand-short-name } vertraut { $hostname } nicht, weil die Website nicht nachweisen konnte, dass sie die Anforderungen an öffentliche Zertifikatstransparenz erfüllt.
cert-error-revoked-certificate = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } widerrufen wurde und nicht mehr vertrauenswürdig ist.
cert-error-bad-signature = { -brand-short-name } hat den Besuch dieser Website blockiert, weil die Signatur des Zertifikats für { $hostname } ungültig ist.
cert-error-key-pinning-failure = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } einen anderen öffentlichen Schlüssel als erwartet verwendet.
cert-error-bad-der = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } nicht richtig kodiert ist.
cert-error-cert-not-in-name-space = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } die Namensbeschränkungen eines ausstellenden Zertifikats nicht einhält.
cert-error-inadequate-cert-type = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } nicht von einem Webserver verwendet werden darf.
cert-error-path-len-constraint-invalid = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } zu viele Zwischenzertifikate im Pfad zum Stammzertifikat hat.
cert-error-invalid-key = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } einen ungültigen Schlüssel hat. Höchstwahrscheinlich ist er zu klein, um sicher zu sein.
cert-error-unknown-critical-extension = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } eine nicht unterstützte kritische Erweiterung enthält.
cert-error-extension-value-invalid = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } eine ungültige Erweiterung enthält.
cert-error-untrusted-issuer = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } von einer Zertifizierungsstelle ausgestellt wurde, der nicht mehr vertraut wird.
cert-error-untrusted-cert = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } als nicht vertrauenswürdig markiert ist.
cert-error-invalid-integer-encoding = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } eine ungültig kodierte Ganzzahl enthält. Häufige Ursachen sind negative Seriennummern, negative RSA-Module und unnötig lange Kodierungen.
cert-error-unsupported-keyalg = { -brand-short-name } hat den Besuch dieser Website blockiert, weil das Zertifikat für { $hostname } einen nicht unterstützten Schlüsseltyp hat.
cert-error-issuer-no-longer-trusted = { -brand-short-name } hat den Besuch dieser Website blockiert, weil der Zertifizierungsstelle, die das Zertifikat für { $hostname } ausgestellt hat, nicht mehr vertraut wird.
cert-error-signature-algorithm-mismatch = { -brand-short-name } hat den Besuch dieser Website blockiert, weil der Signaturalgorithmus des Zertifikats für { $hostname } nicht mit dem Feld für den Signaturalgorithmus übereinstimmt.
cert-error-untrusted-default = Das Zertifikat stammt nicht aus einer vertrauenswürdigen Quelle.
cert-error-domain-mismatch = Websites bestätigen ihre Identität mit Zertifikaten. { -brand-short-name } vertraut dieser Website nicht, weil das verwendete Zertifikat nicht für { $hostname } gültig ist.
cert-error-domain-mismatch-single = Websites bestätigen ihre Identität mit Zertifikaten. { -brand-short-name } vertraut dieser Website nicht, weil das verwendete Zertifikat nicht für { $hostname } gültig ist. Das Zertifikat gilt nur für <a data-l10n-name="domain-mismatch-link">{ $alt-name }</a>.
cert-error-domain-mismatch-single-nolink = Websites bestätigen ihre Identität mit Zertifikaten. { -brand-short-name } vertraut dieser Website nicht, weil das verwendete Zertifikat nicht für { $hostname } gültig ist. Das Zertifikat gilt nur für { $alt-name }.
cert-error-domain-mismatch-multiple = Websites bestätigen ihre Identität mit Zertifikaten. { -brand-short-name } vertraut dieser Website nicht, weil das verwendete Zertifikat nicht für { $hostname } gültig ist. Das Zertifikat gilt nur für folgende Namen: { $subject-alt-names }
cert-error-expired-now = Websites bestätigen ihre Identität mit Zertifikaten, die für einen bestimmten Zeitraum gültig sind. Das Zertifikat für { $hostname } ist am { $not-after-local-time } abgelaufen.
cert-error-not-yet-valid-now = Websites bestätigen ihre Identität mit Zertifikaten, die für einen bestimmten Zeitraum gültig sind. Das Zertifikat für { $hostname } ist erst ab { $not-before-local-time } gültig.
cert-error-code-prefix = Fehlercode: { $error }
cert-error-code-prefix-link = Fehlercode: <a data-l10n-name="error-code-link">{ $error }</a>
cert-error-ssl-connection-error = Beim Verbinden mit { $hostname } ist ein Fehler aufgetreten. { $errorMessage }
cert-error-old-tls-version = Diese Website unterstützt möglicherweise das Protokoll TLS 1.2 nicht, das { -brand-short-name } mindestens voraussetzt.
cert-error-details-cert-chain-label = Zertifikatskette:
csp-xfo-blocked-long-desc = Zu Ihrer Sicherheit erlaubt { $hostname } { -brand-short-name } nicht, die Seite anzuzeigen, wenn sie in eine andere Website eingebettet ist. Um diese Seite zu sehen, müssen Sie sie in einem neuen Fenster öffnen.
connectionFailure-title = Verbindung fehlgeschlagen
deniedPortAccess-title = Diese Adresse ist eingeschränkt
dnsNotFound-title = Diese Website konnte leider nicht gefunden werden.
internet-connection-offline-title = Anscheinend gibt es ein Problem mit Ihrer Internetverbindung.
fileNotFound-title = Datei nicht gefunden
fileAccessDenied-title = Zugriff auf die Datei wurde verweigert
generic-title = Etwas ist schiefgelaufen.
captivePortal-title = Im Netzwerk anmelden
malformedURI-title = Diese Adresse scheint nicht zu stimmen.
netInterrupt-title = Die Verbindung wurde unterbrochen
notCached-title = Dokument nicht mehr verfügbar
netOffline-title = Offline-Modus
contentEncodingError-title = Fehler bei der Inhaltskodierung
unsafeContentType-title = Unsicherer Dateityp
netReset-title = Die Verbindung wurde zurückgesetzt
netTimeout-title = Zeitüberschreitung bei der Verbindung
httpErrorPage-title = Anscheinend gibt es ein Problem mit dieser Website
serverError-title = Anscheinend gibt es ein Problem mit dieser Website
unknownProtocolFound-title = Die Adresse wurde nicht verstanden
proxyConnectFailure-title = Der Proxy-Server verweigert die Verbindung
proxyResolveFailure-title = Der Proxy-Server konnte nicht gefunden werden
redirectLoop-title = Die Seite leitet nicht richtig weiter
unknownSocketType-title = Unerwartete Antwort vom Server
nssFailure2-title = Sichere Verbindung fehlgeschlagen
csp-xfo-error-title = { -brand-short-name } kann diese Seite nicht öffnen
corruptedContentErrorv2-title = Fehler: Beschädigter Inhalt
sslv3Used-title = Sichere Verbindung nicht möglich
inadequateSecurityError-title = Ihre Verbindung ist nicht sicher
blockedByPolicy-title = Gesperrte Seite
clockSkewError-title = Die Uhr Ihres Computers geht falsch
networkProtocolError-title = Fehler im Netzwerkprotokoll
nssBadCert-title = Warnung: Mögliches Sicherheitsrisiko erkannt
nssBadCert-sts-title = Verbindung nicht hergestellt: Mögliches Sicherheitsproblem
certerror-mitm-title = Software hindert { -brand-short-name } am sicheren Verbinden mit dieser Website
fp-certerror-page-title = Warnung: Sicherheitsrisiko
fp-certerror-body-title = Seien Sie vorsichtig. Etwas scheint nicht zu stimmen.
fp-certerror-why-site-dangerous = Warum wirkt die Website gefährlich?
fp-certerror-what-can-you-do = Was können Sie tun?
fp-certerror-advanced-title = Erweitert
fp-certerror-advanced-button = Erweitert
fp-certerror-hide-advanced-button = Erweitert ausblenden
fp-certerror-override-exception-button-2 = Weiter zu { $hostname } (riskant)
    .accesskey = W
fp-certerror-intro = { -brand-short-name } hat ein möglicherweise ernstes Sicherheitsproblem mit <strong>{ $hostname }</strong> erkannt. Jemand, der sich als die Website ausgibt, könnte versuchen, Daten wie Kreditkartendaten, Passwörter oder E-Mails zu stehlen.
fp-certerror-expired-into = { -brand-short-name } hat ein Sicherheitsproblem mit <strong>{ $hostname }</strong> erkannt. Entweder ist die Website nicht richtig eingerichtet oder Datum/Uhrzeit Ihres Geräts sind falsch eingestellt.
fp-certerror-transparency-intro = Jemand, der sich als <strong>{ $hostname }</strong> ausgibt, könnte versuchen, Daten wie Kreditkartendaten, Passwörter oder E-Mails zu stehlen.
fp-certerror-view-certificate-link = Zertifikat der Website anzeigen
fp-certerror-return-to-previous-page-recommended-button-2 = Zurück (empfohlen)
    .accesskey = Z
fp-certerror-revoked-why-dangerous-body = { -brand-short-name } warnt Sie vor dieser Website, weil das Zertifikat für { $hostname } widerrufen wurde und nicht mehr vertrauenswürdig ist.
fp-certerror-revoked-what-can-you-do-body = Wahrscheinlich nichts, da das Problem vermutlich bei der Website selbst liegt. Sie können beim Betreiber der Website nachfragen, ob an dem Problem gearbeitet wird.
fp-certerror-bad-domain-why-dangerous-body = Die Website erlaubt nur sichere Verbindungen, aber es gibt ein Problem mit ihrem Zertifikat. Möglicherweise versucht jemand, sich als die Website auszugeben. Websites weisen mit Zertifikaten einer Zertifizierungsstelle nach, dass sie wirklich die sind, für die sie sich ausgeben. { -brand-short-name } vertraut dieser Website nicht, weil ihr Zertifikat nicht für { $hostname } gültig ist. Das Zertifikat gilt nur für: { $validHosts }.
fp-certerror-bad-domain-what-can-you-do-body = Wahrscheinlich nichts, da das Problem vermutlich bei der Website selbst liegt. Websites weisen mit Zertifikaten einer Zertifizierungsstelle nach, dass sie wirklich die sind, für die sie sich ausgeben. Wenn Sie sich in einem Firmennetzwerk befinden, hat Ihr Support-Team möglicherweise weitere Informationen. Wenn Sie Antivirensoftware verwenden, suchen Sie nach möglichen Konflikten oder bekannten Problemen.
fp-certerror-untrusted-issuer-why-dangerous-body = { -brand-short-name } warnt Sie vor dieser Website, weil das Zertifikat für { $hostname } von einer Zertifizierungsstelle ausgestellt wurde, der nicht mehr vertraut wird.
fp-certerror-untrusted-issuer-what-can-you-do-body = Wahrscheinlich nichts, da das Problem vermutlich bei der Website selbst liegt. Sie können beim Betreiber der Website nachfragen, ob an dem Problem gearbeitet wird.
fp-certerror-unknown-issuer-why-dangerous-body = Es gibt ein Problem mit dem Zertifikat der Website. Möglicherweise versucht jemand, sich als die Website auszugeben. Websites weisen mit Zertifikaten einer Zertifizierungsstelle nach, dass sie wirklich die sind, für die sie sich ausgeben. { -brand-short-name } vertraut dieser Website nicht, weil der Aussteller des Zertifikats nicht erkennbar ist, das Zertifikat selbstsigniert ist oder die Website keine vertrauenswürdigen Zwischenzertifikate sendet.
fp-certerror-unknown-issuer-what-can-you-do-body = Wahrscheinlich nichts, da das Problem vermutlich bei der Website selbst liegt. Wenn Sie sich in einem Firmennetzwerk befinden, hat Ihr Support-Team möglicherweise weitere Informationen. Wenn Sie Antivirensoftware verwenden, muss diese eventuell für die Zusammenarbeit mit { -brand-short-name } konfiguriert werden.
fp-certerror-self-signed-why-dangerous-body = Es gibt ein Problem mit dem Zertifikat der Website. Websites weisen mit Zertifikaten einer Zertifizierungsstelle nach, dass sie wirklich die sind, für die sie sich ausgeben. Das Zertifikat dieser Website ist selbstsigniert. Es wurde nicht von einer anerkannten Zertifizierungsstelle ausgestellt, daher wird ihm standardmäßig nicht vertraut.
fp-certerror-self-signed-what-can-you-do-body = Nicht viel. Wahrscheinlich liegt das Problem bei der Website selbst.
fp-certerror-self-signed-important-note = WICHTIGER HINWEIS: Wenn Sie diese Website in einem Firmen-Intranet besuchen möchten, verwendet Ihre IT-Abteilung möglicherweise selbstsignierte Zertifikate. Sie kann Ihnen helfen, deren Echtheit zu überprüfen.
fp-certerror-expired-why-dangerous-body = Websites weisen mit Zertifikaten einer Zertifizierungsstelle nach, dass sie wirklich die sind, für die sie sich ausgeben. { -brand-short-name } vertraut dieser Website nicht, weil das Zertifikat anscheinend am { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } abgelaufen ist.
fp-certerror-not-yet-valid-why-dangerous-body = Websites weisen mit Zertifikaten einer Zertifizierungsstelle nach, dass sie wirklich die sind, für die sie sich ausgeben. { -brand-short-name } vertraut dieser Website nicht, weil das Zertifikat anscheinend erst ab dem { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } gültig ist.
fp-certerror-expired-what-can-you-do-body = Die Uhr Ihres Geräts ist auf den { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } eingestellt. Wenn das stimmt, liegt das Sicherheitsproblem wahrscheinlich bei der Website selbst. Wenn es falsch ist, können Sie es in den Systemeinstellungen Ihres Geräts ändern.
fp-cert-error-code = Fehlercode: { $error }
fp-certerror-transparency-why-dangerous-body = { -brand-short-name } vertraut { $hostname } nicht, weil die Website nicht nachweisen konnte, dass sie die Anforderungen an öffentliche Zertifikatstransparenz erfüllt.
fp-certerror-transparency-what-can-you-do-body = Wahrscheinlich nichts, da das Problem vermutlich bei der Website selbst liegt.
fp-learn-more-about-secure-connection-failures = Weitere Informationen zu fehlgeschlagenen sicheren Verbindungen
fp-learn-more-about-cert-issues = Weitere Informationen zu dieser Art von Zertifikatproblemen
fp-learn-more-about-time-related-errors = Weitere Informationen zum Beheben zeitbedingter Fehler
fp-certerror-pkix-not-yet-valid-why-dangerous-body = { -brand-short-name } vertraut dieser Website nicht, weil das Zertifikat anscheinend erst ab { DATETIME($date, timeStyle: "short") } am { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } gültig ist.
fp-certerror-pkix-not-yet-valid-what-can-you-do-body = Die Uhr Ihres Geräts ist auf { DATETIME($date, timeStyle: "short") } { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") } eingestellt. Wenn das stimmt, liegt das Sicherheitsproblem wahrscheinlich bei der Website selbst. Wenn es falsch ist, können Sie es in den Systemeinstellungen Ihres Geräts ändern.
fp-certerror-invalid-cert-why-dangerous = Der Betreiber von { $hostname } hat die Website nicht richtig eingerichtet, daher kann keine sichere Verbindung hergestellt werden.
fp-certerror-clock-skew-intro = Laut Ihrem Computer ist heute der { DATETIME($now, dateStyle: "medium") }. Dadurch kann { -brand-short-name } keine sichere Verbindung herstellen. Um <strong>{ $hostname }</strong> zu besuchen, stellen Sie in den Systemeinstellungen Datum, Uhrzeit und Zeitzone richtig ein und laden Sie die Seite anschließend neu.
fp-certerror-clock-skew-what-can-you-do-body = Stellen Sie in den Systemeinstellungen Ihres Computers Datum, Uhrzeit und Zeitzone richtig ein. Laut Ihrem Computer ist heute der { DATETIME($now, dateStyle: "medium") }.

### en-US

## Variables:
##   $hostname (string) - Hostname of the website with cert error.

# Variables:
#   $hasHSTS (Boolean) - Indicates whether HSTS header is present.
cert-error-details-hsts-label = HTTP Strict Transport Security: { $hasHSTS }

# Variables:
#   $hasHPKP (Boolean) - Indicates whether HPKP header is present.
cert-error-details-key-pinning-label = HTTP Public Key Pinning: { $hasHPKP }

## Messages used for certificate error titles

## Felt Privacy V1 Strings

## Variables:
##   $hostname (String) - Hostname of the website to which the user was trying to connect.

##

# Variables:
#   $datetime (Date) - Current datetime.
fp-datetime = { DATETIME($datetime, month: "short", year: "numeric", day: "numeric") } { DATETIME($datetime, timeStyle: "long") }
