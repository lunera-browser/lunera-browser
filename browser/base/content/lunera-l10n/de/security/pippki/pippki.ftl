# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

password-quality-meter = Passwort-Qualitätsmessung
change-device-password-window =
    .title = Passwort ändern
change-password-token = Kryptographie-Modul: { $tokenName }
change-password-old = Aktuelles Passwort:
change-password-new = Neues Passwort:
change-password-reenter = Neues Passwort (nochmals):
pippki-failed-pw-change = Das Passwort konnte nicht geändert werden.
pippki-incorrect-pw = Du hast nicht das richtige aktuelle Passwort eingegeben. Bitte versuche es erneut.
pippki-pw-change-ok = Passwort erfolgreich geändert.
pippki-pw-empty-warning = Deine gespeicherten Passwörter und privaten Schlüssel werden nicht geschützt.
pippki-pw-erased-ok = Du hast dein Passwort gelöscht. { pippki-pw-empty-warning }
pippki-pw-not-wanted = Warnung: Du hast dich entschieden, kein Passwort zu verwenden. { pippki-pw-empty-warning }
pippki-pw-change2empty-in-fips-mode = Du befindest dich derzeit im FIPS-Modus. FIPS erfordert ein nicht leeres Passwort.
reset-primary-password-window2 =
    .title = Hauptpasswort zurücksetzen
    .style = min-width: 40em
reset-password-button-label =
    .label = Zurücksetzen
reset-primary-password-text = Wenn du dein Hauptpasswort zurücksetzt, gehen alle gespeicherten Web- und E-Mail-Passwörter, persönlichen Zertifikate und privaten Schlüssel verloren. Möchtest du dein Hauptpasswort wirklich zurücksetzen?
pippki-reset-password-confirmation-title = Hauptpasswort zurücksetzen
pippki-reset-password-confirmation-message = Dein Hauptpasswort wurde zurückgesetzt.
download-cert-window2 =
    .title = Herunterladen des Zertifikats
    .style = min-width: 46em
download-cert-message = Du wurdest gebeten, einer neuen Zertifizierungsstelle (CA) zu vertrauen.
download-cert-trust-ssl =
    .label = Dieser CA vertrauen, um Websites zu identifizieren.
download-cert-trust-email =
    .label = Dieser CA vertrauen, um E-Mail-Nutzer zu identifizieren.
download-cert-message-desc = Bevor du dieser CA für einen beliebigen Zweck vertraust, solltest du ihr Zertifikat sowie ihre Richtlinien und Verfahren (falls verfügbar) prüfen.
download-cert-view-cert =
    .label = Ansehen
download-cert-view-text = CA-Zertifikat prüfen
client-auth-window =
    .title = Benutzer-Identifikationsanfrage
client-auth-send-no-certificate =
    .label = Kein Zertifikat senden
client-auth-site-identification = „{ $hostname }“ verlangt, dass du dich mit einem Zertifikat identifizierst:
client-auth-cert-details = Details des ausgewählten Zertifikats:
client-auth-cert-details-issued-to = Ausgestellt für: { $issuedTo }
client-auth-cert-details-serial-number = Seriennummer: { $serialNumber }
client-auth-cert-details-validity-period = Gültig von { $notBefore } bis { $notAfter }
client-auth-cert-details-key-usages = Schlüsselverwendung: { $keyUsages }
client-auth-cert-details-email-addresses = E-Mail-Adressen: { $emailAddresses }
client-auth-cert-details-issued-by = Ausgestellt von: { $issuedBy }
client-auth-cert-details-stored-on = Gespeichert auf: { $storedOn }
client-auth-cert-remember-label = Diese Entscheidung merken:
client-auth-cert-remember-never =
    .label = Einmalig
client-auth-cert-remember-always =
    .label = Dauerhaft
client-auth-cert-remember-temporarily =
    .label = Für diese Sitzung
set-password-window =
    .title = Passwort für Zertifikat-Sicherung wählen
set-password-message = Das hier festgelegte Passwort schützt die Sicherungsdatei, die du gerade erstellst. Du musst es festlegen, um mit der Sicherung fortzufahren.
set-password-backup-pw =
    .value = Passwort für Zertifikat-Sicherung:
set-password-repeat-backup-pw =
    .value = Passwort für Zertifikat-Sicherung (nochmals):
set-password-reminder = Wichtig: Wenn du das Passwort für deine Zertifikat-Sicherung vergisst, kannst du diese Sicherung später nicht wiederherstellen. Bitte bewahre es an einem sicheren Ort auf.
protected-auth-window =
    .title = Geschützte Authentifizierung
protected-auth-prompt = Bitte authentifiziere dich gegenüber dem Kryptographie-Modul ({ $tokenName }). Die Vorgehensweise hängt vom Gerät ab (zum Beispiel per Fingerabdruckleser oder durch Eingabe eines Codes über ein Tastenfeld).

### en-US

## Change Password dialog

## Reset Primary Password dialog

## Downloading cert dialog

## Client Authentication Ask dialog

## Set password (p12) dialog

## Protected authentication dialog
