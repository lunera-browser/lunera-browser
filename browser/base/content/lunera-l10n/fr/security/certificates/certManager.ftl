# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

certmgr-title =
    .title = Gestionnaire de certificats
certmgr-tab-mine =
    .label = Vos certificats
certmgr-tab-remembered =
    .label = Décisions d’authentification
certmgr-tab-people =
    .label = Personnes
certmgr-tab-servers =
    .label = Serveurs
certmgr-tab-ca =
    .label = Autorités
certmgr-mine = Vous possédez des certificats de ces organisations qui vous identifient
certmgr-remembered = Ces certificats servent à vous identifier auprès des sites web
certmgr-people = Vous avez des certificats enregistrés qui identifient ces personnes
certmgr-server = Ces entrées identifient les exceptions aux erreurs de certificat serveur
certmgr-ca = Vous avez des certificats enregistrés qui identifient ces autorités de certification
certmgr-edit-ca-cert2 =
    .title = Modifier les paramètres de confiance du certificat d’AC
    .style = min-width: 48em;
certmgr-edit-cert-edit-trust = Modifier les paramètres de confiance :
certmgr-edit-cert-trust-ssl =
    .label = Ce certificat peut identifier des sites web.
certmgr-edit-cert-trust-email =
    .label = Ce certificat peut identifier des utilisateurs de courrier.
certmgr-delete-cert2 =
    .title = Supprimer le certificat
    .style = min-width: 48em; min-height: 24em;
certmgr-cert-host =
    .label = Hôte
certmgr-cert-name =
    .label = Nom du certificat
certmgr-cert-server =
    .label = Serveur
certmgr-token-name =
    .label = Périphérique de sécurité
certmgr-begins-label =
    .label = Début de validité
certmgr-expires-label =
    .label = Expire le
certmgr-email =
    .label = Adresse électronique
certmgr-serial =
    .label = Numéro de série
certmgr-fingerprint-sha-256 =
    .label = Empreinte SHA-256
certmgr-view =
    .label = Voir…
    .accesskey = V
certmgr-edit =
    .label = Modifier la confiance…
    .accesskey = M
certmgr-export =
    .label = Exporter…
    .accesskey = x
certmgr-delete =
    .label = Supprimer…
    .accesskey = S
certmgr-delete-builtin =
    .label = Supprimer ou retirer la confiance…
    .accesskey = S
certmgr-backup =
    .label = Sauvegarder…
    .accesskey = g
certmgr-backup-all =
    .label = Tout sauvegarder…
    .accesskey = T
certmgr-restore =
    .label = Importer…
    .accesskey = I
certmgr-add-exception =
    .label = Ajouter une exception…
    .accesskey = j
exception-mgr =
    .title = Ajouter une exception de sécurité
exception-mgr-extra-button =
    .label = Confirmer l’exception de sécurité
    .accesskey = C
exception-mgr-supplemental-warning = Les banques, boutiques et autres sites publics légitimes ne vous demanderont pas de faire cela.
exception-mgr-cert-location-url =
    .value = Adresse :
exception-mgr-cert-location-download =
    .label = Obtenir le certificat
    .accesskey = O
exception-mgr-cert-status-view-cert =
    .label = Voir…
    .accesskey = V
exception-mgr-permanent =
    .label = Conserver cette exception de façon permanente
    .accesskey = p
pk11-bad-password = Le mot de passe saisi est incorrect.
pkcs12-decode-err = Impossible de décoder le fichier. Il n’est pas au format PKCS #12, il est endommagé ou le mot de passe saisi est incorrect.
pkcs12-unknown-err-restore = Impossible de restaurer le fichier PKCS #12 pour des raisons inconnues.
pkcs12-unknown-err-backup = Impossible de créer le fichier de sauvegarde PKCS #12 pour des raisons inconnues.
pkcs12-unknown-err = L’opération PKCS #12 a échoué pour des raisons inconnues.
pkcs12-info-no-smartcard-backup = Il n’est pas possible de sauvegarder les certificats d’un périphérique de sécurité matériel comme une carte à puce.
pkcs12-dup-data = Le certificat et la clé privée existent déjà sur le périphérique de sécurité.
choose-p12-backup-file-dialog = Nom du fichier de sauvegarde
file-browse-pkcs12-spec = Fichiers PKCS12
choose-p12-restore-file-dialog = Fichier de certificat à importer
file-browse-certificate-spec = Fichiers de certificat
import-ca-certs-prompt = Sélectionnez le fichier contenant le ou les certificats d’AC à importer
import-email-cert-prompt = Sélectionnez le fichier contenant le certificat de courrier d’une personne à importer
edit-trust-ca = Le certificat « { $certName } » représente une autorité de certification.
delete-user-cert-title =
    .title = Supprimer vos certificats
