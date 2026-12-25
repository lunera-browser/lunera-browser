# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

addons-page-title = Add-ons-Verwaltung
search-header =
    .placeholder = Auf addons.mozilla.org suchen
    .searchbuttonlabel = Suchen
list-empty-get-extensions-message = Erweiterungen und Themes erhalten Sie auf <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-get-dictionaries-message = Wörterbücher erhalten Sie auf <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-get-language-packs-message = Sprachpakete erhalten Sie auf <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-installed =
    .value = Sie haben keine Add-ons dieses Typs installiert
list-empty-available-updates =
    .value = Keine Updates gefunden
list-empty-recent-updates =
    .value = Sie haben in letzter Zeit keine Add-ons aktualisiert
list-empty-find-updates =
    .label = Nach Updates suchen
list-empty-button =
    .label = Weitere Informationen zu Add-ons
help-button = Hilfe zu Add-ons
sidebar-help-button-title =
    .title = Hilfe zu Add-ons
addons-settings-button = { -brand-short-name }-Einstellungen
sidebar-settings-button-title =
    .title = { -brand-short-name }-Einstellungen
show-unsigned-extensions-button =
    .label = Einige Erweiterungen konnten nicht verifiziert werden
show-all-extensions-button =
    .label = Alle Erweiterungen anzeigen
detail-last-updated =
    .label = Zuletzt aktualisiert
addon-detail-description-expand = Mehr anzeigen
addon-detail-description-collapse = Weniger anzeigen
detail-contributions-description = Der Entwickler dieses Add-ons bittet Sie, die weitere Entwicklung mit einem kleinen Beitrag zu unterstützen.
detail-contributions-button = Unterstützen
    .title = Zur Entwicklung dieses Add-ons beitragen
    .accesskey = U
detail-update-type =
    .value = Automatische Updates
detail-update-default =
    .label = Standard
    .tooltiptext = Updates nur automatisch installieren, wenn dies der Standard ist
detail-update-automatic =
    .label = Ein
    .tooltiptext = Updates automatisch installieren
detail-update-manual =
    .label = Aus
    .tooltiptext = Updates nicht automatisch installieren
detail-private-browsing-label = In Inkognito-Fenstern ausführen
detail-private-disallowed-label = In Inkognito-Fenstern nicht erlaubt
detail-private-disallowed-description2 = Diese Erweiterung wird im Inkognito-Modus nicht ausgeführt. <a data-l10n-name="learn-more">Weitere Informationen</a>
detail-private-required-label = Erfordert Zugriff auf Inkognito-Fenster
detail-private-required-description2 = Diese Erweiterung hat im Inkognito-Modus Zugriff auf Ihre Online-Aktivitäten. <a data-l10n-name="learn-more">Weitere Informationen</a>
detail-private-browsing-on =
    .label = Erlauben
    .tooltiptext = Im Inkognito-Modus aktivieren
detail-private-browsing-off =
    .label = Nicht erlauben
    .tooltiptext = Im Inkognito-Modus deaktivieren
detail-home =
    .label = Startseite
detail-home-value =
    .value = { detail-home.label }
detail-repository =
    .label = Add-on-Profil
detail-repository-value =
    .value = { detail-repository.label }
detail-check-for-updates =
    .label = Nach Updates suchen
    .accesskey = N
    .tooltiptext = Nach Updates für dieses Add-on suchen
detail-show-preferences =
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
    .tooltiptext =
        { PLATFORM() ->
            [windows] Einstellungen dieses Add-ons ändern
           *[other] Einstellungen dieses Add-ons ändern
        }
detail-rating =
    .value = Bewertung
addon-restart-now =
    .label = Jetzt neu starten
disabled-unsigned-heading =
    .value = Einige Add-ons wurden deaktiviert
disabled-unsigned-description =
    Die folgenden Add-ons wurden nicht für die Verwendung in { -brand-short-name } verifiziert. Sie können
    <label data-l10n-name="find-addons">Ersatz suchen</label> oder den Entwickler bitten, sie verifizieren zu lassen.
