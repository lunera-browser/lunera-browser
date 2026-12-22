# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certmgr-title =
    .title = Správce certifikátů
certmgr-tab-mine =
    .label = Vaše certifikáty
certmgr-tab-remembered =
    .label = Rozhodnutí o ověření
certmgr-tab-people =
    .label = Lidé
certmgr-tab-servers =
    .label = Servery
certmgr-tab-ca =
    .label = Autority
certmgr-mine = Máte certifikáty od těchto organizací, které vás identifikují
certmgr-remembered = Tyto certifikáty slouží k vaší identifikaci vůči webovým stránkám
certmgr-people = Máte uložené certifikáty, které identifikují tyto osoby
certmgr-server = Tyto položky určují výjimky z chyb certifikátů serverů
certmgr-ca = Máte uložené certifikáty, které identifikují tyto certifikační autority
certmgr-edit-ca-cert2 =
    .title = Upravit nastavení důvěry certifikátu CA
    .style = min-width: 48em;
certmgr-edit-cert-edit-trust = Upravit nastavení důvěry:
certmgr-edit-cert-trust-ssl =
    .label = Tento certifikát může identifikovat webové stránky.
certmgr-edit-cert-trust-email =
    .label = Tento certifikát může identifikovat uživatele pošty.
certmgr-delete-cert2 =
    .title = Smazat certifikát
    .style = min-width: 48em; min-height: 24em;
certmgr-cert-host =
    .label = Hostitel
certmgr-cert-name =
    .label = Název certifikátu
certmgr-token-name =
    .label = Bezpečnostní zařízení
certmgr-begins-label =
    .label = Platí od
certmgr-expires-label =
    .label = Platí do
certmgr-email =
    .label = E-mailová adresa
certmgr-serial =
    .label = Sériové číslo
certmgr-fingerprint-sha-256 =
    .label = Otisk SHA-256
certmgr-view =
    .label = Zobrazit…
    .accesskey = Z
certmgr-edit =
    .label = Upravit důvěru…
    .accesskey = U
certmgr-export =
    .label = Exportovat…
    .accesskey = x
certmgr-delete =
    .label = Smazat…
    .accesskey = S
certmgr-delete-builtin =
    .label = Smazat nebo nedůvěřovat…
    .accesskey = S
certmgr-backup =
    .label = Zálohovat…
    .accesskey = h
certmgr-backup-all =
    .label = Zálohovat vše…
    .accesskey = v
certmgr-restore =
    .label = Importovat…
    .accesskey = I
certmgr-add-exception =
    .label = Přidat výjimku…
    .accesskey = P
exception-mgr =
    .title = Přidat bezpečnostní výjimku
exception-mgr-extra-button =
    .label = Potvrdit bezpečnostní výjimku
    .accesskey = P
exception-mgr-supplemental-warning = Důvěryhodné banky, obchody a jiné veřejné stránky po vás tohle chtít nebudou.
exception-mgr-cert-location-url =
    .value = Umístění:
exception-mgr-cert-location-download =
    .label = Získat certifikát
    .accesskey = Z
exception-mgr-cert-status-view-cert =
    .label = Zobrazit…
    .accesskey = b
exception-mgr-permanent =
    .label = Uložit tuto výjimku trvale
    .accesskey = t
pk11-bad-password = Zadané heslo není správné.
pkcs12-decode-err = Soubor se nepodařilo dekódovat. Buď není ve formátu PKCS #12, je poškozený, nebo jste zadali nesprávné heslo.
pkcs12-unknown-err-restore = Soubor PKCS #12 se z neznámého důvodu nepodařilo obnovit.
pkcs12-unknown-err-backup = Záložní soubor PKCS #12 se z neznámého důvodu nepodařilo vytvořit.
pkcs12-unknown-err = Operace PKCS #12 z neznámého důvodu selhala.
pkcs12-info-no-smartcard-backup = Certifikáty z hardwarového bezpečnostního zařízení, například čipové karty, nelze zálohovat.
pkcs12-dup-data = Certifikát a soukromý klíč už na bezpečnostním zařízení existují.
choose-p12-backup-file-dialog = Název záložního souboru
file-browse-pkcs12-spec = Soubory PKCS12
choose-p12-restore-file-dialog = Soubor certifikátu k importu
file-browse-certificate-spec = Soubory certifikátů
import-ca-certs-prompt = Vyberte soubor obsahující certifikát(y) CA k importu
import-email-cert-prompt = Vyberte soubor obsahující e-mailový certifikát jiné osoby k importu
edit-trust-ca = Certifikát „{ $certName }“ představuje certifikační autoritu.
delete-user-cert-title =
    .title = Smazat vaše certifikáty
