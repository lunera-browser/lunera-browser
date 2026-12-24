# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

graph-week-summary =
    { $count ->
        [one] { -brand-short-name } a bloqué { $count } traqueur au cours de la semaine écoulée
       *[other] { -brand-short-name } a bloqué { $count } traqueurs au cours de la semaine écoulée
    }
graph-total-tracker-summary =
    { $count ->
        [one] <b>{ $count }</b> traqueur bloqué depuis le { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
       *[other] <b>{ $count }</b> traqueurs bloqués depuis le { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
    }
graph-private-window = { -brand-short-name } continue de bloquer les traqueurs dans les fenêtres privées, mais ne garde pas trace de ce qui a été bloqué.
graph-week-summary-private-window = Traqueurs bloqués par { -brand-short-name } cette semaine
protection-report-webpage-title = Tableau de bord des protections
protection-report-page-content-title = Tableau de bord des protections
protection-report-page-summary = { -brand-short-name } peut protéger ta vie privée en coulisses pendant que tu navigues. Voici un résumé personnalisé de ces protections, avec des outils pour prendre le contrôle de ta sécurité en ligne.
protection-report-page-summary-default = { -brand-short-name } protège ta vie privée en coulisses pendant que tu navigues. Voici un résumé personnalisé de ces protections, avec des outils pour prendre le contrôle de ta sécurité en ligne.
protection-report-settings-link = Gérer tes paramètres de vie privée et de sécurité
etp-card-title-always = Protection renforcée contre le pistage : toujours active
etp-card-title-custom-not-blocking = Protection renforcée contre le pistage : désactivée
etp-card-content-description = { -brand-short-name } empêche automatiquement les entreprises de te suivre en secret sur le Web.
protection-report-etp-card-content-custom-not-blocking = Toutes les protections sont actuellement désactivées. Choisis les traqueurs à bloquer dans les paramètres de protection de { -brand-short-name }.
protection-report-manage-protections = Gérer les paramètres
graph-today = Aujourd’hui
graph-legend-description = Un graphique présentant le nombre total de chaque type de traqueur bloqué cette semaine.
social-tab-title = Traqueurs de réseaux sociaux
social-tab-contant = Les réseaux sociaux placent des traqueurs sur d’autres sites web pour suivre ce que tu fais, vois et regardes en ligne. Cela permet à ces entreprises d’en apprendre davantage sur toi, au-delà de ce que tu partages sur tes profils. <a data-l10n-name="learn-more-link">En savoir plus</a>
cookie-tab-title = Cookies de pistage intersites
cookie-tab-content = Ces cookies te suivent de site en site pour collecter des données sur tes activités en ligne. Ils sont déposés par des tiers comme des annonceurs et des sociétés d’analyse. Bloquer les cookies de pistage intersites réduit le nombre de publicités qui te suivent. <a data-l10n-name="learn-more-link">En savoir plus</a>
tracker-tab-title = Contenu utilisé pour le pistage
tracker-tab-description = Les sites web peuvent charger des publicités, vidéos et autres contenus externes comportant du code de pistage. Bloquer ce contenu peut accélérer le chargement des sites, mais certains boutons, formulaires et champs de connexion peuvent ne pas fonctionner. <a data-l10n-name="learn-more-link">En savoir plus</a>
fingerprinter-tab-title = Détecteurs d’empreinte numérique
fingerprinter-tab-content = Les détecteurs d’empreinte numérique collectent des paramètres de ton navigateur et de ton ordinateur pour créer un profil de toi. Grâce à cette empreinte, ils peuvent te suivre d’un site à l’autre. <a data-l10n-name="learn-more-link">En savoir plus</a>
cryptominer-tab-title = Mineurs de cryptomonnaies
cryptominer-tab-content = Les mineurs de cryptomonnaies utilisent la puissance de calcul de ton système pour générer de l’argent numérique. Ces scripts vident ta batterie, ralentissent ton ordinateur et peuvent augmenter ta facture d’électricité. <a data-l10n-name="learn-more-link">En savoir plus</a>
protections-close-button2 =
    .aria-label = Fermer
    .title = Fermer
mobile-app-title = Bloque les traqueurs publicitaires sur d’autres appareils
mobile-app-card-content = Utilise le navigateur mobile avec protection intégrée contre le pistage publicitaire.
mobile-app-links = Navigateur { -brand-product-name } pour <a data-l10n-name="android-mobile-inline-link">Android</a> et <a data-l10n-name="ios-mobile-inline-link">iOS</a>
lockwise-title = N’oublie plus jamais un mot de passe
passwords-title-logged-in = Gère tes mots de passe
passwords-header-content = { -brand-product-name } conserve tes mots de passe en sécurité dans ton navigateur.
lockwise-header-content-logged-in = Conserve tes mots de passe en sécurité et synchronise-les sur tous tes appareils.
protection-report-passwords-save-passwords-button = Enregistrer des mots de passe
    .title = Enregistrer des mots de passe
protection-report-passwords-manage-passwords-button = Gérer les mots de passe
    .title = Gérer les mots de passe
lockwise-scanned-text-breached-logins =
    { $count ->
        [one] { $count } mot de passe a peut-être été exposé lors d’une fuite de données.
       *[other] { $count } mots de passe ont peut-être été exposés lors d’une fuite de données.
    }
lockwise-scanned-text-no-breached-logins =
    { $count ->
        [one] { $count } mot de passe conservé en sécurité.
       *[other] Tes mots de passe sont conservés en sécurité.
    }
lockwise-how-it-works-link = Fonctionnement
monitor-title = Surveille les fuites de données
monitor-link = Fonctionnement
monitor-header-content-no-account = Consulte { -monitor-brand-name } pour savoir si tu as été concerné par une fuite de données connue, et reçois des alertes en cas de nouvelles fuites.
monitor-header-content-signed-in = { -monitor-brand-name } t’avertit si tes informations sont apparues dans une fuite de données connue.
monitor-sign-up-link = S’inscrire aux alertes de fuite
    .title = S’inscrire aux alertes de fuite sur { -monitor-brand-name }
auto-scan = Analyse automatique effectuée aujourd’hui
monitor-emails-tooltip =
    .title = Voir les adresses e-mail surveillées sur { -monitor-brand-short-name }
monitor-breaches-tooltip =
    .title = Voir les fuites de données connues sur { -monitor-brand-short-name }
monitor-passwords-tooltip =
    .title = Voir les mots de passe exposés sur { -monitor-brand-short-name }
info-monitored-emails =
    { $count ->
        [one] Adresse e-mail surveillée
       *[other] Adresses e-mail surveillées
    }
info-known-breaches-found =
    { $count ->
        [one] Fuite de données connue a exposé tes informations
       *[other] Fuites de données connues ont exposé tes informations
    }
info-known-breaches-resolved =
    { $count ->
        [one] Fuite de données connue marquée comme résolue
       *[other] Fuites de données connues marquées comme résolues
    }
info-exposed-passwords-found =
    { $count ->
        [one] Mot de passe exposé, toutes fuites confondues
       *[other] Mots de passe exposés, toutes fuites confondues
    }
info-exposed-passwords-resolved =
    { $count ->
        [one] Mot de passe exposé dans des fuites non résolues
       *[other] Mots de passe exposés dans des fuites non résolues
    }
monitor-no-breaches-title = Bonne nouvelle
monitor-no-breaches-description = Aucune fuite connue ne te concerne. Si cela change, nous te préviendrons.
monitor-view-report-link = Voir le rapport
    .title = Résoudre les fuites sur { -monitor-brand-short-name }
monitor-breaches-unresolved-title = Résous tes fuites
monitor-breaches-unresolved-description = Après avoir consulté les détails d’une fuite et pris des mesures pour protéger tes informations, tu peux la marquer comme résolue.
monitor-manage-breaches-link = Gérer les fuites
    .title = Gérer les fuites sur { -monitor-brand-short-name }
monitor-breaches-resolved-title = Toutes les fuites connues sont résolues.
monitor-breaches-resolved-description = Si ton adresse e-mail apparaît dans de nouvelles fuites, nous te préviendrons.
monitor-partial-breaches-title =
    { $numBreaches ->
       *[other] { $numBreachesResolved } fuites sur { $numBreaches } marquées comme résolues
    }
monitor-partial-breaches-percentage = Terminé à { $percentageResolved } %
monitor-partial-breaches-motivation-title-start = Bon début
monitor-partial-breaches-motivation-title-middle = Continue ainsi
monitor-partial-breaches-motivation-title-end = Presque terminé, continue.
monitor-partial-breaches-motivation-description = Résous les fuites restantes sur { -monitor-brand-short-name }.
monitor-resolve-breaches-link = Résoudre les fuites
    .title = Résoudre les fuites sur { -monitor-brand-short-name }
bar-tooltip-social =
    .title = Traqueurs de réseaux sociaux
    .aria-label =
        { $count ->
            [one] { $count } traqueur de réseaux sociaux ({ $percentage } %)
           *[other] { $count } traqueurs de réseaux sociaux ({ $percentage } %)
        }
bar-tooltip-cookie =
    .title = Cookies de pistage intersites
    .aria-label =
        { $count ->
            [one] { $count } cookie de pistage intersites ({ $percentage } %)
           *[other] { $count } cookies de pistage intersites ({ $percentage } %)
        }
bar-tooltip-tracker =
    .title = Contenu utilisé pour le pistage
    .aria-label =
        { $count ->
            [one] { $count } contenu utilisé pour le pistage ({ $percentage } %)
           *[other] { $count } contenus utilisés pour le pistage ({ $percentage } %)
        }
bar-tooltip-fingerprinter =
    .title = Détecteurs d’empreinte numérique
    .aria-label =
        { $count ->
            [one] { $count } détecteur d’empreinte numérique ({ $percentage } %)
           *[other] { $count } détecteurs d’empreinte numérique ({ $percentage } %)
        }
bar-tooltip-cryptominer =
    .title = Mineurs de cryptomonnaies
    .aria-label =
        { $count ->
            [one] { $count } mineur de cryptomonnaies ({ $percentage } %)
           *[other] { $count } mineurs de cryptomonnaies ({ $percentage } %)
        }
privacy-metrics-title = Protections de la vie privée
privacy-metrics-blocked-this-week =
    { $count ->
        [one] { $count } élément bloqué cette semaine
       *[other] { $count } éléments bloqués cette semaine
    }
privacy-metrics-trackers =
    { $count ->
        [one] { $count } traqueur
       *[other] { $count } traqueurs
    }
privacy-metrics-fingerprinters =
    { $count ->
        [one] { $count } détecteur d’empreinte
       *[other] { $count } détecteurs d’empreinte
    }
privacy-metrics-cookies =
    { $count ->
        [one] { $count } cookie de pistage
       *[other] { $count } cookies de pistage
    }
privacy-metrics-social =
    { $count ->
        [one] { $count } traqueur social
       *[other] { $count } traqueurs sociaux
    }
privacy-metrics-empty = Aucun traqueur bloqué cette semaine. { -brand-short-name } te protège des menaces suivantes pendant la navigation.
privacy-metrics-loading = Chargement des statistiques de protection…
privacy-metrics-error = Impossible de charger les statistiques de protection.
privacy-metrics-private-window = { -brand-short-name } continue de bloquer les traqueurs dans les fenêtres privées, mais ne garde pas trace de ce qui a été bloqué.
protections-vpn-title = Étends la protection de ta vie privée au-delà du navigateur
protections-vpn-header-content = Protège tout ton appareil avec { -mozilla-vpn-brand-name }. Un seul geste chiffre tout le trafic et masque ta position.
protections-get-vpn-link = Obtenir { -mozilla-vpn-brand-name }
protections-vpn-title-subscribed = VPN : abonné
protections-vpn-header-content-subscribed =
    { $count ->
       *[other] L’utilisation de { -mozilla-vpn-brand-name } chiffre tout ton trafic et masque ta position, sur { $count } appareils au maximum. Tire le meilleur parti de ton abonnement : ajoute l’application depuis le <a data-l10n-name="playstore-link">Google Play Store</a> ou l’<a data-l10n-name="appstore-link">Apple App Store</a>.
    }
protections-vpn-banner-header = Une protection qui va au-delà du navigateur
protections-vpn-banner-content = Essaie { -mozilla-vpn-brand-name } sans risque et découvre pourquoi TechRadar déclare que « sa rapidité, sa simplicité et son faible prix mensuel méritent le coup d’œil ».
protections-vpn-banner-link = Obtenir { -mozilla-vpn-brand-name }

### en-US

## The title attribute is used to display the type of protection.
## The aria-label is spoken by screen readers to make the visual graph accessible to blind users.
##
## Variables:
##   $count (Number) - Number of specific trackers
##   $percentage (Number) - Percentage this type of tracker contributes to the whole graph

## VPN promo card and banner
