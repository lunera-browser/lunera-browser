# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certmgr-title =
    .title = Zertifikatverwaltung
certmgr-tab-mine =
    .label = Ihre Zertifikate
certmgr-tab-remembered =
    .label = Authentifizierungs-Entscheidungen
certmgr-tab-people =
    .label = Personen
certmgr-tab-servers =
    .label = Server
certmgr-tab-ca =
    .label = Zertifizierungsstellen
certmgr-mine = Sie haben Zertifikate dieser Organisationen, die Sie identifizieren
certmgr-remembered = Diese Zertifikate werden verwendet, um Sie gegenüber Websites zu identifizieren
certmgr-people = Sie haben Zertifikate gespeichert, die diese Personen identifizieren
certmgr-server = Diese Einträge identifizieren Ausnahmen für fehlerhafte Server-Zertifikate
certmgr-ca = Sie haben Zertifikate gespeichert, die diese Zertifizierungsstellen identifizieren
certmgr-edit-ca-cert2 =
    .title = Vertrauenseinstellungen des CA-Zertifikats bearbeiten
    .style = min-width: 48em;
certmgr-edit-cert-edit-trust = Vertrauenseinstellungen bearbeiten:
certmgr-edit-cert-trust-ssl =
    .label = Dieses Zertifikat kann Websites identifizieren.
certmgr-edit-cert-trust-email =
    .label = Dieses Zertifikat kann E-Mail-Nutzer identifizieren.
certmgr-delete-cert2 =
    .title = Zertifikat löschen
    .style = min-width: 48em; min-height: 24em;
certmgr-cert-name =
    .label = Zertifikatname
certmgr-token-name =
    .label = Kryptographie-Modul
certmgr-begins-label =
    .label = Gültig ab
certmgr-expires-label =
    .label = Gültig bis
certmgr-email =
    .label = E-Mail-Adresse
certmgr-serial =
    .label = Seriennummer
certmgr-fingerprint-sha-256 =
    .label = SHA-256-Fingerabdruck
certmgr-view =
    .label = Ansehen…
    .accesskey = A
certmgr-edit =
    .label = Vertrauen bearbeiten…
    .accesskey = b
certmgr-export =
    .label = Exportieren…
    .accesskey = x
certmgr-delete =
    .label = Löschen…
    .accesskey = L
certmgr-delete-builtin =
    .label = Löschen oder Vertrauen entziehen…
    .accesskey = L
certmgr-backup =
    .label = Sichern…
    .accesskey = S
certmgr-backup-all =
    .label = Alle sichern…
    .accesskey = e
certmgr-restore =
    .label = Importieren…
    .accesskey = m
certmgr-add-exception =
    .label = Ausnahme hinzufügen…
    .accesskey = h
exception-mgr =
    .title = Sicherheits-Ausnahme hinzufügen
exception-mgr-extra-button =
    .label = Sicherheits-Ausnahme bestätigen
    .accesskey = b
exception-mgr-supplemental-warning = Seriöse Banken, Geschäfte und andere öffentliche Websites werden Sie nicht auffordern, dies zu tun.
exception-mgr-cert-location-url =
    .value = Adresse:
exception-mgr-cert-location-download =
    .label = Zertifikat herunterladen
    .accesskey = Z
exception-mgr-cert-status-view-cert =
    .label = Ansehen…
    .accesskey = A
exception-mgr-permanent =
    .label = Diese Ausnahme dauerhaft speichern
    .accesskey = d
pk11-bad-password = Das eingegebene Passwort war falsch.
pkcs12-decode-err = Die Datei konnte nicht dekodiert werden. Entweder ist sie nicht im PKCS#12-Format, sie wurde beschädigt oder das eingegebene Passwort war falsch.
pkcs12-unknown-err-restore = Die PKCS#12-Datei konnte aus unbekannten Gründen nicht wiederhergestellt werden.
pkcs12-unknown-err-backup = Die PKCS#12-Sicherungsdatei konnte aus unbekannten Gründen nicht erstellt werden.
pkcs12-unknown-err = Die PKCS#12-Operation ist aus unbekannten Gründen fehlgeschlagen.
pkcs12-info-no-smartcard-backup = Zertifikate auf einem Hardware-Kryptographie-Modul wie einer Smartcard können nicht gesichert werden.
pkcs12-dup-data = Das Zertifikat und der private Schlüssel sind auf dem Kryptographie-Modul bereits vorhanden.
choose-p12-backup-file-dialog = Dateiname der Sicherung
file-browse-pkcs12-spec = PKCS12-Dateien
choose-p12-restore-file-dialog = Zu importierende Zertifikatdatei
file-browse-certificate-spec = Zertifikatdateien
import-ca-certs-prompt = Wählen Sie die Datei mit den zu importierenden CA-Zertifikaten
import-email-cert-prompt = Wählen Sie die Datei mit dem zu importierenden E-Mail-Zertifikat einer Person
edit-trust-ca = Das Zertifikat „{ $certName }“ repräsentiert eine Zertifizierungsstelle.
delete-user-cert-title =
    .title = Ihre Zertifikate löschen
