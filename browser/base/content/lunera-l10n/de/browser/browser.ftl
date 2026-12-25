# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

browser-main-private-window-title =
    { PLATFORM() ->
        [macos] { -brand-full-name } — Inkognito-Modus
       *[other] { -brand-full-name } Inkognito-Modus
    }
browser-main-private-suffix-for-content = Inkognito-Modus
private-browsing-shortcut-text-2 = { -brand-shortcut-name } Inkognito-Modus
urlbar-identity-button =
    .aria-label = Website-Informationen anzeigen
urlbar-services-notification-anchor =
    .tooltiptext = Installationsmeldung öffnen
urlbar-web-notification-anchor =
    .tooltiptext = Festlegen, ob Sie Benachrichtigungen von der Website erhalten
urlbar-midi-notification-anchor =
    .tooltiptext = MIDI-Ansicht öffnen
urlbar-serial-notification-anchor =
    .tooltiptext = Ansicht für serielle Anschlüsse öffnen
urlbar-eme-notification-anchor =
    .tooltiptext = Verwendung von DRM-Software verwalten
urlbar-web-authn-anchor =
    .tooltiptext = Ansicht für Web-Authentifizierung öffnen
urlbar-canvas-notification-anchor =
    .tooltiptext = Berechtigung zum Auslesen von Canvas-Daten verwalten
urlbar-web-rtc-share-microphone-notification-anchor =
    .tooltiptext = Mikrofonfreigabe für die Website verwalten
urlbar-default-notification-anchor =
    .tooltiptext = Meldung öffnen
urlbar-geolocation-notification-anchor =
    .tooltiptext = Standortanfrage öffnen
urlbar-localhost-notification-anchor =
    .tooltiptext = Lokalen Gerätezugriff für diese Website verwalten
urlbar-local-network-notification-anchor =
    .tooltiptext = Zugriff dieser Website auf Ihr lokales Netzwerk verwalten
urlbar-xr-notification-anchor =
    .tooltiptext = Berechtigung für Virtual Reality öffnen
urlbar-storage-access-anchor =
    .tooltiptext = Berechtigung für Surf-Aktivitäten öffnen
urlbar-web-rtc-share-screen-notification-anchor =
    .tooltiptext = Fenster- und Bildschirmfreigabe für die Website verwalten
urlbar-indexed-db-notification-anchor =
    .tooltiptext = Meldung zum Offline-Speicher öffnen
urlbar-password-notification-anchor =
    .tooltiptext = Meldung zum Speichern des Passworts öffnen
urlbar-web-rtc-share-devices-notification-anchor =
    .tooltiptext = Kamera- und/oder Mikrofonfreigabe für die Website verwalten
urlbar-web-rtc-share-speaker-notification-anchor =
    .tooltiptext = Freigabe weiterer Lautsprecher für die Website verwalten
urlbar-autoplay-notification-anchor =
    .tooltiptext = Ansicht für automatische Wiedergabe öffnen
urlbar-persistent-storage-notification-anchor =
    .tooltiptext = Daten dauerhaft speichern
urlbar-addons-notification-anchor =
    .tooltiptext = Meldung zur Add-on-Installation öffnen
urlbar-search-tips-confirm = Verstanden
urlbar-search-tips-confirm-short = OK
urlbar-result-menu-button =
    .title = Menü öffnen
urlbar-result-menu-button-feedback = Feedback
    .title = Menü öffnen
urlbar-result-menu-learn-more =
    .label = Weitere Informationen
    .accesskey = W
urlbar-result-menu-remove-from-history =
    .label = Aus Verlauf entfernen
urlbar-result-menu-tip-get-help =
    .label = Hilfe erhalten
    .accesskey = H
urlbar-result-menu-dismiss-suggestion =
    .label = Diesen Vorschlag verwerfen
    .accesskey = D
urlbar-result-menu-manage-firefox-suggest =
    .label = { -firefox-suggest-brand-name } verwalten
    .accesskey = v
urlbar-result-menu-report-inaccurate-location =
    .label = Ungenauen Standort melden
urlbar-result-menu-show-less-frequently =
    .label = Seltener anzeigen
urlbar-result-menu-dont-show-weather-suggestions =
    .label = Keine Wettervorschläge anzeigen
urlbar-splitbutton-dropmarker =
    .title = Menü öffnen
urlbar-feedback-acknowledgment = Danke für Ihr Feedback
urlbar-dismissal-acknowledgment-weather = Danke für Ihr Feedback. Wettervorschläge werden nicht mehr angezeigt.
urlbar-search-tips-onboard = Weniger tippen, mehr finden: Suchen Sie mit { $engineName } direkt in der Adressleiste.
urlbar-search-tips-redirect-2 = Beginnen Sie Ihre Suche in der Adressleiste, um Vorschläge von { $engineName } und aus Ihrem Verlauf zu sehen.
urlbar-tabtosearch-onboard = Wählen Sie diese Verknüpfung, um schneller zu finden, was Sie brauchen.
urlbar-search-mode-bookmarks = Lesezeichen
urlbar-search-mode-tabs = Tabs
urlbar-search-mode-history = Verlauf
urlbar-search-mode-actions = Aktionen
urlbar-geolocation-blocked =
    .tooltiptext = Sie haben den Standortzugriff für diese Website blockiert.
urlbar-localhost-blocked =
    .tooltiptext = Sie haben Verbindungen zu lokalen Geräten für diese Website blockiert.
urlbar-local-network-blocked =
    .tooltiptext = Sie haben Verbindungen zum lokalen Netzwerk für diese Website blockiert.
urlbar-xr-blocked =
    .tooltiptext = Sie haben den Zugriff auf Virtual-Reality-Geräte für diese Website blockiert.
urlbar-web-notifications-blocked =
    .tooltiptext = Sie haben Benachrichtigungen für diese Website blockiert.
urlbar-camera-blocked =
    .tooltiptext = Sie haben die Kamera für diese Website blockiert.
urlbar-microphone-blocked =
    .tooltiptext = Sie haben das Mikrofon für diese Website blockiert.
urlbar-screen-blocked =
    .tooltiptext = Sie haben die Bildschirmfreigabe für diese Website blockiert.
urlbar-persistent-storage-blocked =
    .tooltiptext = Sie haben den dauerhaften Speicher für diese Website blockiert.
urlbar-popup-blocked2 =
    .tooltiptext = Sie haben Pop-ups und Weiterleitungen durch Dritte für diese Website blockiert.
urlbar-autoplay-media-blocked =
    .tooltiptext = Sie haben die automatische Wiedergabe von Medien mit Ton für diese Website blockiert.
