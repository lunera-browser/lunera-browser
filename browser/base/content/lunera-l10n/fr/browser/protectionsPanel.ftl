# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

protections-popup-footer-protection-label-strict = Stricte
    .label = Stricte
protections-popup-footer-protection-label-custom = Personnalisée
    .label = Personnalisée
protections-panel-etp-more-info =
    .aria-label = Plus d’informations sur la protection renforcée contre le pistage
protections-panel-etp-on-header = La protection renforcée contre le pistage est ACTIVÉE pour ce site
protections-panel-etp-off-header = La protection renforcée contre le pistage est DÉSACTIVÉE pour ce site
protections-panel-etp-toggle-on =
    .label = Protection renforcée contre le pistage
    .description = Activée pour ce site
    .aria-label = Protection renforcée contre le pistage : activée pour { $host }
protections-panel-etp-toggle-off =
    .label = Protection renforcée contre le pistage
    .description = Désactivée pour ce site
    .aria-label = Protection renforcée contre le pistage : désactivée pour { $host }
protections-panel-not-blocking-why-label = Pourquoi ?
protections-panel-not-blocking-why-etp-on-tooltip-label =
    .label = Les bloquer pourrait empêcher le bon fonctionnement de certains sites. Sans traqueurs, certains boutons, formulaires et champs de connexion peuvent ne pas fonctionner.
protections-panel-not-blocking-why-etp-off-tooltip-label =
    .label = Tous les traqueurs de ce site ont été chargés, car les protections sont désactivées.
protections-panel-no-trackers-found = Aucun traqueur connu de { -brand-short-name } n’a été détecté sur cette page.
protections-panel-content-blocking-tracking-protection = Contenu utilisé pour le pistage
protections-panel-content-blocking-socialblock = Traqueurs de réseaux sociaux
protections-panel-content-blocking-cryptominers-label = Mineurs de cryptomonnaies
protections-panel-content-blocking-fingerprinters-label = Détecteurs d’empreinte numérique
protections-panel-blocking-label = Bloqués
protections-panel-not-blocking-label = Autorisés
protections-panel-not-found-label = Non détectés
protections-panel-smartblock-desc-label = { -brand-short-name } bloque le contenu utilisé pour le pistage sur ce site, sauf si tu l’autorises.
protections-panel-smartblock-blocking-toggle =
    .label = Autoriser { $trackername }
smartblock-placeholder-title = Traqueurs et contenu de { $trackername } bloqués
smartblock-placeholder-desc = Tes paramètres de { -brand-short-name } ont empêché ce contenu de te pister d’un site à l’autre ou d’être utilisé à des fins publicitaires.
smartblock-placeholder-button-text = Autoriser sur { $websitehost }
smartblock-placeholder-content-header = Contenu de l’élément intégré bloqué
protections-panel-settings-label = Paramètres de protection
protections-panel-protectionsdashboard-label = Tableau de bord des protections
protections-panel-cross-site-tracking-cookies = Ces cookies te suivent d’un site à l’autre pour recueillir des données sur tes activités en ligne. Ils sont déposés par des tiers, comme des annonceurs et des sociétés d’analyse.
protections-panel-cryptominers = Les mineurs de cryptomonnaies utilisent la puissance de calcul de ton système pour générer de l’argent numérique. Ces scripts vident ta batterie, ralentissent ton ordinateur et peuvent alourdir ta facture d’électricité.
protections-panel-fingerprinters = Les détecteurs d’empreinte numérique collectent des paramètres de ton navigateur et de ton ordinateur pour établir ton profil. Grâce à cette empreinte, ils peuvent te suivre d’un site à l’autre.
protections-panel-tracking-content = Les sites peuvent charger des publicités, des vidéos et d’autres contenus externes contenant du code de pistage. Bloquer ce contenu peut accélérer le chargement, mais certains boutons, formulaires et champs de connexion peuvent ne pas fonctionner.
protections-panel-social-media-trackers = Les réseaux sociaux placent des traqueurs sur d’autres sites pour suivre ce que tu fais et regardes en ligne. Ces entreprises en apprennent ainsi sur toi bien plus que ce que tu partages sur tes profils.
protections-panel-description-shim-allowed = Certains traqueurs signalés ci-dessous ont été partiellement débloqués sur cette page, car tu as interagi avec eux.
protections-panel-description-shim-allowed-learn-more = En savoir plus
protections-panel-shim-allowed-indicator =
    .tooltiptext = Traqueur partiellement débloqué
protections-panel-content-blocking-manage-settings =
    .label = Gérer les paramètres de protection
    .accesskey = G
protections-panel-cookie-banner-blocker-header = Bloqueur de bandeaux de cookies
protections-panel-cookie-banner-handling-enabled = Activé pour ce site
protections-panel-cookie-banner-handling-disabled = Désactivé pour ce site
protections-panel-cookie-banner-handling-undetected = Site non pris en charge actuellement
protections-panel-cookie-banner-blocker-view-title =
    .title = Bloqueur de bandeaux de cookies
protections-panel-cookie-banner-blocker-view-turn-off-for-site = Désactiver le bloqueur de bandeaux de cookies pour { $host } ?
protections-panel-cookie-banner-blocker-view-turn-on-for-site = Activer le bloqueur de bandeaux de cookies pour ce site ?
protections-panel-cookie-banner-view-cookie-clear-warning = { -brand-short-name } effacera les cookies de ce site et actualisera la page. Effacer tous les cookies peut te déconnecter ou vider tes paniers d’achat.
protections-panel-cookie-banner-blocker-view-turn-on-description = Active-le et { -brand-short-name } essaiera de refuser automatiquement les bandeaux de cookies sur ce site.
protections-panel-cookie-banner-view-cancel-label =
    .label = Annuler
protections-panel-cookie-banner-view-turn-off-label =
    .label = Désactiver
protections-panel-cookie-banner-view-turn-on-label =
    .label = Activer
protections-panel-report-broken-site =
    .label = Signaler un site défaillant
    .title = Signaler un site défaillant
cfr-protections-panel-header = Navigue sans être suivi
cfr-protections-panel-body = Garde tes données pour toi. { -brand-short-name } te protège contre la plupart des traqueurs courants qui suivent tes activités en ligne.
cfr-protections-panel-link-text = En savoir plus

### en-US

## These strings are used to define the different levels of
## Enhanced Tracking Protection.

protections-popup-footer-protection-label-standard = Standard
  .label = Standard

##

## Text for the toggles shown when ETP is enabled/disabled for a given site.
## .description is transferred into a separate paragraph by the moz-toggle
## custom element code.
##   $host (String): the hostname of the site that is being displayed.

## The "Allowed" header also includes a "Why?" link that, when hovered, shows
## a tooltip explaining why these items were not blocked in the page.

##

## In the protections panel, Content Blocking category items are in three sections:
##   "Blocked" for categories being blocked in the current page,
##   "Allowed" for categories detected but not blocked in the current page, and
##   "None Detected" for categories not detected in the current page.
##   These strings are used in the header labels of each of these sections.

## Smartblock strings

##

# Cookie Banner Handling

## Protections panel info message
