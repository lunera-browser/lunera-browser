# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

browser-main-private-window-title =
    { PLATFORM() ->
        [macos] { -brand-full-name } — Anonymní režim
       *[other] { -brand-full-name } – anonymní režim
    }
browser-main-private-suffix-for-content = Anonymní režim
private-browsing-shortcut-text-2 = Anonymní režim { -brand-shortcut-name }
urlbar-identity-button =
    .aria-label = Zobrazit informace o serveru
urlbar-services-notification-anchor =
    .tooltiptext = Otevřít panel se zprávou o instalaci
urlbar-web-notification-anchor =
    .tooltiptext = Změnit, zda od serveru můžete dostávat oznámení
urlbar-midi-notification-anchor =
    .tooltiptext = Otevřít panel MIDI
urlbar-serial-notification-anchor =
    .tooltiptext = Otevřít panel sériových portů
urlbar-eme-notification-anchor =
    .tooltiptext = Spravovat používání softwaru DRM
urlbar-web-authn-anchor =
    .tooltiptext = Otevřít panel webového ověření
urlbar-canvas-notification-anchor =
    .tooltiptext = Spravovat oprávnění číst data z canvasu
urlbar-web-rtc-share-microphone-notification-anchor =
    .tooltiptext = Spravovat sdílení mikrofonu se serverem
urlbar-default-notification-anchor =
    .tooltiptext = Otevřít panel se zprávou
urlbar-geolocation-notification-anchor =
    .tooltiptext = Otevřít panel žádosti o polohu
urlbar-localhost-notification-anchor =
    .tooltiptext = Spravovat přístup tohoto serveru k místnímu zařízení
urlbar-local-network-notification-anchor =
    .tooltiptext = Spravovat přístup tohoto serveru k místní síti
urlbar-xr-notification-anchor =
    .tooltiptext = Otevřít panel oprávnění pro virtuální realitu
urlbar-storage-access-anchor =
    .tooltiptext = Otevřít panel oprávnění k aktivitě prohlížení
urlbar-web-rtc-share-screen-notification-anchor =
    .tooltiptext = Spravovat sdílení oken nebo obrazovky se serverem
urlbar-indexed-db-notification-anchor =
    .tooltiptext = Otevřít panel se zprávou o offline úložišti
urlbar-password-notification-anchor =
    .tooltiptext = Otevřít panel pro uložení hesla
urlbar-web-rtc-share-devices-notification-anchor =
    .tooltiptext = Spravovat sdílení kamery nebo mikrofonu se serverem
urlbar-web-rtc-share-speaker-notification-anchor =
    .tooltiptext = Spravovat sdílení dalších reproduktorů se serverem
urlbar-autoplay-notification-anchor =
    .tooltiptext = Otevřít panel automatického přehrávání
urlbar-persistent-storage-notification-anchor =
    .tooltiptext = Uložit data do trvalého úložiště
urlbar-addons-notification-anchor =
    .tooltiptext = Otevřít panel se zprávou o instalaci doplňku
urlbar-search-tips-confirm = OK, rozumím
urlbar-search-tips-confirm-short = Rozumím
urlbar-result-menu-button =
    .title = Otevřít nabídku
urlbar-result-menu-button-feedback = Zpětná vazba
    .title = Otevřít nabídku
urlbar-result-menu-learn-more =
    .label = Zjistit více
    .accesskey = Z
urlbar-result-menu-remove-from-history =
    .label = Odebrat z historie
urlbar-result-menu-tip-get-help =
    .label = Získat nápovědu
    .accesskey = n
urlbar-result-menu-dismiss-suggestion =
    .label = Skrýt tento návrh
    .accesskey = S
urlbar-result-menu-manage-firefox-suggest =
    .label = Spravovat { -firefox-suggest-brand-name }
    .accesskey = v
urlbar-result-menu-report-inaccurate-location =
    .label = Nahlásit nepřesnou polohu
urlbar-result-menu-show-less-frequently =
    .label = Zobrazovat méně často
urlbar-result-menu-dont-show-weather-suggestions =
    .label = Nezobrazovat návrhy počasí
urlbar-splitbutton-dropmarker =
    .title = Otevřít nabídku
urlbar-feedback-acknowledgment = Děkujeme za zpětnou vazbu
urlbar-dismissal-acknowledgment-weather = Děkujeme za zpětnou vazbu. Návrhy počasí už neuvidíte.
urlbar-search-tips-onboard = Méně psaní, více výsledků: hledejte pomocí { $engineName } přímo z adresního řádku.
urlbar-search-tips-redirect-2 = Začněte hledat v adresním řádku a uvidíte návrhy od { $engineName } i z historie prohlížení.
urlbar-tabtosearch-onboard = Vyberte tuto zkratku a rychleji najdete, co potřebujete.
urlbar-search-mode-bookmarks = Záložky
urlbar-search-mode-tabs = Panely
urlbar-search-mode-history = Historie
urlbar-search-mode-actions = Akce
urlbar-geolocation-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali informace o poloze.
urlbar-localhost-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali připojení k místnímu zařízení.
urlbar-local-network-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali připojení k místní síti.
urlbar-xr-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali přístup k zařízení pro virtuální realitu.
urlbar-web-notifications-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali oznámení.
urlbar-camera-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali kameru.
urlbar-microphone-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali mikrofon.
urlbar-screen-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali sdílení obrazovky.
urlbar-persistent-storage-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali trvalé úložiště.
urlbar-popup-blocked2 =
    .tooltiptext = Tomuto serveru jste zablokovali vyskakovací okna a přesměrování třetích stran.
urlbar-autoplay-media-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali automatické přehrávání médií se zvukem.
urlbar-canvas-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali čtení dat z canvasu.
urlbar-midi-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali přístup k MIDI.
urlbar-serial-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali přístup k sériovým portům.
urlbar-install-blocked =
    .tooltiptext = Tomuto serveru jste zablokovali instalaci doplňků.
urlbar-star-edit-bookmark =
    .tooltiptext = Upravit tuto záložku ({ $shortcut })
urlbar-star-add-bookmark =
    .tooltiptext = Přidat stránku do záložek ({ $shortcut })
urlbar-split-view-button =
    .tooltiptext = Rozdělené zobrazení
    .aria-label = Rozdělené zobrazení
clear-search-history =
    .label = Vymazat historii hledání
    .accesskey = h
page-action-manage-extension2 =
    .label = Spravovat rozšíření…
    .accesskey = S
page-action-remove-extension2 =
    .label = Odebrat rozšíření
    .accesskey = e
full-screen-autohide =
    .label = Skrýt lišty nástrojů
    .accesskey = S
full-screen-exit =
    .label = Ukončit režim celé obrazovky
    .accesskey = U
search-one-offs-with-title = Tentokrát hledat pomocí:
search-one-offs-change-settings-compact-button =
    .tooltiptext = Změnit nastavení vyhledávání
search-one-offs-context-open-new-tab =
    .label = Hledat v novém panelu
    .accesskey = p
