# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-blocking-trackers-view-empty = Niets gedetecteerd op deze website
content-blocking-cookies-blocking-trackers-label = Cross-site-trackingcookies
content-blocking-cookies-blocking-third-party-label = Cookies van derden
content-blocking-cookies-blocking-unvisited-label = Cookies van niet-bezochte websites
content-blocking-cookies-blocking-all-label = Alle cookies
content-blocking-cookies-view-first-party-label = Van deze website
content-blocking-cookies-view-trackers-label = Cross-site-trackingcookies
content-blocking-cookies-view-third-party-label = Cookies van derden
content-blocking-cookies-view-allowed-label =
    .value = Toegestaan
content-blocking-cookies-view-blocked-label =
    .value = Geblokkeerd
content-blocking-cookies-view-remove-button =
    .tooltiptext = Cookie-uitzondering voor { $domain } wissen
tracking-protection-icon-active = Socialemediatrackers, cross-site-trackingcookies en fingerprinters worden geblokkeerd.
tracking-protection-icon-active-container =
    .aria-label = { tracking-protection-icon-active }
tracking-protection-icon-disabled = Verbeterde bescherming tegen volgen staat UIT voor deze website.
tracking-protection-icon-disabled-container =
    .aria-label = { tracking-protection-icon-disabled }
tracking-protection-icon-no-trackers-detected = Er zijn op deze pagina geen trackers gedetecteerd die { -brand-short-name } kent.
tracking-protection-icon-no-trackers-detected-container =
    .aria-label = { tracking-protection-icon-no-trackers-detected }
protections-header = Bescherming voor { $host }
protections-blocking-fingerprinters =
    .title = Fingerprinters geblokkeerd
protections-blocking-cryptominers =
    .title = Cryptominers geblokkeerd
protections-blocking-cookies-trackers =
    .title = Cross-site-trackingcookies geblokkeerd
protections-blocking-cookies-third-party =
    .title = Cookies van derden geblokkeerd
protections-blocking-cookies-all =
    .title = Alle cookies geblokkeerd
protections-blocking-cookies-unvisited =
    .title = Cookies van niet-bezochte websites geblokkeerd
protections-blocking-tracking-content =
    .title = Volginhoud geblokkeerd
protections-blocking-social-media-trackers =
    .title = Socialemediatrackers geblokkeerd
protections-not-blocking-fingerprinters =
    .title = Fingerprinters niet geblokkeerd
protections-not-blocking-cryptominers =
    .title = Cryptominers niet geblokkeerd
protections-not-blocking-cookies-third-party =
    .title = Cookies van derden niet geblokkeerd
protections-not-blocking-cookies-all =
    .title = Cookies niet geblokkeerd
protections-not-blocking-cross-site-tracking-cookies =
    .title = Cross-site-trackingcookies niet geblokkeerd
protections-not-blocking-tracking-content =
    .title = Volginhoud niet geblokkeerd
protections-not-blocking-social-media-trackers =
    .title = Socialemediatrackers niet geblokkeerd
protections-footer-blocked-tracker-counter =
    { $trackerCount ->
        [one] { $trackerCount } geblokkeerd
       *[other] { $trackerCount } geblokkeerd
    }
    .tooltiptext = Sinds { DATETIME($date, year: "numeric", month: "long", day: "numeric") }
protections-footer-blocked-tracker-counter-no-tooltip =
    { $trackerCount ->
        [one] { $trackerCount } geblokkeerd
       *[other] { $trackerCount } geblokkeerd
    }
protections-milestone =
    { $trackerCount ->
        [one] { -brand-short-name } heeft sinds { DATETIME($date, year: "numeric", month: "long") } { $trackerCount } tracker geblokkeerd
       *[other] { -brand-short-name } heeft sinds { DATETIME($date, year: "numeric", month: "long") } meer dan { $trackerCount } trackers geblokkeerd
    }

### en-US

## Variables:
##   $host (String): the site's hostname

## Blocking and Not Blocking sub-views in the Protections Panel

## Footer and Milestones sections in the Protections Panel
## Variables:
##   $trackerCount (Number): number of trackers blocked
##   $date (Date): the date on which we started counting
