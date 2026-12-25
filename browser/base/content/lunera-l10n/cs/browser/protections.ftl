# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

graph-week-summary =
    { $count ->
        [one] { -brand-short-name } za poslední týden zablokoval { $count } sledovací prvek
        [few] { -brand-short-name } za poslední týden zablokoval { $count } sledovací prvky
        [many] { -brand-short-name } za poslední týden zablokoval { $count } sledovacího prvku
       *[other] { -brand-short-name } za poslední týden zablokoval { $count } sledovacích prvků
    }
graph-total-tracker-summary =
    { $count ->
        [one] <b>{ $count }</b> zablokovaný sledovací prvek od { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
        [few] <b>{ $count }</b> zablokované sledovací prvky od { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
        [many] <b>{ $count }</b> zablokovaného sledovacího prvku od { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
       *[other] <b>{ $count }</b> zablokovaných sledovacích prvků od { DATETIME($earliestDate, day: "numeric", month: "long", year: "numeric") }
    }
graph-private-window = { -brand-short-name } v anonymních oknech sledovací prvky dál blokuje, ale nevede záznam o tom, co zablokoval.
graph-week-summary-private-window = Sledovací prvky, které { -brand-short-name } tento týden zablokoval
protection-report-webpage-title = Přehled ochrany
protection-report-page-content-title = Přehled ochrany
protection-report-page-summary = { -brand-short-name } dokáže během prohlížení na pozadí chránit vaše soukromí. Toto je váš osobní přehled této ochrany včetně nástrojů, se kterými získáte kontrolu nad svým zabezpečením online.
protection-report-page-summary-default = { -brand-short-name } během prohlížení na pozadí chrání vaše soukromí. Toto je váš osobní přehled této ochrany včetně nástrojů, se kterými získáte kontrolu nad svým zabezpečením online.
protection-report-settings-link = Spravovat nastavení soukromí a zabezpečení
etp-card-title-always = Rozšířená ochrana proti sledování: vždy zapnuta
etp-card-title-custom-not-blocking = Rozšířená ochrana proti sledování: VYPNUTA
etp-card-content-description = { -brand-short-name } automaticky brání firmám, aby vás na webu tajně sledovaly.
protection-report-etp-card-content-custom-not-blocking = Veškerá ochrana je teď vypnutá. V nastavení ochrany aplikace { -brand-short-name } vyberte, které sledovací prvky blokovat.
protection-report-manage-protections = Spravovat nastavení
graph-today = Dnes
graph-legend-description = Graf s celkovým počtem jednotlivých druhů sledovacích prvků zablokovaných tento týden.
social-tab-title = Sledovací prvky sociálních sítí
social-tab-contant = Sociální sítě umisťují na jiné webové stránky sledovací prvky, aby viděly, co na internetu děláte a sledujete. Provozovatelé sociálních sítí se tak o vás dozvědí víc, než co sami sdílíte na svých profilech. <a data-l10n-name="learn-more-link">Zjistit více</a>
cookie-tab-title = Sledovací cookies napříč stránkami
cookie-tab-content = Tyto cookies vás sledují ze stránky na stránku a sbírají údaje o tom, co na internetu děláte. Nastavují je třetí strany, například inzerenti a analytické firmy. Blokováním sledovacích cookies omezíte počet reklam, které vás pronásledují. <a data-l10n-name="learn-more-link">Zjistit více</a>
tracker-tab-title = Sledující obsah
tracker-tab-description = Webové stránky mohou načítat externí reklamy, videa a další obsah se sledovacím kódem. Blokování sledujícího obsahu může zrychlit načítání stránek, některá tlačítka, formuláře a přihlašovací pole ale nemusí fungovat. <a data-l10n-name="learn-more-link">Zjistit více</a>
fingerprinter-tab-title = Vytváření otisku prohlížeče
fingerprinter-tab-content = Tyto skripty sbírají nastavení vašeho prohlížeče a počítače a vytvářejí z nich váš profil. Pomocí tohoto digitálního otisku vás mohou sledovat napříč webovými stránkami. <a data-l10n-name="learn-more-link">Zjistit více</a>
cryptominer-tab-title = Těžaři kryptoměn
cryptominer-tab-content = Těžaři kryptoměn využívají výkon vašeho systému k těžbě digitálních peněz. Těžební skripty vybíjejí baterii, zpomalují počítač a mohou zvýšit účet za elektřinu. <a data-l10n-name="learn-more-link">Zjistit více</a>
protections-close-button2 =
    .aria-label = Zavřít
    .title = Zavřít
mobile-app-title = Blokujte reklamní sledovací prvky na více zařízeních
mobile-app-card-content = Používejte mobilní prohlížeč s vestavěnou ochranou proti sledování reklamou.
mobile-app-links = Prohlížeč { -brand-product-name } pro <a data-l10n-name="android-mobile-inline-link">Android</a> a <a data-l10n-name="ios-mobile-inline-link">iOS</a>
lockwise-title = Už nikdy nezapomeňte heslo
passwords-title-logged-in = Spravujte svá hesla
passwords-header-content = { -brand-product-name } bezpečně ukládá vaše hesla v prohlížeči.
lockwise-header-content-logged-in = Bezpečně ukládejte hesla a synchronizujte je na všechna svá zařízení.
protection-report-passwords-save-passwords-button = Ukládat hesla
    .title = Ukládat hesla
protection-report-passwords-manage-passwords-button = Spravovat hesla
    .title = Spravovat hesla
lockwise-scanned-text-breached-logins =
    { $count ->
        [one] 1 heslo mohlo být součástí úniku dat.
        [few] { $count } hesla mohla být součástí úniku dat.
        [many] { $count } hesla mohlo být součástí úniku dat.
       *[other] { $count } hesel mohlo být součástí úniku dat.
    }
lockwise-scanned-text-no-breached-logins =
    { $count ->
        [one] 1 heslo je bezpečně uloženo.
       *[other] Vaše hesla jsou bezpečně uložena.
    }
lockwise-how-it-works-link = Jak to funguje
monitor-title = Mějte přehled o únicích dat
monitor-link = Jak to funguje
monitor-header-content-no-account = Zkontrolujte pomocí služby { -monitor-brand-name }, jestli jste nebyli součástí známého úniku dat, a získávejte upozornění na nové úniky.
monitor-header-content-signed-in = { -monitor-brand-name } vás upozorní, pokud se vaše údaje objeví ve známém úniku dat.
monitor-sign-up-link = Zaregistrovat se k upozorněním na úniky
    .title = Zaregistrovat se k upozorněním na úniky ve službě { -monitor-brand-name }
auto-scan = Dnes automaticky zkontrolováno
monitor-emails-tooltip =
    .title = Zobrazit sledované e-mailové adresy ve službě { -monitor-brand-short-name }
monitor-breaches-tooltip =
    .title = Zobrazit známé úniky dat ve službě { -monitor-brand-short-name }
monitor-passwords-tooltip =
    .title = Zobrazit uniklá hesla ve službě { -monitor-brand-short-name }
info-monitored-emails =
    { $count ->
        [one] Sledovaná e-mailová adresa
        [few] Sledované e-mailové adresy
        [many] Sledované e-mailové adresy
       *[other] Sledovaných e-mailových adres
    }
info-known-breaches-found =
    { $count ->
        [one] Známý únik dat, který odhalil vaše údaje
        [few] Známé úniky dat, které odhalily vaše údaje
        [many] Známého úniku dat, který odhalil vaše údaje
       *[other] Známých úniků dat, které odhalily vaše údaje
    }
info-known-breaches-resolved =
    { $count ->
        [one] Známý únik dat označený jako vyřešený
        [few] Známé úniky dat označené jako vyřešené
        [many] Známého úniku dat označeného jako vyřešený
       *[other] Známých úniků dat označených jako vyřešené
    }
info-exposed-passwords-found =
    { $count ->
        [one] Heslo odhalené ve všech únicích
        [few] Hesla odhalená ve všech únicích
        [many] Hesla odhaleného ve všech únicích
       *[other] Hesel odhalených ve všech únicích
    }
info-exposed-passwords-resolved =
    { $count ->
        [one] Heslo odhalené v nevyřešených únicích
        [few] Hesla odhalená v nevyřešených únicích
        [many] Hesla odhaleného v nevyřešených únicích
       *[other] Hesel odhalených v nevyřešených únicích
    }
monitor-no-breaches-title = Dobrá zpráva
monitor-no-breaches-description = Nemáte žádné známé úniky. Pokud se to změní, dáme vám vědět.
monitor-view-report-link = Zobrazit zprávu
    .title = Vyřešit úniky ve službě { -monitor-brand-short-name }
monitor-breaches-unresolved-title = Vyřešte své úniky
monitor-breaches-unresolved-description = Až si projdete podrobnosti o úniku a podniknete kroky k ochraně svých údajů, můžete úniky označit jako vyřešené.
monitor-manage-breaches-link = Spravovat úniky
    .title = Spravovat úniky ve službě { -monitor-brand-short-name }
monitor-breaches-resolved-title = Všechny známé úniky máte vyřešené.
monitor-breaches-resolved-description = Pokud se váš e-mail objeví v nějakém novém úniku, dáme vám vědět.
monitor-partial-breaches-title =
    { $numBreaches ->
       *[other] Vyřešené úniky: { $numBreachesResolved } z { $numBreaches }
    }
monitor-partial-breaches-percentage = Dokončeno { $percentageResolved } %
monitor-partial-breaches-motivation-title-start = Skvělý začátek
monitor-partial-breaches-motivation-title-middle = Jen tak dál
monitor-partial-breaches-motivation-title-end = Už skoro hotovo. Jen tak dál.
monitor-partial-breaches-motivation-description = Vyřešte zbývající úniky ve službě { -monitor-brand-short-name }.
monitor-resolve-breaches-link = Vyřešit úniky
    .title = Vyřešit úniky ve službě { -monitor-brand-short-name }
bar-tooltip-social =
    .title = Sledovací prvky sociálních sítí
    .aria-label =
        { $count ->
            [one] { $count } sledovací prvek sociálních sítí ({ $percentage } %)
            [few] { $count } sledovací prvky sociálních sítí ({ $percentage } %)
            [many] { $count } sledovacího prvku sociálních sítí ({ $percentage } %)
           *[other] { $count } sledovacích prvků sociálních sítí ({ $percentage } %)
        }
bar-tooltip-cookie =
    .title = Sledovací cookies napříč stránkami
    .aria-label =
        { $count ->
            [one] { $count } sledovací cookie napříč stránkami ({ $percentage } %)
            [few] { $count } sledovací cookies napříč stránkami ({ $percentage } %)
            [many] { $count } sledovací cookie napříč stránkami ({ $percentage } %)
           *[other] { $count } sledovacích cookies napříč stránkami ({ $percentage } %)
        }
bar-tooltip-tracker =
    .title = Sledující obsah
    .aria-label =
        { $count ->
            [one] { $count } sledující obsah ({ $percentage } %)
            [few] { $count } sledující obsahy ({ $percentage } %)
            [many] { $count } sledujícího obsahu ({ $percentage } %)
           *[other] { $count } sledujících obsahů ({ $percentage } %)
        }
bar-tooltip-fingerprinter =
    .title = Vytváření otisku prohlížeče
    .aria-label =
        { $count ->
            [one] { $count } skript vytvářející otisk prohlížeče ({ $percentage } %)
            [few] { $count } skripty vytvářející otisk prohlížeče ({ $percentage } %)
            [many] { $count } skriptu vytvářejícího otisk prohlížeče ({ $percentage } %)
           *[other] { $count } skriptů vytvářejících otisk prohlížeče ({ $percentage } %)
        }
bar-tooltip-cryptominer =
    .title = Těžaři kryptoměn
    .aria-label =
        { $count ->
            [one] { $count } těžař kryptoměn ({ $percentage } %)
            [few] { $count } těžaři kryptoměn ({ $percentage } %)
            [many] { $count } těžaře kryptoměn ({ $percentage } %)
           *[other] { $count } těžařů kryptoměn ({ $percentage } %)
        }
privacy-metrics-title = Ochrana soukromí
privacy-metrics-blocked-this-week =
    { $count ->
        [one] { $count } zablokovaný tento týden
        [few] { $count } zablokované tento týden
        [many] { $count } zablokovaného tento týden
       *[other] { $count } zablokovaných tento týden
    }
privacy-metrics-trackers =
    { $count ->
        [one] { $count } sledovací prvek
        [few] { $count } sledovací prvky
        [many] { $count } sledovacího prvku
       *[other] { $count } sledovacích prvků
    }
privacy-metrics-fingerprinters =
    { $count ->
        [one] { $count } skript vytvářející otisk
        [few] { $count } skripty vytvářející otisk
        [many] { $count } skriptu vytvářejícího otisk
       *[other] { $count } skriptů vytvářejících otisk
    }
privacy-metrics-cookies =
    { $count ->
        [one] { $count } sledovací cookie
        [few] { $count } sledovací cookies
        [many] { $count } sledovací cookie
       *[other] { $count } sledovacích cookies
    }
privacy-metrics-social =
    { $count ->
        [one] { $count } prvek sociálních sítí
        [few] { $count } prvky sociálních sítí
        [many] { $count } prvku sociálních sítí
       *[other] { $count } prvků sociálních sítí
    }
privacy-metrics-empty = Tento týden nebyly zablokovány žádné sledovací prvky. { -brand-short-name } vás při prohlížení chrání před těmito hrozbami.
privacy-metrics-loading = Načítání statistik ochrany…
privacy-metrics-error = Statistiky ochrany se nepodařilo načíst.
privacy-metrics-private-window = { -brand-short-name } v anonymních oknech sledovací prvky dál blokuje, ale nevede záznam o tom, co zablokoval.
protections-vpn-title = Ochrana soukromí i mimo prohlížeč
protections-vpn-header-content = Chraňte celé zařízení pomocí služby { -mozilla-vpn-brand-name }. Jedním klepnutím zašifrujete veškerý provoz a skryjete svou polohu.
protections-get-vpn-link = Získat { -mozilla-vpn-brand-name }
protections-vpn-title-subscribed = VPN: předplaceno
protections-vpn-header-content-subscribed =
    { $count ->
       *[other] Služba { -mozilla-vpn-brand-name } šifruje veškerý váš provoz a skrývá vaši polohu – až na { $count } zařízeních. Využijte předplatné naplno a přidejte si ji z obchodu <a data-l10n-name="playstore-link">Google Play</a> nebo <a data-l10n-name="appstore-link">Apple App Store</a>.
    }
protections-vpn-banner-header = Ochrana, která sahá i za prohlížeč
protections-vpn-banner-content = Vyzkoušejte { -mozilla-vpn-brand-name } bez rizika a zjistěte, proč TechRadar říká: „Díky rychlosti, jednoduchosti a nízké měsíční ceně stojí za pozornost.“
protections-vpn-banner-link = Získat { -mozilla-vpn-brand-name }

### en-US

## The title attribute is used to display the type of protection.
## The aria-label is spoken by screen readers to make the visual graph accessible to blind users.
##
## Variables:
##   $count (Number) - Number of specific trackers
##   $percentage (Number) - Percentage this type of tracker contributes to the whole graph

## VPN promo card and banner
