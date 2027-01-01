# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

graph-week-summary =
    { $count ->
        [one] { -brand-short-name } heeft de afgelopen week { $count } tracker geblokkeerd
       *[other] { -brand-short-name } heeft de afgelopen week { $count } trackers geblokkeerd
    }
graph-total-tracker-summary =
    { $count ->
        [one] <b>{ $count }</b> tracker geblokkeerd sinds { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
       *[other] <b>{ $count }</b> trackers geblokkeerd sinds { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
    }
graph-private-window = { -brand-short-name } blijft trackers blokkeren in privévensters, maar houdt niet bij wat er is geblokkeerd.
graph-week-summary-private-window = Trackers die { -brand-short-name } deze week heeft geblokkeerd
protection-report-webpage-title = Beschermingsoverzicht
protection-report-page-content-title = Beschermingsoverzicht
protection-report-page-summary = { -brand-short-name } kan je privacy op de achtergrond beschermen terwijl je browst. Dit is een persoonlijke samenvatting van die beschermingen, inclusief hulpmiddelen om je online veiligheid in eigen hand te nemen.
protection-report-page-summary-default = { -brand-short-name } beschermt je privacy op de achtergrond terwijl je browst. Dit is een persoonlijke samenvatting van die beschermingen, inclusief hulpmiddelen om je online veiligheid in eigen hand te nemen.
protection-report-settings-link = Je privacy- en beveiligingsinstellingen beheren
etp-card-title-always = Verbeterde bescherming tegen volgen: altijd aan
etp-card-title-custom-not-blocking = Verbeterde bescherming tegen volgen: UIT
etp-card-content-description = { -brand-short-name } voorkomt automatisch dat bedrijven je heimelijk over het web volgen.
protection-report-etp-card-content-custom-not-blocking = Alle beschermingen zijn momenteel uitgeschakeld. Kies welke trackers je wilt blokkeren door je beschermingsinstellingen van { -brand-short-name } te beheren.
protection-report-manage-protections = Instellingen beheren
graph-today = Vandaag
graph-legend-description = Een grafiek met het totale aantal van elk type tracker dat deze week is geblokkeerd.
social-tab-title = Socialemediatrackers
social-tab-contant = Sociale netwerken plaatsen trackers op andere websites om te volgen wat je online doet, ziet en bekijkt. Hierdoor komen socialemediabedrijven meer over jou te weten dan wat je op je sociale-mediaprofielen deelt. <a data-l10n-name="learn-more-link">Meer info</a>
cookie-tab-title = Cross-site-trackingcookies
cookie-tab-content = Deze cookies volgen je van website naar website om gegevens te verzamelen over wat je online doet. Ze worden geplaatst door derden zoals adverteerders en analysebedrijven. Het blokkeren van cross-site-trackingcookies vermindert het aantal advertenties dat je volgt. <a data-l10n-name="learn-more-link">Meer info</a>
tracker-tab-title = Volginhoud
tracker-tab-description = Websites kunnen externe advertenties, video’s en andere inhoud met trackingcode laden. Door volginhoud te blokkeren kunnen websites sneller laden, maar sommige knoppen, formulieren en aanmeldvelden werken mogelijk niet. <a data-l10n-name="learn-more-link">Meer info</a>
fingerprinter-tab-content = Fingerprinters verzamelen instellingen van je browser en computer om een profiel van jou te maken. Met deze digitale vingerafdruk kunnen ze je over verschillende websites volgen. <a data-l10n-name="learn-more-link">Meer info</a>
cryptominer-tab-content = Cryptominers gebruiken de rekenkracht van je systeem om digitaal geld te delven. Cryptominingscripts verbruiken je accu, vertragen je computer en kunnen je energierekening verhogen. <a data-l10n-name="learn-more-link">Meer info</a>
protections-close-button2 =
    .aria-label = Sluiten
    .title = Sluiten
mobile-app-title = Advertentietrackers op meer apparaten blokkeren
mobile-app-card-content = Gebruik de mobiele browser met ingebouwde bescherming tegen advertentietracking.
mobile-app-links = { -brand-product-name }-browser voor <a data-l10n-name="android-mobile-inline-link">Android</a> en <a data-l10n-name="ios-mobile-inline-link">iOS</a>
lockwise-title = Vergeet nooit meer een wachtwoord
passwords-title-logged-in = Je wachtwoorden beheren
passwords-header-content = { -brand-product-name } bewaart je wachtwoorden veilig in je browser.
lockwise-header-content-logged-in = Bewaar je wachtwoorden veilig en synchroniseer ze met al je apparaten.
protection-report-passwords-save-passwords-button = Wachtwoorden opslaan
    .title = Wachtwoorden opslaan
protection-report-passwords-manage-passwords-button = Wachtwoorden beheren
    .title = Wachtwoorden beheren
lockwise-scanned-text-breached-logins =
    { $count ->
        [one] 1 wachtwoord is mogelijk buitgemaakt bij een datalek.
       *[other] { $count } wachtwoorden zijn mogelijk buitgemaakt bij een datalek.
    }
lockwise-scanned-text-no-breached-logins =
    { $count ->
        [one] 1 wachtwoord veilig opgeslagen.
       *[other] Je wachtwoorden worden veilig opgeslagen.
    }
lockwise-how-it-works-link = Hoe het werkt
monitor-title = Let op datalekken
monitor-link = Hoe het werkt
monitor-header-content-no-account = Controleer bij { -monitor-brand-name } of je betrokken bent bij een bekend datalek en ontvang meldingen over nieuwe lekken.
monitor-header-content-signed-in = { -monitor-brand-name } waarschuwt je als je gegevens in een bekend datalek zijn opgedoken.
monitor-sign-up-link = Aanmelden voor meldingen over datalekken
    .title = Aanmelden voor meldingen over datalekken bij { -monitor-brand-name }
auto-scan = Vandaag automatisch gescand
monitor-emails-tooltip =
    .title = Bewaakte e-mailadressen bekijken op { -monitor-brand-short-name }
monitor-breaches-tooltip =
    .title = Bekende datalekken bekijken op { -monitor-brand-short-name }
monitor-passwords-tooltip =
    .title = Buitgemaakte wachtwoorden bekijken op { -monitor-brand-short-name }
info-monitored-emails =
    { $count ->
        [one] E-mailadres wordt bewaakt
       *[other] E-mailadressen worden bewaakt
    }
info-known-breaches-found =
    { $count ->
        [one] Bekend datalek heeft je gegevens blootgesteld
       *[other] Bekende datalekken hebben je gegevens blootgesteld
    }
info-known-breaches-resolved =
    { $count ->
        [one] Bekend datalek gemarkeerd als opgelost
       *[other] Bekende datalekken gemarkeerd als opgelost
    }
info-exposed-passwords-found =
    { $count ->
        [one] Wachtwoord buitgemaakt bij alle datalekken
       *[other] Wachtwoorden buitgemaakt bij alle datalekken
    }
info-exposed-passwords-resolved =
    { $count ->
        [one] Wachtwoord buitgemaakt bij onopgeloste datalekken
       *[other] Wachtwoorden buitgemaakt bij onopgeloste datalekken
    }
monitor-no-breaches-title = Goed nieuws
monitor-no-breaches-description = Je hebt geen bekende datalekken. Als dat verandert, laten we het je weten.
monitor-view-report-link = Rapport bekijken
    .title = Datalekken oplossen op { -monitor-brand-short-name }
monitor-breaches-unresolved-title = Los je datalekken op
monitor-breaches-unresolved-description = Nadat je de details van een datalek hebt bekeken en stappen hebt genomen om je gegevens te beschermen, kun je datalekken als opgelost markeren.
monitor-manage-breaches-link = Datalekken beheren
    .title = Datalekken beheren op { -monitor-brand-short-name }
monitor-breaches-resolved-title = Mooi, je hebt alle bekende datalekken opgelost.
monitor-breaches-resolved-description = Als je e-mailadres in nieuwe datalekken opduikt, laten we het je weten.
monitor-partial-breaches-title =
    { $numBreaches ->
       *[other] { $numBreachesResolved } van { $numBreaches } datalekken gemarkeerd als opgelost
    }
monitor-partial-breaches-percentage = { $percentageResolved }% voltooid
monitor-partial-breaches-motivation-title-start = Goed begin
monitor-partial-breaches-motivation-title-middle = Ga zo door
monitor-partial-breaches-motivation-title-end = Bijna klaar. Ga zo door.
monitor-partial-breaches-motivation-description = Los de rest van je datalekken op via { -monitor-brand-short-name }.
monitor-resolve-breaches-link = Datalekken oplossen
    .title = Datalekken oplossen op { -monitor-brand-short-name }
bar-tooltip-social =
    .title = Socialemediatrackers
    .aria-label =
        { $count ->
            [one] { $count } socialemediatracker ({ $percentage }%)
           *[other] { $count } socialemediatrackers ({ $percentage }%)
        }
bar-tooltip-cookie =
    .title = Cross-site-trackingcookies
    .aria-label =
        { $count ->
            [one] { $count } cross-site-trackingcookie ({ $percentage }%)
           *[other] { $count } cross-site-trackingcookies ({ $percentage }%)
        }
bar-tooltip-tracker =
    .title = Volginhoud
    .aria-label =
        { $count ->
            [one] { $count } keer volginhoud ({ $percentage }%)
           *[other] { $count } keer volginhoud ({ $percentage }%)
        }
bar-tooltip-fingerprinter =
    .title = Fingerprinters
    .aria-label =
        { $count ->
            [one] { $count } fingerprinter ({ $percentage }%)
           *[other] { $count } fingerprinters ({ $percentage }%)
        }
bar-tooltip-cryptominer =
    .title = Cryptominers
    .aria-label =
        { $count ->
            [one] { $count } cryptominer ({ $percentage }%)
           *[other] { $count } cryptominers ({ $percentage }%)
        }
privacy-metrics-title = Privacybeschermingen
privacy-metrics-blocked-this-week =
    { $count ->
        [one] { $count } geblokkeerd deze week
       *[other] { $count } geblokkeerd deze week
    }
privacy-metrics-cookies =
    { $count ->
        [one] { $count } trackingcookie
       *[other] { $count } trackingcookies
    }
privacy-metrics-social =
    { $count ->
        [one] { $count } socialemediatracker
       *[other] { $count } socialemediatrackers
    }
privacy-metrics-empty = Deze week geen trackers geblokkeerd. { -brand-short-name } beschermt je tijdens het browsen tegen de volgende bedreigingen.
privacy-metrics-loading = Beschermingsstatistieken laden…
privacy-metrics-error = Kan beschermingsstatistieken niet laden.
privacy-metrics-private-window = { -brand-short-name } blijft trackers blokkeren in privévensters, maar houdt niet bij wat er is geblokkeerd.
protections-vpn-title = Neem privacybescherming verder dan de browser
protections-vpn-header-content = Bescherm je hele apparaat met { -mozilla-vpn-brand-name }. Met één tik wordt al het verkeer versleuteld en je locatie verborgen.
protections-get-vpn-link = { -mozilla-vpn-brand-name } downloaden
protections-vpn-title-subscribed = VPN: geabonneerd
protections-vpn-header-content-subscribed =
    { $count ->
       *[other] Met { -mozilla-vpn-brand-name } wordt al je verkeer versleuteld en je locatie verborgen, op maximaal { $count } apparaten. Haal het meeste uit je abonnement en voeg het toe via de <a data-l10n-name="playstore-link">Google Play Store</a> of de <a data-l10n-name="appstore-link">Apple App Store</a>.
    }
protections-vpn-banner-header = Bescherming die verder gaat dan de browser
protections-vpn-banner-content = Probeer { -mozilla-vpn-brand-name } zonder risico en ontdek waarom TechRadar zegt: ‘de snelheid, eenvoud en lage maandprijs maken het het bekijken waard.’
protections-vpn-banner-link = { -mozilla-vpn-brand-name } downloaden

### en-US

fingerprinter-tab-title = Fingerprinters

cryptominer-tab-title = Cryptominers

## The title attribute is used to display the type of protection.
## The aria-label is spoken by screen readers to make the visual graph accessible to blind users.
##
## Variables:
##   $count (Number) - Number of specific trackers
##   $percentage (Number) - Percentage this type of tracker contributes to the whole graph

# Variables:
#   $count (Number) - Number of trackers blocked
privacy-metrics-trackers =
    { $count ->
        [one] { $count } tracker
       *[other] { $count } trackers
    }
# Variables:
#   $count (Number) - Number of fingerprinters blocked
privacy-metrics-fingerprinters =
    { $count ->
        [one] { $count } fingerprinter
       *[other] { $count } fingerprinters
    }

## VPN promo card and banner
