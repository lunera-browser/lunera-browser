# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

cert-error-intro = { $hostname } utilise un certificat de sécurité non valide.
cert-error-mitm-intro = Les sites web prouvent leur identité à l’aide de certificats, délivrés par des autorités de certification.
cert-error-mitm-mozilla = { -brand-short-name } s’appuie sur un magasin d’autorités de certification (AC) entièrement ouvert, administré par une organisation à but non lucratif. Ce magasin contribue à garantir que les autorités de certification suivent les bonnes pratiques de sécurité.
cert-error-mitm-connection = Pour vérifier qu’une connexion est sécurisée, { -brand-short-name } utilise son propre magasin d’autorités de certification plutôt que les certificats fournis par le système d’exploitation. Ainsi, si un antivirus ou un réseau intercepte une connexion avec un certificat émis par une AC absente de ce magasin, la connexion est considérée comme dangereuse.
cert-error-trust-unknown-issuer-intro = Quelqu’un essaie peut-être d’usurper l’identité du site et vous ne devriez pas continuer.
cert-error-trust-unknown-issuer = Les sites web prouvent leur identité à l’aide de certificats. { -brand-short-name } ne fait pas confiance à { $hostname }, car l’émetteur de son certificat est inconnu, le certificat est auto-signé ou le serveur n’envoie pas les certificats intermédiaires corrects.
cert-error-trust-cert-invalid = Le certificat n’est pas fiable, car il a été émis par un certificat d’autorité de certification non valide.
cert-error-trust-untrusted-issuer = Le certificat n’est pas fiable, car le certificat de l’émetteur n’est pas fiable.
cert-error-trust-signature-algorithm-disabled = Le certificat n’est pas fiable, car il a été signé avec un algorithme désactivé parce qu’il n’est pas sûr.
cert-error-trust-expired-issuer = Le certificat n’est pas fiable, car le certificat de l’émetteur a expiré.
cert-error-trust-self-signed = Le certificat n’est pas fiable, car il est auto-signé.
cert-error-trust-certificate-transparency = { -brand-short-name } ne fait pas confiance à { $hostname }, car ce site n’a pas pu prouver qu’il respecte les exigences publiques de transparence des certificats.
cert-error-revoked-certificate = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } a été révoqué et n’est plus fiable.
cert-error-bad-signature = { -brand-short-name } a bloqué l’accès à ce site, car la signature du certificat fourni pour { $hostname } n’est pas valide.
cert-error-key-pinning-failure = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } utilise une clé publique différente de celle attendue.
cert-error-bad-der = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } n’est pas correctement encodé.
cert-error-cert-not-in-name-space = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } ne respecte pas les contraintes de nom d’un certificat qui l’a émis.
cert-error-inadequate-cert-type = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } ne peut pas être utilisé par un serveur web.
cert-error-path-len-constraint-invalid = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } comporte trop de certificats intermédiaires dans le chemin vers le certificat racine.
cert-error-invalid-key = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } contient une clé non valide, probablement trop petite pour être sûre.
cert-error-unknown-critical-extension = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } contient une extension critique non prise en charge.
cert-error-extension-value-invalid = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } contient une extension non valide.
cert-error-untrusted-issuer = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } a été émis par une autorité de certification qui n’est plus fiable.
cert-error-untrusted-cert = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } est marqué comme non fiable.
cert-error-invalid-integer-encoding = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } contient un entier mal encodé. Les causes courantes sont des numéros de série négatifs, des modules RSA négatifs et des encodages plus longs que nécessaire.
cert-error-unsupported-keyalg = { -brand-short-name } a bloqué l’accès à ce site, car le certificat fourni pour { $hostname } utilise un type de clé non pris en charge.
cert-error-issuer-no-longer-trusted = { -brand-short-name } a bloqué l’accès à ce site, car l’autorité de certification qui a émis le certificat fourni pour { $hostname } n’est plus fiable.
cert-error-signature-algorithm-mismatch = { -brand-short-name } a bloqué l’accès à ce site, car l’algorithme de signature du certificat fourni pour { $hostname } ne correspond pas à son champ d’algorithme de signature.
cert-error-untrusted-default = Le certificat ne provient pas d’une source fiable.
cert-error-domain-mismatch = Les sites web prouvent leur identité à l’aide de certificats. { -brand-short-name } ne fait pas confiance à ce site, car il utilise un certificat non valide pour { $hostname }.
cert-error-domain-mismatch-single = Les sites web prouvent leur identité à l’aide de certificats. { -brand-short-name } ne fait pas confiance à ce site, car il utilise un certificat non valide pour { $hostname }. Le certificat n’est valide que pour <a data-l10n-name="domain-mismatch-link">{ $alt-name }</a>.
cert-error-domain-mismatch-single-nolink = Les sites web prouvent leur identité à l’aide de certificats. { -brand-short-name } ne fait pas confiance à ce site, car il utilise un certificat non valide pour { $hostname }. Le certificat n’est valide que pour { $alt-name }.
cert-error-domain-mismatch-multiple = Les sites web prouvent leur identité à l’aide de certificats. { -brand-short-name } ne fait pas confiance à ce site, car il utilise un certificat non valide pour { $hostname }. Le certificat n’est valide que pour les noms suivants : { $subject-alt-names }
cert-error-expired-now = Les sites web prouvent leur identité à l’aide de certificats, valides pour une durée déterminée. Le certificat de { $hostname } a expiré le { $not-after-local-time }.
cert-error-not-yet-valid-now = Les sites web prouvent leur identité à l’aide de certificats, valides pour une durée déterminée. Le certificat de { $hostname } ne sera pas valide avant le { $not-before-local-time }.
cert-error-code-prefix = Code d’erreur : { $error }
cert-error-code-prefix-link = Code d’erreur : <a data-l10n-name="error-code-link">{ $error }</a>
cert-error-ssl-connection-error = Une erreur est survenue pendant une connexion à { $hostname }. { $errorMessage }
cert-error-old-tls-version = Ce site web ne prend peut-être pas en charge le protocole TLS 1.2, version minimale prise en charge par { -brand-short-name }.
cert-error-details-hsts-label = HTTP Strict Transport Security : { $hasHSTS }
cert-error-details-key-pinning-label = HTTP Public Key Pinning : { $hasHPKP }
cert-error-details-cert-chain-label = Chaîne de certificats :
csp-xfo-blocked-long-desc = Pour votre sécurité, { $hostname } n’autorise pas { -brand-short-name } à afficher la page si un autre site l’a intégrée. Pour voir cette page, ouvrez-la dans une nouvelle fenêtre.
connectionFailure-title = Impossible de se connecter
deniedPortAccess-title = Cette adresse est interdite
dnsNotFound-title = Hum. Nous ne parvenons pas à trouver ce site.
internet-connection-offline-title = Il semble y avoir un problème avec votre connexion Internet.
fileNotFound-title = Fichier introuvable
fileAccessDenied-title = L’accès au fichier a été refusé
generic-title = Oups.
captivePortal-title = Se connecter au réseau
malformedURI-title = Hum. Cette adresse ne semble pas correcte.
netInterrupt-title = La connexion a été interrompue
notCached-title = Document expiré
netOffline-title = Mode hors connexion
contentEncodingError-title = Erreur d’encodage de contenu
unsafeContentType-title = Type de fichier dangereux
netReset-title = La connexion a été réinitialisée
netTimeout-title = Le délai de connexion est dépassé
httpErrorPage-title = Il semble y avoir un problème avec ce site
serverError-title = Il semble y avoir un problème avec ce site
unknownProtocolFound-title = L’adresse n’a pas été comprise
proxyConnectFailure-title = Le serveur proxy refuse les connexions
proxyResolveFailure-title = Serveur proxy introuvable
redirectLoop-title = La page n’est pas redirigée correctement
unknownSocketType-title = Réponse inattendue du serveur
nssFailure2-title = Échec de la connexion sécurisée
csp-xfo-error-title = { -brand-short-name } ne peut pas ouvrir cette page
corruptedContentErrorv2-title = Erreur de contenu corrompu
sslv3Used-title = Connexion sécurisée impossible
inadequateSecurityError-title = Votre connexion n’est pas sécurisée
blockedByPolicy-title = Page bloquée
clockSkewError-title = L’horloge de votre ordinateur n’est pas à l’heure
networkProtocolError-title = Erreur de protocole réseau
nssBadCert-title = Attention : risque probable de sécurité
nssBadCert-sts-title = Connexion non établie : problème de sécurité potentiel
certerror-mitm-title = Un logiciel empêche { -brand-short-name } de se connecter à ce site de façon sûre
fp-certerror-page-title = Attention : risque de sécurité
fp-certerror-body-title = Prudence. Quelque chose ne semble pas normal.
fp-certerror-why-site-dangerous = Pourquoi ce site semble-t-il dangereux ?
fp-certerror-what-can-you-do = Que pouvez-vous faire ?
fp-certerror-advanced-title = Avancé
fp-certerror-advanced-button = Avancé
fp-certerror-hide-advanced-button = Masquer les options avancées
fp-certerror-override-exception-button-2 = Poursuivre vers { $hostname } (risqué)
    .accesskey = P
