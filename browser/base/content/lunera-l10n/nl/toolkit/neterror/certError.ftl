# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

cert-error-intro = { $hostname } gebruikt een ongeldig beveiligingscertificaat.
cert-error-mitm-intro = Websites bewijzen hun identiteit met certificaten, die door certificaatautoriteiten worden uitgegeven.
cert-error-mitm-mozilla = { -brand-short-name } wordt ondersteund door de non-profitorganisatie Mozilla, die een volledig open opslag voor certificaatautoriteiten (CA’s) beheert. De CA-opslag helpt ervoor te zorgen dat certificaatautoriteiten de beste werkwijzen voor gebruikersbeveiliging volgen.
cert-error-mitm-connection = { -brand-short-name } gebruikt de CA-opslag van Mozilla om te controleren of een verbinding beveiligd is, in plaats van certificaten die door het besturingssysteem van de gebruiker worden geleverd. Als een antivirusprogramma of netwerk een verbinding onderschept met een beveiligingscertificaat van een CA die niet in de CA-opslag van Mozilla staat, wordt de verbinding daarom als onveilig beschouwd.
cert-error-trust-unknown-issuer-intro = Iemand probeert zich mogelijk als deze website voor te doen; je kunt beter niet doorgaan.
cert-error-trust-unknown-issuer = Websites bewijzen hun identiteit met certificaten. { -brand-short-name } vertrouwt { $hostname } niet, omdat de uitgever van het certificaat onbekend is, het certificaat zelfondertekend is of de server niet de juiste tussenliggende certificaten verzendt.
cert-error-trust-cert-invalid = Het certificaat wordt niet vertrouwd, omdat het is uitgegeven door een ongeldig CA-certificaat.
cert-error-trust-untrusted-issuer = Het certificaat wordt niet vertrouwd, omdat het uitgeverscertificaat niet wordt vertrouwd.
cert-error-trust-signature-algorithm-disabled = Het certificaat wordt niet vertrouwd, omdat het is ondertekend met een ondertekeningsalgoritme dat is uitgeschakeld omdat het niet veilig is.
cert-error-trust-expired-issuer = Het certificaat wordt niet vertrouwd, omdat het uitgeverscertificaat is verlopen.
cert-error-trust-self-signed = Het certificaat wordt niet vertrouwd, omdat het zelfondertekend is.
cert-error-trust-certificate-transparency = { -brand-short-name } vertrouwt { $hostname } niet, omdat niet kon worden aangetoond dat deze voldoet aan de vereisten voor openbare certificaattransparantie.
cert-error-revoked-certificate = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } is ingetrokken en niet meer wordt vertrouwd.
cert-error-bad-signature = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat de handtekening op het certificaat voor { $hostname } ongeldig is.
cert-error-key-pinning-failure = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } een andere openbare sleutel gebruikt dan verwacht.
cert-error-bad-der = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } niet juist is gecodeerd.
cert-error-cert-not-in-name-space = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } niet voldoet aan de naambeperkingen van een certificaat waarmee het is uitgegeven.
cert-error-inadequate-cert-type = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } niet door een webserver mag worden gebruikt.
cert-error-path-len-constraint-invalid = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } te veel tussenliggende certificaten in het pad naar het rootcertificaat heeft.
cert-error-invalid-key = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } een ongeldige sleutel heeft. Waarschijnlijk is deze te klein om veilig te zijn.
cert-error-unknown-critical-extension = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } een niet-ondersteunde kritieke extensie bevat.
cert-error-extension-value-invalid = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } een ongeldige extensie bevat.
cert-error-untrusted-issuer = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } is uitgegeven door een certificaatautoriteit die niet meer wordt vertrouwd.
cert-error-untrusted-cert = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } als niet-vertrouwd is gemarkeerd.
cert-error-invalid-integer-encoding = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } een ongeldige codering van een geheel getal bevat. Veelvoorkomende oorzaken zijn negatieve serienummers, negatieve RSA-moduli en coderingen die langer zijn dan nodig.
cert-error-unsupported-keyalg = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het certificaat voor { $hostname } een niet-ondersteund sleuteltype heeft.
cert-error-issuer-no-longer-trusted = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat de certificaatautoriteit die het certificaat voor { $hostname } heeft uitgegeven niet meer wordt vertrouwd.
cert-error-signature-algorithm-mismatch = { -brand-short-name } heeft je bezoek aan deze website geblokkeerd, omdat het ondertekeningsalgoritme van het certificaat voor { $hostname } niet overeenkomt met het veld voor het ondertekeningsalgoritme.
cert-error-untrusted-default = Het certificaat komt niet van een vertrouwde bron.
cert-error-domain-mismatch = Websites bewijzen hun identiteit met certificaten. { -brand-short-name } vertrouwt deze website niet, omdat deze een certificaat gebruikt dat niet geldig is voor { $hostname }.
cert-error-domain-mismatch-single = Websites bewijzen hun identiteit met certificaten. { -brand-short-name } vertrouwt deze website niet, omdat deze een certificaat gebruikt dat niet geldig is voor { $hostname }. Het certificaat is alleen geldig voor <a data-l10n-name="domain-mismatch-link">{ $alt-name }</a>.
cert-error-domain-mismatch-single-nolink = Websites bewijzen hun identiteit met certificaten. { -brand-short-name } vertrouwt deze website niet, omdat deze een certificaat gebruikt dat niet geldig is voor { $hostname }. Het certificaat is alleen geldig voor { $alt-name }.
cert-error-domain-mismatch-multiple = Websites bewijzen hun identiteit met certificaten. { -brand-short-name } vertrouwt deze website niet, omdat deze een certificaat gebruikt dat niet geldig is voor { $hostname }. Het certificaat is alleen geldig voor de volgende namen: { $subject-alt-names }
cert-error-expired-now = Websites bewijzen hun identiteit met certificaten, die gedurende een bepaalde periode geldig zijn. Het certificaat voor { $hostname } is verlopen op { $not-after-local-time }.
cert-error-not-yet-valid-now = Websites bewijzen hun identiteit met certificaten, die gedurende een bepaalde periode geldig zijn. Het certificaat voor { $hostname } is pas geldig vanaf { $not-before-local-time }.
cert-error-code-prefix = Foutcode: { $error }
cert-error-code-prefix-link = Foutcode: <a data-l10n-name="error-code-link">{ $error }</a>
cert-error-ssl-connection-error = Er is een fout opgetreden tijdens een verbinding met { $hostname }. { $errorMessage }
cert-error-old-tls-version = Deze website ondersteunt mogelijk het TLS 1.2-protocol niet, de minimale versie die door { -brand-short-name } wordt ondersteund.
cert-error-details-cert-chain-label = Certificaatketen:
csp-xfo-blocked-long-desc = Voor je veiligheid staat { $hostname } niet toe dat { -brand-short-name } de pagina weergeeft als een andere website deze heeft ingesloten. Om deze pagina te zien, moet je haar in een nieuw venster openen.
connectionFailure-title = Kan geen verbinding maken
deniedPortAccess-title = Dit adres is beperkt
dnsNotFound-title = Hmm. We kunnen die website niet vinden.
internet-connection-offline-title = Er lijkt een probleem met je internetverbinding te zijn.
fileNotFound-title = Bestand niet gevonden
fileAccessDenied-title = Toegang tot het bestand is geweigerd
generic-title = Oeps.
captivePortal-title = Aanmelden bij netwerk
malformedURI-title = Hmm. Dat adres lijkt niet te kloppen.
netInterrupt-title = De verbinding is onderbroken
notCached-title = Document verlopen
netOffline-title = Offlinemodus
contentEncodingError-title = Fout in inhoudscodering
unsafeContentType-title = Onveilig bestandstype
netReset-title = De verbinding is opnieuw ingesteld
netTimeout-title = Time-out van de verbinding
httpErrorPage-title = Er lijkt een probleem met deze website te zijn
serverError-title = Er lijkt een probleem met deze website te zijn
unknownProtocolFound-title = Het adres werd niet begrepen
proxyConnectFailure-title = De proxyserver weigert verbindingen
proxyResolveFailure-title = Kan de proxyserver niet vinden
redirectLoop-title = De pagina verwijst niet op de juiste manier door
unknownSocketType-title = Onverwacht antwoord van server
nssFailure2-title = Beveiligde verbinding mislukt
csp-xfo-error-title = { -brand-short-name } kan deze pagina niet openen
corruptedContentErrorv2-title = Fout door beschadigde inhoud
sslv3Used-title = Kan niet beveiligd verbinden
inadequateSecurityError-title = Je verbinding is niet beveiligd
blockedByPolicy-title = Geblokkeerde pagina
clockSkewError-title = De klok van je computer staat verkeerd
networkProtocolError-title = Netwerkprotocolfout
nssBadCert-title = Waarschuwing: mogelijk beveiligingsrisico
nssBadCert-sts-title = Niet verbonden: mogelijk beveiligingsprobleem
certerror-mitm-title = Software verhindert dat { -brand-short-name } veilig verbinding maakt met deze website
fp-certerror-page-title = Waarschuwing: beveiligingsrisico
fp-certerror-body-title = Wees voorzichtig. Er lijkt iets niet in orde.
fp-certerror-why-site-dangerous = Waarom lijkt deze website gevaarlijk?
fp-certerror-what-can-you-do = Wat kun je eraan doen?
fp-certerror-advanced-title = Geavanceerd
fp-certerror-advanced-button = Geavanceerd
fp-certerror-hide-advanced-button = Geavanceerd verbergen
fp-certerror-override-exception-button-2 = Doorgaan naar { $hostname } (riskant)
    .accesskey = D
