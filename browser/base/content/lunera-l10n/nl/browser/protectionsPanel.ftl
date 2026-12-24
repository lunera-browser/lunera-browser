# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

protections-popup-footer-protection-label-strict = Streng
    .label = Streng
protections-popup-footer-protection-label-custom = Aangepast
    .label = Aangepast
protections-popup-footer-protection-label-standard = Standaard
    .label = Standaard
protections-panel-etp-more-info =
    .aria-label = Meer informatie over Verbeterde bescherming tegen volgen
protections-panel-etp-on-header = Verbeterde bescherming tegen volgen staat AAN voor deze website
protections-panel-etp-off-header = Verbeterde bescherming tegen volgen staat UIT voor deze website
protections-panel-etp-toggle-on =
    .label = Verbeterde bescherming tegen volgen
    .description = Aan voor deze website
    .aria-label = Verbeterde bescherming tegen volgen: aan voor { $host }
protections-panel-etp-toggle-off =
    .label = Verbeterde bescherming tegen volgen
    .description = Uit voor deze website
    .aria-label = Verbeterde bescherming tegen volgen: uit voor { $host }
protections-panel-not-blocking-why-label = Waarom?
protections-panel-not-blocking-why-etp-on-tooltip-label =
    .label = Als je deze blokkeert, werken onderdelen van sommige websites mogelijk niet meer. Zonder trackers werken sommige knoppen, formulieren en aanmeldvelden mogelijk niet.
protections-panel-not-blocking-why-etp-off-tooltip-label =
    .label = Alle trackers op deze website zijn geladen, omdat de bescherming is uitgeschakeld.
protections-panel-no-trackers-found = Er zijn op deze pagina geen trackers gedetecteerd die { -brand-short-name } kent.
protections-panel-content-blocking-tracking-protection = Volginhoud
protections-panel-content-blocking-socialblock = Socialemediatrackers
protections-panel-content-blocking-cryptominers-label = Cryptominers
protections-panel-content-blocking-fingerprinters-label = Fingerprinters
protections-panel-blocking-label = Geblokkeerd
protections-panel-not-blocking-label = Toegestaan
protections-panel-not-found-label = Niets gedetecteerd
protections-panel-smartblock-desc-label = { -brand-short-name } blokkeert volginhoud terwijl je op deze website bent, tenzij je dit toestaat.
protections-panel-smartblock-blocking-toggle =
    .label = { $trackername } toestaan
smartblock-placeholder-title = Trackers en inhoud van { $trackername } geblokkeerd
smartblock-placeholder-desc = Je { -brand-short-name }-instellingen hebben voorkomen dat deze inhoud je op verschillende websites volgt of voor advertenties wordt gebruikt.
smartblock-placeholder-button-text = Toestaan op { $websitehost }
smartblock-placeholder-content-header = Inhoud uit geblokkeerde insluiting
protections-panel-settings-label = Beschermingsinstellingen
protections-panel-protectionsdashboard-label = Beschermingsoverzicht
protections-panel-cross-site-tracking-cookies = Deze cookies volgen je van website naar website om gegevens te verzamelen over wat je online doet. Ze worden geplaatst door derden, zoals adverteerders en analysebedrijven.
protections-panel-cryptominers = Cryptominers gebruiken de rekenkracht van je systeem om digitaal geld te delven. Cryptominingscripts putten je accu uit, vertragen je computer en kunnen je energierekening verhogen.
protections-panel-fingerprinters = Fingerprinters verzamelen instellingen van je browser en computer om een profiel van jou te maken. Met deze digitale vingerafdruk kunnen ze je op verschillende websites volgen.
protections-panel-tracking-content = Websites kunnen externe advertenties, video’s en andere inhoud met volgcode laden. Het blokkeren van volginhoud kan websites sneller laten laden, maar sommige knoppen, formulieren en aanmeldvelden werken dan mogelijk niet.
protections-panel-social-media-trackers = Sociale netwerken plaatsen trackers op andere websites om te volgen wat je online doet en bekijkt. Zo komen socialemediabedrijven meer over jou te weten dan wat je op je profielen deelt.
protections-panel-description-shim-allowed = Sommige hieronder gemarkeerde trackers zijn op deze pagina gedeeltelijk gedeblokkeerd, omdat je ermee interactie hebt gehad.
protections-panel-description-shim-allowed-learn-more = Meer info
protections-panel-shim-allowed-indicator =
    .tooltiptext = Tracker gedeeltelijk gedeblokkeerd
protections-panel-content-blocking-manage-settings =
    .label = Beschermingsinstellingen beheren
    .accesskey = B
protections-panel-cookie-banner-blocker-header = Cookiebannerblokkering
protections-panel-cookie-banner-handling-enabled = Aan voor deze website
protections-panel-cookie-banner-handling-disabled = Uit voor deze website
protections-panel-cookie-banner-handling-undetected = Website momenteel niet ondersteund
protections-panel-cookie-banner-blocker-view-title =
    .title = Cookiebannerblokkering
protections-panel-cookie-banner-blocker-view-turn-off-for-site = Cookiebannerblokkering voor { $host } uitschakelen?
protections-panel-cookie-banner-blocker-view-turn-on-for-site = Cookiebannerblokkering voor deze website inschakelen?
protections-panel-cookie-banner-view-cookie-clear-warning = { -brand-short-name } wist de cookies van deze website en vernieuwt de pagina. Als alle cookies worden gewist, kun je worden afgemeld of kunnen winkelwagens worden geleegd.
protections-panel-cookie-banner-blocker-view-turn-on-description = Schakel dit in en { -brand-short-name } probeert cookiebanners op deze website automatisch te weigeren.
protections-panel-cookie-banner-view-cancel-label =
    .label = Annuleren
protections-panel-cookie-banner-view-turn-off-label =
    .label = Uitschakelen
protections-panel-cookie-banner-view-turn-on-label =
    .label = Inschakelen
protections-panel-report-broken-site =
    .label = Niet-werkende website melden
    .title = Niet-werkende website melden
cfr-protections-panel-header = Surfen zonder te worden gevolgd
cfr-protections-panel-body = Houd je gegevens voor jezelf. { -brand-short-name } beschermt je tegen veel van de meest voorkomende trackers die volgen wat je online doet.
cfr-protections-panel-link-text = Meer info

### en-US

## These strings are used to define the different levels of
## Enhanced Tracking Protection.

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
