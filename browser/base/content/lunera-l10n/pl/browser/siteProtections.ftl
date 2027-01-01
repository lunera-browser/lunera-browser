# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-blocking-trackers-view-empty = Nie wykryto na tej stronie
content-blocking-cookies-blocking-trackers-label = Ciasteczka śledzące między witrynami
content-blocking-cookies-blocking-third-party-label = Ciasteczka zewnętrznych witryn
content-blocking-cookies-blocking-unvisited-label = Ciasteczka z nieodwiedzonych witryn
content-blocking-cookies-blocking-all-label = Wszystkie ciasteczka
content-blocking-cookies-view-first-party-label = Z tej witryny
content-blocking-cookies-view-trackers-label = Ciasteczka śledzące między witrynami
content-blocking-cookies-view-third-party-label = Ciasteczka zewnętrznych witryn
content-blocking-cookies-view-allowed-label =
    .value = Dozwolone
content-blocking-cookies-view-blocked-label =
    .value = Zablokowane
content-blocking-cookies-view-remove-button =
    .tooltiptext = Usuń wyjątek dotyczący ciasteczek dla { $domain }
tracking-protection-icon-active = Blokowane są elementy śledzące serwisów społecznościowych, ciasteczka śledzące między witrynami i elementy zbierające odciski przeglądarki.
tracking-protection-icon-active-container =
    .aria-label = { tracking-protection-icon-active }
tracking-protection-icon-disabled = Wzmocniona ochrona przed śledzeniem jest WYŁĄCZONA na tej witrynie.
tracking-protection-icon-disabled-container =
    .aria-label = { tracking-protection-icon-disabled }
tracking-protection-icon-no-trackers-detected = Nie wykryto na tej stronie elementów śledzących znanych przeglądarce { -brand-short-name }.
tracking-protection-icon-no-trackers-detected-container =
    .aria-label = { tracking-protection-icon-no-trackers-detected }
protections-header = Ochrona na { $host }
protections-blocking-fingerprinters =
    .title = Zablokowane elementy zbierające odciski przeglądarki
protections-blocking-cryptominers =
    .title = Zablokowane elementy kopiące kryptowaluty
protections-blocking-cookies-trackers =
    .title = Zablokowane ciasteczka śledzące między witrynami
protections-blocking-cookies-third-party =
    .title = Zablokowane ciasteczka zewnętrznych witryn
protections-blocking-cookies-all =
    .title = Zablokowane wszystkie ciasteczka
protections-blocking-cookies-unvisited =
    .title = Zablokowane ciasteczka z nieodwiedzonych witryn
protections-blocking-tracking-content =
    .title = Zablokowane treści z elementami śledzącymi
protections-blocking-social-media-trackers =
    .title = Zablokowane elementy śledzące serwisów społecznościowych
protections-not-blocking-fingerprinters =
    .title = Elementy zbierające odciski przeglądarki nie są blokowane
protections-not-blocking-cryptominers =
    .title = Elementy kopiące kryptowaluty nie są blokowane
protections-not-blocking-cookies-third-party =
    .title = Ciasteczka zewnętrznych witryn nie są blokowane
protections-not-blocking-cookies-all =
    .title = Ciasteczka nie są blokowane
protections-not-blocking-cross-site-tracking-cookies =
    .title = Ciasteczka śledzące między witrynami nie są blokowane
protections-not-blocking-tracking-content =
    .title = Treści z elementami śledzącymi nie są blokowane
protections-not-blocking-social-media-trackers =
    .title = Elementy śledzące serwisów społecznościowych nie są blokowane
protections-footer-blocked-tracker-counter =
    { $trackerCount ->
        [one] { $trackerCount } zablokowany
        [few] { $trackerCount } zablokowane
       *[many] { $trackerCount } zablokowanych
    }
    .tooltiptext = Od { DATETIME($date, year: "numeric", month: "long", day: "numeric") }
protections-footer-blocked-tracker-counter-no-tooltip =
    { $trackerCount ->
        [one] { $trackerCount } zablokowany
        [few] { $trackerCount } zablokowane
       *[many] { $trackerCount } zablokowanych
    }
protections-milestone =
    { $trackerCount ->
        [one] { -brand-short-name } blokuje od { DATETIME($date, year: "numeric", month: "long") }: { $trackerCount } element śledzący
        [few] { -brand-short-name } blokuje od { DATETIME($date, year: "numeric", month: "long") }: ponad { $trackerCount } elementy śledzące
       *[many] { -brand-short-name } blokuje od { DATETIME($date, year: "numeric", month: "long") }: ponad { $trackerCount } elementów śledzących
    }

### en-US

## Variables:
##   $host (String): the site's hostname

## Blocking and Not Blocking sub-views in the Protections Panel

## Footer and Milestones sections in the Protections Panel
## Variables:
##   $trackerCount (Number): number of trackers blocked
##   $date (Date): the date on which we started counting