urlbar-canvas-blocked =
    .tooltiptext = Sie haben das Auslesen von Canvas-Daten für diese Website blockiert.
urlbar-midi-blocked =
    .tooltiptext = Sie haben den MIDI-Zugriff für diese Website blockiert.
urlbar-serial-blocked =
    .tooltiptext = Sie haben den Zugriff auf serielle Anschlüsse für diese Website blockiert.
urlbar-install-blocked =
    .tooltiptext = Sie haben die Installation von Add-ons für diese Website blockiert.
urlbar-star-edit-bookmark =
    .tooltiptext = Dieses Lesezeichen bearbeiten ({ $shortcut })
urlbar-star-add-bookmark =
    .tooltiptext = Lesezeichen für diese Seite hinzufügen ({ $shortcut })
urlbar-split-view-button =
    .tooltiptext = Geteilte Ansicht
    .aria-label = Geteilte Ansicht
clear-search-history =
    .label = Suchverlauf löschen
    .accesskey = v
page-action-manage-extension2 =
    .label = Erweiterung verwalten…
    .accesskey = E
page-action-remove-extension2 =
    .label = Erweiterung entfernen
    .accesskey = f
full-screen-autohide =
    .label = Leisten ausblenden
    .accesskey = L
full-screen-exit =
    .label = Vollbildmodus beenden
    .accesskey = V
search-one-offs-with-title = Dieses Mal suchen mit:
search-one-offs-change-settings-compact-button =
    .tooltiptext = Sucheinstellungen ändern
search-one-offs-context-open-new-tab =
    .label = In neuem Tab suchen
    .accesskey = T
search-one-offs-context-set-as-default =
    .label = Als Standardsuchmaschine festlegen
    .accesskey = S
search-one-offs-context-set-as-default-private =
    .label = Als Standardsuchmaschine für Inkognito-Fenster festlegen
    .accesskey = I
search-one-offs-add-engine =
    .label = „{ $engineName }“ hinzufügen
    .tooltiptext = Suchmaschine „{ $engineName }“ hinzufügen
    .aria-label = Suchmaschine „{ $engineName }“ hinzufügen
search-one-offs-add-engine-menu =
    .label = Suchmaschine hinzufügen
search-one-offs-bookmarks =
    .tooltiptext = Lesezeichen ({ $restrict })
search-one-offs-tabs =
    .tooltiptext = Tabs ({ $restrict })
search-one-offs-history =
    .tooltiptext = Verlauf ({ $restrict })
search-one-offs-actions =
    .tooltiptext = Aktionen ({ $restrict })
quickactions-addons = Add-ons anzeigen
quickactions-cmd-addons3 = erweiterungen, themes, addons, add-ons
quickactions-bookmarks2 = Lesezeichen verwalten
quickactions-cmd-bookmarks = lesezeichen
quickactions-clearrecenthistory = Neuesten Verlauf löschen
quickactions-cmd-clearrecenthistory2 = cookies, cookies löschen, cache, cache leeren, browserdaten, browserdaten löschen, verlauf, neuesten verlauf löschen
quickactions-downloads2 = Downloads anzeigen
quickactions-cmd-downloads = downloads, heruntergeladen
quickactions-extensions = Erweiterungen verwalten
quickactions-cmd-extensions2 = erweiterungen, addons, add-ons
quickactions-firefoxview = { -firefoxview-brand-name } öffnen
quickactions-cmd-firefoxview = { -firefoxview-brand-name } öffnen, { -firefoxview-brand-name }, view öffnen, view
quickactions-help = { -brand-product-name }-Hilfe
quickactions-cmd-help = hilfe, support
quickactions-inspector2 = Entwicklerwerkzeuge öffnen
quickactions-cmd-inspector2 = inspektor, entwicklerwerkzeuge, devtools
quickactions-colorpicker = Farbe auswählen
quickactions-cmd-colorpicker = farbwähler, pipette, farbe auswählen
quickactions-cmd-library = bibliothek
quickactions-library = Bibliothek öffnen
quickactions-logins2 = Passwörter verwalten
quickactions-cmd-logins = zugangsdaten, passwörter
quickactions-mute = Tabs mit Tonwiedergabe stummschalten
quickactions-cmd-mute = stummschalten, ton aus, ruhe, psst
quickactions-print2 = Seite drucken
quickactions-cmd-print = drucken
quickactions-savepdf = Seite als PDF speichern
quickactions-cmd-savepdf2 = pdf, seite speichern
quickactions-private2 = Inkognito-Fenster öffnen
quickactions-cmd-private = inkognito, inkognito-modus, privat
quickactions-refresh = { -brand-short-name } bereinigen
quickactions-cmd-refresh = bereinigen
quickactions-restart = { -brand-short-name } neu starten
quickactions-cmd-restart = neu starten, neustart
quickactions-screenshot3 = Screenshot aufnehmen
quickactions-cmd-screenshot2 = screenshot, bildschirmfoto, screenshot aufnehmen
quickactions-translate = Übersetzen
quickactions-cmd-translate = übersetzen
quickactions-settings2 = Einstellungen verwalten
quickactions-cmd-settings2 = einstellungen, optionen, verwalten
quickactions-themes = Themes verwalten
quickactions-cmd-themes2 = themes, add-ons, addons
quickactions-update = { -brand-short-name } aktualisieren
quickactions-cmd-update = update, aktualisieren
quickactions-viewsource2 = Seitenquelltext anzeigen
quickactions-cmd-viewsource2 = quelltext anzeigen, quelltext, seitenquelltext
quickactions-labs = { -firefoxlabs-brand-name } öffnen
quickactions-cmd-labs = labs, experiment
quickactions-learn-more =
    .title = Weitere Informationen zu Schnellaktionen
press-tab-label = Tabulatortaste drücken zum Auswählen:
bookmarks-add-bookmark = Lesezeichen hinzufügen
bookmarks-edit-bookmark = Lesezeichen bearbeiten
bookmark-panel-cancel =
    .label = Abbrechen
    .accesskey = A
bookmark-panel-remove =
    .label =
        { $count ->
            [1] Lesezeichen entfernen
           *[other] { $count } Lesezeichen entfernen
        }
    .accesskey = e
bookmark-panel-show-editor-checkbox =
    .label = Eigenschaften beim Speichern anzeigen
    .accesskey = S
bookmark-panel-save-button =
    .label = Speichern
identity-site-information = Website-Informationen für { $host }
identity-header-security-with-host =
    .title = Verbindungssicherheit für { $host }