disabled-unsigned-learn-more = Erfahren Sie mehr über unsere Bemühungen, Ihnen Sicherheit im Internet zu bieten.
disabled-unsigned-devinfo =
    Entwickler, die ihre Add-ons verifizieren lassen möchten, finden Informationen in unserem
    <label data-l10n-name="learn-more">Handbuch</label>.
plugin-deprecation-description = Fehlt etwas? Einige Plugins werden von { -brand-short-name } nicht mehr unterstützt. <label data-l10n-name="learn-more">Weitere Informationen</label>
legacy-warning-show-legacy = Veraltete Erweiterungen anzeigen
legacy-extensions =
    .value = Veraltete Erweiterungen
legacy-extensions-description = Diese Erweiterungen entsprechen nicht den aktuellen Standards von { -brand-short-name } und wurden daher deaktiviert. <label data-l10n-name="legacy-learn-more">Weitere Informationen zu den Änderungen bei Add-ons</label>
private-browsing-description2 =
    { -brand-short-name } ändert, wie Erweiterungen im Inkognito-Modus funktionieren. Neue Erweiterungen, die Sie zu
    { -brand-short-name } hinzufügen, werden standardmäßig nicht in Inkognito-Fenstern ausgeführt. Wenn Sie es nicht in den Einstellungen erlauben,
    funktioniert die Erweiterung im Inkognito-Modus nicht und hat dort keinen Zugriff auf Ihre
    Online-Aktivitäten. So bleiben Ihre Aktivitäten im Inkognito-Modus privat.
    <label data-l10n-name="private-browsing-learn-more">Weitere Informationen zum Verwalten von Erweiterungseinstellungen</label>
addon-category-discover = Empfehlungen
addon-category-discover-title =
    .title = Empfehlungen
addon-category-extension = Erweiterungen
addon-category-extension-title =
    .title = Erweiterungen
addon-category-dictionary = Wörterbücher
addon-category-dictionary-title =
    .title = Wörterbücher
addon-category-locale = Sprachen
addon-category-locale-title =
    .title = Sprachen
addon-category-available-updates = Verfügbare Updates
addon-category-available-updates-title =
    .title = Verfügbare Updates
addon-category-recent-updates = Letzte Updates
addon-category-recent-updates-title =
    .title = Letzte Updates
addon-category-sitepermission = Website-Berechtigungen
addon-category-sitepermission-title =
    .title = Website-Berechtigungen
addon-sitepermission-host = Website-Berechtigungen für { $host }
extensions-warning-safe-mode3 =
    .message = Alle Add-ons wurden durch den Fehlerbehebungsmodus deaktiviert.
extensions-warning-check-compatibility2 =
    .message = Die Überprüfung der Add-on-Kompatibilität ist deaktiviert. Möglicherweise haben Sie inkompatible Add-ons.
extensions-warning-check-compatibility-button = Aktivieren
    .title = Überprüfung der Add-on-Kompatibilität aktivieren
extensions-warning-update-security2 =
    .message = Die Sicherheitsüberprüfung von Add-on-Updates ist deaktiviert. Updates könnten Ihre Sicherheit gefährden.
extensions-warning-update-security-button = Aktivieren
    .title = Sicherheitsüberprüfung von Add-on-Updates aktivieren
extensions-warning-imported-addons2 =
    .message = Bitte schließen Sie die Installation der Erweiterungen ab, die in { -brand-short-name } importiert wurden.
extensions-warning-imported-addons-button = Erweiterungen installieren
addon-updates-check-for-updates = Nach Updates suchen
    .accesskey = N
addon-updates-view-updates = Letzte Updates anzeigen
    .accesskey = L
addon-updates-update-addons-automatically = Add-ons automatisch aktualisieren
    .accesskey = A
addon-updates-reset-updates-to-automatic = Alle Add-ons auf automatische Updates zurücksetzen
    .accesskey = z
addon-updates-reset-updates-to-manual = Alle Add-ons auf manuelle Updates zurücksetzen
    .accesskey = z