search-one-offs-context-set-as-default =
    .label = Nastavit jako výchozí vyhledávač
    .accesskey = N
search-one-offs-context-set-as-default-private =
    .label = Nastavit jako výchozí vyhledávač pro anonymní okna
    .accesskey = a
search-one-offs-add-engine =
    .label = Přidat „{ $engineName }“
    .tooltiptext = Přidat vyhledávač „{ $engineName }“
    .aria-label = Přidat vyhledávač „{ $engineName }“
search-one-offs-add-engine-menu =
    .label = Přidat vyhledávač
search-one-offs-bookmarks =
    .tooltiptext = Záložky ({ $restrict })
search-one-offs-tabs =
    .tooltiptext = Panely ({ $restrict })
search-one-offs-history =
    .tooltiptext = Historie ({ $restrict })
search-one-offs-actions =
    .tooltiptext = Akce ({ $restrict })
quickactions-addons = Zobrazit doplňky
quickactions-cmd-addons3 = rozšíření, vzhledy, doplňky
quickactions-bookmarks2 = Správa záložek
quickactions-cmd-bookmarks = záložky
quickactions-clearrecenthistory = Vymazat nedávnou historii
quickactions-cmd-clearrecenthistory2 = cookies, vymazat cookies, mezipaměť, vymazat mezipaměť, data prohlížení, vymazat data prohlížení, historie, vymazat nedávnou historii
quickactions-downloads2 = Zobrazit stahování
quickactions-cmd-downloads = stahování, stažené soubory
quickactions-extensions = Správa rozšíření
quickactions-cmd-extensions2 = rozšíření, doplňky
quickactions-firefoxview = Otevřít { -firefoxview-brand-name }
quickactions-cmd-firefoxview = otevřít { -firefoxview-brand-name }, { -firefoxview-brand-name }, otevřít přehled, zobrazení
quickactions-help = Nápověda k aplikaci { -brand-product-name }
quickactions-cmd-help = nápověda, pomoc, podpora
quickactions-inspector2 = Otevřít nástroje pro vývojáře
quickactions-cmd-inspector2 = inspektor, devtools, vývojářské nástroje
quickactions-colorpicker = Vybrat barvu
quickactions-cmd-colorpicker = výběr barvy, kapátko, vybrat barvu
quickactions-cmd-library = knihovna
quickactions-library = Otevřít knihovnu
quickactions-logins2 = Správa hesel
quickactions-cmd-logins = přihlašovací údaje, hesla
quickactions-mute = Ztlumit panely se zvukem
quickactions-cmd-mute = ztlumit, ticho, pšššt
quickactions-print2 = Vytisknout stránku
quickactions-cmd-print = tisk, tisknout
quickactions-savepdf = Uložit stránku jako PDF
quickactions-cmd-savepdf2 = pdf, uložit stránku
quickactions-private2 = Otevřít anonymní okno
quickactions-cmd-private = anonymní režim
quickactions-refresh = Obnovit { -brand-short-name }
quickactions-cmd-refresh = obnovit
quickactions-restart = Restartovat { -brand-short-name }
quickactions-cmd-restart = restartovat, restart
quickactions-screenshot3 = Pořídit snímek obrazovky
quickactions-cmd-screenshot2 = snímek obrazovky, screenshot, pořídit snímek
quickactions-translate = Přeložit
quickactions-cmd-translate = přeložit, překlad
quickactions-settings2 = Spravovat nastavení
quickactions-cmd-settings2 = nastavení, předvolby, možnosti, spravovat
quickactions-themes = Správa vzhledů
quickactions-cmd-themes2 = vzhledy, doplňky
quickactions-update = Aktualizovat { -brand-short-name }
quickactions-cmd-update = aktualizovat, aktualizace
quickactions-viewsource2 = Zobrazit zdrojový kód stránky
quickactions-cmd-viewsource2 = zobrazit zdrojový kód, zdrojový kód, zdroj stránky
quickactions-labs = Otevřít { -firefoxlabs-brand-name }
quickactions-cmd-labs = labs, experiment
quickactions-learn-more =
    .title = Zjistit více o rychlých akcích
press-tab-label = Vyberte klávesou Tab:
bookmarks-add-bookmark = Přidání záložky
bookmarks-edit-bookmark = Úprava záložky
bookmark-panel-cancel =
    .label = Zrušit
    .accesskey = Z
bookmark-panel-remove =
    .label =
        { $count ->
            [1] Odebrat záložku
            [few] Odebrat { $count } záložky
           *[other] Odebrat { $count } záložek
        }
    .accesskey = O
bookmark-panel-show-editor-checkbox =
    .label = Zobrazit editor při ukládání
    .accesskey = e
bookmark-panel-save-button =
    .label = Uložit
identity-site-information = Informace o serveru { $host }
identity-header-security-with-host =
    .title = Zabezpečení spojení se serverem { $host }
identity-connection-not-secure = Spojení není zabezpečené
identity-connection-secure = Zabezpečené spojení
identity-connection-failure = Selhání spojení
identity-connection-internal = Toto je zabezpečená stránka aplikace { -brand-short-name }.
identity-connection-file = Tato stránka je uložená ve vašem počítači.
identity-connection-associated = Tato stránka je načtená z jiné stránky.
identity-extension-page = Tato stránka je načtená z rozšíření.
identity-active-blocked = { -brand-short-name } zablokoval nezabezpečené části této stránky.
identity-custom-root = Spojení ověřil vydavatel certifikátů, kterého Lunera nezná.
identity-passive-loaded = Některé části této stránky nejsou zabezpečené (např. obrázky).
identity-active-loaded = Na této stránce jste vypnuli ochranu.
identity-weak-encryption = Tato stránka používá slabé šifrování.
identity-https-only-connection-upgraded = (povýšeno na HTTPS)
identity-https-only-label2 = Automaticky přejít u tohoto serveru na zabezpečené spojení
identity-https-only-dropdown-on =
    .label = Zapnuto
identity-https-only-dropdown-off =
    .label = Vypnuto
identity-https-only-dropdown-off-temporarily =
    .label = Dočasně vypnuto
identity-https-only-info-turn-on3 = Pokud chcete, aby { -brand-short-name } povýšil spojení, kdykoli je to možné, zapněte pro tento server přechod na HTTPS.
identity-https-only-info-turn-off3 = Pokud se stránka nezobrazuje správně, můžete pro tento server přechod na HTTPS vypnout a načíst ji přes nezabezpečené HTTP.
identity-https-only-info-no-upgrade = Spojení nelze povýšit z HTTP.
identity-permissions-storage-access-header = Cookies třetích stran
identity-permissions-storage-access-hint = Během návštěvy tohoto serveru mohou tyto strany používat cookies a data napříč servery.
identity-permissions-storage-access-learn-more = Zjistit více
identity-permissions-reload-hint = Aby se změny projevily, může být potřeba stránku obnovit.
identity-clear-site-data =
    .label = Vymazat cookies a data serveru…