identity-connection-not-secure = Verbindung nicht sicher
identity-connection-secure = Verbindung sicher
identity-connection-failure = Verbindungsfehler
identity-connection-internal = Dies ist eine sichere { -brand-short-name }-Seite.
identity-connection-file = Diese Seite ist auf Ihrem Computer gespeichert.
identity-connection-associated = Diese Seite wurde von einer anderen Seite geladen.
identity-extension-page = Diese Seite wurde von einer Erweiterung geladen.
identity-active-blocked = { -brand-short-name } hat nicht sichere Teile dieser Seite blockiert.
identity-custom-root = Verbindung von einem Zertifikatsaussteller verifiziert, den Lunera nicht kennt.
identity-passive-loaded = Teile dieser Seite sind nicht sicher (z. B. Bilder).
identity-active-loaded = Sie haben den Schutz auf dieser Seite deaktiviert.
identity-weak-encryption = Diese Seite verwendet eine schwache Verschlüsselung.
identity-https-only-connection-upgraded = (auf HTTPS umgestellt)
identity-https-only-label2 = Diese Website automatisch auf eine sichere Verbindung umstellen
identity-https-only-dropdown-on =
    .label = An
identity-https-only-dropdown-off =
    .label = Aus
identity-https-only-dropdown-off-temporarily =
    .label = Vorübergehend aus
identity-https-only-info-turn-on3 = Aktivieren Sie die HTTPS-Umstellung für diese Website, wenn { -brand-short-name } nach Möglichkeit eine sichere Verbindung verwenden soll.
identity-https-only-info-turn-off3 = Falls die Seite nicht richtig funktioniert, können Sie die HTTPS-Umstellung für diese Website deaktivieren, um sie über unsicheres HTTP neu zu laden.
identity-https-only-info-no-upgrade = Verbindung konnte nicht von HTTP umgestellt werden.
identity-permissions-storage-access-header = Seitenübergreifende Cookies
identity-permissions-storage-access-hint = Diese Parteien können seitenübergreifende Cookies und Website-Daten verwenden, während Sie auf dieser Website sind.
identity-permissions-storage-access-learn-more = Weitere Informationen
identity-permissions-reload-hint = Eventuell muss die Seite neu geladen werden, damit die Änderungen wirksam werden.
identity-clear-site-data =
    .label = Cookies und Website-Daten löschen…
identity-connection-not-secure-security-view = Die Verbindung zu dieser Website ist nicht sicher.
identity-connection-verified = Die Verbindung zu dieser Website ist sicher.
identity-ev-owner-label = Zertifikat ausgestellt für:
identity-verifier-label = Verifiziert von:
identity-etsi = Qualifiziert gemäß Verordnung (EU) 2024/1183.
identity-description-custom-root2 = Lunera kennt diesen Zertifikatsaussteller nicht. Er wurde möglicherweise vom Betriebssystem oder von einem Administrator hinzugefügt.
identity-cert-exception-overridden = Sie haben für diese Website eine Sicherheitsausnahme hinzugefügt.
identity-remove-cert-exception =
    .label = Ausnahme entfernen
    .accesskey = A
identity-description-insecure = Ihre Verbindung zu dieser Website ist nicht vertraulich. Von Ihnen übermittelte Daten (wie Passwörter, Nachrichten, Kreditkartendaten usw.) können von anderen eingesehen werden.
identity-description-weak-cipher-intro = Ihre Verbindung zu dieser Website verwendet eine schwache Verschlüsselung und ist nicht vertraulich.
identity-description-weak-cipher-risk = Andere Personen können Ihre Daten einsehen oder das Verhalten der Website ändern.
identity-description-active-blocked2 = { -brand-short-name } hat nicht sichere Teile dieser Seite blockiert.
identity-description-passive-loaded = Ihre Verbindung ist nicht vertraulich und Daten, die Sie an die Website übermitteln, können von anderen eingesehen werden.
identity-description-passive-loaded-insecure2 = Diese Website enthält nicht sichere Inhalte (z. B. Bilder).
identity-description-passive-loaded-mixed2 = Obwohl { -brand-short-name } einige Inhalte blockiert hat, enthält die Seite noch nicht sichere Inhalte (z. B. Bilder).
identity-description-active-loaded = Diese Website enthält nicht sichere Inhalte (z. B. Skripte) und Ihre Verbindung ist nicht vertraulich.
identity-description-active-loaded-insecure = Daten, die Sie an diese Website übermitteln (wie Passwörter, Nachrichten, Kreditkartendaten usw.), können von anderen eingesehen werden.
identity-more-info-link-text =
    .label = Weitere Informationen
browser-window-minimize-button =
    .tooltiptext = Minimieren
browser-window-maximize-button =
    .tooltiptext = Maximieren
browser-window-restore-down-button =
    .tooltiptext = Verkleinern
browser-window-close-button =
    .tooltiptext = Schließen
browser-window-return-to-opener =
    .tooltiptext = Zurückkehren
browser-import-button2 =
    .label = Lesezeichen importieren…
    .tooltiptext = Lesezeichen aus einem anderen Browser in { -brand-short-name } importieren.
bookmarks-toolbar-empty-message = Legen Sie Ihre Lesezeichen für schnellen Zugriff hier in der Lesezeichenleiste ab. <a data-l10n-name="manage-bookmarks">Lesezeichen verwalten…</a>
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
    .tooltiptext = Lautsprecher
popup-select-window-or-screen =
    .label = Fenster oder Bildschirm:
    .accesskey = F
popup-all-windows-shared = Alle sichtbaren Fenster auf Ihrem Bildschirm werden freigegeben.
sharing-warning-window = Sie geben { -brand-short-name } frei. Andere Personen können sehen, wenn Sie zu einem neuen Tab wechseln.
sharing-warning-screen = Sie geben Ihren gesamten Bildschirm frei. Andere Personen können sehen, wenn Sie zu einem neuen Tab wechseln.
sharing-warning-proceed-to-tab =
    .label = Weiter zum Tab
sharing-warning-disable-for-session =
    .label = Freigabeschutz für diese Sitzung deaktivieren
webserial-select-port-label = Seriellen Anschluss auswählen:
webserial-no-ports-available = Keine seriellen Anschlüsse verfügbar
urlbar-search-mode-indicator-close =
    .aria-label = Schließen
urlbar-placeholder =
    .placeholder = Suchen oder Adresse eingeben
urlbar-placeholder-keyword-disabled =
    .placeholder = Adresse eingeben
urlbar-placeholder-search-mode-web-2 =
    .placeholder = Im Web suchen
    .aria-label = Mit { $name } suchen
urlbar-placeholder-search-mode-other-engine =
    .placeholder = Suchbegriffe eingeben
    .aria-label = { $name } durchsuchen
urlbar-placeholder-search-mode-other-bookmarks =
    .placeholder = Suchbegriffe eingeben
    .aria-label = Lesezeichen durchsuchen
