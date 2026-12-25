# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

password-quality-meter = Indicateur de qualité du mot de passe
change-device-password-window =
    .title = Changer le mot de passe
change-password-token = Périphérique de sécurité : { $tokenName }
change-password-old = Mot de passe actuel :
change-password-new = Nouveau mot de passe :
change-password-reenter = Nouveau mot de passe (confirmation) :
pippki-failed-pw-change = Impossible de changer le mot de passe.
pippki-incorrect-pw = Le mot de passe actuel saisi est incorrect. Veuillez réessayer.
pippki-pw-change-ok = Mot de passe modifié.
pippki-pw-empty-warning = Vos mots de passe enregistrés et vos clés privées ne seront pas protégés.
pippki-pw-erased-ok = Vous avez supprimé votre mot de passe. { pippki-pw-empty-warning }
pippki-pw-not-wanted = Attention : vous avez décidé de ne pas utiliser de mot de passe. { pippki-pw-empty-warning }
pippki-pw-change2empty-in-fips-mode = Vous êtes en mode FIPS. FIPS exige un mot de passe non vide.
reset-primary-password-window2 =
    .title = Réinitialiser le mot de passe principal
    .style = min-width: 40em
reset-password-button-label =
    .label = Réinitialiser
reset-primary-password-text = Si vous réinitialisez votre mot de passe principal, tous vos mots de passe web et de courrier enregistrés, vos certificats personnels et vos clés privées seront perdus. Voulez-vous vraiment réinitialiser votre mot de passe principal ?
pippki-reset-password-confirmation-title = Réinitialiser le mot de passe principal
pippki-reset-password-confirmation-message = Votre mot de passe principal a été réinitialisé.
download-cert-window2 =
    .title = Téléchargement du certificat
    .style = min-width: 46em
download-cert-message = On vous demande de faire confiance à une nouvelle autorité de certification (AC).
download-cert-trust-ssl =
    .label = Faire confiance à cette AC pour identifier des sites web.
download-cert-trust-email =
    .label = Faire confiance à cette AC pour identifier des utilisateurs de courrier.
download-cert-message-desc = Avant de faire confiance à cette AC, examinez son certificat ainsi que sa politique et ses procédures (si disponibles).
download-cert-view-cert =
    .label = Voir
download-cert-view-text = Examiner le certificat de l’AC
client-auth-window =
    .title = Demande d’identification de l’utilisateur
client-auth-send-no-certificate =
    .label = Ne pas envoyer de certificat
client-auth-site-identification = « { $hostname } » vous demande de vous identifier avec un certificat :
client-auth-cert-details = Détails du certificat sélectionné :
client-auth-cert-details-issued-to = Émis pour : { $issuedTo }
client-auth-cert-details-serial-number = Numéro de série : { $serialNumber }
client-auth-cert-details-validity-period = Valide du { $notBefore } au { $notAfter }
client-auth-cert-details-key-usages = Utilisations de la clé : { $keyUsages }
client-auth-cert-details-email-addresses = Adresses électroniques : { $emailAddresses }
client-auth-cert-details-issued-by = Émis par : { $issuedBy }
client-auth-cert-details-stored-on = Stocké sur : { $storedOn }
client-auth-cert-remember-label = Se souvenir de cette décision :
client-auth-cert-remember-never =
    .label = Une fois
client-auth-cert-remember-always =
    .label = De façon permanente
client-auth-cert-remember-temporarily =
    .label = Pour cette session
set-password-window =
    .title = Choisir un mot de passe de sauvegarde de certificat
set-password-message = Le mot de passe de sauvegarde défini ici protège le fichier de sauvegarde que vous allez créer. Vous devez le définir pour poursuivre la sauvegarde.
set-password-backup-pw =
    .value = Mot de passe de sauvegarde du certificat :
set-password-repeat-backup-pw =
    .value = Mot de passe de sauvegarde (confirmation) :
set-password-reminder = Important : si vous oubliez ce mot de passe de sauvegarde, vous ne pourrez plus restaurer cette sauvegarde. Notez-le en lieu sûr.
protected-auth-window =
    .title = Authentification protégée
protected-auth-prompt = Authentifiez-vous auprès du périphérique de sécurité ({ $tokenName }). La méthode dépend du périphérique (par exemple un lecteur d’empreintes ou la saisie d’un code sur un clavier).

### en-US

## Change Password dialog

## Reset Primary Password dialog

## Downloading cert dialog

## Client Authentication Ask dialog

## Set password (p12) dialog

## Protected authentication dialog