identity-connection-not-secure-security-view = Spojení s tímto serverem není zabezpečené.
identity-connection-verified = Spojení s tímto serverem je zabezpečené.
identity-ev-owner-label = Certifikát vystaven pro:
identity-verifier-label = Ověřil:
identity-etsi = Kvalifikovaný podle nařízení (EU) 2024/1183.
identity-description-custom-root2 = Lunera tohoto vydavatele certifikátů nezná. Mohl ho přidat váš operační systém nebo správce.
identity-cert-exception-overridden = Pro tento server jste přidali bezpečnostní výjimku.
identity-remove-cert-exception =
    .label = Odebrat výjimku
    .accesskey = O
identity-description-insecure = Vaše spojení s tímto serverem není soukromé. Odeslané informace (např. hesla, zprávy nebo platební karty) mohou vidět ostatní.
identity-description-weak-cipher-intro = Spojení s tímto webem používá slabé šifrování a není soukromé.
identity-description-weak-cipher-risk = Ostatní mohou vidět vaše informace nebo měnit chování webu.
identity-description-active-blocked2 = { -brand-short-name } zablokoval nezabezpečené části této stránky.
identity-description-passive-loaded = Vaše spojení není soukromé a informace sdílené se serverem mohou vidět ostatní.
identity-description-passive-loaded-insecure2 = Tento web obsahuje nezabezpečený obsah (např. obrázky).
identity-description-passive-loaded-mixed2 = Přestože { -brand-short-name } část obsahu zablokoval, na stránce stále zůstává nezabezpečený obsah (např. obrázky).
identity-description-active-loaded = Tento web obsahuje nezabezpečený obsah (např. skripty) a vaše spojení s ním není soukromé.
identity-description-active-loaded-insecure = Informace sdílené s tímto serverem (např. hesla, zprávy nebo platební karty) mohou vidět ostatní.
identity-more-info-link-text =
    .label = Více informací
browser-window-minimize-button =
    .tooltiptext = Minimalizovat
browser-window-maximize-button =
    .tooltiptext = Maximalizovat
browser-window-restore-down-button =
    .tooltiptext = Obnovit z maximalizace
browser-window-close-button =
    .tooltiptext = Zavřít
browser-window-return-to-opener =
    .tooltiptext = Zpět
browser-import-button2 =
    .label = Importovat záložky…
    .tooltiptext = Importuje záložky z jiného prohlížeče do aplikace { -brand-short-name }.
bookmarks-toolbar-empty-message = Pro rychlý přístup umístěte záložky sem na lištu záložek. <a data-l10n-name="manage-bookmarks">Správa záložek…</a>
popup-select-camera-device =
    .value = Kamera:
    .accesskey = K
popup-select-camera-icon =
    .tooltiptext = Kamera
popup-select-microphone-device =
    .value = Mikrofon:
    .accesskey = M
popup-select-microphone-icon =
    .tooltiptext = Mikrofon
popup-select-speaker-icon =
    .tooltiptext = Reproduktory
popup-select-window-or-screen =
    .label = Okno nebo obrazovka:
    .accesskey = O
popup-all-windows-shared = Budou sdílena všechna viditelná okna na obrazovce.
sharing-warning-window = Sdílíte aplikaci { -brand-short-name }. Když přepnete na nový panel, ostatní to uvidí.
sharing-warning-screen = Sdílíte celou obrazovku. Když přepnete na nový panel, ostatní to uvidí.
sharing-warning-proceed-to-tab =
    .label = Přejít na panel
sharing-warning-disable-for-session =
    .label = Vypnout ochranu sdílení pro tuto relaci
webserial-select-port-label = Vyberte sériový port:
webserial-no-ports-available = Žádné sériové porty nejsou k dispozici
urlbar-search-mode-indicator-close =
    .aria-label = Zavřít
urlbar-placeholder =
    .placeholder = Zadejte hledání nebo adresu
urlbar-placeholder-keyword-disabled =
    .placeholder = Zadejte adresu
urlbar-placeholder-search-mode-web-2 =
    .placeholder = Hledat na webu
    .aria-label = Hledat pomocí { $name }
urlbar-placeholder-search-mode-other-engine =
    .placeholder = Zadejte hledaný výraz
    .aria-label = Hledat na { $name }
urlbar-placeholder-search-mode-other-bookmarks =
    .placeholder = Zadejte hledaný výraz
    .aria-label = Hledat v záložkách
urlbar-placeholder-search-mode-other-history =
    .placeholder = Zadejte hledaný výraz
    .aria-label = Hledat v historii
urlbar-placeholder-search-mode-other-tabs =
    .placeholder = Zadejte hledaný výraz
    .aria-label = Hledat panely
urlbar-placeholder-search-mode-other-actions =
    .placeholder = Zadejte hledaný výraz
    .aria-label = Hledat akce
urlbar-placeholder-with-name =
    .placeholder = Zadejte adresu nebo hledejte pomocí { $name }
urlbar-remote-control-notification-anchor2 =
    .tooltiptext = Prohlížeč je ovládán vzdáleně (důvod: { $component })
urlbar-permissions-granted =
    .tooltiptext = Tomuto webu jste udělili další oprávnění.
urlbar-switch-to-tab =
    .value = Přepnout na panel:
urlbar-extension =
    .value = Rozšíření:
urlbar-go-button2 =
    .title = Přejít na adresu v adresním řádku
urlbar-page-action-button =
    .tooltiptext = Akce se stránkou
urlbar-revert-button =
    .tooltiptext = Zobrazit adresu v adresním řádku
urlbar-result-action-ai-chat = Zeptat se
urlbar-result-action-search-in-private-w-engine = Hledat pomocí { $engine } v anonymním okně
urlbar-result-action-search-in-private = Hledat v anonymním okně
urlbar-result-action-search-w-engine = Hledat pomocí { $engine }
urlbar-result-action-sponsored = Sponzorováno
urlbar-result-action-switch-tab = Přepnout na panel
urlbar-result-action-move-tab-to-split-view = Přesunout panel do rozděleného zobrazení
urlbar-result-action-visit = Otevřít
urlbar-result-action-switch-tab-with-container = Přepnout na panel · <span>{ $container }</span>
urlbar-result-action-tab-group-unnamed = Složka bez názvu
urlbar-result-action-visit-from-clipboard = Otevřít ze schránky
urlbar-result-action-before-tabtosearch-web = Stiskni Tab pro hledání pomocí { $engine }
urlbar-result-action-before-tabtosearch-other = Stiskni Tab pro hledání v { $engine }
urlbar-result-action-tabtosearch-web = Hledat pomocí { $engine } přímo z adresního řádku
urlbar-result-action-tabtosearch-other-engine = Hledat v { $engine } přímo z adresního řádku
urlbar-result-action-copy-to-clipboard = Kopírovat
urlbar-result-action-undefined-calculator-result = nedefinováno
urlbar-result-explanation-last-visited-relative = Naposledy navštíveno { $date }
urlbar-result-explanation-last-visited-days =
    { $daysAgo ->
        [one] Naposledy navštíveno před { $daysAgo } dnem
       *[other] Naposledy navštíveno před { $daysAgo } dny
    }