urlbar-placeholder-search-mode-other-history =
    .placeholder = Suchbegriffe eingeben
    .aria-label = Verlauf durchsuchen
urlbar-placeholder-search-mode-other-tabs =
    .placeholder = Suchbegriffe eingeben
    .aria-label = Tabs durchsuchen
urlbar-placeholder-search-mode-other-actions =
    .placeholder = Suchbegriffe eingeben
    .aria-label = Aktionen durchsuchen
urlbar-placeholder-with-name =
    .placeholder = Mit { $name } suchen oder Adresse eingeben
urlbar-remote-control-notification-anchor2 =
    .tooltiptext = Browser wird ferngesteuert (Grund: { $component })
urlbar-permissions-granted =
    .tooltiptext = Sie haben dieser Website zusätzliche Berechtigungen erteilt.
urlbar-switch-to-tab =
    .value = Wechseln zum Tab:
urlbar-extension =
    .value = Erweiterung:
urlbar-go-button2 =
    .title = Adresse in der Adressleiste aufrufen
urlbar-page-action-button =
    .tooltiptext = Seitenaktionen
urlbar-revert-button =
    .tooltiptext = Adresse in der Adressleiste anzeigen
urlbar-result-action-ai-chat = Fragen
urlbar-result-action-search-in-private-w-engine = Mit { $engine } im Inkognito-Fenster suchen
urlbar-result-action-search-in-private = Im Inkognito-Fenster suchen
urlbar-result-action-search-w-engine = Mit { $engine } suchen
urlbar-result-action-sponsored = Gesponsert
urlbar-result-action-switch-tab = Zum Tab wechseln
urlbar-result-action-move-tab-to-split-view = Tab in geteilte Ansicht verschieben
urlbar-result-action-visit = Aufrufen
urlbar-result-action-switch-tab-with-container = Zum Tab wechseln · <span>{ $container }</span>
urlbar-result-action-tab-group-unnamed = Unbenannter Ordner
urlbar-result-action-visit-from-clipboard = Aus Zwischenablage aufrufen
urlbar-result-action-before-tabtosearch-web = Tab drücken, um mit { $engine } zu suchen
urlbar-result-action-before-tabtosearch-other = Tab drücken, um { $engine } zu durchsuchen
urlbar-result-action-tabtosearch-web = Direkt in der Adressleiste mit { $engine } suchen
urlbar-result-action-tabtosearch-other-engine = Direkt in der Adressleiste { $engine } durchsuchen
urlbar-result-action-copy-to-clipboard = Kopieren
urlbar-result-action-undefined-calculator-result = nicht definiert
urlbar-result-explanation-last-visited-relative = Zuletzt { $date } besucht
urlbar-result-explanation-last-visited-days =
    { $daysAgo ->
        [one] Zuletzt vor { $daysAgo } Tag besucht
       *[other] Zuletzt vor { $daysAgo } Tagen besucht
    }
urlbar-result-explanation-last-visited-weeks =
    { $weeksAgo ->
        [one] Zuletzt vor { $weeksAgo } Woche besucht
       *[other] Zuletzt vor { $weeksAgo } Wochen besucht
    }
urlbar-result-explanation-last-visited-months =
    { $monthsAgo ->
        [one] Zuletzt vor { $monthsAgo } Monat besucht
       *[other] Zuletzt vor { $monthsAgo } Monaten besucht
    }
urlbar-result-explanation-last-visited-absolute = Zuletzt am { $date } besucht
urlbar-result-explanation-bookmarked = Lesezeichen hinzugefügt: { $date }
urlbar-result-addons-subtitle = { -brand-product-name }-Erweiterung
urlbar-result-suggestion-recommended = Empfohlen
urlbar-result-weather-title = <strong>{ $temperature } °{ $unit }</strong> in { $city }, { $region }
urlbar-result-weather-title-with-country = <strong>{ $temperature } °{ $unit }</strong> in { $city }, { $region }, { $country }
urlbar-result-weather-title-city-only = <strong>{ $temperature } °{ $unit }</strong> in { $city }
urlbar-result-weather-provider-sponsored = { $provider } · Gesponsert
urlbar-result-market-opt-in-title = Börsendaten direkt in der Suchleiste anzeigen
urlbar-result-market-opt-in-description = Zeigt Börsenneuigkeiten und mehr von unseren Partnern an, wenn Sie Daten zu Suchanfragen mit { -vendor-short-name } teilen. <a data-l10n-name="learn-more-link">Weitere Informationen</a>
urlbar-result-realtime-opt-in-allow = Vorschläge anzeigen
urlbar-result-realtime-opt-in-not-now = Nicht jetzt
urlbar-result-realtime-opt-in-dismiss = Verwerfen
urlbar-result-realtime-opt-in-dismiss-all =
    .label = Diese Vorschläge nicht anzeigen
urlbar-result-menu-dont-show-market =
    .label = Keine Börsenvorschläge anzeigen
urlbar-result-dismissal-acknowledgment-market = Danke für Ihr Feedback. Börsenvorschläge werden nicht mehr angezeigt.
urlbar-result-aria-group-market =
    .aria-label = Börsenvorschläge
urlbar-result-dismissal-acknowledgment-all = Danke für Ihr Feedback. Diese Vorschläge werden nicht mehr angezeigt.
urlbar-result-dates-countdown =
    { $daysUntilStart ->
        [one] { $name } · In { $daysUntilStart } Tag
       *[other] { $name } · In { $daysUntilStart } Tagen
    }
urlbar-result-dates-countdown-range =
    { $daysUntilStart ->
        [one] { $name } · Beginnt in { $daysUntilStart } Tag
       *[other] { $name } · Beginnt in { $daysUntilStart } Tagen
    }
urlbar-result-dates-ongoing =
    { $daysUntilEnd ->
        [one] { $name } · Endet in { $daysUntilEnd } Tag
       *[other] { $name } · Endet in { $daysUntilEnd } Tagen
    }
urlbar-result-dates-today = { $name } · Heute
urlbar-result-dates-ends-today = { $name } · Endet heute
urlbar-searchmode-button3 =
    .title = { $engine }, Suchmaschine auswählen
urlbar-searchmode-button-no-engine2 =
    .title = Keine Verknüpfung ausgewählt, Verknüpfung auswählen
urlbar-searchmode-no-keyword2 =
    .title = Schlüsselwortsuche ist deaktiviert
urlbar-searchmode-dropmarker2 =
    .title = Suchmaschine auswählen
