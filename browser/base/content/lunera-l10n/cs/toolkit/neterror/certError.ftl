# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

cert-error-intro = Server { $hostname } používá neplatný bezpečnostní certifikát.
cert-error-mitm-intro = Weby prokazují svou identitu pomocí certifikátů, které vydávají certifikační autority.
cert-error-mitm-mozilla = { -brand-short-name } se opírá o neziskovou organizaci Mozilla, která spravuje zcela otevřené úložiště certifikačních autorit (CA). Toto úložiště pomáhá zajistit, aby certifikační autority dodržovaly osvědčené postupy pro bezpečnost uživatelů.
cert-error-mitm-connection = { -brand-short-name } k ověřování zabezpečení připojení používá úložiště CA Mozilla, nikoli certifikáty dodané operačním systémem uživatele. Pokud tedy antivirový program nebo síť zachytává připojení pomocí certifikátu od CA, která v úložišti CA Mozilla není, je připojení považováno za nebezpečné.
cert-error-trust-unknown-issuer-intro = Někdo se může pokoušet vydávat za tento server a neměli byste pokračovat.
cert-error-trust-unknown-issuer = Weby prokazují svou identitu pomocí certifikátů. { -brand-short-name } nedůvěřuje serveru { $hostname }, protože vydavatel jeho certifikátu je neznámý, certifikát je podepsaný sám sebou nebo server neposílá správné zprostředkující certifikáty.
cert-error-trust-cert-invalid = Certifikát není důvěryhodný, protože byl vydán s neplatným certifikátem CA.
cert-error-trust-untrusted-issuer = Certifikát není důvěryhodný, protože není důvěryhodný certifikát vydavatele.
cert-error-trust-signature-algorithm-disabled = Certifikát není důvěryhodný, protože byl podepsán algoritmem, který je kvůli nedostatečné bezpečnosti zakázán.
cert-error-trust-expired-issuer = Certifikát není důvěryhodný, protože platnost certifikátu vydavatele vypršela.
cert-error-trust-self-signed = Certifikát není důvěryhodný, protože je podepsaný sám sebou.
cert-error-trust-certificate-transparency = { -brand-short-name } nedůvěřuje serveru { $hostname }, protože nedokázal, že splňuje požadavky na veřejnou transparentnost certifikátů.
cert-error-revoked-certificate = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } byl odvolán a už není důvěryhodný.
cert-error-bad-signature = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože podpis certifikátu poskytnutého pro { $hostname } není platný.
cert-error-key-pinning-failure = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } používá jiný veřejný klíč, než se očekávalo.
cert-error-bad-der = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } není správně zakódován.
cert-error-cert-not-in-name-space = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } nedodržuje omezení názvů certifikátu, který ho vydal.
cert-error-inadequate-cert-type = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } nesmí webový server používat.
cert-error-path-len-constraint-invalid = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } má v cestě ke kořenovému certifikátu příliš mnoho zprostředkujících certifikátů.
cert-error-invalid-key = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } má neplatný klíč. Nejspíš je příliš krátký na to, aby byl bezpečný.
cert-error-unknown-critical-extension = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } obsahuje nepodporované kritické rozšíření.
cert-error-extension-value-invalid = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } obsahuje neplatné rozšíření.
cert-error-untrusted-issuer = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } vydala certifikační autorita, která už není důvěryhodná.
cert-error-untrusted-cert = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } je označen jako nedůvěryhodný.
cert-error-invalid-integer-encoding = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } obsahuje neplatně zakódované celé číslo. Mezi časté příčiny patří záporná sériová čísla, záporné moduly RSA a kódování delší, než je nutné.
cert-error-unsupported-keyalg = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikát poskytnutý pro { $hostname } má nepodporovaný typ klíče.
cert-error-issuer-no-longer-trusted = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože certifikační autorita, která vydala certifikát poskytnutý pro { $hostname }, už není důvěryhodná.
cert-error-signature-algorithm-mismatch = { -brand-short-name } zablokoval vaši návštěvu tohoto serveru, protože algoritmus podpisu certifikátu poskytnutého pro { $hostname } neodpovídá poli algoritmu podpisu.
cert-error-untrusted-default = Certifikát nepochází z důvěryhodného zdroje.
cert-error-domain-mismatch = Weby prokazují svou identitu pomocí certifikátů. { -brand-short-name } tomuto serveru nedůvěřuje, protože používá certifikát, který pro { $hostname } neplatí.
cert-error-domain-mismatch-single = Weby prokazují svou identitu pomocí certifikátů. { -brand-short-name } tomuto serveru nedůvěřuje, protože používá certifikát, který pro { $hostname } neplatí. Certifikát platí pouze pro <a data-l10n-name="domain-mismatch-link">{ $alt-name }</a>.
cert-error-domain-mismatch-single-nolink = Weby prokazují svou identitu pomocí certifikátů. { -brand-short-name } tomuto serveru nedůvěřuje, protože používá certifikát, který pro { $hostname } neplatí. Certifikát platí pouze pro { $alt-name }.
cert-error-domain-mismatch-multiple = Weby prokazují svou identitu pomocí certifikátů. { -brand-short-name } tomuto serveru nedůvěřuje, protože používá certifikát, který pro { $hostname } neplatí. Certifikát platí pouze pro následující názvy: { $subject-alt-names }
cert-error-expired-now = Weby prokazují svou identitu pomocí certifikátů, které platí po stanovenou dobu. Platnost certifikátu pro { $hostname } vypršela { $not-after-local-time }.
cert-error-not-yet-valid-now = Weby prokazují svou identitu pomocí certifikátů, které platí po stanovenou dobu. Certifikát pro { $hostname } začne platit až { $not-before-local-time }.
cert-error-code-prefix = Kód chyby: { $error }
cert-error-code-prefix-link = Kód chyby: <a data-l10n-name="error-code-link">{ $error }</a>
cert-error-ssl-connection-error = Při připojování k serveru { $hostname } došlo k chybě. { $errorMessage }
cert-error-old-tls-version = Tento web možná nepodporuje protokol TLS 1.2, což je nejnižší verze, kterou { -brand-short-name } podporuje.
cert-error-details-cert-chain-label = Řetězec certifikátů:
csp-xfo-blocked-long-desc = Server { $hostname } z bezpečnostních důvodů nedovolí, aby { -brand-short-name } stránku zobrazil, pokud ji do sebe vložil jiný web. Chcete-li ji zobrazit, otevřete ji v novém okně.
connectionFailure-title = Nelze se připojit
deniedPortAccess-title = Tato adresa je omezena
dnsNotFound-title = Hm. Tento server se nám nedaří najít.
internet-connection-offline-title = Vypadá to, že je problém s vaším připojením k internetu.
fileNotFound-title = Soubor nenalezen
fileAccessDenied-title = Přístup k souboru byl odepřen
generic-title = Jejda.
captivePortal-title = Přihlášení k síti
malformedURI-title = Hm. Tato adresa nevypadá správně.
netInterrupt-title = Připojení bylo přerušeno
notCached-title = Platnost dokumentu vypršela
netOffline-title = Režim offline
contentEncodingError-title = Chyba kódování obsahu
unsafeContentType-title = Nebezpečný typ souboru
netReset-title = Spojení bylo resetováno
netTimeout-title = Čas spojení vypršel
httpErrorPage-title = Vypadá to, že s tímto serverem je problém
serverError-title = Vypadá to, že s tímto serverem je problém
unknownProtocolFound-title = Adrese nebylo rozuměno
proxyConnectFailure-title = Proxy server odmítá spojení
proxyResolveFailure-title = Proxy server nelze najít
redirectLoop-title = Stránka není správně přesměrována
unknownSocketType-title = Neočekávaná odpověď serveru
nssFailure2-title = Zabezpečené spojení selhalo
csp-xfo-error-title = { -brand-short-name } nemůže tuto stránku otevřít
corruptedContentErrorv2-title = Chyba poškozeného obsahu
sslv3Used-title = Nelze se bezpečně připojit
inadequateSecurityError-title = Vaše připojení není zabezpečené
blockedByPolicy-title = Zablokovaná stránka
clockSkewError-title = Hodiny vašeho počítače jdou špatně
networkProtocolError-title = Chyba síťového protokolu
nssBadCert-title = Varování: Možné bezpečnostní riziko
nssBadCert-sts-title = Nepřipojeno: Možný bezpečnostní problém
certerror-mitm-title = Software brání aplikaci { -brand-short-name } v bezpečném připojení k tomuto serveru
fp-certerror-page-title = Varování: Bezpečnostní riziko
fp-certerror-body-title = Buďte opatrní. Něco nevypadá v pořádku.
fp-certerror-why-site-dangerous = Proč web vypadá nebezpečně?
fp-certerror-what-can-you-do = Co s tím můžete dělat?
fp-certerror-advanced-title = Pokročilé
fp-certerror-advanced-button = Pokročilé
fp-certerror-hide-advanced-button = Skrýt pokročilé
fp-certerror-override-exception-button-2 = Pokračovat na { $hostname } (riskantní)
    .accesskey = P