addon-updates-updating = Add-ons werden aktualisiert
addon-updates-installed = Ihre Add-ons wurden aktualisiert.
addon-updates-none-found = Keine Updates gefunden
addon-updates-manual-updates-found = Verfügbare Updates anzeigen
addon-install-from-file = Add-on aus Datei installieren…
    .accesskey = i
addon-install-or-update-from-file = Add-on aus Datei installieren oder aktualisieren…
    .accesskey = i
addon-install-from-file-dialog-title = Zu installierendes Add-on auswählen
addon-open-about-debugging = Add-ons debuggen
    .accesskey = d
addon-manage-extensions-shortcuts = Tastenkombinationen für Erweiterungen verwalten
    .accesskey = T
shortcuts-no-addons = Sie haben keine Erweiterungen aktiviert.
shortcuts-no-commands = Folgende Erweiterungen haben keine Tastenkombinationen:
shortcuts-input =
    .placeholder = Tastenkombination eingeben
shortcuts-remove-button =
    .aria-label = Tastenkombination entfernen
shortcuts-browserAction2 = Schaltfläche in der Leiste aktivieren
shortcuts-pageAction = Seitenaktion aktivieren
shortcuts-sidebarAction = Seitenleiste ein-/ausblenden
shortcuts-modifier-mac = Mit Strg, Alt oder ⌘
shortcuts-modifier-other = Mit Strg oder Alt
shortcuts-invalid = Ungültige Kombination
shortcuts-letter = Buchstaben eingeben
shortcuts-system = Tastenkombinationen von { -brand-short-name } können nicht überschrieben werden
shortcuts-duplicate = Doppelte Tastenkombination
shortcuts-duplicate-warning-message2 =
    .message = { $shortcut } wird mehrfach als Tastenkombination verwendet. Doppelte Tastenkombinationen können unerwartetes Verhalten verursachen.
shortcuts-exists = Bereits verwendet von { $addon }
shortcuts-card-expand-button =
    { $numberToShow ->
       *[other] { $numberToShow } weitere anzeigen
    }
shortcuts-card-collapse-button = Weniger anzeigen
header-back-button =
    .title = Zurück
discopane-intro3 =
    Mit Erweiterungen und Themes passen Sie { -brand-product-name } an. Sie können den Datenschutz verbessern,
    die Produktivität steigern, Medien aufwerten, das Aussehen von { -brand-product-name } ändern und
    vieles mehr. Diese kleinen Programme werden oft von Dritten entwickelt. Hier ist
    eine Auswahl, die { -brand-short-name } wegen besonderer Sicherheit, Leistung
    und Funktionalität <a data-l10n-name="learn-more-trigger">empfiehlt</a>.
discopane-notice-recommendations2 =
    .message =
        Einige dieser Empfehlungen sind personalisiert. Sie basieren auf anderen
        von Ihnen installierten Erweiterungen, Profileinstellungen und Nutzungsstatistiken.
discopane-notice-learn-more = Weitere Informationen
colorway-removal-notice-message =
    .heading = Ihre Farbwelten-Themes wurden entfernt.
    .message =
        { -brand-product-name } hat die Farbwelten-Sammlung aktualisiert. Alte Versionen
        wurden aus Ihrer Liste „Gespeicherte Themes“ entfernt. Neue Versionen erhalten Sie auf
        der Add-ons-Website.
colorway-removal-notice-learn-more = Weitere Informationen
colorway-removal-notice-button = Aktualisierte Farbwelten-Themes holen
forced-colors-theme-notice =
    .message = Ihre Windows-Kontrasteinstellungen überschreiben die Themes von { -brand-short-name }. Deaktivieren Sie diese Einstellungen, um Themes in { -brand-short-name } zu verwenden.
privacy-policy = Datenschutzerklärung
created-by-author = von <a data-l10n-name="author">{ $author }</a>
user-count = Benutzer: { $dailyUsers }
install-extension-button = Zu { -brand-product-name } hinzufügen
install-theme-button = Theme installieren
manage-addon-button = Verwalten
find-more-addons = Weitere Add-ons suchen
find-more-themes = Weitere Themes suchen
addon-options-button =
    .aria-label = Weitere Optionen