urlbar-searchmode-bookmarks3 = Lesezeichen
urlbar-searchmode-tabs3 = Tabs
urlbar-searchmode-history3 = Verlauf
urlbar-searchmode-actions3 = Aktionen
urlbar-searchmode-exit-button2 =
    .title = Schließen
urlbar-searchmode-default2 =
    .title = Standardsuchmaschine
urlbar-searchmode-popup-add-engine = „{ $engineName }“ hinzufügen
    .title = Suchmaschine „{ $engineName }“ hinzufügen
urlbar-searchmode-popup-one-off-header = Dieses Mal suchen mit:
urlbar-searchmode-popup-header = Suchen mit:
urlbar-searchmode-popup-search-settings = Sucheinstellungen
    .accesskey = S
urlbar-searchmode-popup-settings = Einstellungen
    .accesskey = E
urlbar-result-search-with = Mit { $engine } suchen
urlbar-result-search-with-local-search-mode =
    { $keywords } – { $localSearchMode ->
        [bookmarks] Lesezeichen durchsuchen
        [history] Verlauf durchsuchen
        [actions] Aktionen durchsuchen
       *[other] Tabs durchsuchen
    }
urlbar-result-search-with-engine-keywords = { $keywords } – Mit { $engine } suchen
urlbar-result-action-search-bookmarks = Lesezeichen durchsuchen
urlbar-result-action-search-history = Verlauf durchsuchen
urlbar-result-action-search-tabs = Tabs durchsuchen
urlbar-result-action-search-actions = Aktionen durchsuchen
urlbar-result-action-switch-to-tabgroup = Zu { $group } wechseln
urlbar-result-action-open-saved-tabgroup = { $group } öffnen
urlbar-view-context-menu-open-in-tab =
    .label = In neuem Tab öffnen
    .accesskey = T
urlbar-view-context-menu-open-in-container-tab =
    .label = In neuem Container-Tab öffnen
    .accesskey = C
urlbar-view-context-menu-open-in-window =
    .label = In neuem Fenster öffnen
    .accesskey = F
urlbar-view-context-menu-open-in-private-window =
    .label = In neuem Inkognito-Fenster öffnen
    .accesskey = k
urlbar-group-firefox-suggest =
    .label = Vorschläge
urlbar-group-search-suggestions =
    .label = Vorschläge von { $engine }
urlbar-group-quickactions =
    .label = Schnellaktionen
urlbar-group-recent-searches =
    .label = Letzte Suchen
urlbar-group-trending =
    .label = Angesagt auf { $engine }
urlbar-result-menu-trending-dont-show =
    .label = Keine angesagten Suchanfragen anzeigen
    .accesskey = K
urlbar-trending-dismissal-acknowledgment = Danke für Ihr Feedback. Angesagte Suchanfragen werden nicht mehr angezeigt.
reader-view-enter-button =
    .aria-label = Leseansicht öffnen
reader-view-close-button =
    .aria-label = Leseansicht schließen
picture-in-picture-urlbar-button-open =
    .tooltiptext = Bild-im-Bild öffnen ({ $shortcut })
picture-in-picture-urlbar-button-close =
    .tooltiptext = Bild-im-Bild schließen ({ $shortcut })
picture-in-picture-panel-header = Bild-im-Bild
picture-in-picture-panel-headline = Diese Website empfiehlt die Verwendung von Bild-im-Bild nicht
picture-in-picture-panel-body = Videos werden mit Bild-im-Bild möglicherweise nicht wie vom Entwickler vorgesehen angezeigt.
picture-in-picture-enable-toggle =
    .label = Trotzdem aktivieren
fullscreen-warning-domain = <span data-l10n-name="domain">{ $domain }</span> wird jetzt als Vollbild angezeigt
fullscreen-warning-no-domain = Dieses Dokument wird jetzt als Vollbild angezeigt
fullscreen-exit-button = Vollbild beenden (Esc)
fullscreen-exit-mac-button = Vollbild beenden (esc)
fullscreen-keyboardlock-exit-button = Vollbild beenden (Esc gedrückt halten)
fullscreen-keyboardlock-exit-mac-button = Vollbild beenden (esc gedrückt halten)
pointerlock-warning-domain = <span data-l10n-name="domain">{ $domain }</span> steuert Ihren Mauszeiger. Drücken Sie Esc, um die Kontrolle zurückzuerhalten.
pointerlock-warning-no-domain = Dieses Dokument steuert Ihren Mauszeiger. Drücken Sie Esc, um die Kontrolle zurückzuerhalten.
bookmarks-manage-bookmarks =
    .label = Lesezeichen verwalten
bookmarks-recent-bookmarks-panel-subheader = Neueste Lesezeichen
bookmarks-toolbar-chevron =
    .tooltiptext = Weitere Lesezeichen anzeigen
bookmarks-sidebar-content =
    .aria-label = Lesezeichen
bookmarks-menu-button =
    .label = Lesezeichen-Menü
bookmarks-other-bookmarks-menu =
    .label = Weitere Lesezeichen
bookmarks-mobile-bookmarks-menu =
    .label = Mobile Lesezeichen
bookmarks-tools-sidebar-visibility =
    .label =
        { $isVisible ->
            [true] Lesezeichen-Seitenleiste ausblenden
           *[other] Lesezeichen-Seitenleiste anzeigen
        }
bookmarks-tools-toolbar-visibility-menuitem =
    .label =
        { $isVisible ->
            [true] Lesezeichenleiste ausblenden
           *[other] Lesezeichenleiste anzeigen
        }
bookmarks-tools-toolbar-visibility-panel =
    .label =
        { $isVisible ->
            [true] Lesezeichenleiste ausblenden
           *[other] Lesezeichenleiste anzeigen
        }
bookmarks-search =
    .label = Lesezeichen durchsuchen
bookmarks-tools =
    .label = Lesezeichen-Werkzeuge
bookmarks-subview-edit-bookmark =
    .label = Dieses Lesezeichen bearbeiten…
bookmarks-toolbar =
    .toolbarname = Lesezeichenleiste
    .accesskey = L
    .aria-label = Lesezeichen
bookmarks-toolbar-menu =
    .label = Lesezeichenleiste
bookmarks-toolbar-placeholder =
    .title = Lesezeichenleisten-Elemente
bookmarks-toolbar-placeholder-button =
    .label = Lesezeichenleisten-Elemente
bookmarks-subview-bookmark-tab =
    .label = Lesezeichen für aktuellen Tab hinzufügen…
library-bookmarks-menu =
    .label = Lesezeichen
repair-text-encoding-button =
    .label = Textkodierung reparieren
    .tooltiptext = Richtige Textkodierung anhand des Seiteninhalts ermitteln
