# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

graph-week-summary =
    { $count ->
        [one] { -brand-short-name } hat in der letzten Woche { $count } Tracker blockiert
       *[other] { -brand-short-name } hat in der letzten Woche { $count } Tracker blockiert
    }
graph-total-tracker-summary =
    { $count ->
        [one] <b>{ $count }</b> Tracker blockiert seit { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
       *[other] <b>{ $count }</b> Tracker blockiert seit { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
    }
graph-private-window = { -brand-short-name } blockiert Tracker auch in Inkognito-Fenstern, zeichnet aber nicht auf, was blockiert wurde.
graph-week-summary-private-window = Tracker, die { -brand-short-name } diese Woche blockiert hat
protection-report-webpage-title = Schutzübersicht
protection-report-page-content-title = Schutzübersicht
protection-report-page-summary = { -brand-short-name } kann Ihre Privatsphäre beim Surfen im Hintergrund schützen. Dies ist eine persönliche Zusammenfassung dieser Schutzmaßnahmen, einschließlich Werkzeugen, mit denen Sie Ihre Online-Sicherheit selbst bestimmen.
protection-report-page-summary-default = { -brand-short-name } schützt Ihre Privatsphäre beim Surfen im Hintergrund. Dies ist eine persönliche Zusammenfassung dieser Schutzmaßnahmen, einschließlich Werkzeugen, mit denen Sie Ihre Online-Sicherheit selbst bestimmen.
protection-report-settings-link = Datenschutz- und Sicherheitseinstellungen verwalten
etp-card-title-always = Verbesserter Schutz vor Aktivitätenverfolgung: Immer eingeschaltet
etp-card-title-custom-not-blocking = Verbesserter Schutz vor Aktivitätenverfolgung: AUS
etp-card-content-description = { -brand-short-name } hindert Unternehmen automatisch daran, Sie heimlich im Web zu verfolgen.
protection-report-etp-card-content-custom-not-blocking = Alle Schutzmaßnahmen sind derzeit ausgeschaltet. Legen Sie in den Schutzeinstellungen von { -brand-short-name } fest, welche Tracker blockiert werden.
protection-report-manage-protections = Einstellungen verwalten
graph-today = Heute
graph-legend-description = Ein Diagramm mit der Gesamtzahl der diese Woche blockierten Tracker je Art.
social-tab-title = Tracker sozialer Netzwerke
social-tab-contant = Soziale Netzwerke platzieren Tracker auf anderen Websites, um zu verfolgen, was Sie im Internet tun und ansehen. So erfahren die Betreiber sozialer Netzwerke mehr über Sie, als Sie in Ihren Profilen teilen. <a data-l10n-name="learn-more-link">Weitere Informationen</a>
cookie-tab-title = Seitenübergreifende Tracking-Cookies
cookie-tab-content = Diese Cookies verfolgen Sie von Website zu Website, um Daten über Ihre Online-Aktivitäten zu sammeln. Sie werden von Dritten wie Werbe- und Analyseunternehmen gesetzt. Das Blockieren seitenübergreifender Tracking-Cookies verringert die Zahl der Anzeigen, die Sie verfolgen. <a data-l10n-name="learn-more-link">Weitere Informationen</a>
tracker-tab-title = Inhalte zur Aktivitätenverfolgung
tracker-tab-description = Websites können externe Werbung, Videos und andere Inhalte mit Tracking-Code laden. Das Blockieren dieser Inhalte kann das Laden von Websites beschleunigen, einige Schaltflächen, Formulare und Anmeldefelder funktionieren dann aber eventuell nicht. <a data-l10n-name="learn-more-link">Weitere Informationen</a>
fingerprinter-tab-title = Identifizierer (Fingerprinter)
fingerprinter-tab-content = Identifizierer sammeln Einstellungen Ihres Browsers und Computers, um ein Profil von Ihnen zu erstellen. Mit diesem digitalen Fingerabdruck können sie Sie über verschiedene Websites hinweg verfolgen. <a data-l10n-name="learn-more-link">Weitere Informationen</a>
cryptominer-tab-title = Heimliche Digitalwährungsberechner (Krypto-Miner)
cryptominer-tab-content = Krypto-Miner nutzen die Rechenleistung Ihres Systems, um digitales Geld zu schürfen. Solche Skripte entladen den Akku, verlangsamen den Computer und können die Stromrechnung erhöhen. <a data-l10n-name="learn-more-link">Weitere Informationen</a>
protections-close-button2 =
    .aria-label = Schließen
    .title = Schließen
mobile-app-title = Werbe-Tracker auf weiteren Geräten blockieren
mobile-app-card-content = Verwenden Sie den mobilen Browser mit integriertem Schutz vor Werbe-Tracking.
mobile-app-links = { -brand-product-name } Browser für <a data-l10n-name="android-mobile-inline-link">Android</a> und <a data-l10n-name="ios-mobile-inline-link">iOS</a>
lockwise-title = Nie wieder ein Passwort vergessen
passwords-title-logged-in = Passwörter verwalten
passwords-header-content = { -brand-product-name } speichert Ihre Passwörter sicher in Ihrem Browser.
lockwise-header-content-logged-in = Passwörter sicher speichern und auf allen Geräten synchronisieren.
protection-report-passwords-save-passwords-button = Passwörter speichern
    .title = Passwörter speichern
protection-report-passwords-manage-passwords-button = Passwörter verwalten
    .title = Passwörter verwalten
lockwise-scanned-text-breached-logins =
    { $count ->
        [one] 1 Passwort wurde möglicherweise durch ein Datenleck offengelegt.
       *[other] { $count } Passwörter wurden möglicherweise durch ein Datenleck offengelegt.
    }
lockwise-scanned-text-no-breached-logins =
    { $count ->
        [one] 1 Passwort sicher gespeichert.
       *[other] Ihre Passwörter werden sicher gespeichert.
    }
lockwise-how-it-works-link = So funktioniert es
monitor-title = Nach Datenlecks Ausschau halten
monitor-link = So funktioniert es
monitor-header-content-no-account = Prüfen Sie mit { -monitor-brand-name }, ob Sie von einem bekannten Datenleck betroffen sind, und erhalten Sie Warnungen bei neuen Datenlecks.
monitor-header-content-signed-in = { -monitor-brand-name } warnt Sie, wenn Ihre Daten in einem bekannten Datenleck auftauchen.
monitor-sign-up-link = Warnungen zu Datenlecks abonnieren
    .title = Warnungen zu Datenlecks bei { -monitor-brand-name } abonnieren
auto-scan = Heute automatisch geprüft
monitor-emails-tooltip =
    .title = Überwachte E-Mail-Adressen auf { -monitor-brand-short-name } anzeigen
monitor-breaches-tooltip =
    .title = Bekannte Datenlecks auf { -monitor-brand-short-name } anzeigen
monitor-passwords-tooltip =
    .title = Offengelegte Passwörter auf { -monitor-brand-short-name } anzeigen
info-monitored-emails =
    { $count ->
        [one] E-Mail-Adresse wird überwacht
       *[other] E-Mail-Adressen werden überwacht
    }
info-known-breaches-found =
    { $count ->
        [one] bekanntes Datenleck hat Ihre Daten offengelegt
       *[other] bekannte Datenlecks haben Ihre Daten offengelegt
    }
info-known-breaches-resolved =
    { $count ->
        [one] bekanntes Datenleck als behoben markiert
       *[other] bekannte Datenlecks als behoben markiert
    }
info-exposed-passwords-found =
    { $count ->
        [one] Passwort in allen Datenlecks offengelegt
       *[other] Passwörter in allen Datenlecks offengelegt
    }
info-exposed-passwords-resolved =
    { $count ->
        [one] Passwort in nicht behobenen Datenlecks offengelegt
       *[other] Passwörter in nicht behobenen Datenlecks offengelegt
    }
monitor-no-breaches-title = Gute Nachrichten
monitor-no-breaches-description = Für Sie sind keine Datenlecks bekannt. Falls sich das ändert, informieren wir Sie.
monitor-view-report-link = Bericht anzeigen
    .title = Datenlecks auf { -monitor-brand-short-name } beheben
monitor-breaches-unresolved-title = Datenlecks beheben
monitor-breaches-unresolved-description = Nachdem Sie die Details geprüft und Maßnahmen zum Schutz Ihrer Daten ergriffen haben, können Sie Datenlecks als behoben markieren.
monitor-manage-breaches-link = Datenlecks verwalten
    .title = Datenlecks auf { -monitor-brand-short-name } verwalten
monitor-breaches-resolved-title = Sie haben alle bekannten Datenlecks behoben.
monitor-breaches-resolved-description = Falls Ihre E-Mail-Adresse in neuen Datenlecks auftaucht, informieren wir Sie.
monitor-partial-breaches-title =
    { $numBreaches ->
       *[other] { $numBreachesResolved } von { $numBreaches } Datenlecks als behoben markiert
    }
monitor-partial-breaches-percentage = { $percentageResolved } % abgeschlossen
monitor-partial-breaches-motivation-title-start = Ein guter Anfang
monitor-partial-breaches-motivation-title-middle = Weiter so
monitor-partial-breaches-motivation-title-end = Fast fertig. Weiter so.
monitor-partial-breaches-motivation-description = Beheben Sie die übrigen Datenlecks auf { -monitor-brand-short-name }.
monitor-resolve-breaches-link = Datenlecks beheben
    .title = Datenlecks auf { -monitor-brand-short-name } beheben
bar-tooltip-social =
    .title = Tracker sozialer Netzwerke
    .aria-label =
        { $count ->
            [one] { $count } Tracker sozialer Netzwerke ({ $percentage } %)
           *[other] { $count } Tracker sozialer Netzwerke ({ $percentage } %)
        }
bar-tooltip-cookie =
    .title = Seitenübergreifende Tracking-Cookies
    .aria-label =
        { $count ->
            [one] { $count } seitenübergreifender Tracking-Cookie ({ $percentage } %)
           *[other] { $count } seitenübergreifende Tracking-Cookies ({ $percentage } %)
        }
bar-tooltip-tracker =
    .title = Inhalte zur Aktivitätenverfolgung
    .aria-label =
        { $count ->
            [one] { $count } Inhalt zur Aktivitätenverfolgung ({ $percentage } %)
           *[other] { $count } Inhalte zur Aktivitätenverfolgung ({ $percentage } %)
        }
bar-tooltip-fingerprinter =
    .title = Identifizierer (Fingerprinter)
    .aria-label =
        { $count ->
            [one] { $count } Identifizierer ({ $percentage } %)
           *[other] { $count } Identifizierer ({ $percentage } %)
        }
bar-tooltip-cryptominer =
    .title = Heimliche Digitalwährungsberechner (Krypto-Miner)
    .aria-label =
        { $count ->
            [one] { $count } Krypto-Miner ({ $percentage } %)
           *[other] { $count } Krypto-Miner ({ $percentage } %)
        }
privacy-metrics-title = Datenschutzmaßnahmen
privacy-metrics-blocked-this-week =
    { $count ->
        [one] { $count } diese Woche blockiert
       *[other] { $count } diese Woche blockiert
    }
privacy-metrics-trackers =
    { $count ->
        [one] { $count } Tracker
       *[other] { $count } Tracker
    }
privacy-metrics-fingerprinters =
    { $count ->
        [one] { $count } Identifizierer
       *[other] { $count } Identifizierer
    }
privacy-metrics-cookies =
    { $count ->
        [one] { $count } Tracking-Cookie
       *[other] { $count } Tracking-Cookies
    }
privacy-metrics-social =
    { $count ->
        [one] { $count } Tracker sozialer Netzwerke
       *[other] { $count } Tracker sozialer Netzwerke
    }
privacy-metrics-empty = Diese Woche wurden keine Tracker blockiert. { -brand-short-name } schützt Sie beim Surfen vor den folgenden Bedrohungen.
privacy-metrics-loading = Schutzstatistik wird geladen…
privacy-metrics-error = Schutzstatistik konnte nicht geladen werden.
privacy-metrics-private-window = { -brand-short-name } blockiert Tracker auch in Inkognito-Fenstern, zeichnet aber nicht auf, was blockiert wurde.
protections-vpn-title = Datenschutz über den Browser hinaus
protections-vpn-header-content = Schützen Sie Ihr gesamtes Gerät mit { -mozilla-vpn-brand-name }. Ein Fingertipp verschlüsselt den gesamten Datenverkehr und verbirgt Ihren Standort.
protections-get-vpn-link = { -mozilla-vpn-brand-name } holen
protections-vpn-title-subscribed = VPN: Abonniert
protections-vpn-header-content-subscribed =
    { $count ->
       *[other] { -mozilla-vpn-brand-name } verschlüsselt Ihren gesamten Datenverkehr und verbirgt Ihren Standort – auf bis zu { $count } Geräten. Nutzen Sie Ihr Abonnement voll aus und laden Sie die App aus dem <a data-l10n-name="playstore-link">Google Play Store</a> oder dem <a data-l10n-name="appstore-link">Apple App Store</a>.
    }
protections-vpn-banner-header = Schutz, der über den Browser hinausgeht
protections-vpn-banner-content = Testen Sie { -mozilla-vpn-brand-name } ohne Risiko und erfahren Sie, warum TechRadar sagt: „Geschwindigkeit, Einfachheit und der niedrige Monatspreis machen es einen Blick wert.“
protections-vpn-banner-link = { -mozilla-vpn-brand-name } holen

### en-US

## The title attribute is used to display the type of protection.
## The aria-label is spoken by screen readers to make the visual graph accessible to blind users.
##
## Variables:
##   $count (Number) - Number of specific trackers
##   $percentage (Number) - Percentage this type of tracker contributes to the whole graph

## VPN promo card and banner