report-addon-button = Melden
remove-addon-button = Entfernen
remove-addon-disabled-button = Kann nicht entfernt werden <a data-l10n-name="link">Warum?</a>
disable-addon-button = Deaktivieren
enable-addon-button = Aktivieren
extension-enable-addon-button-label =
    .aria-label = Aktivieren
preferences-addon-button =
    { PLATFORM() ->
        [windows] Einstellungen
       *[other] Einstellungen
    }
release-notes-addon-button = Versionshinweise
permissions-addon-button = Berechtigungen
extension-enabled-heading = Aktiviert
extension-disabled-heading = Deaktiviert
theme-enabled-heading = Aktiviert
theme-disabled-heading2 = Gespeicherte Themes
plugin-enabled-heading = Aktiviert
plugin-disabled-heading = Deaktiviert
dictionary-enabled-heading = Aktiviert
dictionary-disabled-heading = Deaktiviert
locale-enabled-heading = Aktiviert
locale-disabled-heading = Deaktiviert
sitepermission-enabled-heading = Aktiviert
sitepermission-disabled-heading = Deaktiviert
always-activate-button = Immer aktivieren
never-activate-button = Nie aktivieren
addon-detail-author-label = Autor
addon-detail-last-updated-label = Zuletzt aktualisiert
addon-detail-homepage-label = Startseite
addon-detail-rating-label = Bewertung
install-postponed-message2 =
    .message = Diese Erweiterung wird beim Neustart von { -brand-short-name } aktualisiert.
install-postponed-button = Jetzt aktualisieren
addon-name-disabled = { $name } (deaktiviert)
addon-detail-reviews-link =
    { $numberOfReviews ->
        [one] { $numberOfReviews } Bewertung
       *[other] { $numberOfReviews } Bewertungen
    }
pending-uninstall-description2 =
    .message = { $addon } wurde entfernt.
pending-uninstall-undo-button = Rückgängig
addon-detail-updates-label = Automatische Updates erlauben
addon-detail-updates-radio-default = Standard
addon-detail-updates-radio-on = Ein
addon-detail-updates-radio-off = Aus
addon-detail-update-check-label = Nach Updates suchen
install-update-button = Aktualisieren
addon-detail-group-label-updates =
    .aria-label = { addon-detail-updates-label }
addon-badge-private-browsing-allowed3 =
    .title = In Inkognito-Fenstern erlaubt
addon-detail-private-browsing-help = Wenn erlaubt, hat die Erweiterung im Inkognito-Modus Zugriff auf Ihre Online-Aktivitäten. <a data-l10n-name="learn-more">Weitere Informationen</a>
addon-detail-private-browsing-allow = Erlauben
addon-detail-private-browsing-disallow = Nicht erlauben
addon-detail-group-label-private-browsing =
    .aria-label = { detail-private-browsing-label }
addon-detail-quarantined-domains-label = Auf Websites mit Einschränkungen ausführen
addon-detail-quarantined-domains-help = Wenn erlaubt, hat die Erweiterung Zugriff auf Websites, die von { -vendor-short-name } eingeschränkt wurden. Erlauben Sie dies nur, wenn Sie der Erweiterung vertrauen.
addon-detail-quarantined-domains-allow = Erlauben
addon-detail-quarantined-domains-disallow = Nicht erlauben
addon-detail-group-label-quarantined-domains =
    .aria-label = { addon-detail-quarantined-domains-label }
addon-badge-recommended4 =
    .title = { -brand-short-name } empfiehlt nur Erweiterungen, die Standards für Sicherheit und Leistung erfüllen
addon-badge-line4 =
    .title = Offizielle Erweiterung. Erfüllt Standards für Sicherheit und Leistung
addon-badge-verified4 =
    .title = Diese Erweiterung wurde auf die Einhaltung von Standards für Sicherheit und Leistung überprüft