toolbar-settings-button =
    .label = Einstellungen
    .tooltiptext =
        { PLATFORM() ->
            [macos] Einstellungen öffnen ({ $shortcut })
           *[other] Einstellungen öffnen
        }
toolbar-overflow-customize-button =
    .label = Leiste anpassen…
    .accesskey = a
toolbar-button-email-link =
    .label = Link per E-Mail senden
    .tooltiptext = Link zu dieser Seite per E-Mail senden
toolbar-button-logins =
    .label = Passwörter
    .tooltiptext = Gespeicherte Passwörter anzeigen und verwalten
qrcode-panel-error =
    .message = QR-Code konnte nicht erzeugt werden. Bitte versuchen Sie es erneut.
qrcode-copy-button =
    .label = Kopieren
qrcode-copy-success =
    .message = QR-Code in die Zwischenablage kopiert.
qrcode-copy-error =
    .message = QR-Code konnte nicht kopiert werden.
qrcode-save-button =
    .label = Speichern
qrcode-window-title = QR-Code
qrcode-dialog-title = QR-Code
qrcode-image =
    .aria-label = QR-Code
qrcode-close-button =
    .aria-label = Schließen
toolbar-button-save-page =
    .label = Seite speichern
    .tooltiptext = Diese Seite speichern ({ $shortcut })
toolbar-button-open-file =
    .label = Datei öffnen
    .tooltiptext = Eine Datei öffnen ({ $shortcut })
toolbar-button-synced-tabs =
    .label = Synchronisierte Tabs
    .tooltiptext = Tabs von anderen Geräten anzeigen
toolbar-button-send-tab =
    .label = Tab senden
    .tooltiptext = Aktuellen Tab an ein anderes Gerät senden
toolbar-button-new-private-window =
    .label = Neues Inkognito-Fenster
    .tooltiptext = Neues Inkognito-Fenster öffnen ({ $shortcut })
toolbar-button-share-tab =
    .label = Teilen
    .tooltiptext = Diese Seite teilen
toolbar-button-tab-groups =
    .label = Ordner
    .tooltiptext = Ihre Ordner anzeigen
eme-notifications-drm-content-playing = Einige Audio- oder Videoinhalte auf dieser Website verwenden DRM-Software, die einschränken kann, was Sie mit { -brand-short-name } damit tun können.
eme-notifications-drm-content-playing-manage = Einstellungen verwalten
eme-notifications-drm-content-playing-manage-accesskey = E
eme-notifications-drm-content-playing-dismiss = Schließen
eme-notifications-drm-content-playing-dismiss-accesskey = S
panel-save-update-username-2 =
    .label = Benutzername
panel-save-update-password-2 =
    .label = Passwort
menu-share-more =
    .label = Mehr…
menu-share-windows =
    .label = Weitere Optionen
menu-share-copy-links =
    .label =
        { $count ->
            [one] Link kopieren
           *[other] { $count } Links kopieren
        }
    .accesskey = L
ui-tour-info-panel-close =
    .tooltiptext = Schließen
popups-infobar-allow2 =
    .label = Pop-ups und Weiterleitungen durch Dritte für { $uriHost } erlauben
    .accesskey = P
popups-infobar-dont-show-message2 =
    .label = Diese Meldung nicht anzeigen, wenn Pop-ups oder Weiterleitungen durch Dritte blockiert werden
    .accesskey = D
edit-popup-settings2 =
    .label = Einstellungen für Pop-ups und Weiterleitungen durch Dritte verwalten…
    .accesskey = E
picture-in-picture-hide-toggle =
    .label = Bild-im-Bild-Schalter ausblenden
    .accesskey = a
picture-in-picture-move-toggle-right =
    .label = Bild-im-Bild-Schalter nach rechts verschieben
    .accesskey = r
picture-in-picture-move-toggle-left =
    .label = Bild-im-Bild-Schalter nach links verschieben
    .accesskey = l
navbar-accessible =
    .aria-label = Navigation
navbar-downloads =
    .label = Downloads
navbar-overflow-2 =
    .tooltiptext = Weitere Werkzeuge
navbar-print =
    .label = Drucken
    .tooltiptext = Diese Seite drucken… ({ $shortcut })
navbar-home =
    .label = Startseite
    .tooltiptext = { -brand-short-name }-Startseite
navbar-library =
    .label = Bibliothek
    .tooltiptext = Verlauf, gespeicherte Lesezeichen und mehr anzeigen
navbar-search =
    .title = Suchen
tabs-toolbar =
    .aria-label = Browser-Tabs
tabs-toolbar-new-tab =
    .label = Neuer Tab
tabs-toolbar-list-all-tabs =
    .label = Alle Tabs auflisten
    .tooltiptext = Alle Tabs auflisten
pinned-tabs-drop-indicator = Tab zum Anheften hier ablegen
restore-session-startup-suggestion-message = <strong>Vorherige Tabs öffnen?</strong> Sie können Ihre vorherige Sitzung im Anwendungsmenü <img data-l10n-name="icon"/> von { -brand-short-name } unter „Verlauf“ wiederherstellen.
restore-session-startup-suggestion-button = Zeigen, wie es geht
filepicker-blocked-infobar = Ihre Organisation hat den Zugriff auf lokale Dateien auf diesem Computer blockiert
data-reporting-notification-message = { -brand-short-name } sendet automatisch einige Daten an { -vendor-short-name }, um Ihre Nutzungserfahrung zu verbessern.
data-reporting-notification-button =
    .label = Festlegen, was geteilt wird
    .accesskey = F
private-browsing-indicator-label = Inkognito-Modus
private-browsing-indicator-tooltip =
    .tooltiptext = Inkognito-Modus
content-analysis-indicator-tooltip =
    .tooltiptext = Schutz vor Datenverlust (DLP) durch { $agentName }. Für weitere Informationen klicken.
content-analysis-panel-title = Datenschutz
content-analysis-panel-text-styled = Ihre Organisation verwendet <b>{ $agentName }</b>, um vor Datenverlust zu schützen. <a data-l10n-name="info">Weitere Informationen</a>
unified-extensions-button =
    .label = Erweiterungen
    .tooltiptext = Erweiterungen
unified-extensions-button-permissions-needed =
    .label = Erweiterungen
    .tooltiptext =
        Erweiterungen
        Berechtigungen erforderlich
unified-extensions-button-quarantined =
    .label = Erweiterungen
    .tooltiptext =
        Erweiterungen
        Einige Erweiterungen sind nicht erlaubt
unified-extensions-button-blocklisted =
    .label = Erweiterungen
    .tooltiptext =
        Erweiterungen
        Einige Erweiterungen sind deaktiviert
