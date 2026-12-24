# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-blocking-trackers-view-empty = Na této stránce nic nenalezeno
content-blocking-cookies-blocking-trackers-label = Sledovací cookies třetích stran
content-blocking-cookies-blocking-third-party-label = Cookies třetích stran
content-blocking-cookies-blocking-unvisited-label = Cookies nenavštívených serverů
content-blocking-cookies-blocking-all-label = Všechny cookies
content-blocking-cookies-view-first-party-label = Z tohoto serveru
content-blocking-cookies-view-trackers-label = Sledovací cookies třetích stran
content-blocking-cookies-view-third-party-label = Cookies třetích stran
content-blocking-cookies-view-allowed-label =
    .value = Povoleno
content-blocking-cookies-view-blocked-label =
    .value = Blokováno
content-blocking-cookies-view-remove-button =
    .tooltiptext = Smazat výjimku pro cookies serveru { $domain }
tracking-protection-icon-active = Blokují se sledovací prvky sociálních sítí, sledovací cookies třetích stran a vytváření otisku prohlížeče.
tracking-protection-icon-active-container =
    .aria-label = { tracking-protection-icon-active }
tracking-protection-icon-disabled = Rozšířená ochrana proti sledování je pro tento server VYPNUTA.
tracking-protection-icon-disabled-container =
    .aria-label = { tracking-protection-icon-disabled }
tracking-protection-icon-no-trackers-detected = Na této stránce nebyly nalezeny žádné sledovací prvky, které { -brand-short-name } zná.
tracking-protection-icon-no-trackers-detected-container =
    .aria-label = { tracking-protection-icon-no-trackers-detected }
protections-header = Ochrana pro { $host }
protections-blocking-fingerprinters =
    .title = Vytváření otisku prohlížeče zablokováno
protections-blocking-cryptominers =
    .title = Těžba kryptoměn zablokována
protections-blocking-cookies-trackers =
    .title = Sledovací cookies třetích stran zablokovány
protections-blocking-cookies-third-party =
    .title = Cookies třetích stran zablokovány
protections-blocking-cookies-all =
    .title = Všechny cookies zablokovány
protections-blocking-cookies-unvisited =
    .title = Cookies nenavštívených serverů zablokovány
protections-blocking-tracking-content =
    .title = Sledující obsah zablokován
protections-blocking-social-media-trackers =
    .title = Sledovací prvky sociálních sítí zablokovány
protections-not-blocking-fingerprinters =
    .title = Vytváření otisku prohlížeče se neblokuje
protections-not-blocking-cryptominers =
    .title = Těžba kryptoměn se neblokuje
protections-not-blocking-cookies-third-party =
    .title = Cookies třetích stran se neblokují
protections-not-blocking-cookies-all =
    .title = Cookies se neblokují
protections-not-blocking-cross-site-tracking-cookies =
    .title = Sledovací cookies třetích stran se neblokují
protections-not-blocking-tracking-content =
    .title = Sledující obsah se neblokuje
protections-not-blocking-social-media-trackers =
    .title = Sledovací prvky sociálních sítí se neblokují
protections-footer-blocked-tracker-counter =
    { $trackerCount ->
        [one] { $trackerCount } zablokovaný
        [few] { $trackerCount } zablokované
       *[other] { $trackerCount } zablokovaných
    }
    .tooltiptext = Od { DATETIME($date, year: "numeric", month: "long", day: "numeric") }
protections-footer-blocked-tracker-counter-no-tooltip =
    { $trackerCount ->
        [one] { $trackerCount } zablokovaný
        [few] { $trackerCount } zablokované
       *[other] { $trackerCount } zablokovaných
    }
protections-milestone =
    { $trackerCount ->
        [one] { -brand-short-name } zablokoval { $trackerCount } sledovací prvek od { DATETIME($date, year: "numeric", month: "long") }
        [few] { -brand-short-name } zablokoval přes { $trackerCount } sledovací prvky od { DATETIME($date, year: "numeric", month: "long") }
       *[other] { -brand-short-name } zablokoval přes { $trackerCount } sledovacích prvků od { DATETIME($date, year: "numeric", month: "long") }
    }

### en-US

## Variables:
##   $host (String): the site's hostname

## Blocking and Not Blocking sub-views in the Protections Panel

## Footer and Milestones sections in the Protections Panel
## Variables:
##   $trackerCount (Number): number of trackers blocked
##   $date (Date): the date on which we started counting