available-updates-heading = Verfügbare Updates
recent-updates-heading = Letzte Updates
release-notes-loading = Wird geladen…
release-notes-error = Beim Laden der Versionshinweise ist ein Fehler aufgetreten.
addon-permissions-heading = Berechtigungen
addon-permissions-empty2 = Diese Erweiterung benötigt keine Berechtigungen.
addon-permissions-required-label = Erforderlich:
addon-permissions-learnmore = Weitere Informationen zu Berechtigungen
addon-permissions-managed-by-policy = Einige Berechtigungen werden von Ihrer Organisation verwaltet.
recommended-extensions-heading = Empfohlene Erweiterungen
recommended-themes-heading = Empfohlene Themes
addon-sitepermissions-required = Gewährt <span data-l10n-name="hostname">{ $hostname }</span> folgende Berechtigungen:
recommended-theme-1 = Lust auf etwas Eigenes? <a data-l10n-name="link">Eigenes Theme erstellen.</a>
extension-heading = Erweiterungen verwalten
theme-heading = Themes verwalten
plugin-heading = Plugins verwalten
dictionary-heading = Wörterbücher verwalten
locale-heading = Sprachen verwalten
updates-heading = Updates verwalten
sitepermission-heading = Website-Berechtigungen verwalten
discover-heading = { -brand-short-name } anpassen
shortcuts-heading = Tastenkombinationen für Erweiterungen verwalten
default-heading-search-label = Weitere Add-ons suchen
addons-heading-search-input =
    .placeholder = Auf addons.mozilla.org suchen
addons-heading-search-button =
    .title = Auf addons.mozilla.org suchen
    .aria-label = Auf addons.mozilla.org suchen
addon-page-options-button =
    .title = Werkzeuge für alle Add-ons
details-notification-incompatible2 =
    .message = { $name } ist nicht mit { -brand-short-name } { $version } kompatibel.
details-notification-unsigned-and-disabled2 =
    .message = { $name } konnte nicht für die Verwendung in { -brand-short-name } verifiziert werden und wurde deaktiviert.
details-notification-unsigned2 =
    .message = { $name } konnte nicht für die Verwendung in { -brand-short-name } verifiziert werden. Seien Sie vorsichtig.
details-notification-hard-blocked-extension =
    .message = Diese Erweiterung ist wegen eines Richtlinienverstoßes gesperrt und wurde deaktiviert.
details-notification-hard-blocked-other =
    .message = Dieses Add-on ist wegen eines Richtlinienverstoßes gesperrt und wurde deaktiviert.
details-notification-blocked-link2 = Details anzeigen
details-notification-soft-blocked-extension-disabled2 =
    .message = Diese Erweiterung ist eingeschränkt und wurde deaktiviert. Sie können sie aktivieren, dies kann jedoch riskant sein.
details-notification-soft-blocked-extension-enabled2 =
    .message = Diese Erweiterung ist eingeschränkt. Ihre Verwendung kann riskant sein.
details-notification-soft-blocked-other-disabled2 =
    .message = Dieses Add-on ist eingeschränkt und wurde deaktiviert. Sie können es aktivieren, dies kann jedoch riskant sein.
details-notification-soft-blocked-other-enabled2 =
    .message = Dieses Add-on ist eingeschränkt. Seine Verwendung kann riskant sein.
details-notification-softblocked-link2 = Details anzeigen
details-notification-gmp-pending2 =
    .message = { $name } wird in Kürze installiert.
