# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

graph-week-summary =
    { $count ->
        [one] { -brand-short-name } zablokował { $count } element śledzący w ostatnim tygodniu
        [few] { -brand-short-name } zablokował { $count } elementy śledzące w ostatnim tygodniu
        [many] { -brand-short-name } zablokował { $count } elementów śledzących w ostatnim tygodniu
       *[other] { -brand-short-name } zablokował { $count } elementu śledzącego w ostatnim tygodniu
    }
graph-total-tracker-summary =
    { $count ->
        [one] <b>{ $count }</b> element śledzący zablokowany od { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
        [few] <b>{ $count }</b> elementy śledzące zablokowane od { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
        [many] <b>{ $count }</b> elementów śledzących zablokowanych od { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
       *[other] <b>{ $count }</b> elementu śledzącego zablokowanego od { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
    }
graph-private-window = { -brand-short-name } nadal blokuje elementy śledzące w oknach prywatnych, ale nie zapisuje, co zostało zablokowane.
graph-week-summary-private-window = Elementy śledzące zablokowane w tym tygodniu przez program { -brand-short-name }
protection-report-webpage-title = Panel ochrony
protection-report-page-content-title = Panel ochrony
protection-report-page-summary = { -brand-short-name } może w tle chronić prywatność podczas przeglądania. Oto spersonalizowane podsumowanie tej ochrony wraz z narzędziami do kontroli bezpieczeństwa w sieci.
protection-report-page-summary-default = { -brand-short-name } w tle chroni prywatność podczas przeglądania. Oto spersonalizowane podsumowanie tej ochrony wraz z narzędziami do kontroli bezpieczeństwa w sieci.
protection-report-settings-link = Zarządzaj ustawieniami prywatności i bezpieczeństwa
etp-card-title-always = Wzmocniona ochrona przed śledzeniem: zawsze włączona
etp-card-title-custom-not-blocking = Wzmocniona ochrona przed śledzeniem: WYŁĄCZONA
etp-card-content-description = { -brand-short-name } automatycznie powstrzymuje firmy przed ukrytym śledzeniem w sieci.
protection-report-etp-card-content-custom-not-blocking = Wszystkie zabezpieczenia są teraz wyłączone. Wybierz, które elementy śledzące blokować, w ustawieniach ochrony programu { -brand-short-name }.
protection-report-manage-protections = Zarządzaj ustawieniami
graph-today = Dzisiaj
graph-legend-description = Wykres przedstawiający łączną liczbę elementów śledzących każdego typu zablokowanych w tym tygodniu.
social-tab-title = Elementy śledzące serwisów społecznościowych
social-tab-contant = Serwisy społecznościowe umieszczają na innych witrynach elementy śledzące, aby obserwować, co robisz i oglądasz w sieci. Dzięki temu dowiadują się o Tobie więcej niż to, co udostępniasz na profilach. <a data-l10n-name="learn-more-link">Więcej informacji</a>
cookie-tab-title = Ciasteczka śledzące między witrynami
cookie-tab-content = Te ciasteczka podążają za Tobą z witryny na witrynę i zbierają dane o Twojej aktywności w sieci. Ustawiają je podmioty trzecie, np. reklamodawcy i firmy analityczne. Ich blokowanie zmniejsza liczbę reklam, które za Tobą podążają. <a data-l10n-name="learn-more-link">Więcej informacji</a>
tracker-tab-title = Treści śledzące
tracker-tab-description = Witryny mogą wczytywać zewnętrzne reklamy, filmy i inne treści z kodem śledzącym. Ich blokowanie może przyspieszyć wczytywanie, ale niektóre przyciski, formularze i pola logowania mogą nie działać. <a data-l10n-name="learn-more-link">Więcej informacji</a>
fingerprinter-tab-title = Elementy zbierające cyfrowy odcisk
fingerprinter-tab-content = Elementy te zbierają ustawienia przeglądarki i komputera, aby utworzyć Twój profil. Za pomocą takiego cyfrowego odcisku mogą śledzić Cię na różnych witrynach. <a data-l10n-name="learn-more-link">Więcej informacji</a>
cryptominer-tab-title = Kryptowaluciarki
cryptominer-tab-content = Kryptowaluciarki wykorzystują moc obliczeniową systemu do wydobywania cyfrowych pieniędzy. Takie skrypty rozładowują baterię, spowalniają komputer i mogą zwiększać rachunki za prąd. <a data-l10n-name="learn-more-link">Więcej informacji</a>
protections-close-button2 =
    .aria-label = Zamknij
    .title = Zamknij
mobile-app-title = Blokuj śledzące reklamy na większej liczbie urządzeń
mobile-app-card-content = Używaj mobilnej przeglądarki z wbudowaną ochroną przed śledzeniem reklamowym.
mobile-app-links = Przeglądarka { -brand-product-name } na <a data-l10n-name="android-mobile-inline-link">Androida</a> i <a data-l10n-name="ios-mobile-inline-link">iOS</a>
lockwise-title = Nigdy więcej nie zapomnij hasła
passwords-title-logged-in = Zarządzaj hasłami
passwords-header-content = { -brand-product-name } bezpiecznie przechowuje hasła w przeglądarce.
lockwise-header-content-logged-in = Bezpiecznie przechowuj i synchronizuj hasła na wszystkich urządzeniach.
protection-report-passwords-save-passwords-button = Zachowaj hasła
    .title = Zachowaj hasła
protection-report-passwords-manage-passwords-button = Zarządzaj hasłami
    .title = Zarządzaj hasłami
lockwise-scanned-text-breached-logins =
    { $count ->
        [one] 1 hasło mogło wyciec.
        [few] { $count } hasła mogły wyciec.
        [many] { $count } haseł mogło wyciec.
       *[other] { $count } hasła mogło wyciec.
    }
lockwise-scanned-text-no-breached-logins =
    { $count ->
        [one] 1 hasło jest bezpiecznie przechowywane.
       *[other] Twoje hasła są bezpiecznie przechowywane.
    }
lockwise-how-it-works-link = Jak to działa
monitor-title = Uważaj na wycieki danych
monitor-link = Jak to działa
monitor-header-content-no-account = Sprawdź w { -monitor-brand-name }, czy Twoje dane znalazły się w znanym wycieku, i otrzymuj powiadomienia o nowych.
monitor-header-content-signed-in = { -monitor-brand-name } ostrzega, gdy Twoje dane pojawią się w znanym wycieku.
monitor-sign-up-link = Subskrybuj powiadomienia o wyciekach
    .title = Subskrybuj powiadomienia o wyciekach w { -monitor-brand-name }
auto-scan = Dzisiaj sprawdzono automatycznie
monitor-emails-tooltip =
    .title = Wyświetl monitorowane adresy e-mail w { -monitor-brand-short-name }
monitor-breaches-tooltip =
    .title = Wyświetl znane wycieki danych w { -monitor-brand-short-name }
monitor-passwords-tooltip =
    .title = Wyświetl ujawnione hasła w { -monitor-brand-short-name }
info-monitored-emails =
    { $count ->
        [one] Monitorowany adres e-mail
        [few] Monitorowane adresy e-mail
        [many] Monitorowanych adresów e-mail
       *[other] Monitorowanego adresu e-mail
    }
info-known-breaches-found =
    { $count ->
        [one] Znany wyciek ujawnił Twoje dane
        [few] Znane wycieki ujawniły Twoje dane
        [many] Znanych wycieków ujawniło Twoje dane
       *[other] Znanego wycieku ujawniło Twoje dane
    }
info-known-breaches-resolved =
    { $count ->
        [one] Znany wyciek oznaczony jako rozwiązany
        [few] Znane wycieki oznaczone jako rozwiązane
        [many] Znanych wycieków oznaczonych jako rozwiązane
       *[other] Znanego wycieku oznaczonego jako rozwiązany
    }
info-exposed-passwords-found =
    { $count ->
        [one] Hasło ujawnione we wszystkich wyciekach
        [few] Hasła ujawnione we wszystkich wyciekach
        [many] Haseł ujawnionych we wszystkich wyciekach
       *[other] Hasła ujawnionego we wszystkich wyciekach
    }
info-exposed-passwords-resolved =
    { $count ->
        [one] Hasło ujawnione w nierozwiązanych wyciekach
        [few] Hasła ujawnione w nierozwiązanych wyciekach
        [many] Haseł ujawnionych w nierozwiązanych wyciekach
       *[other] Hasła ujawnionego w nierozwiązanych wyciekach
    }
monitor-no-breaches-title = Dobra wiadomość
monitor-no-breaches-description = Nie ma znanych wycieków Twoich danych. Jeśli to się zmieni, damy znać.
monitor-view-report-link = Wyświetl raport
    .title = Rozwiąż wycieki w { -monitor-brand-short-name }
monitor-breaches-unresolved-title = Rozwiąż wycieki
monitor-breaches-unresolved-description = Po przejrzeniu informacji o wycieku i zabezpieczeniu danych można oznaczyć go jako rozwiązany.
monitor-manage-breaches-link = Zarządzaj wyciekami
    .title = Zarządzaj wyciekami w { -monitor-brand-short-name }
monitor-breaches-resolved-title = Wszystkie znane wycieki zostały rozwiązane.
monitor-breaches-resolved-description = Jeśli Twój adres e-mail pojawi się w nowym wycieku, damy znać.
monitor-partial-breaches-title =
    { $numBreaches ->
       *[other] Wycieki oznaczone jako rozwiązane: { $numBreachesResolved } z { $numBreaches }
    }
monitor-partial-breaches-percentage = Ukończono { $percentageResolved }%
monitor-partial-breaches-motivation-title-start = Świetny początek
monitor-partial-breaches-motivation-title-middle = Tak trzymaj
monitor-partial-breaches-motivation-title-end = Prawie gotowe. Tak trzymaj.
monitor-partial-breaches-motivation-description = Rozwiąż pozostałe wycieki w { -monitor-brand-short-name }.
monitor-resolve-breaches-link = Rozwiąż wycieki
    .title = Rozwiąż wycieki w { -monitor-brand-short-name }
bar-tooltip-social =
    .title = Elementy śledzące serwisów społecznościowych
    .aria-label =
        { $count ->
            [one] { $count } element śledzący serwisów społecznościowych ({ $percentage }%)
            [few] { $count } elementy śledzące serwisów społecznościowych ({ $percentage }%)
            [many] { $count } elementów śledzących serwisów społecznościowych ({ $percentage }%)
           *[other] { $count } elementu śledzącego serwisów społecznościowych ({ $percentage }%)
        }
bar-tooltip-cookie =
    .title = Ciasteczka śledzące między witrynami
    .aria-label =
        { $count ->
            [one] { $count } ciasteczko śledzące między witrynami ({ $percentage }%)
            [few] { $count } ciasteczka śledzące między witrynami ({ $percentage }%)
            [many] { $count } ciasteczek śledzących między witrynami ({ $percentage }%)
           *[other] { $count } ciasteczka śledzącego między witrynami ({ $percentage }%)
        }
bar-tooltip-tracker =
    .title = Treści śledzące
    .aria-label =
        { $count ->
            [one] { $count } treść śledząca ({ $percentage }%)
            [few] { $count } treści śledzące ({ $percentage }%)
            [many] { $count } treści śledzących ({ $percentage }%)
           *[other] { $count } treści śledzącej ({ $percentage }%)
        }
bar-tooltip-fingerprinter =
    .title = Elementy zbierające cyfrowy odcisk
    .aria-label =
        { $count ->
            [one] { $count } element zbierający cyfrowy odcisk ({ $percentage }%)
            [few] { $count } elementy zbierające cyfrowy odcisk ({ $percentage }%)
            [many] { $count } elementów zbierających cyfrowy odcisk ({ $percentage }%)
           *[other] { $count } elementu zbierającego cyfrowy odcisk ({ $percentage }%)
        }
bar-tooltip-cryptominer =
    .title = Kryptowaluciarki
    .aria-label =
        { $count ->
            [one] { $count } kryptowaluciarka ({ $percentage }%)
            [few] { $count } kryptowaluciarki ({ $percentage }%)
            [many] { $count } kryptowaluciarek ({ $percentage }%)
           *[other] { $count } kryptowaluciarki ({ $percentage }%)
        }
privacy-metrics-title = Ochrona prywatności
privacy-metrics-blocked-this-week =
    { $count ->
        [one] { $count } zablokowany w tym tygodniu
        [few] { $count } zablokowane w tym tygodniu
        [many] { $count } zablokowanych w tym tygodniu
       *[other] { $count } zablokowanego w tym tygodniu
    }
privacy-metrics-trackers =
    { $count ->
        [one] { $count } element śledzący
        [few] { $count } elementy śledzące
        [many] { $count } elementów śledzących
       *[other] { $count } elementu śledzącego
    }
privacy-metrics-fingerprinters =
    { $count ->
        [one] { $count } element zbierający cyfrowy odcisk
        [few] { $count } elementy zbierające cyfrowy odcisk
        [many] { $count } elementów zbierających cyfrowy odcisk
       *[other] { $count } elementu zbierającego cyfrowy odcisk
    }
privacy-metrics-cookies =
    { $count ->
        [one] { $count } ciasteczko śledzące
        [few] { $count } ciasteczka śledzące
        [many] { $count } ciasteczek śledzących
       *[other] { $count } ciasteczka śledzącego
    }
privacy-metrics-social =
    { $count ->
        [one] { $count } element społecznościowy
        [few] { $count } elementy społecznościowe
        [many] { $count } elementów społecznościowych
       *[other] { $count } elementu społecznościowego
    }
privacy-metrics-empty = W tym tygodniu nie zablokowano elementów śledzących. { -brand-short-name } chroni podczas przeglądania przed następującymi zagrożeniami.
privacy-metrics-loading = Wczytywanie statystyk ochrony…
privacy-metrics-error = Nie można wczytać statystyk ochrony.
privacy-metrics-private-window = { -brand-short-name } nadal blokuje elementy śledzące w oknach prywatnych, ale nie zapisuje, co zostało zablokowane.
protections-vpn-title = Chroń prywatność także poza przeglądarką
protections-vpn-header-content = Chroń całe urządzenie za pomocą { -mozilla-vpn-brand-name }. Jedno dotknięcie szyfruje cały ruch i ukrywa położenie.
protections-get-vpn-link = Pobierz { -mozilla-vpn-brand-name }
protections-vpn-title-subscribed = VPN: subskrypcja aktywna
protections-vpn-header-content-subscribed =
    { $count ->
       *[other] { -mozilla-vpn-brand-name } szyfruje cały ruch i ukrywa położenie na maksymalnie { $count } urządzeniach. W pełni wykorzystaj subskrypcję i dodaj aplikację ze sklepu <a data-l10n-name="playstore-link">Google Play Store</a> lub <a data-l10n-name="appstore-link">Apple App Store</a>.
    }
protections-vpn-banner-header = Ochrona wykraczająca poza przeglądarkę
protections-vpn-banner-content = Wypróbuj { -mozilla-vpn-brand-name } bez ryzyka i przekonaj się, dlaczego TechRadar pisze, że „szybkość, prostota i niska miesięczna cena sprawiają, że warto się przyjrzeć”.
protections-vpn-banner-link = Pobierz { -mozilla-vpn-brand-name }

### en-US

## The title attribute is used to display the type of protection.
## The aria-label is spoken by screen readers to make the visual graph accessible to blind users.
##
## Variables:
##   $count (Number) - Number of specific trackers
##   $percentage (Number) - Percentage this type of tracker contributes to the whole graph

## VPN promo card and banner