urlbar-result-explanation-last-visited-weeks =
    { $weeksAgo ->
        [one] Naposledy navštíveno před { $weeksAgo } týdnem
       *[other] Naposledy navštíveno před { $weeksAgo } týdny
    }
urlbar-result-explanation-last-visited-months =
    { $monthsAgo ->
        [one] Naposledy navštíveno před { $monthsAgo } měsícem
       *[other] Naposledy navštíveno před { $monthsAgo } měsíci
    }
urlbar-result-explanation-last-visited-absolute = Naposledy navštíveno { $date }
urlbar-result-explanation-bookmarked = V záložkách od { $date }
urlbar-result-addons-subtitle = Rozšíření pro { -brand-product-name }
urlbar-result-suggestion-recommended = Doporučeno
urlbar-result-weather-title = <strong>{ $temperature }°{ $unit }</strong> · { $city }, { $region }
urlbar-result-weather-title-with-country = <strong>{ $temperature }°{ $unit }</strong> · { $city }, { $region }, { $country }
urlbar-result-weather-title-city-only = <strong>{ $temperature }°{ $unit }</strong> · { $city }
urlbar-result-weather-provider-sponsored = { $provider } · Sponzorováno
urlbar-result-market-opt-in-title = Burzovní data přímo ve vyhledávacím řádku
urlbar-result-market-opt-in-description = Když budete s organizací { -vendor-short-name } sdílet údaje o vyhledávacích dotazech, zobrazíme vám novinky z trhů a další obsah od našich partnerů. <a data-l10n-name="learn-more-link">Zjistit více</a>
urlbar-result-realtime-opt-in-allow = Zobrazovat návrhy
urlbar-result-realtime-opt-in-not-now = Teď ne
urlbar-result-realtime-opt-in-dismiss = Zavřít
urlbar-result-realtime-opt-in-dismiss-all =
    .label = Nezobrazovat tyto návrhy
urlbar-result-menu-dont-show-market =
    .label = Nezobrazovat burzovní návrhy
urlbar-result-dismissal-acknowledgment-market = Děkujeme za zpětnou vazbu. Burzovní návrhy už neuvidíte.
urlbar-result-aria-group-market =
    .aria-label = Burzovní návrhy
urlbar-result-dismissal-acknowledgment-all = Děkujeme za zpětnou vazbu. Tyto návrhy už neuvidíte.
urlbar-result-dates-countdown =
    { $daysUntilStart ->
        [one] { $name } · Za { $daysUntilStart } den
        [few] { $name } · Za { $daysUntilStart } dny
       *[other] { $name } · Za { $daysUntilStart } dní
    }
urlbar-result-dates-countdown-range =
    { $daysUntilStart ->
        [one] { $name } · Začíná za { $daysUntilStart } den
        [few] { $name } · Začíná za { $daysUntilStart } dny
       *[other] { $name } · Začíná za { $daysUntilStart } dní
    }
urlbar-result-dates-ongoing =
    { $daysUntilEnd ->
        [one] { $name } · Končí za { $daysUntilEnd } den
        [few] { $name } · Končí za { $daysUntilEnd } dny
       *[other] { $name } · Končí za { $daysUntilEnd } dní
    }
urlbar-result-dates-today = { $name } · Dnes
urlbar-result-dates-ends-today = { $name } · Dnes končí
urlbar-searchmode-button3 =
    .title = { $engine }, vybrat vyhledávač
urlbar-searchmode-button-no-engine2 =
    .title = Není vybraná žádná zkratka, vyberte ji
urlbar-searchmode-no-keyword2 =
    .title = Vyhledávání z adresního řádku je vypnuté
urlbar-searchmode-dropmarker2 =
    .title = Vybrat vyhledávač
urlbar-searchmode-bookmarks3 = Záložky
urlbar-searchmode-tabs3 = Panely
urlbar-searchmode-history3 = Historie
urlbar-searchmode-actions3 = Akce
urlbar-searchmode-exit-button2 =
    .title = Zavřít
urlbar-searchmode-default2 =
    .title = Výchozí vyhledávač
urlbar-searchmode-popup-add-engine = Přidat „{ $engineName }“
    .title = Přidat vyhledávač „{ $engineName }“
urlbar-searchmode-popup-one-off-header = Tentokrát hledat pomocí:
urlbar-searchmode-popup-header = Hledat pomocí:
urlbar-searchmode-popup-search-settings = Nastavení vyhledávání
    .accesskey = N
urlbar-searchmode-popup-settings = Nastavení
    .accesskey = N
urlbar-result-search-with = Hledat pomocí { $engine }
urlbar-result-search-with-local-search-mode =
    { $keywords } – { $localSearchMode ->
        [bookmarks] Hledat v záložkách
        [history] Hledat v historii
        [actions] Hledat v akcích
       *[other] Hledat v panelech
    }
urlbar-result-search-with-engine-keywords = { $keywords } – Hledat pomocí { $engine }
urlbar-result-action-search-bookmarks = Hledat v záložkách
urlbar-result-action-search-history = Hledat v historii
urlbar-result-action-search-tabs = Hledat v panelech
urlbar-result-action-search-actions = Hledat v akcích
urlbar-result-action-switch-to-tabgroup = Přepnout na { $group }
urlbar-result-action-open-saved-tabgroup = Otevřít { $group }
urlbar-view-context-menu-open-in-tab =
    .label = Otevřít v novém panelu
    .accesskey = p
urlbar-view-context-menu-open-in-container-tab =
    .label = Otevřít v novém kontejnerovém panelu
    .accesskey = k
urlbar-view-context-menu-open-in-window =
    .label = Otevřít v novém okně
    .accesskey = o
urlbar-view-context-menu-open-in-private-window =
    .label = Otevřít v novém anonymním okně
    .accesskey = a
urlbar-group-firefox-suggest =
    .label = Návrhy
urlbar-group-search-suggestions =
    .label = Návrhy z { $engine }
urlbar-group-quickactions =
    .label = Rychlé akce
urlbar-group-recent-searches =
    .label = Nedávná hledání
urlbar-group-trending =
    .label = Trendy na { $engine }
urlbar-result-menu-trending-dont-show =
    .label = Nezobrazovat populární hledání
    .accesskey = N
urlbar-trending-dismissal-acknowledgment = Děkujeme za zpětnou vazbu. Populární hledání už neuvidíte.
reader-view-enter-button =
    .aria-label = Zapnout zobrazení pro čtení
reader-view-close-button =
    .aria-label = Zavřít zobrazení pro čtení
picture-in-picture-urlbar-button-open =
    .tooltiptext = Otevřít Obraz v obraze ({ $shortcut })
picture-in-picture-urlbar-button-close =
    .tooltiptext = Zavřít Obraz v obraze ({ $shortcut })