delete-user-cert-confirm = Voulez-vous vraiment supprimer ces certificats ?
delete-user-cert-impact = Si vous supprimez l’un de vos propres certificats, vous ne pourrez plus l’utiliser pour vous identifier.
delete-ssl-override-title =
    .title = Supprimer l’exception de certificat serveur
delete-ssl-override-confirm = Voulez-vous vraiment supprimer cette exception de serveur ?
delete-ssl-override-impact = Si vous supprimez une exception de serveur, les contrôles de sécurité habituels sont rétablis pour ce serveur et un certificat valide est exigé.
delete-ca-cert-title =
    .title = Supprimer ou retirer la confiance des certificats d’AC
delete-ca-cert-confirm = Vous avez demandé la suppression de ces certificats d’AC. Pour les certificats intégrés, toute confiance sera retirée, ce qui a le même effet. Voulez-vous vraiment les supprimer ou leur retirer la confiance ?
delete-ca-cert-impact = Si vous supprimez un certificat d’autorité de certification (AC) ou lui retirez la confiance, cette application ne fera plus confiance aux certificats émis par cette AC.
delete-email-cert-title =
    .title = Supprimer des certificats de courrier
delete-email-cert-confirm = Voulez-vous vraiment supprimer les certificats de courrier de ces personnes ?
delete-email-cert-impact = Si vous supprimez le certificat de courrier d’une personne, vous ne pourrez plus lui envoyer de courrier chiffré.
cert-with-serial =
    .value = Certificat au numéro de série : { $serialNumber }
send-no-client-certificate = N’envoyer aucun certificat client
no-cert-stored-for-override = (non enregistré)
certificate-not-available = (indisponible)
permanent-override = Permanente
temporary-override = Temporaire
add-exception-branded-warning = Vous allez modifier la façon dont { -brand-short-name } identifie ce site.
add-exception-invalid-header = Ce site tente de s’identifier avec des informations non valides.
add-exception-domain-mismatch-short = Mauvais site
add-exception-domain-mismatch-long = Le certificat appartient à un autre site, ce qui peut signifier que quelqu’un tente d’usurper l’identité de ce site.
add-exception-expired-short = Informations périmées
add-exception-expired-long = Le certificat n’est pas valide actuellement. Il a pu être volé ou perdu, et quelqu’un pourrait s’en servir pour usurper l’identité de ce site.
add-exception-unverified-or-bad-signature-short = Identité inconnue
add-exception-unverified-or-bad-signature-long = Le certificat n’est pas fiable car il n’a pas été vérifié comme émis par une autorité de confiance avec une signature sécurisée.
add-exception-valid-short = Certificat valide
add-exception-valid-long = Ce site fournit une identification valide et vérifiée. Il n’est pas nécessaire d’ajouter une exception.
add-exception-checking-short = Vérification des informations
add-exception-checking-long = Tentative d’identification de ce site…
add-exception-no-cert-short = Aucune information disponible
add-exception-no-cert-long = Impossible d’obtenir l’état d’identification de ce site.
save-cert-as = Enregistrer le certificat dans un fichier
cert-format-base64 = Certificat X.509 (PEM)
cert-format-base64-chain = Certificat X.509 avec chaîne (PEM)
cert-format-der = Certificat X.509 (DER)
cert-format-pkcs7 = Certificat X.509 (PKCS#7)
cert-format-pkcs7-chain = Certificat X.509 avec chaîne (PKCS#7)
write-file-failure = Erreur de fichier

### en-US

## PKCS#12 file dialogs

## Import certificate(s) file dialog

## For editing certificates trust

## For Deleting Certificates

## Used to show whether an override is temporary or permanent

## Add Security Exception dialog

## Certificate export "Save as" and error dialogs