delete-user-cert-confirm = Opravdu chcete tyto certifikáty smazat?
delete-user-cert-impact = Pokud smažete některý ze svých certifikátů, už se jím nebudete moci prokázat.
delete-ssl-override-title =
    .title = Smazat výjimku certifikátu serveru
delete-ssl-override-confirm = Opravdu chcete smazat tuto výjimku serveru?
delete-ssl-override-impact = Smazáním výjimky serveru obnovíte obvyklé bezpečnostní kontroly tohoto serveru a budete po něm vyžadovat platný certifikát.
delete-ca-cert-title =
    .title = Smazat certifikáty CA nebo jim nedůvěřovat
delete-ca-cert-confirm = Chcete smazat tyto certifikáty CA. U vestavěných certifikátů se odebere veškerá důvěra, což má stejný účinek. Opravdu je chcete smazat nebo jim nedůvěřovat?
delete-ca-cert-impact = Pokud certifikát certifikační autority (CA) smažete nebo mu přestanete důvěřovat, tato aplikace už nebude důvěřovat žádným certifikátům vydaným touto CA.
delete-email-cert-title =
    .title = Smazat e-mailové certifikáty
delete-email-cert-confirm = Opravdu chcete smazat e-mailové certifikáty těchto osob?
delete-email-cert-impact = Pokud smažete e-mailový certifikát některé osoby, už jí nebudete moci posílat šifrované e-maily.
cert-with-serial =
    .value = Certifikát se sériovým číslem: { $serialNumber }
send-no-client-certificate = Neposílat žádný klientský certifikát
no-cert-stored-for-override = (neuloženo)
certificate-not-available = (nedostupné)
permanent-override = Trvalá
temporary-override = Dočasná
add-exception-branded-warning = Chystáte se změnit způsob, jakým { -brand-short-name } identifikuje tento server.
add-exception-invalid-header = Tento server se pokouší identifikovat neplatnými informacemi.
add-exception-domain-mismatch-short = Nesprávný server
add-exception-domain-mismatch-long = Certifikát patří jinému serveru, což může znamenat, že se někdo pokouší za tento server vydávat.
add-exception-expired-short = Zastaralé informace
add-exception-expired-long = Certifikát momentálně není platný. Mohl být odcizen nebo ztracen a někdo se jím může za tento server vydávat.
add-exception-unverified-or-bad-signature-short = Neznámá identita
add-exception-unverified-or-bad-signature-long = Certifikát není důvěryhodný, protože nebylo ověřeno, že ho bezpečným podpisem vydala důvěryhodná autorita.
add-exception-valid-short = Platný certifikát
add-exception-valid-long = Tento server poskytuje platnou a ověřenou identifikaci. Výjimku není třeba přidávat.
add-exception-checking-short = Ověřování informací
add-exception-checking-long = Probíhá pokus o identifikaci tohoto serveru…
add-exception-no-cert-short = Informace nejsou k dispozici
add-exception-no-cert-long = Stav identifikace tohoto serveru se nepodařilo zjistit.
save-cert-as = Uložit certifikát do souboru
cert-format-base64 = Certifikát X.509 (PEM)
cert-format-base64-chain = Certifikát X.509 s řetězcem (PEM)
cert-format-der = Certifikát X.509 (DER)
cert-format-pkcs7 = Certifikát X.509 (PKCS#7)
cert-format-pkcs7-chain = Certifikát X.509 s řetězcem (PKCS#7)
write-file-failure = Chyba souboru

### en-US

certmgr-cert-server =
    .label = Server

## PKCS#12 file dialogs

## Import certificate(s) file dialog

## For editing certificates trust

## For Deleting Certificates

## Used to show whether an override is temporary or permanent

## Add Security Exception dialog

## Certificate export "Save as" and error dialogs