delete-user-cert-confirm = Möchten Sie diese Zertifikate wirklich löschen?
delete-user-cert-impact = Wenn Sie eines Ihrer eigenen Zertifikate löschen, können Sie sich damit nicht mehr identifizieren.
delete-ssl-override-title =
    .title = Ausnahme für Server-Zertifikat löschen
delete-ssl-override-confirm = Möchten Sie diese Server-Ausnahme wirklich löschen?
delete-ssl-override-impact = Wenn Sie eine Server-Ausnahme löschen, gelten für diesen Server wieder die üblichen Sicherheitsprüfungen und er muss ein gültiges Zertifikat verwenden.
delete-ca-cert-title =
    .title = CA-Zertifikate löschen oder Vertrauen entziehen
delete-ca-cert-confirm = Sie möchten diese CA-Zertifikate löschen. Integrierten Zertifikaten wird das gesamte Vertrauen entzogen, was dieselbe Wirkung hat. Möchten Sie die Zertifikate wirklich löschen oder ihnen das Vertrauen entziehen?
delete-ca-cert-impact = Wenn Sie das Zertifikat einer Zertifizierungsstelle (CA) löschen oder ihm das Vertrauen entziehen, vertraut diese Anwendung keinen Zertifikaten mehr, die von dieser CA ausgestellt wurden.
delete-email-cert-title =
    .title = E-Mail-Zertifikate löschen
delete-email-cert-confirm = Möchten Sie die E-Mail-Zertifikate dieser Personen wirklich löschen?
delete-email-cert-impact = Wenn Sie das E-Mail-Zertifikat einer Person löschen, können Sie dieser Person keine verschlüsselten E-Mails mehr senden.
cert-with-serial =
    .value = Zertifikat mit Seriennummer: { $serialNumber }
send-no-client-certificate = Kein Client-Zertifikat senden
no-cert-stored-for-override = (Nicht gespeichert)
certificate-not-available = (Nicht verfügbar)
permanent-override = Dauerhaft
temporary-override = Temporär
add-exception-branded-warning = Sie sind dabei, die Identifizierung dieser Website durch { -brand-short-name } zu übergehen.
add-exception-invalid-header = Diese Website versucht, sich mit ungültigen Informationen zu identifizieren.
add-exception-domain-mismatch-short = Falsche Website
add-exception-domain-mismatch-long = Das Zertifikat gehört zu einer anderen Website. Möglicherweise versucht jemand, sich als diese Website auszugeben.
add-exception-expired-short = Veraltete Informationen
add-exception-expired-long = Das Zertifikat ist derzeit nicht gültig. Es wurde möglicherweise gestohlen oder ist verloren gegangen und könnte von jemandem verwendet werden, um sich als diese Website auszugeben.
add-exception-unverified-or-bad-signature-short = Unbekannte Identität
add-exception-unverified-or-bad-signature-long = Dem Zertifikat wird nicht vertraut, weil nicht bestätigt wurde, dass es von einer vertrauenswürdigen Stelle mit einer sicheren Signatur ausgestellt wurde.
add-exception-valid-short = Gültiges Zertifikat
add-exception-valid-long = Diese Website bietet eine gültige, verifizierte Identifikation. Es ist nicht notwendig, eine Ausnahme hinzuzufügen.
add-exception-checking-short = Informationen werden überprüft
add-exception-checking-long = Es wird versucht, diese Website zu identifizieren…
add-exception-no-cert-short = Keine Informationen verfügbar
add-exception-no-cert-long = Der Identifikationsstatus dieser Website konnte nicht ermittelt werden.
save-cert-as = Zertifikat in Datei speichern
cert-format-base64 = X.509-Zertifikat (PEM)
cert-format-base64-chain = X.509-Zertifikat mit Kette (PEM)
cert-format-der = X.509-Zertifikat (DER)
cert-format-pkcs7 = X.509-Zertifikat (PKCS#7)
cert-format-pkcs7-chain = X.509-Zertifikat mit Kette (PKCS#7)
write-file-failure = Dateifehler

### en-US

certmgr-cert-host =
    .label = Host

certmgr-cert-server =
    .label = Server

## PKCS#12 file dialogs

## Import certificate(s) file dialog

## For editing certificates trust

## For Deleting Certificates

## Used to show whether an override is temporary or permanent

## Add Security Exception dialog

## Certificate export "Save as" and error dialogs
