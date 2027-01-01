# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certmgr-title =
    .title = Certificaatbeheerder
certmgr-tab-mine =
    .label = Je certificaten
certmgr-tab-remembered =
    .label = Authenticatiebeslissingen
certmgr-tab-people =
    .label = Personen
certmgr-tab-ca =
    .label = Organisaties
certmgr-mine = Je hebt certificaten van deze organisaties waarmee je wordt geïdentificeerd
certmgr-remembered = Deze certificaten worden gebruikt om je bij websites te identificeren
certmgr-people = Je hebt certificaten opgeslagen die deze personen identificeren
certmgr-server = Deze vermeldingen zijn uitzonderingen op fouten in servercertificaten
certmgr-ca = Je hebt certificaten opgeslagen die deze certificaatautoriteiten identificeren
certmgr-edit-ca-cert2 =
    .title = Vertrouwensinstellingen van CA-certificaat bewerken
    .style = min-width: 48em;
certmgr-edit-cert-edit-trust = Vertrouwensinstellingen bewerken:
certmgr-edit-cert-trust-ssl =
    .label = Dit certificaat kan websites identificeren.
certmgr-edit-cert-trust-email =
    .label = Dit certificaat kan e-mailgebruikers identificeren.
certmgr-delete-cert2 =
    .title = Certificaat verwijderen
    .style = min-width: 48em; min-height: 24em;
certmgr-cert-name =
    .label = Certificaatnaam
certmgr-token-name =
    .label = Beveiligingsapparaat
certmgr-begins-label =
    .label = Geldig vanaf
certmgr-expires-label =
    .label = Verloopt op
certmgr-email =
    .label = E-mailadres
certmgr-serial =
    .label = Serienummer
certmgr-fingerprint-sha-256 =
    .label = SHA-256-vingerafdruk
certmgr-view =
    .label = Bekijken…
    .accesskey = B
certmgr-edit =
    .label = Vertrouwen bewerken…
    .accesskey = V
certmgr-export =
    .label = Exporteren…
    .accesskey = x
certmgr-delete =
    .label = Verwijderen…
    .accesskey = w
certmgr-delete-builtin =
    .label = Verwijderen of niet vertrouwen…
    .accesskey = w
certmgr-backup =
    .label = Reservekopie maken…
    .accesskey = R
certmgr-backup-all =
    .label = Reservekopie van alles maken…
    .accesskey = a
certmgr-restore =
    .label = Importeren…
    .accesskey = m
certmgr-add-exception =
    .label = Uitzondering toevoegen…
    .accesskey = U
exception-mgr =
    .title = Beveiligingsuitzondering toevoegen
exception-mgr-extra-button =
    .label = Beveiligingsuitzondering bevestigen
    .accesskey = B
exception-mgr-supplemental-warning = Legitieme banken, winkels en andere openbare websites zullen je niet vragen dit te doen.
exception-mgr-cert-location-url =
    .value = Locatie:
exception-mgr-cert-location-download =
    .label = Certificaat ophalen
    .accesskey = C
exception-mgr-cert-status-view-cert =
    .label = Bekijken…
    .accesskey = k
exception-mgr-permanent =
    .label = Deze uitzondering permanent opslaan
    .accesskey = p
pk11-bad-password = Het ingevoerde wachtwoord is onjuist.
pkcs12-decode-err = Het bestand kan niet worden gedecodeerd. Het heeft niet de indeling PKCS #12, is beschadigd of het ingevoerde wachtwoord is onjuist.
pkcs12-unknown-err-restore = Het PKCS #12-bestand kan om onbekende redenen niet worden hersteld.
pkcs12-unknown-err-backup = Het PKCS #12-reservekopiebestand kan om onbekende redenen niet worden gemaakt.
pkcs12-unknown-err = De PKCS #12-bewerking is om onbekende redenen mislukt.
pkcs12-info-no-smartcard-backup = Van certificaten op een hardwarematig beveiligingsapparaat, zoals een smartcard, kan geen reservekopie worden gemaakt.
pkcs12-dup-data = Het certificaat en de privésleutel bestaan al op het beveiligingsapparaat.
choose-p12-backup-file-dialog = Bestandsnaam voor reservekopie
file-browse-pkcs12-spec = PKCS12-bestanden
choose-p12-restore-file-dialog = Te importeren certificaatbestand
file-browse-certificate-spec = Certificaatbestanden
import-ca-certs-prompt = Selecteer het bestand met CA-certificaten om te importeren
import-email-cert-prompt = Selecteer het bestand met iemands e-mailcertificaat om te importeren
edit-trust-ca = Het certificaat ‘{ $certName }’ vertegenwoordigt een certificaatautoriteit.
delete-user-cert-title =
    .title = Je certificaten verwijderen