fp-certerror-intro = { -brand-short-name } heeft een mogelijk ernstig beveiligingsprobleem bij <strong>{ $hostname }</strong> ontdekt. Iemand die zich voordoet als de website kan proberen zaken als creditcardgegevens, wachtwoorden of e-mails te stelen.
fp-certerror-expired-into = { -brand-short-name } heeft een beveiligingsprobleem bij <strong>{ $hostname }</strong> ontdekt. De website is niet juist ingesteld of de klok van je apparaat staat op de verkeerde datum/tijd.
fp-certerror-transparency-intro = Iemand die zich voordoet als <strong>{ $hostname }</strong> kan proberen zaken als creditcardgegevens, wachtwoorden of e-mails te stelen.
fp-certerror-view-certificate-link = Het certificaat van de website bekijken
fp-certerror-return-to-previous-page-recommended-button-2 = Terug (aanbevolen)
    .accesskey = T
fp-certerror-revoked-why-dangerous-body = { -brand-short-name } waarschuwt je voor deze website, omdat het certificaat voor { $hostname } is ingetrokken en niet meer wordt vertrouwd.
fp-certerror-revoked-what-can-you-do-body = Waarschijnlijk niets, omdat het probleem vermoedelijk bij de website zelf ligt. Je kunt bij de website-eigenaar navragen of eraan wordt gewerkt.
fp-certerror-bad-domain-why-dangerous-body = De website is ingesteld om alleen beveiligde verbindingen toe te staan, maar er is een probleem met het certificaat van de website. Mogelijk probeert een kwaadwillende zich als de website voor te doen. Websites gebruiken certificaten van een certificaatautoriteit om te bewijzen dat ze echt zijn wie ze zeggen te zijn. { -brand-short-name } vertrouwt deze website niet, omdat het certificaat niet geldig is voor { $hostname }. Het certificaat is alleen geldig voor: { $validHosts }.
fp-certerror-bad-domain-what-can-you-do-body = Waarschijnlijk niets, omdat het probleem vermoedelijk bij de website zelf ligt. Websites gebruiken certificaten van een certificaatautoriteit om te bewijzen dat ze echt zijn wie ze zeggen te zijn. Als je je op een bedrijfsnetwerk bevindt, heeft je ondersteuningsteam mogelijk meer informatie. Als je antivirussoftware gebruikt, zoek dan naar mogelijke conflicten of bekende problemen.
fp-certerror-untrusted-issuer-why-dangerous-body = { -brand-short-name } waarschuwt je voor deze website, omdat het certificaat voor { $hostname } is uitgegeven door een certificaatautoriteit die niet meer wordt vertrouwd.
fp-certerror-untrusted-issuer-what-can-you-do-body = Waarschijnlijk niets, omdat het probleem vermoedelijk bij de website zelf ligt. Je kunt bij de website-eigenaar navragen of eraan wordt gewerkt.
fp-certerror-unknown-issuer-why-dangerous-body = Er is een probleem met het certificaat van de website. Mogelijk probeert een kwaadwillende zich als de website voor te doen. Websites gebruiken certificaten van een certificaatautoriteit om te bewijzen dat ze echt zijn wie ze zeggen te zijn. { -brand-short-name } vertrouwt deze website niet, omdat niet kan worden vastgesteld wie het certificaat heeft uitgegeven, het zelfondertekend is of de website geen tussenliggende certificaten verzendt die we vertrouwen.
fp-certerror-unknown-issuer-what-can-you-do-body = Waarschijnlijk niets, omdat het probleem vermoedelijk bij de website zelf ligt. Als je je op een bedrijfsnetwerk bevindt, heeft je ondersteuningsteam mogelijk meer informatie. Als je antivirussoftware gebruikt, moet die mogelijk worden geconfigureerd om met { -brand-short-name } te werken.
fp-certerror-self-signed-why-dangerous-body = Omdat er een probleem is met het certificaat van de website. Websites gebruiken certificaten van een certificaatautoriteit om te bewijzen dat ze echt zijn wie ze zeggen te zijn. Het certificaat van deze website is zelfondertekend. Het is niet door een erkende certificaatautoriteit uitgegeven, dus vertrouwen we het standaard niet.
fp-certerror-self-signed-what-can-you-do-body = Niet veel. Waarschijnlijk ligt het probleem bij de website zelf.
fp-certerror-self-signed-important-note = BELANGRIJK: als je deze website op een bedrijfsintranet probeert te bezoeken, gebruikt je IT-afdeling mogelijk zelfondertekende certificaten. Zij kunnen je helpen de echtheid ervan te controleren.
fp-certerror-expired-why-dangerous-body = Websites gebruiken certificaten van een certificaatautoriteit om te bewijzen dat ze echt zijn wie ze zeggen te zijn. { -brand-short-name } vertrouwt deze website niet, omdat het certificaat lijkt te zijn verlopen op { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-not-yet-valid-why-dangerous-body = Websites gebruiken certificaten van een certificaatautoriteit om te bewijzen dat ze echt zijn wie ze zeggen te zijn. { -brand-short-name } vertrouwt deze website niet, omdat het certificaat pas geldig lijkt te zijn vanaf { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-expired-what-can-you-do-body = De klok van je apparaat staat op { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Als dit klopt, ligt het beveiligingsprobleem waarschijnlijk bij de website zelf. Klopt het niet, dan kun je het wijzigen in de systeeminstellingen van je apparaat.
fp-cert-error-code = Foutcode: { $error }
fp-certerror-transparency-why-dangerous-body = { -brand-short-name } vertrouwt { $hostname } niet, omdat niet kon worden aangetoond dat deze voldoet aan de vereisten voor openbare certificaattransparantie.
fp-certerror-transparency-what-can-you-do-body = Waarschijnlijk niets, omdat het probleem vermoedelijk bij de website zelf ligt.
fp-learn-more-about-secure-connection-failures = Meer info over mislukte beveiligde verbindingen
fp-learn-more-about-cert-issues = Meer info over dit soort certificaatproblemen
fp-learn-more-about-time-related-errors = Meer info over het oplossen van tijdgerelateerde fouten
fp-certerror-pkix-not-yet-valid-why-dangerous-body = { -brand-short-name } vertrouwt deze website niet, omdat het opgegeven certificaat pas geldig lijkt te zijn vanaf { DATETIME($date, timeStyle: "short") } op { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-pkix-not-yet-valid-what-can-you-do-body = De klok van je apparaat staat op { DATETIME($date, timeStyle: "short") } { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Als dit klopt, ligt het beveiligingsprobleem waarschijnlijk bij de website zelf. Klopt het niet, dan kun je het wijzigen in de systeeminstellingen van je apparaat.
fp-certerror-invalid-cert-why-dangerous = De eigenaar van { $hostname } heeft de website niet juist ingesteld en er kan geen beveiligde verbinding worden gemaakt.
fp-certerror-clock-skew-intro = Volgens je computer is het { DATETIME($now, dateStyle: "medium") }, waardoor { -brand-short-name } geen beveiligde verbinding kan maken. Als je <strong>{ $hostname }</strong> wilt bezoeken, stel dan in je systeeminstellingen de juiste datum, tijd en tijdzone in en vernieuw daarna de pagina.
fp-certerror-clock-skew-what-can-you-do-body = Stel in je systeeminstellingen de klok van je computer in op de juiste datum, tijd en tijdzone. Volgens je computer is het { DATETIME($now, dateStyle: "medium") }.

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