plugins-gmp-license-info = Lizenzinformationen
plugins-gmp-privacy-info = Datenschutzinformationen
plugins-openh264-name = OpenH264-Videocodec, bereitgestellt von Cisco Systems, Inc.
plugins-openh264-description = Dieses Plugin wird automatisch installiert, um die WebRTC-Spezifikation zu erfüllen und WebRTC-Anrufe mit Geräten zu ermöglichen, die den Videocodec H.264 benötigen. Den Quellcode des Codecs und weitere Informationen zur Implementierung finden Sie unter https://www.openh264.org/.
plugins-widevine-name = Widevine-Modul zur Inhaltsentschlüsselung, bereitgestellt von Google Inc.
plugins-widevine-description = Dieses Plugin ermöglicht die Wiedergabe verschlüsselter Medien gemäß der Spezifikation „Encrypted Media Extensions“. Verschlüsselte Medien werden üblicherweise von Websites verwendet, um kostenpflichtige Medieninhalte vor dem Kopieren zu schützen. Weitere Informationen zu Encrypted Media Extensions finden Sie unter https://www.w3.org/TR/encrypted-media/.
addon-permissions-data-collection-heading = Datenerhebung
addon-permissions-data-collection-empty = Laut Entwickler erfordert diese Erweiterung keine Datenerhebung.
addon-data-collection-provided = Angaben vom Entwickler der Erweiterung
addon-data-collection-learnmore = Weitere Informationen zur Datenerhebung
permissions-data-addon-button = Berechtigungen und Daten
mlmodel-extension-label = Verwendet von der Erweiterung { $extensionName }
mlmodel-about-inference = { -brand-short-name } verwendet dies auf about:inference
mlmodel-link-preview = { -brand-short-name } verwendet dies, um bei der Linkvorschau Kernpunkte zu erstellen
mlmodel-pdfjs = { -brand-short-name } verwendet dies, um Alternativtexte für Bilder zu erstellen, die Sie zu PDFs hinzufügen
mlmodel-smart-tab-topic-engine = { -brand-short-name } verwendet dies, um Namen für Ihre Ordner vorzuschlagen
mlmodel-smart-tab-embedding-engine = { -brand-short-name } verwendet dies, um Tabs für Ihre Ordner vorzuschlagen
mlmodel-formfill-engine = { -brand-short-name } verwendet dies, um beim Ausfüllen von Adressformularen zu helfen
addon-category-mlmodel = KI auf dem Gerät
addon-category-mlmodel-title =
    .title = KI auf dem Gerät
mlmodel-heading = KI-Modelle auf dem Gerät verwalten
mlmodel-description = Einige Funktionen und Erweiterungen in { -brand-short-name } nutzen KI-Modelle, die lokal auf Ihrem Gerät arbeiten. Das schützt Ihre Privatsphäre und ist in vielen Fällen schneller. <a data-l10n-name="learn-more">Weitere Informationen</a>
mlmodel-remove-addon-button =
    .aria-label = Entfernen
mlmodel-addon-detail-totalsize-label = Dateigröße
mlmodel-addon-detail-last-used-label = Zuletzt verwendet
mlmodel-addon-detail-used-by-label = Verwendet von
mlmodel-addon-detail-model-card = Modellkarte
mlmodel-addon-detail-model-card-link-label = Auf Hugging Face ansehen

### en-US

## Variables
##   $domain - Domain name where add-ons are available (e.g. addons.mozilla.org)

##

detail-version =
    .label = Version

aboutaddons-sidebar =
    .heading = Add-ons

addon-category-theme = Themes
addon-category-theme-title =
    .title = Themes
addon-category-plugin = Plugins
addon-category-plugin-title =
    .title = Plugins

## These are global warnings

## Strings connected to add-on updates

# This menu item is a checkbox that toggles the default global behavior for
# add-on update checking.

## Specific add-ons can have custom update checking behaviors ("Manually",
## "Automatically", "Use default global behavior"). These menu items reset the
## update checking behavior for all add-ons to the default global behavior
## (which itself is either "Automatically" or "Manually", controlled by the
## extensions-updates-update-addons-automatically.label menu item).

## Status messages displayed when updating add-ons

## Add-on install/debug strings for page options menu

addon-install-from-file-filter-name = Add-ons

## Extension shortcut management

## Recommended add-ons page

## Add-on actions

details-addon-button = Details

addon-detail-version-label = Version

## Pending uninstall message bar

## "sites with restrictions" (internally called "quarantined") are special domains
## where add-ons are normally blocked for security reasons.

## This is the tooltip text for the recommended badges for an extension in about:addons. The
## badge is a small icon displayed next to an extension when it is recommended on AMO.

##

addon-permissions-optional-label = Optional:

## Page headings

## Detail notifications
## Variables:
##   $name (string) - Name of the add-on.

## Gecko Media Plugins (GMPs)

## Headings for the Permissions tab in `about:addons` when the data collection
## feature is enabled.

## Mapping Engine IDs from AI models to how that feature represented by the engine Id is described in the used by section in local model management