delete-user-cert-confirm = Weet je zeker dat je deze certificaten wilt verwijderen?
delete-user-cert-impact = Als je een van je eigen certificaten verwijdert, kun je het niet meer gebruiken om jezelf te identificeren.
delete-ssl-override-title =
    .title = Uitzondering voor servercertificaat verwijderen
delete-ssl-override-confirm = Weet je zeker dat je deze serveruitzondering wilt verwijderen?
delete-ssl-override-impact = Als je een serveruitzondering verwijdert, herstel je de gebruikelijke veiligheidscontroles voor die server en moet deze een geldig certificaat gebruiken.
delete-ca-cert-title =
    .title = CA-certificaten verwijderen of niet vertrouwen
delete-ca-cert-confirm = Je hebt gevraagd deze CA-certificaten te verwijderen. Bij ingebouwde certificaten wordt al het vertrouwen ingetrokken, wat hetzelfde effect heeft. Weet je zeker dat je ze wilt verwijderen of niet meer wilt vertrouwen?
delete-ca-cert-impact = Als je een certificaat van een certificaatautoriteit (CA) verwijdert of niet meer vertrouwt, vertrouwt deze toepassing geen certificaten meer die door die CA zijn uitgegeven.
delete-email-cert-title =
    .title = E-mailcertificaten verwijderen
delete-email-cert-confirm = Weet je zeker dat je de e-mailcertificaten van deze personen wilt verwijderen?
delete-email-cert-impact = Als je het e-mailcertificaat van een persoon verwijdert, kun je die persoon geen versleutelde e-mail meer sturen.
cert-with-serial =
    .value = Certificaat met serienummer: { $serialNumber }
send-no-client-certificate = Geen clientcertificaat verzenden
no-cert-stored-for-override = (Niet opgeslagen)
certificate-not-available = (Niet beschikbaar)
temporary-override = Tijdelijk
add-exception-branded-warning = Je staat op het punt te wijzigen hoe { -brand-short-name } deze website identificeert.
add-exception-invalid-header = Deze website probeert zich met ongeldige informatie te identificeren.
add-exception-domain-mismatch-short = Verkeerde website
add-exception-domain-mismatch-long = Het certificaat hoort bij een andere website. Dit kan betekenen dat iemand zich als deze website probeert voor te doen.
add-exception-expired-short = Verouderde informatie
add-exception-expired-long = Het certificaat is momenteel niet geldig. Het kan gestolen of verloren zijn en door iemand worden gebruikt om zich als deze website voor te doen.
add-exception-unverified-or-bad-signature-short = Onbekende identiteit
add-exception-unverified-or-bad-signature-long = Het certificaat wordt niet vertrouwd, omdat niet is geverifieerd dat het door een vertrouwde autoriteit met een veilige handtekening is uitgegeven.
add-exception-valid-short = Geldig certificaat
add-exception-valid-long = Deze website biedt een geldige, geverifieerde identificatie. Je hoeft geen uitzondering toe te voegen.
add-exception-checking-short = Informatie controleren
add-exception-checking-long = Poging om deze website te identificeren…
add-exception-no-cert-short = Geen informatie beschikbaar
add-exception-no-cert-long = Kan de identificatiestatus van deze website niet ophalen.
save-cert-as = Certificaat opslaan in bestand
cert-format-base64 = X.509-certificaat (PEM)
cert-format-base64-chain = X.509-certificaat met keten (PEM)
cert-format-der = X.509-certificaat (DER)
cert-format-pkcs7 = X.509-certificaat (PKCS#7)
cert-format-pkcs7-chain = X.509-certificaat met keten (PKCS#7)
write-file-failure = Bestandsfout

### en-US

certmgr-tab-servers =
    .label = Servers

certmgr-cert-host =
    .label = Host

certmgr-cert-server =
    .label = Server

## PKCS#12 file dialogs

## Import certificate(s) file dialog

## For editing certificates trust

## For Deleting Certificates

## Used to show whether an override is temporary or permanent

permanent-override = Permanent

## Add Security Exception dialog

## Certificate export "Save as" and error dialogs