fp-certerror-intro = { -brand-short-name } zjistil možný vážný bezpečnostní problém se serverem <strong>{ $hostname }</strong>. Někdo, kdo se za tento server vydává, by se mohl pokusit odcizit například údaje o platební kartě, hesla nebo e-maily.
fp-certerror-expired-into = { -brand-short-name } zjistil bezpečnostní problém se serverem <strong>{ $hostname }</strong>. Buď web není správně nastaven, nebo je na vašem zařízení nastaveno špatné datum či čas.
fp-certerror-transparency-intro = Někdo, kdo se vydává za <strong>{ $hostname }</strong>, by se mohl pokusit odcizit například údaje o platební kartě, hesla nebo e-maily.
fp-certerror-view-certificate-link = Zobrazit certifikát serveru
fp-certerror-return-to-previous-page-recommended-button-2 = Přejít zpět (doporučeno)
    .accesskey = z
fp-certerror-revoked-why-dangerous-body = { -brand-short-name } vás před tímto serverem varuje, protože certifikát poskytnutý pro { $hostname } byl odvolán a už není důvěryhodný.
fp-certerror-revoked-what-can-you-do-body = Pravděpodobně nic, protože problém je nejspíš na samotném serveru. Můžete se provozovatele webu zeptat, zda na nápravě pracuje.
fp-certerror-bad-domain-why-dangerous-body = Web je nastaven tak, aby povoloval pouze zabezpečená připojení, ale s jeho certifikátem je problém. Je možné, že se za tento web pokouší vydávat útočník. Weby používají certifikáty vydané certifikační autoritou, aby prokázaly, že jsou skutečně tím, za koho se vydávají. { -brand-short-name } tomuto serveru nedůvěřuje, protože jeho certifikát neplatí pro { $hostname }. Certifikát platí pouze pro: { $validHosts }.
fp-certerror-bad-domain-what-can-you-do-body = Pravděpodobně nic, protože problém je nejspíš na samotném serveru. Weby používají certifikáty vydané certifikační autoritou, aby prokázaly, že jsou skutečně tím, za koho se vydávají. Pokud jste však ve firemní síti, může mít více informací vaše technická podpora. Pokud používáte antivirový program, zkuste vyhledat možné konflikty nebo známé problémy.
fp-certerror-untrusted-issuer-why-dangerous-body = { -brand-short-name } vás před tímto serverem varuje, protože certifikát poskytnutý pro { $hostname } vydala certifikační autorita, která už není důvěryhodná.
fp-certerror-untrusted-issuer-what-can-you-do-body = Pravděpodobně nic, protože problém je nejspíš na samotném serveru. Můžete se provozovatele webu zeptat, zda na nápravě pracuje.
fp-certerror-unknown-issuer-why-dangerous-body = S certifikátem serveru je problém. Je možné, že se za tento web pokouší vydávat útočník. Weby používají certifikáty vydané certifikační autoritou, aby prokázaly, že jsou skutečně tím, za koho se vydávají. { -brand-short-name } tomuto serveru nedůvěřuje, protože nelze zjistit, kdo certifikát vydal, je podepsaný sám sebou nebo server neposílá zprostředkující certifikáty, kterým důvěřujeme.
fp-certerror-unknown-issuer-what-can-you-do-body = Pravděpodobně nic, protože problém je nejspíš na samotném serveru. Pokud jste však ve firemní síti, může mít více informací vaše technická podpora. Pokud používáte antivirový program, možná ho bude potřeba nastavit, aby fungoval s aplikací { -brand-short-name }.
fp-certerror-self-signed-why-dangerous-body = Protože s certifikátem serveru je problém. Weby používají certifikáty vydané certifikační autoritou, aby prokázaly, že jsou skutečně tím, za koho se vydávají. Certifikát tohoto serveru je podepsaný sám sebou. Nevydala ho uznávaná certifikační autorita, proto mu ve výchozím nastavení nedůvěřujeme.
fp-certerror-self-signed-what-can-you-do-body = Moc toho dělat nemůžete. Problém je nejspíš na samotném serveru.
fp-certerror-self-signed-important-note = DŮLEŽITÁ POZNÁMKA: Pokud se pokoušíte navštívit tento web ve firemním intranetu, vaše IT oddělení může používat certifikáty podepsané samy sebou. Pomůžou vám ověřit jejich pravost.
fp-certerror-expired-why-dangerous-body = Weby používají certifikáty vydané certifikační autoritou, aby prokázaly, že jsou skutečně tím, za koho se vydávají. { -brand-short-name } tomuto serveru nedůvěřuje, protože platnost certifikátu zřejmě vypršela { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-not-yet-valid-why-dangerous-body = Weby používají certifikáty vydané certifikační autoritou, aby prokázaly, že jsou skutečně tím, za koho se vydávají. { -brand-short-name } tomuto serveru nedůvěřuje, protože certifikát zřejmě začne platit až { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-expired-what-can-you-do-body = Hodiny vašeho zařízení ukazují { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Pokud je to správně, bezpečnostní problém je nejspíš na samotném serveru. Pokud ne, můžete datum změnit v systémovém nastavení zařízení.
fp-cert-error-code = Kód chyby: { $error }
fp-datetime = { DATETIME($datetime, month: "short", year: "numeric", day: "numeric") } { DATETIME($datetime, timeStyle: "long") }
fp-certerror-transparency-why-dangerous-body = { -brand-short-name } nedůvěřuje serveru { $hostname }, protože nedokázal, že splňuje požadavky na veřejnou transparentnost certifikátů.
fp-certerror-transparency-what-can-you-do-body = Pravděpodobně nic, protože problém je nejspíš na samotném serveru.
fp-learn-more-about-secure-connection-failures = Zjistit více o selhání zabezpečeného připojení
fp-learn-more-about-cert-issues = Zjistit více o těchto problémech s certifikáty
fp-learn-more-about-time-related-errors = Zjistit více o řešení chyb souvisejících s časem
fp-certerror-pkix-not-yet-valid-why-dangerous-body = { -brand-short-name } tomuto serveru nedůvěřuje, protože poskytnutý certifikát zřejmě začne platit až v { DATETIME($date, timeStyle: "short") } dne { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-pkix-not-yet-valid-what-can-you-do-body = Hodiny vašeho zařízení ukazují { DATETIME($date, timeStyle: "short") } { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Pokud je to správně, bezpečnostní problém je nejspíš na samotném serveru. Pokud ne, můžete čas změnit v systémovém nastavení zařízení.
fp-certerror-invalid-cert-why-dangerous = Vlastník serveru { $hostname } ho nenastavil správně a zabezpečené připojení nelze navázat.
fp-certerror-clock-skew-intro = Podle vašeho počítače je { DATETIME($now, dateStyle: "medium") }, což aplikaci { -brand-short-name } brání v zabezpečeném připojení. Chcete-li navštívit <strong>{ $hostname }</strong>, nastavte v systémovém nastavení správné datum, čas a časové pásmo a potom stránku obnovte.
fp-certerror-clock-skew-what-can-you-do-body = Nastavte v systémovém nastavení správné datum, čas a časové pásmo. Podle vašeho počítače je { DATETIME($now, dateStyle: "medium") }.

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