picture-in-picture-panel-header = Obraz v obraze
picture-in-picture-panel-headline = Tento web nedoporučuje režim Obraz v obraze
picture-in-picture-panel-body = V režimu Obraz v obraze se videa nemusí zobrazovat tak, jak autor zamýšlel.
picture-in-picture-enable-toggle =
    .label = Přesto zapnout
fullscreen-warning-domain = <span data-l10n-name="domain">{ $domain }</span> je nyní na celé obrazovce
fullscreen-warning-no-domain = Tento dokument je nyní na celé obrazovce
fullscreen-exit-button = Ukončit režim celé obrazovky (Esc)
fullscreen-exit-mac-button = Ukončit režim celé obrazovky (esc)
fullscreen-keyboardlock-exit-button = Ukončit režim celé obrazovky (podržte Esc)
fullscreen-keyboardlock-exit-mac-button = Ukončit režim celé obrazovky (podržte esc)
pointerlock-warning-domain = <span data-l10n-name="domain">{ $domain }</span> ovládá váš ukazatel myši. Ovládání získáte zpět klávesou Esc.
pointerlock-warning-no-domain = Tento dokument ovládá váš ukazatel myši. Ovládání získáte zpět klávesou Esc.
bookmarks-manage-bookmarks =
    .label = Správa záložek
bookmarks-recent-bookmarks-panel-subheader = Nedávné záložky
bookmarks-toolbar-chevron =
    .tooltiptext = Zobrazit další záložky
bookmarks-sidebar-content =
    .aria-label = Záložky
bookmarks-menu-button =
    .label = Nabídka záložek
bookmarks-other-bookmarks-menu =
    .label = Ostatní záložky
bookmarks-mobile-bookmarks-menu =
    .label = Záložky z mobilu
bookmarks-tools-sidebar-visibility =
    .label =
        { $isVisible ->
            [true] Skrýt postranní lištu záložek
           *[other] Zobrazit postranní lištu záložek
        }
bookmarks-tools-toolbar-visibility-menuitem =
    .label =
        { $isVisible ->
            [true] Skrýt lištu záložek
           *[other] Zobrazit lištu záložek
        }
bookmarks-tools-toolbar-visibility-panel =
    .label =
        { $isVisible ->
            [true] Skrýt lištu záložek
           *[other] Zobrazit lištu záložek
        }
bookmarks-search =
    .label = Hledat v záložkách
bookmarks-tools =
    .label = Nástroje pro záložky
bookmarks-subview-edit-bookmark =
    .label = Upravit tuto záložku…
bookmarks-toolbar =
    .toolbarname = Lišta záložek
    .accesskey = L
    .aria-label = Záložky
bookmarks-toolbar-menu =
    .label = Lišta záložek
bookmarks-toolbar-placeholder =
    .title = Položky lišty záložek
bookmarks-toolbar-placeholder-button =
    .label = Položky lišty záložek
bookmarks-subview-bookmark-tab =
    .label = Přidat panel do záložek…
library-bookmarks-menu =
    .label = Záložky
repair-text-encoding-button =
    .label = Opravit kódování textu
    .tooltiptext = Odhadne správné kódování textu podle obsahu stránky
toolbar-settings-button =
    .label = Nastavení
    .tooltiptext =
        { PLATFORM() ->
            [macos] Otevřít nastavení ({ $shortcut })
           *[other] Otevřít nastavení
        }
toolbar-overflow-customize-button =
    .label = Přizpůsobit lištu…
    .accesskey = P
toolbar-button-email-link =
    .label = Poslat odkaz
    .tooltiptext = Poslat odkaz na tuto stránku e-mailem
toolbar-button-logins =
    .label = Hesla
    .tooltiptext = Zobrazit a spravovat uložená hesla
qrcode-panel-error =
    .message = QR kód se nepodařilo vytvořit. Zkuste to znovu.
qrcode-copy-button =
    .label = Kopírovat
qrcode-copy-success =
    .message = QR kód zkopírován do schránky.
qrcode-copy-error =
    .message = QR kód se nepodařilo zkopírovat.
qrcode-save-button =
    .label = Uložit
qrcode-save-filename-base = qr-kod
qrcode-save-filename-with-domain-base = qr-kod-{ $domain }
qrcode-window-title = QR kód
qrcode-dialog-title = QR kód
qrcode-image =
    .aria-label = QR kód
qrcode-close-button =
    .aria-label = Zavřít
toolbar-button-save-page =
    .label = Uložit stránku
    .tooltiptext = Uložit tuto stránku ({ $shortcut })
toolbar-button-open-file =
    .label = Otevřít soubor
    .tooltiptext = Otevřít soubor ({ $shortcut })
toolbar-button-synced-tabs =
    .label = Synchronizované panely
    .tooltiptext = Zobrazit panely z jiných zařízení
toolbar-button-send-tab =
    .label = Poslat panel
    .tooltiptext = Poslat aktuální panel do jiného zařízení
toolbar-button-new-private-window =
    .label = Nové anonymní okno
    .tooltiptext = Otevřít nové anonymní okno ({ $shortcut })
toolbar-button-share-tab =
    .label = Sdílet
    .tooltiptext = Sdílet tuto stránku
toolbar-button-tab-groups =
    .label = Složky
    .tooltiptext = Zobrazit složky
eme-notifications-drm-content-playing = Některý zvuk nebo video na tomto serveru používá software DRM, což může omezit, co vám s ním { -brand-short-name } dovolí dělat.
eme-notifications-drm-content-playing-manage = Spravovat nastavení
eme-notifications-drm-content-playing-manage-accesskey = S
eme-notifications-drm-content-playing-dismiss = Zavřít
eme-notifications-drm-content-playing-dismiss-accesskey = Z
panel-save-update-username-2 =
    .label = Uživatelské jméno
panel-save-update-password-2 =
    .label = Heslo
menu-share-more =
    .label = Další…
menu-share-windows =
    .label = Další možnosti
menu-share-copy-links =
    .label =
        { $count ->
            [one] Kopírovat odkaz
            [few] Kopírovat { $count } odkazy
           *[other] Kopírovat { $count } odkazů
        }
    .accesskey = K
ui-tour-info-panel-close =
    .tooltiptext = Zavřít
popups-infobar-allow2 =
    .label = Povolit vyskakovací okna a přesměrování třetích stran pro { $uriHost }
    .accesskey = P
popups-infobar-dont-show-message2 =
    .label = Nezobrazovat tuto zprávu při blokování vyskakovacích oken nebo přesměrování třetích stran
    .accesskey = N
edit-popup-settings2 =
    .label = Nastavení vyskakovacích oken a přesměrování třetích stran…
    .accesskey = s
picture-in-picture-hide-toggle =
    .label = Skrýt přepínač Obraz v obraze
    .accesskey = S
picture-in-picture-move-toggle-right =
    .label = Přesunout přepínač Obraz v obraze doprava
    .accesskey = d
picture-in-picture-move-toggle-left =
    .label = Přesunout přepínač Obraz v obraze doleva
    .accesskey = l
navbar-accessible =
    .aria-label = Navigace
navbar-downloads =
    .label = Stahování
navbar-overflow-2 =
    .tooltiptext = Další nástroje