reset-pbm-toolbar-button2 =
    .label = Inkognito-Sitzung löschen
    .tooltiptext = Inkognito-Sitzung löschen
reset-pbm-panel-heading2 = Daten löschen und eine neue Inkognito-Sitzung starten?
reset-pbm-panel-description2 = Verlauf, Cookies und alle anderen Website-Daten werden gelöscht, ohne das Inkognito-Fenster zu schließen.
reset-pbm-panel-always-ask-checkbox =
    .label = Immer nachfragen
    .accesskey = I
reset-pbm-panel-cancel-button =
    .label = Abbrechen
    .accesskey = A
reset-pbm-panel-confirm-button2 =
    .label = Inkognito-Sitzung löschen
    .accesskey = l
reset-pbm-panel-complete = Daten der Inkognito-Sitzung gelöscht
refresh-blocked-refresh-label = { -brand-short-name } hat das automatische Neuladen dieser Seite verhindert.
refresh-blocked-redirect-label = { -brand-short-name } hat die automatische Weiterleitung dieser Seite auf eine andere Seite verhindert.
refresh-blocked-allow =
    .label = Erlauben
    .accesskey = E
firefox-relay-offer-why-to-use-relay = Unsere sicheren, einfach zu verwendenden Masken schützen Ihre Identität und verhindern Spam, indem sie Ihre E-Mail-Adresse verbergen.
firefox-relay-offer-what-relay-provides = Alle an Ihre E-Mail-Masken gesendeten E-Mails werden an <strong>{ $useremail }</strong> weitergeleitet (es sei denn, Sie blockieren sie).
firefox-relay-offer-legal-notice = Durch Klicken auf „E-Mail-Maske verwenden“ stimmen Sie den <label data-l10n-name="tos-url">Nutzungsbedingungen</label> und dem <label data-l10n-name="privacy-url">Datenschutzhinweis</label> zu.
firefox-relay-offer-legal-notice-1 = Durch die Registrierung und das Erstellen einer E-Mail-Maske stimmen Sie den <label data-l10n-name="tos-url">Nutzungsbedingungen</label> und dem <label data-l10n-name="privacy-url">Datenschutzhinweis</label> zu.
popup-notification-addon-install-unsigned =
    .value = (Nicht verifiziert)
popup-notification-xpinstall-prompt-learn-more = Weitere Informationen zur sicheren Installation von Add-ons
popup-notification-xpinstall-prompt-block-url = Details anzeigen
popup-notification-addon-privatebrowsing-checkbox2 =
    .label = Ausführen der Erweiterung in Inkognito-Fenstern erlauben
    .accesskey = k
popup-notification-addon-technical-and-interaction-checkbox =
    .label = Technische Daten und Interaktionsdaten mit dem Entwickler der Erweiterung teilen
    .accesskey = T
popup-warning-message =
    { $popupCount ->
        [1] { -brand-short-name } hat diese Website daran gehindert, ein Pop-up-Fenster zu öffnen.
       *[other] { -brand-short-name } hat diese Website daran gehindert, { $popupCount } Pop-up-Fenster zu öffnen.
    }
redirect-warning-with-popup-message =
    { $popupCount ->
        [0] { -brand-short-name } hat diese Website an einer Weiterleitung gehindert.
        [1] { -brand-short-name } hat diese Website daran gehindert, ein Pop-up-Fenster zu öffnen und Sie weiterzuleiten.
       *[other] { -brand-short-name } hat diese Website daran gehindert, { $popupCount } Pop-up-Fenster zu öffnen und Sie weiterzuleiten.
    }
popup-warning-exceeded-message =
    { $popupCount ->
       *[other] { -brand-short-name } hat diese Website daran gehindert, mehr als { $popupCount } Pop-up-Fenster zu öffnen.
    }
popup-warning-exceeded-with-redirect-message =
    { $popupCount ->
       *[other] { -brand-short-name } hat diese Website daran gehindert, mehr als { $popupCount } Pop-up-Fenster zu öffnen und Sie weiterzuleiten.
    }
popup-warning-button =
    .label =
        { PLATFORM() ->
            [windows] Einstellungen
           *[other] Einstellungen
        }
    .accesskey =
        { PLATFORM() ->
            [windows] E
           *[other] E
        }
popup-show-popup-menuitem =
    .label = „{ $popupURI }“ anzeigen
popup-trigger-redirect-menuitem =
    .label = „{ $redirectURI }“ anzeigen
file-picker-failed-open = Der Windows-Dateidialog konnte nicht geöffnet werden. Es konnte keine Datei und kein Ordner ausgewählt werden.
file-picker-failed-save-somewhere = Der Windows-Dateidialog konnte nicht geöffnet werden. Die Datei wird unter { $path } gespeichert.
file-picker-failed-save-nowhere = Der Windows-Dateidialog konnte nicht geöffnet werden. Es wurde kein Standardordner gefunden, daher wird die Datei nicht gespeichert.
file-picker-crashed-open = Der Windows-Dateidialog ist abgestürzt. Es konnte keine Datei und kein Ordner ausgewählt werden.
file-picker-crashed-save-somewhere = Der Windows-Dateidialog ist abgestürzt. Die Datei wird unter { $path } gespeichert.
file-picker-crashed-save-nowhere = Der Windows-Dateidialog ist abgestürzt. Es wurde kein Standardordner gefunden, daher wird die Datei nicht gespeichert.
file-picker-crashed-show-in-folder =
    .label = In Ordner anzeigen
    .accessKey = O
onboarding-aw-finish-setup-button =
    .label = Einrichtung abschließen
    .tooltiptext = Einrichtung von { -brand-short-name } abschließen
onboarding-checklist-button-label = Einrichtung abschließen
urlbar-trust-icon-notsecure-label = Nicht sicher
trustpanel-etp-label-enabled = Verbesserter Tracking-Schutz ist aktiviert
trustpanel-etp-label-disabled = Verbesserter Tracking-Schutz ist deaktiviert
trustpanel-etp-toggle-on =
    .aria-label = Verbesserter Tracking-Schutz: Aktiviert für { $host }
trustpanel-etp-toggle-off =
    .aria-label = Verbesserter Tracking-Schutz: Deaktiviert für { $host }
