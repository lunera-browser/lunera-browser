# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-copy =
    .label = Copier
    .accesskey = C
menu-select-all =
    .label = Tout sélectionner
    .accesskey = T
general-tab =
    .label = Général
    .accesskey = G
general-title =
    .value = Titre :
general-url =
    .value = Adresse :
general-type =
    .value = Type :
general-mode =
    .value = Mode de rendu :
general-size =
    .value = Taille :
general-referrer =
    .value = URL d’origine :
general-modified =
    .value = Modifiée le :
general-encoding =
    .value = Encodage du texte :
general-meta-name =
    .label = Nom
general-meta-content =
    .label = Contenu
media-tab =
    .label = Médias
    .accesskey = M
media-location =
    .value = Adresse :
media-text =
    .value = Texte associé :
media-alt-header =
    .label = Texte alternatif
media-address =
    .label = Adresse
media-type =
    .label = Type
media-size =
    .label = Taille
media-count =
    .label = Nombre
media-dimension =
    .value = Dimensions :
media-long-desc =
    .value = Description longue :
media-select-all =
    .label = Tout sélectionner
    .accesskey = T
media-save-as =
    .label = Enregistrer sous…
    .accesskey = E
media-save-image-as =
    .label = Enregistrer sous…
    .accesskey = s
perm-tab =
    .label = Permissions
    .accesskey = P
permissions-for =
    .value = Permissions pour :
security-tab =
    .label = Sécurité
    .accesskey = S
security-view =
    .label = Afficher le certificat
    .accesskey = A
security-view-unknown = Inconnu
    .value = Inconnu
security-view-identity =
    .value = Identité du site web
security-view-identity-owner =
    .value = Propriétaire :
security-view-identity-domain =
    .value = Site web :
security-view-identity-verifier =
    .value = Vérifiée par :
security-view-identity-validity =
    .value = Expire le :
security-view-privacy =
    .value = Vie privée et historique
security-view-qwac =
    .label = Afficher le certificat qualifié
    .accesskey = q
security-view-privacy-history-value = Ai-je déjà visité ce site web avant aujourd’hui ?
security-view-privacy-sitedata-value = Ce site web conserve-t-il des informations sur mon ordinateur ?
security-view-privacy-clearsitedata =
    .label = Effacer les cookies et les données de sites
    .accesskey = E
security-view-privacy-passwords-value = Ai-je enregistré des mots de passe pour ce site web ?
security-view-privacy-viewpasswords =
    .label = Voir les mots de passe enregistrés
    .accesskey = V
security-view-technical =
    .value = Détails techniques
help-button =
    .label = Aide
security-site-data-cookies = Oui, des cookies et { $value } { $unit } de données de site
security-site-data-only = Oui, { $value } { $unit } de données de site
security-site-data-cookies-only = Oui, des cookies
security-site-data-no = Non
image-size-unknown = Inconnue
page-info-not-specified =
    .value = Non spécifié
not-set-alternative-text = Non spécifié
not-set-date = Non spécifiée
media-img = Image
media-bg-img = Arrière-plan
media-border-img = Bordure
media-list-img = Puce
media-cursor = Curseur
media-object = Objet
media-embed = Contenu intégré
media-link = Icône
media-input = Champ de saisie
media-video = Vidéo
saved-passwords-yes = Oui
saved-passwords-no = Non
no-page-title =
    .value = Page sans titre :
general-quirks-mode =
    .value = Mode quirks
general-strict-mode =
    .value = Mode de conformité aux standards
page-info-security-no-owner =
    .value = Ce site web ne fournit aucune information sur son propriétaire.
media-select-folder = Sélectionner un dossier pour enregistrer les images
media-unknown-not-cached =
    .value = Inconnue (pas dans le cache)
permissions-use-default =
    .label = Permission par défaut
general-meta-tags =
    .value =
        { $tags ->
            [one] Méta (1 balise)
           *[other] Méta ({ $tags } balises)
        }
security-visits-number =
    { $visits ->
        [0] Non
        [one] Oui, une fois
       *[other] Oui, { $visits } fois
    }
properties-general-size =
    .value =
        { $bytes ->
            [one] { $kb } Ko ({ $bytes } octet)
           *[other] { $kb } Ko ({ $bytes } octets)
        }
media-animated-image-type =
    .value =
        { $frames ->
            [one] Image { $type } (animée, { $frames } trame)
           *[other] Image { $type } (animée, { $frames } trames)
        }
media-image-type =
    .value = Image { $type }
media-dimensions-scaled =
    .value = { $dimx } px × { $dimy } px (redimensionnée en { $scaledx } px × { $scaledy } px)
media-dimensions =
    .value = { $dimx } px × { $dimy } px
media-file-size = { $size } Ko
page-info-page =
    .title = Informations sur la page — { $website }
page-info-frame =
    .title = Informations sur le cadre — { $website }

### en-US

page-info-window =
    .style = width: 600px; min-height: 550px;

copy =
    .key = C

select-all =
    .key = A

close-dialog =
    .key = w

## These strings are used to tell the user if the website is storing cookies
## and data on the users computer in the security tab of pageInfo
## Variables:
##   $value (number) - Amount of data being stored
##   $unit (string) - The unit of data being stored (Usually KB)

##

media-audio = Audio

## Variables:
##   $website (string) — The url of the website pageInfo is getting info for