navbar-print =
    .label = Tisk
    .tooltiptext = Vytisknout tuto stránku… ({ $shortcut })
navbar-home =
    .label = Domů
    .tooltiptext = Domovská stránka aplikace { -brand-short-name }
navbar-library =
    .label = Knihovna
    .tooltiptext = Zobrazit historii, uložené záložky a další
navbar-search =
    .title = Vyhledávání
tabs-toolbar =
    .aria-label = Panely prohlížeče
tabs-toolbar-new-tab =
    .label = Nový panel
tabs-toolbar-list-all-tabs =
    .label = Seznam všech panelů
    .tooltiptext = Seznam všech panelů
pinned-tabs-drop-indicator = Panel připnete přetažením sem
restore-session-startup-suggestion-message = <strong>Otevřít předchozí panely?</strong> Předchozí relaci můžete obnovit z nabídky aplikace { -brand-short-name } <img data-l10n-name="icon"/> v části Historie.
restore-session-startup-suggestion-button = Ukázat jak
filepicker-blocked-infobar = Vaše organizace zablokovala přístup k místním souborům v tomto počítači
data-reporting-notification-message = { -brand-short-name } automaticky odesílá některá data organizaci { -vendor-short-name }, abychom mohli vylepšovat jeho používání.
data-reporting-notification-button =
    .label = Vybrat, co sdílet
    .accesskey = V
private-browsing-indicator-label = Anonymní režim
private-browsing-indicator-tooltip =
    .tooltiptext = Anonymní režim
content-analysis-indicator-tooltip =
    .tooltiptext = Ochrana před únikem dat (DLP) od { $agentName }. Kliknutím zobrazíte více informací.
content-analysis-panel-title = Ochrana dat
content-analysis-panel-text-styled = Vaše organizace používá k ochraně před únikem dat <b>{ $agentName }</b>. <a data-l10n-name="info">Zjistit více</a>
unified-extensions-button =
    .label = Rozšíření
    .tooltiptext = Rozšíření
unified-extensions-button-permissions-needed =
    .label = Rozšíření
    .tooltiptext =
        Rozšíření
        Vyžadují oprávnění
unified-extensions-button-quarantined =
    .label = Rozšíření
    .tooltiptext =
        Rozšíření
        Některá rozšíření nejsou povolena
unified-extensions-button-blocklisted =
    .label = Rozšíření
    .tooltiptext =
        Rozšíření
        Některá rozšíření jsou zakázána
reset-pbm-toolbar-button2 =
    .label = Vymazat anonymní relaci
    .tooltiptext = Vymazat anonymní relaci
reset-pbm-panel-heading2 = Vymazat data a začít novou anonymní relaci?
reset-pbm-panel-description2 = Smaže historii, cookies a všechna ostatní data serverů, aniž by zavřel anonymní okno.
reset-pbm-panel-always-ask-checkbox =
    .label = Vždy se ptát
    .accesskey = V
reset-pbm-panel-cancel-button =
    .label = Zrušit
    .accesskey = Z
reset-pbm-panel-confirm-button2 =
    .label = Vymazat anonymní relaci
    .accesskey = m
reset-pbm-panel-complete = Data anonymní relace byla smazána
refresh-blocked-refresh-label = { -brand-short-name } zabránil automatickému obnovení této stránky.
refresh-blocked-redirect-label = { -brand-short-name } zabránil automatickému přesměrování této stránky na jinou.
refresh-blocked-allow =
    .label = Povolit
    .accesskey = P
firefox-relay-offer-why-to-use-relay = Naše bezpečné a snadno použitelné masky skryjí vaši e-mailovou adresu, ochrání vaši identitu a zabrání spamu.
firefox-relay-offer-what-relay-provides = Všechny e-maily poslané na vaše e-mailové masky budou přeposílány na <strong>{ $useremail }</strong> (pokud se je nerozhodnete blokovat).
firefox-relay-offer-legal-notice = Kliknutím na „Použít e-mailovou masku“ souhlasíte s <label data-l10n-name="tos-url">podmínkami služby</label> a <label data-l10n-name="privacy-url">zásadami ochrany osobních údajů</label>.
firefox-relay-offer-legal-notice-1 = Registrací a vytvořením e-mailové masky souhlasíte s <label data-l10n-name="tos-url">podmínkami služby</label> a <label data-l10n-name="privacy-url">zásadami ochrany osobních údajů</label>.
popup-notification-addon-install-unsigned =
    .value = (Neověřeno)
popup-notification-xpinstall-prompt-learn-more = Zjistit více o bezpečné instalaci doplňků
popup-notification-xpinstall-prompt-block-url = Zobrazit podrobnosti
popup-notification-addon-privatebrowsing-checkbox2 =
    .label = Povolit rozšíření běh v anonymních oknech
    .accesskey = P
popup-notification-addon-technical-and-interaction-checkbox =
    .label = Sdílet technická data a data o interakcích s vývojářem rozšíření
    .accesskey = S
popup-warning-message =
    { $popupCount ->
        [1] { -brand-short-name } zabránil tomuto serveru otevřít vyskakovací okno.
        [few] { -brand-short-name } zabránil tomuto serveru otevřít { $popupCount } vyskakovací okna.
       *[other] { -brand-short-name } zabránil tomuto serveru otevřít { $popupCount } vyskakovacích oken.
    }
redirect-warning-with-popup-message =
    { $popupCount ->
        [0] { -brand-short-name } zabránil tomuto serveru v přesměrování.
        [1] { -brand-short-name } zabránil tomuto serveru otevřít vyskakovací okno a přesměrovat.
        [few] { -brand-short-name } zabránil tomuto serveru otevřít { $popupCount } vyskakovací okna a přesměrovat.
       *[other] { -brand-short-name } zabránil tomuto serveru otevřít { $popupCount } vyskakovacích oken a přesměrovat.
    }
popup-warning-exceeded-message =
    { $popupCount ->
        [few] { -brand-short-name } zabránil tomuto serveru otevřít více než { $popupCount } vyskakovací okna.
       *[other] { -brand-short-name } zabránil tomuto serveru otevřít více než { $popupCount } vyskakovacích oken.
    }
popup-warning-exceeded-with-redirect-message =
    { $popupCount ->
        [few] { -brand-short-name } zabránil tomuto serveru otevřít více než { $popupCount } vyskakovací okna a přesměrovat.
       *[other] { -brand-short-name } zabránil tomuto serveru otevřít více než { $popupCount } vyskakovacích oken a přesměrovat.
    }
popup-warning-button =
    .label =
        { PLATFORM() ->
            [windows] Možnosti
           *[other] Předvolby
        }
    .accesskey =
        { PLATFORM() ->
            [windows] M
           *[other] P
        }
popup-show-popup-menuitem =
    .label = Zobrazit „{ $popupURI }“
popup-trigger-redirect-menuitem =
    .label = Zobrazit „{ $redirectURI }“
