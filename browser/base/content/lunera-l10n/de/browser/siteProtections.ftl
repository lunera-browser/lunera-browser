# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-blocking-trackers-view-empty = Auf dieser Website nicht erkannt
content-blocking-cookies-blocking-trackers-label = Cookies zur seitenübergreifenden Aktivitätenverfolgung
content-blocking-cookies-blocking-third-party-label = Cookies von Drittanbietern
content-blocking-cookies-blocking-unvisited-label = Cookies von nicht besuchten Websites
content-blocking-cookies-blocking-all-label = Alle Cookies
content-blocking-cookies-view-first-party-label = Von dieser Website
content-blocking-cookies-view-trackers-label = Cookies zur seitenübergreifenden Aktivitätenverfolgung
content-blocking-cookies-view-third-party-label = Cookies von Drittanbietern
content-blocking-cookies-view-allowed-label =
    .value = Erlaubt
content-blocking-cookies-view-blocked-label =
    .value = Blockiert
content-blocking-cookies-view-remove-button =
    .tooltiptext = Cookie-Ausnahme für { $domain } entfernen
tracking-protection-icon-active = Skripte zur Aktivitätenverfolgung durch soziale Netzwerke, Cookies zur seitenübergreifenden Aktivitätenverfolgung und Identifizierer (Fingerprinter) werden blockiert.
tracking-protection-icon-disabled = Verbesserter Schutz vor Aktivitätenverfolgung ist für diese Website DEAKTIVIERT.
tracking-protection-icon-no-trackers-detected = Auf dieser Seite wurden keine { -brand-short-name } bekannten Elemente zur Aktivitätenverfolgung erkannt.
protections-header = Schutzmaßnahmen für { $host }
protections-blocking-fingerprinters =
    .title = Identifizierer (Fingerprinter) blockiert
protections-blocking-cryptominers =
    .title = Digitalwährungsberechner (Krypto-Miner) blockiert
protections-blocking-cookies-trackers =
    .title = Cookies zur seitenübergreifenden Aktivitätenverfolgung blockiert
protections-blocking-cookies-third-party =
    .title = Cookies von Drittanbietern blockiert
protections-blocking-cookies-all =
    .title = Alle Cookies blockiert
protections-blocking-cookies-unvisited =
    .title = Cookies von nicht besuchten Websites blockiert
protections-blocking-tracking-content =
    .title = Inhalte zur Aktivitätenverfolgung blockiert
protections-blocking-social-media-trackers =
    .title = Aktivitätenverfolgung durch soziale Netzwerke blockiert
protections-not-blocking-fingerprinters =
    .title = Identifizierer (Fingerprinter) nicht blockiert
protections-not-blocking-cryptominers =
    .title = Digitalwährungsberechner (Krypto-Miner) nicht blockiert
protections-not-blocking-cookies-third-party =
    .title = Cookies von Drittanbietern nicht blockiert
protections-not-blocking-cookies-all =
    .title = Cookies nicht blockiert
protections-not-blocking-cross-site-tracking-cookies =
    .title = Cookies zur seitenübergreifenden Aktivitätenverfolgung nicht blockiert
protections-not-blocking-tracking-content =
    .title = Inhalte zur Aktivitätenverfolgung nicht blockiert
protections-not-blocking-social-media-trackers =
    .title = Aktivitätenverfolgung durch soziale Netzwerke nicht blockiert
protections-footer-blocked-tracker-counter =
    { $trackerCount ->
        [one] { $trackerCount } blockiert
       *[other] { $trackerCount } blockiert
    }
    .tooltiptext = Seit { DATETIME($date, year: "numeric", month: "long", day: "numeric") }
protections-footer-blocked-tracker-counter-no-tooltip =
    { $trackerCount ->
        [one] { $trackerCount } blockiert
       *[other] { $trackerCount } blockiert
    }
protections-milestone =
    { $trackerCount ->
        [one] { -brand-short-name } hat seit { DATETIME($date, year: "numeric", month: "long") } { $trackerCount } Element zur Aktivitätenverfolgung blockiert
       *[other] { -brand-short-name } hat seit { DATETIME($date, year: "numeric", month: "long") } über { $trackerCount } Elemente zur Aktivitätenverfolgung blockiert
    }

### en-US

tracking-protection-icon-active-container =
    .aria-label = { tracking-protection-icon-active }

tracking-protection-icon-disabled-container =
    .aria-label = { tracking-protection-icon-disabled }

tracking-protection-icon-no-trackers-detected-container =
    .aria-label = { tracking-protection-icon-no-trackers-detected }

## Variables:
##   $host (String): the site's hostname

## Blocking and Not Blocking sub-views in the Protections Panel

## Footer and Milestones sections in the Protections Panel
## Variables:
##   $trackerCount (Number): number of trackers blocked
##   $date (Date): the date on which we started counting
