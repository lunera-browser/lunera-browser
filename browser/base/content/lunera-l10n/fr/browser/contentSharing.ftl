# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-sharing-modal-more-tabs =
    { $count ->
       *[other] +{ $count } de plus
    }
content-sharing-tabs-title =
    { $count ->
        [one] { $count } onglet
       *[other] { $count } onglets
    }
content-sharing-modal-view-page-2 =
    .label = Aperçu de la page
content-sharing-modal-copy-link =
    .label = Copier le lien
content-sharing-modal-generating-page =
    .label = Génération de la page…
content-sharing-modal-link-copied =
    .label = Lien copié
content-sharing-modal-sign-in-2 =
    .label = Se connecter pour partager
content-sharing-modal-title-2 = Partagez ces pages avec qui vous voulez
content-sharing-modal-title-signed-in = Vos liens sont prêts à être partagés
content-sharing-modal-description-2 = Connectez-vous pour créer une page de liens facile à partager. Elle ne peut être ni modifiée ni supprimée et expire après 7 jours.
content-sharing-modal-description-signed-in = Nous avons créé une page facile à partager avec vos liens. Elle ne peut être ni modifiée ni supprimée et expire après 7 jours.
content-sharing-modal-policy = En partageant, vous acceptez notre <a data-l10n-name="aup-link">politique d’utilisation acceptable</a>
content-sharing-modal-too-many-links-2 =
    { $count ->
       *[other] Seuls { $count } liens seront inclus
    }
content-sharing-modal-no-shareable-links =
    .heading = Aucun lien partageable inclus
    .message = Seuls les liens vers du contenu web peuvent être partagés.
content-sharing-modal-too-many-pages =
    .heading =
        { $count ->
            [one] Vous avez partagé { $count } page
           *[other] Vous avez partagé { $count } pages
        }
    .message = Réessayez lorsque l’une de vos pages aura expiré.
content-sharing-modal-some-invalid-links = Certains liens ne peuvent pas être partagés.
content-sharing-modal-generic-error-2 =
    .heading = Une erreur s’est produite
    .message = Impossible de créer votre page partagée cette fois. Réessayez plus tard.

### en-US

## Variables
##   $count (number) - The number of tabs