file-picker-failed-open = Dialog pro výběr souborů systému Windows se nepodařilo otevřít. Nebylo možné vybrat žádný soubor ani složku.
file-picker-failed-save-somewhere = Dialog pro výběr souborů systému Windows se nepodařilo otevřít. Soubor bude uložen do { $path }.
file-picker-failed-save-nowhere = Dialog pro výběr souborů systému Windows se nepodařilo otevřít. Nebyla nalezena výchozí složka, soubor nebude uložen.
file-picker-crashed-open = Dialog pro výběr souborů systému Windows havaroval. Nebylo možné vybrat žádný soubor ani složku.
file-picker-crashed-save-somewhere = Dialog pro výběr souborů systému Windows havaroval. Soubor bude uložen do { $path }.
file-picker-crashed-save-nowhere = Dialog pro výběr souborů systému Windows havaroval. Nebyla nalezena výchozí složka, soubor nebude uložen.
file-picker-crashed-show-in-folder =
    .label = Zobrazit ve složce
    .accessKey = s
onboarding-aw-finish-setup-button =
    .label = Dokončit nastavení
    .tooltiptext = Dokončit nastavení aplikace { -brand-short-name }
onboarding-checklist-button-label = Dokončit nastavení
urlbar-trust-icon-notsecure-label = Nezabezpečeno
trustpanel-etp-label-enabled = Rozšířená ochrana proti sledování je zapnutá
trustpanel-etp-label-disabled = Rozšířená ochrana proti sledování je vypnutá
trustpanel-etp-toggle-on =
    .aria-label = Rozšířená ochrana proti sledování: zapnuta pro { $host }
trustpanel-etp-toggle-off =
    .aria-label = Rozšířená ochrana proti sledování: vypnuta pro { $host }
trustpanel-etp-description-enabled = Pokud na tomto serveru něco nefunguje, zkuste ochranu vypnout.
trustpanel-etp-description-disabled = { -brand-product-name } si myslí, že by vás firmy měly sledovat méně. Se zapnutou ochranou blokujeme co nejvíce sledovacích prvků.
trustpanel-connection-label-secure = Zabezpečené spojení
trustpanel-connection-label-insecure = Spojení není zabezpečené
trustpanel-header-enabled = { -brand-product-name } hlídá
trustpanel-description-enabled2 = Jste chráněni. Pokud něco zjistíme, dáme vám vědět.
trustpanel-header-enabled-insecure = Na tomto serveru buďte opatrní
trustpanel-description-enabled-insecure = { -brand-product-name } si všiml něčeho podezřelého.
trustpanel-header-disabled = Vypnuli jste ochranu
trustpanel-description-disabled = { -brand-product-name } má volno. Doporučujeme ochranu znovu zapnout.
trustpanel-clear-cookies-button = Vymazat cookies a data serveru
trustpanel-privacy-link = Nastavení soukromí
trustpanel-clear-cookies-header =
    .title = Vymazání cookies a dat serveru { $host }
trustpanel-clear-cookies-description = Odstraněním cookies a dat serveru se můžete odhlásit z webů a vyprázdnit nákupní košíky.
trustpanel-clear-cookies-subview-button-clear = Vymazat
trustpanel-clear-cookies-subview-button-cancel = Zrušit
trustpanel-site-information-header =
    .title = Ochrana spojení se serverem { $host }
trustpanel-siteinformation-morelink = Více informací o serveru
trustpanel-blocker-see-all = Zobrazit vše
trustpanel-blocker-header =
    .title = Ochrana proti sledování pro { $host }
trustpanel-blocker-section-header2 =
    { $count ->
        [one] <span data-l10n-name="count">{ $count }</span> zablokovaný sledovací prvek na tomto serveru
        [few] <span data-l10n-name="count">{ $count }</span> zablokované sledovací prvky na tomto serveru
       *[other] <span data-l10n-name="count">{ $count }</span> zablokovaných sledovacích prvků na tomto serveru
    }
trustpanel-blocker-description = { -brand-product-name } si myslí, že by vás firmy měly sledovat méně. Proto jich blokujeme co nejvíce.
trustpanel-blocked-header = { -brand-product-name } pro vás zablokoval:
trustpanel-tracking-header = { -brand-product-name } povolil toto, aby weby fungovaly:
trustpanel-tracking-description = Bez sledovacích prvků nemusí některá tlačítka, formuláře a přihlašovací pole fungovat.
trustpanel-insecure-section-header = Vaše spojení není zabezpečené
trustpanel-insecure-description = Data, která na tento server odesíláte, nejsou šifrovaná. Někdo je může zobrazit, ukrást nebo změnit.
trustpanel-list-label-tracking-cookies =
    { $count ->
        [one] { $count } sledovací cookie třetích stran
        [few] { $count } sledovací cookies třetích stran
       *[other] { $count } sledovacích cookies třetích stran
    }
trustpanel-list-label-tracking-content = Sledující obsah
trustpanel-list-label-fingerprinter =
    { $count ->
        [one] { $count } tvůrce otisku prohlížeče
        [few] { $count } tvůrci otisku prohlížeče
       *[other] { $count } tvůrců otisku prohlížeče
    }
trustpanel-list-label-social-tracking =
    { $count ->
        [one] { $count } sledovací prvek sociálních sítí
        [few] { $count } sledovací prvky sociálních sítí
       *[other] { $count } sledovacích prvků sociálních sítí
    }
trustpanel-list-label-cryptominer =
    { $count ->
        [one] { $count } těžař kryptoměn
        [few] { $count } těžaři kryptoměn
       *[other] { $count } těžařů kryptoměn
    }
trustpanel-social-tracking-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } zablokoval { $count } sledovací prvek sociálních sítí
        [few] { -brand-product-name } zablokoval { $count } sledovací prvky sociálních sítí
       *[other] { -brand-product-name } zablokoval { $count } sledovacích prvků sociálních sítí
    }
trustpanel-social-tracking-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } povolil { $count } sledovací prvek sociálních sítí
        [few] { -brand-product-name } povolil { $count } sledovací prvky sociálních sítí
       *[other] { -brand-product-name } povolil { $count } sledovacích prvků sociálních sítí
    }
trustpanel-tracking-cookies-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } zablokoval { $count } sledovací cookie třetích stran
        [few] { -brand-product-name } zablokoval { $count } sledovací cookies třetích stran
       *[other] { -brand-product-name } zablokoval { $count } sledovacích cookies třetích stran
    }
trustpanel-tracking-cookies-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } povolil { $count } sledovací cookie třetích stran
        [few] { -brand-product-name } povolil { $count } sledovací cookies třetích stran
       *[other] { -brand-product-name } povolil { $count } sledovacích cookies třetích stran
    }
trustpanel-tracking-content-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } zablokoval { $count } sledovací prvek
        [few] { -brand-product-name } zablokoval { $count } sledovací prvky
       *[other] { -brand-product-name } zablokoval { $count } sledovacích prvků
    }
trustpanel-tracking-content-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } povolil { $count } sledovací prvek
        [few] { -brand-product-name } povolil { $count } sledovací prvky
       *[other] { -brand-product-name } povolil { $count } sledovacích prvků
    }