fp-certerror-intro = { -brand-short-name } a détecté un problème de sécurité potentiellement grave avec <strong>{ $hostname }</strong>. Une personne se faisant passer pour ce site pourrait tenter de voler des informations comme des données de carte bancaire, des mots de passe ou des e-mails.
fp-certerror-expired-into = { -brand-short-name } a détecté un problème de sécurité avec <strong>{ $hostname }</strong>. Soit le site n’est pas configuré correctement, soit la date ou l’heure de votre appareil est incorrecte.
fp-certerror-transparency-intro = Une personne se faisant passer pour <strong>{ $hostname }</strong> pourrait tenter de voler des informations comme des données de carte bancaire, des mots de passe ou des e-mails.
fp-certerror-view-certificate-link = Afficher le certificat du site
fp-certerror-return-to-previous-page-recommended-button-2 = Retour (recommandé)
    .accesskey = R
fp-certerror-revoked-why-dangerous-body = { -brand-short-name } vous avertit au sujet de ce site, car le certificat fourni pour { $hostname } a été révoqué et n’est plus fiable.
fp-certerror-revoked-what-can-you-do-body = Probablement rien, car le problème vient sans doute du site lui-même. Vous pouvez demander au propriétaire du site s’il travaille à le résoudre.
fp-certerror-bad-domain-why-dangerous-body = Le site n’autorise que les connexions sécurisées, mais son certificat pose problème. Il est possible qu’une personne malveillante tente d’usurper son identité. Les sites utilisent des certificats délivrés par une autorité de certification pour prouver qui ils sont. { -brand-short-name } ne fait pas confiance à ce site, car son certificat n’est pas valide pour { $hostname }. Le certificat n’est valide que pour : { $validHosts }.
fp-certerror-bad-domain-what-can-you-do-body = Probablement rien, car le problème vient sans doute du site lui-même. Les sites utilisent des certificats délivrés par une autorité de certification pour prouver qui ils sont. Si vous êtes sur un réseau d’entreprise, votre service d’assistance a peut-être plus d’informations. Si vous utilisez un antivirus, recherchez d’éventuels conflits ou problèmes connus.
fp-certerror-untrusted-issuer-why-dangerous-body = { -brand-short-name } vous avertit au sujet de ce site, car le certificat fourni pour { $hostname } a été émis par une autorité de certification qui n’est plus fiable.
fp-certerror-untrusted-issuer-what-can-you-do-body = Probablement rien, car le problème vient sans doute du site lui-même. Vous pouvez demander au propriétaire du site s’il travaille à le résoudre.
fp-certerror-unknown-issuer-why-dangerous-body = Le certificat du site pose problème. Il est possible qu’une personne malveillante tente d’usurper son identité. Les sites utilisent des certificats délivrés par une autorité de certification pour prouver qui ils sont. { -brand-short-name } ne fait pas confiance à ce site, car il est impossible de savoir qui a délivré le certificat, celui-ci est auto-signé ou le site n’envoie pas de certificats intermédiaires fiables.
fp-certerror-unknown-issuer-what-can-you-do-body = Probablement rien, car le problème vient sans doute du site lui-même. Si vous êtes sur un réseau d’entreprise, votre service d’assistance a peut-être plus d’informations. Si vous utilisez un antivirus, il doit peut-être être configuré pour fonctionner avec { -brand-short-name }.
fp-certerror-self-signed-why-dangerous-body = Parce que le certificat du site pose problème. Les sites utilisent des certificats délivrés par une autorité de certification pour prouver qui ils sont. Le certificat de ce site est auto-signé : il n’a pas été délivré par une autorité de certification reconnue et nous ne lui faisons donc pas confiance par défaut.
fp-certerror-self-signed-what-can-you-do-body = Pas grand-chose. Le problème vient probablement du site lui-même.
fp-certerror-self-signed-important-note = REMARQUE IMPORTANTE : si vous essayez de consulter ce site sur un intranet d’entreprise, votre service informatique utilise peut-être des certificats auto-signés. Il peut vous aider à vérifier leur authenticité.
fp-certerror-expired-why-dangerous-body = Les sites utilisent des certificats délivrés par une autorité de certification pour prouver qui ils sont. { -brand-short-name } ne fait pas confiance à ce site, car son certificat semble avoir expiré le { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-not-yet-valid-why-dangerous-body = Les sites utilisent des certificats délivrés par une autorité de certification pour prouver qui ils sont. { -brand-short-name } ne fait pas confiance à ce site, car son certificat ne semble pas valide avant le { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-expired-what-can-you-do-body = L’horloge de votre appareil indique le { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Si cette date est correcte, le problème de sécurité vient probablement du site. Sinon, vous pouvez la modifier dans les paramètres système de votre appareil.
fp-cert-error-code = Code d’erreur : { $error }
fp-certerror-transparency-why-dangerous-body = { -brand-short-name } ne fait pas confiance à { $hostname }, car ce site n’a pas pu prouver qu’il respecte les exigences publiques de transparence des certificats.
fp-certerror-transparency-what-can-you-do-body = Probablement rien, car le problème vient sans doute du site lui-même.
fp-learn-more-about-secure-connection-failures = En savoir plus sur les échecs de connexion sécurisée
fp-learn-more-about-cert-issues = En savoir plus sur ce type de problèmes de certificat
fp-learn-more-about-time-related-errors = En savoir plus sur la résolution des erreurs liées à l’heure
fp-certerror-pkix-not-yet-valid-why-dangerous-body = { -brand-short-name } ne fait pas confiance à ce site, car le certificat fourni ne semble pas valide avant { DATETIME($date, timeStyle: "short") } le { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }.
fp-certerror-pkix-not-yet-valid-what-can-you-do-body = L’horloge de votre appareil indique { DATETIME($date, timeStyle: "short") } { DATETIME($date, month: "numeric", day: "numeric", year: "numeric") }. Si c’est correct, le problème de sécurité vient probablement du site. Sinon, vous pouvez la modifier dans les paramètres système de votre appareil.
fp-certerror-invalid-cert-why-dangerous = Le propriétaire de { $hostname } ne l’a pas configuré correctement et aucune connexion sécurisée ne peut être établie.
fp-certerror-clock-skew-intro = Votre ordinateur indique la date du { DATETIME($now, dateStyle: "medium") }, ce qui empêche { -brand-short-name } d’établir une connexion sécurisée. Pour consulter <strong>{ $hostname }</strong>, réglez la date, l’heure et le fuseau horaire de votre ordinateur dans les paramètres système, puis actualisez la page.
fp-certerror-clock-skew-what-can-you-do-body = Réglez la date, l’heure et le fuseau horaire de votre ordinateur dans les paramètres système. Votre ordinateur indique la date du { DATETIME($now, dateStyle: "medium") }.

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