trustpanel-etp-description-enabled = Falls auf dieser Website etwas nicht funktioniert, können Sie versuchen, den Schutz zu deaktivieren.
trustpanel-etp-description-disabled = { -brand-product-name } ist der Meinung, dass Unternehmen Sie weniger verfolgen sollten. Bei aktiviertem Schutz werden so viele Tracker wie möglich blockiert.
trustpanel-connection-label-secure = Verbindung sicher
trustpanel-connection-label-insecure = Verbindung nicht sicher
trustpanel-header-enabled = { -brand-product-name } passt auf
trustpanel-description-enabled2 = Sie sind geschützt. Falls uns etwas auffällt, informieren wir Sie.
trustpanel-header-enabled-insecure = Vorsicht auf dieser Website
trustpanel-description-enabled-insecure = { -brand-product-name } hat etwas Verdächtiges bemerkt.
trustpanel-header-disabled = Sie haben den Schutz deaktiviert
trustpanel-description-disabled = { -brand-product-name } schützt Sie hier nicht. Wir empfehlen, den Schutz wieder zu aktivieren.
trustpanel-clear-cookies-button = Cookies und Website-Daten löschen
trustpanel-privacy-link = Datenschutzeinstellungen
trustpanel-clear-cookies-header =
    .title = Cookies und Website-Daten für { $host } löschen
trustpanel-clear-cookies-description = Durch das Löschen von Cookies und Website-Daten werden Sie möglicherweise von Websites abgemeldet und Warenkörbe geleert.
trustpanel-clear-cookies-subview-button-clear = Löschen
trustpanel-clear-cookies-subview-button-cancel = Abbrechen
trustpanel-site-information-header =
    .title = Verbindungsschutz für { $host }
trustpanel-siteinformation-morelink = Weitere Website-Informationen
trustpanel-blocker-see-all = Alle anzeigen
trustpanel-blocker-header =
    .title = Tracking-Schutz für { $host }
trustpanel-blocker-section-header2 =
    { $count ->
        [one] <span data-l10n-name="count">{ $count }</span> Tracker auf dieser Website blockiert
       *[other] <span data-l10n-name="count">{ $count }</span> Tracker auf dieser Website blockiert
    }
trustpanel-blocker-description = { -brand-product-name } ist der Meinung, dass Unternehmen Sie weniger verfolgen sollten. Deshalb werden so viele Tracker wie möglich blockiert.
trustpanel-blocked-header = { -brand-product-name } hat Folgendes für Sie blockiert:
trustpanel-tracking-header = { -brand-product-name } hat Folgendes erlaubt, damit Websites funktionieren:
trustpanel-tracking-description = Ohne Tracker funktionieren einige Schaltflächen, Formulare und Anmeldefelder möglicherweise nicht.
trustpanel-insecure-section-header = Ihre Verbindung ist nicht sicher
trustpanel-insecure-description = Die Daten, die Sie an diese Website senden, sind nicht verschlüsselt. Sie könnten eingesehen, gestohlen oder verändert werden.
trustpanel-list-label-tracking-cookies =
    { $count ->
        [one] { $count } Cookie zur seitenübergreifenden Aktivitätenverfolgung
       *[other] { $count } Cookies zur seitenübergreifenden Aktivitätenverfolgung
    }
trustpanel-list-label-tracking-content = Inhalte zur Aktivitätenverfolgung
trustpanel-list-label-fingerprinter =
    { $count ->
        [one] { $count } Identifizierer (Fingerprinter)
       *[other] { $count } Identifizierer (Fingerprinter)
    }
trustpanel-list-label-social-tracking =
    { $count ->
        [one] { $count } Social-Media-Tracker
       *[other] { $count } Social-Media-Tracker
    }
trustpanel-list-label-cryptominer =
    { $count ->
        [one] { $count } Krypto-Miner
       *[other] { $count } Krypto-Miner
    }
trustpanel-social-tracking-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Social-Media-Tracker blockiert
       *[other] { -brand-product-name } hat { $count } Social-Media-Tracker blockiert
    }
trustpanel-social-tracking-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Social-Media-Tracker erlaubt
       *[other] { -brand-product-name } hat { $count } Social-Media-Tracker erlaubt
    }
trustpanel-tracking-cookies-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Cookie zur seitenübergreifenden Aktivitätenverfolgung blockiert
       *[other] { -brand-product-name } hat { $count } Cookies zur seitenübergreifenden Aktivitätenverfolgung blockiert
    }
trustpanel-tracking-cookies-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Cookie zur seitenübergreifenden Aktivitätenverfolgung erlaubt
       *[other] { -brand-product-name } hat { $count } Cookies zur seitenübergreifenden Aktivitätenverfolgung erlaubt
    }
trustpanel-tracking-content-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Tracker blockiert
       *[other] { -brand-product-name } hat { $count } Tracker blockiert
    }
trustpanel-tracking-content-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Tracker erlaubt
       *[other] { -brand-product-name } hat { $count } Tracker erlaubt
    }
trustpanel-tracking-content-tab-list-header = Diese Websites versuchen, Ihre Aktivitäten zu verfolgen:
trustpanel-fingerprinter-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Identifizierer (Fingerprinter) blockiert
       *[other] { -brand-product-name } hat { $count } Identifizierer (Fingerprinter) blockiert
    }
trustpanel-fingerprinter-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Identifizierer (Fingerprinter) erlaubt
       *[other] { -brand-product-name } hat { $count } Identifizierer (Fingerprinter) erlaubt
    }
trustpanel-fingerprinter-list-header = Diese Websites versuchen, Sie anhand eines digitalen Fingerabdrucks zu identifizieren:
trustpanel-cryptominer-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Krypto-Miner blockiert
       *[other] { -brand-product-name } hat { $count } Krypto-Miner blockiert
    }
trustpanel-cryptominer-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } hat { $count } Krypto-Miner erlaubt
       *[other] { -brand-product-name } hat { $count } Krypto-Miner erlaubt
    }
trustpanel-cryptominer-tab-list-header = Diese Websites versuchen, Kryptowährungen zu schürfen:
trustpanel-breachalerts-anonymous-breached-header = Haben Sie ein Konto auf dieser Website?
trustpanel-breachalerts-anonymous-breached-description = { -brand-product-name } hat festgestellt, dass es auf dieser Website in den letzten 12 Monaten ein Datenleck gab. Finden Sie heraus, ob Sie betroffen sind.
trustpanel-breachalerts-anonymous-breached-button-dismiss = Schließen
trustpanel-breachalerts-anonymous-breached-button-check-monitor = Kostenlose Prüfung starten
reduced-protection-infobar-message = <strong>Funktioniert die Website nicht richtig?</strong> Laden Sie die Seite neu, um den Tracking-Schutz vorübergehend zu verringern.
reduced-protection-infobar-reload-button = Neu laden
    .accesskey = N
reduced-protection-infobar-never-show-button = Nicht mehr anzeigen
    .accesskey = a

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

qrcode-save-filename-base = qrcode
# Variables:
#  $domain (String): The current page's domain used in the suggested filename.
qrcode-save-filename-with-domain-base = qrcode-{ $domain }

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