trustpanel-tracking-content-tab-list-header = Tyto servery se vás snaží sledovat:
trustpanel-fingerprinter-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } zablokoval { $count } tvůrce otisku prohlížeče
        [few] { -brand-product-name } zablokoval { $count } tvůrce otisku prohlížeče
       *[other] { -brand-product-name } zablokoval { $count } tvůrců otisku prohlížeče
    }
trustpanel-fingerprinter-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } povolil { $count } tvůrce otisku prohlížeče
        [few] { -brand-product-name } povolil { $count } tvůrce otisku prohlížeče
       *[other] { -brand-product-name } povolil { $count } tvůrců otisku prohlížeče
    }
trustpanel-fingerprinter-list-header = Tyto servery se snaží vytvořit váš otisk:
trustpanel-cryptominer-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } zablokoval { $count } těžaře kryptoměn
        [few] { -brand-product-name } zablokoval { $count } těžaře kryptoměn
       *[other] { -brand-product-name } zablokoval { $count } těžařů kryptoměn
    }
trustpanel-cryptominer-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } povolil { $count } těžaře kryptoměn
        [few] { -brand-product-name } povolil { $count } těžaře kryptoměn
       *[other] { -brand-product-name } povolil { $count } těžařů kryptoměn
    }
trustpanel-cryptominer-tab-list-header = Tyto servery se snaží těžit kryptoměny:
trustpanel-breachalerts-anonymous-breached-header = Máte na tomto serveru účet?
trustpanel-breachalerts-anonymous-breached-description = { -brand-product-name } zjistil, že na tomto serveru v posledních 12 měsících unikla data. Ověřte si, zda se vás to týká.
trustpanel-breachalerts-anonymous-breached-button-dismiss = Zavřít
trustpanel-breachalerts-anonymous-breached-button-check-monitor = Zkontrolovat zdarma
reduced-protection-infobar-message = <strong>Stránka nefunguje správně?</strong> Obnovením stránky dočasně snížíte ochranu proti sledování.
reduced-protection-infobar-reload-button = Obnovit
    .accesskey = O
reduced-protection-infobar-never-show-button = Příště nezobrazovat
    .accesskey = P

### en-US

# This is the initial default title for the browser window.
# It gets updated based on loaded tabs or private browsing state.
browser-main-window-default-title = { -brand-full-name }

##

## Tooltips for images appearing in the address bar

## Prompts users to use the Urlbar when they open a new tab or visit the
## homepage of their default search engine.
## Variables:
##  $engineName (String): The name of the user's default search engine. e.g. "Google" or "DuckDuckGo".

## Local search mode indicator labels in the urlbar

##

## Searchbar context menu

## Page Action Context Menu

## Auto-hide Context Menu

## Search Engine selection buttons (one-offs)

# Search engine one-off buttons with an @alias shortcut/keyword.
# Variables:
#  $engineName (String): The name of the engine.
#  $alias (String): The @alias shortcut/keyword.
search-one-offs-engine-with-alias =
    .tooltiptext = { $engineName } ({ $alias })

## Local search mode one-off buttons
## Variables:
##  $restrict (String): The restriction token corresponding to the search mode.
##    Restriction tokens are special characters users can type in the urlbar to
##    restrict their searches to certain sources (e.g., "*" to search only
##    bookmarks).

## QuickActions are shown in the urlbar as the user types a matching string
## The -cmd- strings are comma separated list of keywords that will match
## the action. English commas should be used, i.e. ,

## Bookmark Panel

# Width of the bookmark panel.
# Should be large enough to fully display the Done and
# Cancel/Remove Bookmark buttons.
bookmark-panel =
    .style = min-width: 23em

## Identity Panel

## Window controls

## Bookmarks toolbar items

## WebRTC Pop-up notifications

## WebRTC window or screen share tab switch warning

## WebSerial "select a port" popup

## URL Bar

## Action text shown in urlbar results, usually appended after the search
## string or the url, like "result value - action text".

## "Last visited" and "bookmarked" explanation strings. For bookmarks and urlbar
## results with last-visited dates like history and top sites, these strings
## explain why the result is shown.

# The sub title of a mdn suggestion in the urlbar.
urlbar-result-mdn-subtitle = { -mdn-brand-name }

# The sub title of a Yelp suggestion in the urlbar.
urlbar-result-yelp-subtitle = { -yelp-brand-name }

## These strings are used for Realtime suggestions in the urlbar.
## Market refers to stocks, indexes, and funds.

## These strings are used for suggestions of important dates in the urlbar.

## Strings used for buttons in the urlbar

## Action text shown in urlbar results, usually appended after the search
## string or the url, like "result value - action text".
## In these actions "Search" is a verb, followed by where the search is performed.

## Used in the context menu in urlbar view.

## Labels shown above groups of urlbar results

## Reader View toolbar buttons

## Picture-in-Picture urlbar button
## Variables:
##   $shortcut (String) - Keyboard shortcut to execute the command.

## Full Screen and Pointer Lock UI

## Bookmarks panels, menus and toolbar

## Variables:
##   $isVisible (boolean): if the specific element (e.g. bookmarks sidebar,
##                         bookmarks toolbar, etc.) is visible or not.

##

## Library Panel items

## Repair text encoding toolbar button

## Customize Toolbar Buttons

## Default filenames used when saving a QR code. The file extension (.png)
## is added automatically.

##

## EME notification panel

## Password save/update panel

##

## Variables:
##  $uriHost (String): URI host for which the popup was allowed or blocked.

##

## Since the default position for PiP controls does not change for RTL layout,
## right-to-left languages should use "Left" and "Right" as in the English strings,

##

# Navigator Toolbox

## Drop indicator text for pinned tabs when no tabs are pinned.

## Infobar shown at startup to suggest session-restore

## Infobar shown when the user tries to open a file picker and file pickers are blocked by enterprise policy

## Mozilla data reporting notification (Telemetry, Firefox Health Report, etc)

## Unified extensions (toolbar) button

## Unified extensions button when permission(s) are needed.
## Note that the new line is intentionally part of the tooltip.

## Unified extensions button when some extensions are quarantined.
## Note that the new line is intentionally part of the tooltip.

## Unified extensions button when some extensions are disabled (e.g. through add-ons blocklist).
## Note that the new line is intentionally part of the tooltip.

## Private browsing reset button

## Autorefresh blocker

## Firefox Relay integration

## Add-on Pop-up Notifications

## Pop-up warning

## File-picker crash notification ("FilePickerCrashed.sys.mjs")

# Button used with file-picker-crashed-save-default. Opens the folder in Windows
# Explorer, with the saved file selected and in focus.
#
# The wording here should be consistent with the Windows variant of
# `downloads-cmd-show-menuitem-2` and similar messages.

## Onboarding Finish Setup checklist

## The urlbar trust icon & panel

## Variables
##  $count (String): the number of trackers blocked.

## Reduced Protection Infobar ("ReducedProtectionNotification.sys.mjs")
