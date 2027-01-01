# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-blocking-trackers-view-empty = Aucun élément détecté sur ce site
content-blocking-cookies-blocking-trackers-label = Cookies de pistage intersite
content-blocking-cookies-blocking-third-party-label = Cookies tiers
content-blocking-cookies-blocking-unvisited-label = Cookies de sites non visités
content-blocking-cookies-blocking-all-label = Tous les cookies
content-blocking-cookies-view-first-party-label = Depuis ce site
content-blocking-cookies-view-trackers-label = Cookies de pistage intersite
content-blocking-cookies-view-third-party-label = Cookies tiers
content-blocking-cookies-view-allowed-label =
    .value = Autorisé
content-blocking-cookies-view-blocked-label =
    .value = Bloqué
content-blocking-cookies-view-remove-button =
    .tooltiptext = Supprimer l’exception de cookies pour { $domain }
tracking-protection-icon-active = Blocage des traqueurs de réseaux sociaux, des cookies de pistage intersite et des détecteurs d’empreinte numérique.
tracking-protection-icon-active-container =
    .aria-label = { tracking-protection-icon-active }
tracking-protection-icon-disabled = La protection renforcée contre le pistage est DÉSACTIVÉE pour ce site.
tracking-protection-icon-disabled-container =
    .aria-label = { tracking-protection-icon-disabled }
tracking-protection-icon-no-trackers-detected = Aucun traqueur connu de { -brand-short-name } n’a été détecté sur cette page.
tracking-protection-icon-no-trackers-detected-container =
    .aria-label = { tracking-protection-icon-no-trackers-detected }
protections-header = Protections pour { $host }
protections-blocking-fingerprinters =
    .title = Détecteurs d’empreinte numérique bloqués
protections-blocking-cryptominers =
    .title = Mineurs de cryptomonnaies bloqués
protections-blocking-cookies-trackers =
    .title = Cookies de pistage intersite bloqués
protections-blocking-cookies-third-party =
    .title = Cookies tiers bloqués
protections-blocking-cookies-all =
    .title = Tous les cookies bloqués
protections-blocking-cookies-unvisited =
    .title = Cookies de sites non visités bloqués
protections-blocking-tracking-content =
    .title = Contenu utilisé pour le pistage bloqué
protections-blocking-social-media-trackers =
    .title = Traqueurs de réseaux sociaux bloqués
protections-not-blocking-fingerprinters =
    .title = Détecteurs d’empreinte numérique non bloqués
protections-not-blocking-cryptominers =
    .title = Mineurs de cryptomonnaies non bloqués
protections-not-blocking-cookies-third-party =
    .title = Cookies tiers non bloqués
protections-not-blocking-cookies-all =
    .title = Cookies non bloqués
protections-not-blocking-cross-site-tracking-cookies =
    .title = Cookies de pistage intersite non bloqués
protections-not-blocking-tracking-content =
    .title = Contenu utilisé pour le pistage non bloqué
protections-not-blocking-social-media-trackers =
    .title = Traqueurs de réseaux sociaux non bloqués
protections-footer-blocked-tracker-counter =
    { $trackerCount ->
        [one] { $trackerCount } bloqué
       *[other] { $trackerCount } bloqués
    }
    .tooltiptext = Depuis le { DATETIME($date, year: "numeric", month: "long", day: "numeric") }
protections-footer-blocked-tracker-counter-no-tooltip =
    { $trackerCount ->
        [one] { $trackerCount } bloqué
       *[other] { $trackerCount } bloqués
    }
protections-milestone =
    { $trackerCount ->
        [one] { -brand-short-name } a bloqué { $trackerCount } traqueur depuis { DATETIME($date, year: "numeric", month: "long") }
       *[other] { -brand-short-name } a bloqué plus de { $trackerCount } traqueurs depuis { DATETIME($date, year: "numeric", month: "long") }
    }

### en-US

## Variables:
##   $host (String): the site's hostname

## Blocking and Not Blocking sub-views in the Protections Panel

## Footer and Milestones sections in the Protections Panel
## Variables:
##   $trackerCount (Number): number of trackers blocked
##   $date (Date): the date on which we started counting
