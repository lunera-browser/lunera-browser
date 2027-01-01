# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-application-preferences =
    .label = Einstellungen
menu-application-settings =
    .label = Einstellungen…
menu-application-set-as-default =
    .label = { -brand-shorter-name } als Standardbrowser festlegen
menu-application-services =
    .label = Dienste
menu-application-hide-this =
    .label = { -brand-shorter-name } ausblenden
menu-application-hide-other =
    .label = Andere ausblenden
menu-application-show-all =
    .label = Alle einblenden
menu-application-touch-bar =
    .label = Touch Bar anpassen…
menu-quit =
    .label =
        { PLATFORM() ->
            [windows] Beenden
           *[other] Beenden
        }
    .accesskey =
        { PLATFORM() ->
            [windows] B
           *[other] B
        }
menu-quit-mac =
    .label = { -brand-shorter-name } beenden
menu-about =
    .label = Über { -brand-shorter-name }
    .accesskey = Ü
menu-file =
    .label = Datei
    .accesskey = D
menu-file-new-tab =
    .label = Neuer Tab
    .accesskey = T
menu-file-new-container-tab =
    .label = Neuer Container-Tab
    .accesskey = C
menu-file-new-window =
    .label = Neues Fenster
    .accesskey = N
menu-file-new-private-window =
    .label = Neues privates Fenster
    .accesskey = I
menu-file-open-location =
    .label = Adresse öffnen…
menu-file-open-file =
    .label = Datei öffnen…
    .accesskey = f
menu-file-close-tab =
    .label =
        { $tabCount ->
            [1] Tab schließen
           *[other] { $tabCount } Tabs schließen
        }
    .accesskey = s
menu-file-close-window =
    .label = Fenster schließen
    .accesskey = l
menu-file-save-page =
    .label = Seite speichern unter…
    .accesskey = u
menu-file-email-link =
    .label = Link per E-Mail senden…
    .accesskey = E
menu-file-share-url =
    .label = Teilen
    .accesskey = e
menu-file-share-qrcode =
    .label = QR-Code erzeugen…
    .accesskey = Q
menu-file-share-qrcode2 =
    .label = QR-Code erzeugen
    .accesskey = Q
menu-file-print-setup =
    .label = Seite einrichten…
    .accesskey = h
menu-file-print =
    .label = Drucken…
    .accesskey = D
menu-file-import-from-another-browser =
    .label = Aus anderem Browser importieren…
    .accesskey = A
menu-file-go-offline =
    .label = Offline arbeiten
    .accesskey = O
menu-edit =
    .label = Bearbeiten
    .accesskey = B
menu-edit-find-in-page =
    .label = Auf der Seite suchen…
    .accesskey = S
menu-edit-find-again =
    .label = Weitersuchen
    .accesskey = W
menu-edit-bidi-switch-text-direction =
    .label = Textrichtung ändern
    .accesskey = x
menu-view =
    .label = Ansicht
    .accesskey = A
menu-view-toolbars-menu =
    .label = Leisten
    .accesskey = L
menu-view-customize-toolbar2 =
    .label = Symbolleiste anpassen…
    .accesskey = p
menu-view-sidebar =
    .label = Seitenleiste
    .accesskey = e
menu-view-bookmarks =
    .label = Lesezeichen
menu-view-history-button =
    .label = Verlauf
menu-view-synced-tabs-sidebar =
    .label = Synchronisierte Tabs
menu-view-full-zoom =
    .label = Zoom
    .accesskey = Z
menu-view-full-zoom-enlarge =
    .label = Vergrößern
    .accesskey = V
menu-view-full-zoom-reduce =
    .label = Verkleinern
    .accesskey = k
menu-view-full-zoom-actual-size =
    .label = Originalgröße
    .accesskey = O
menu-view-full-zoom-toggle =
    .label = Nur Text zoomen
    .accesskey = T
menu-view-page-style-menu =
    .label = Webseiten-Stil
    .accesskey = W
menu-view-page-style-no-style =
    .label = Kein Stil
    .accesskey = K
menu-view-page-basic-style =
    .label = Standard-Stil der Seite
    .accesskey = S
menu-view-repair-text-encoding =
    .label = Textkodierung reparieren
    .accesskey = k
menu-view-enter-full-screen =
    .label = Vollbild
    .accesskey = V
menu-view-exit-full-screen =
    .label = Vollbild beenden
    .accesskey = V
menu-view-full-screen =
    .label = Vollbild
    .accesskey = V
menu-view-enter-readerview =
    .label = Leseansicht öffnen
    .accesskey = a
menu-view-close-readerview =
    .label = Leseansicht schließen
    .accesskey = a
menu-view-show-all-tabs =
    .label = Alle Tabs anzeigen
    .accesskey = T
menu-view-bidi-switch-page-direction =
    .label = Seitenrichtung ändern
    .accesskey = r
menu-history =
    .label = Verlauf
    .accesskey = V
menu-history-show-all-history =
    .label = Gesamten Verlauf anzeigen
menu-history-clear-recent-history =
    .label = Neuesten Verlauf löschen…
menu-history-synced-tabs =
    .label = Synchronisierte Tabs
menu-history-restore-last-session =
    .label = Vorherige Sitzung wiederherstellen
menu-history-hidden-tabs =
    .label = Ausgeblendete Tabs
menu-history-undo-menu =
    .label = Kürzlich geschlossene Tabs
menu-history-undo-window-menu =
    .label = Kürzlich geschlossene Fenster
menu-history-search =
    .label = Verlauf durchsuchen
menu-bookmarks-menu =
    .label = Lesezeichen
    .accesskey = L
menu-bookmarks-manage =
    .label = Lesezeichen verwalten
menu-bookmark-tab =
    .label = Lesezeichen für aktuellen Tab hinzufügen…
menu-edit-bookmark =
    .label = Dieses Lesezeichen bearbeiten…
menu-bookmarks-search =
    .label = Lesezeichen durchsuchen
menu-bookmarks-all-tabs =
    .label = Lesezeichen für alle Tabs hinzufügen…
menu-bookmarks-toolbar =
    .label = Lesezeichenleiste
menu-bookmarks-other =
    .label = Weitere Lesezeichen
menu-bookmarks-mobile =
    .label = Mobile Lesezeichen
menu-profiles-menu =
    .label = Profile
    .accesskey = P
menu-profiles-manage-profiles =
    .label = Profile verwalten
menu-profiles-new-profile =
    .label = Neues Profil
menu-profiles-current =
    .label = { $profileName } (aktuell)
menu-tools =
    .label = Extras
    .accesskey = x
menu-tools-downloads =
    .label = Downloads
    .accesskey = D
menu-tools-extensions-and-themes =
    .label = Erweiterungen und Themes
    .accesskey = E
menu-tools-fxa-sign-in2 =
    .label = Anmelden
    .accesskey = A
menu-tools-turn-on-sync2 =
    .label = Synchronisation aktivieren…
    .accesskey = n
menu-tools-sync-now =
    .label = Jetzt synchronisieren
    .accesskey = J
menu-tools-fxa-re-auth =
    .label = Erneut mit { -brand-product-name } verbinden…
    .accesskey = v
menu-tools-browser-tools =
    .label = Browser-Werkzeuge
    .accesskey = B
menu-tools-task-manager =
    .label = Task-Manager
    .accesskey = T
menu-tools-page-source =
    .label = Seitenquelltext anzeigen
    .accesskey = q
menu-tools-page-info =
    .label = Seiteninformationen
    .accesskey = i
menu-settings =
    .label = Einstellungen
    .accesskey =
        { PLATFORM() ->
            [windows] s
           *[other] s
        }
menu-tools-layout-debugger =
    .label = Layout-Debugger
    .accesskey = L
menu-window-menu =
    .label = Fenster
menu-window-bring-all-to-front =
    .label = Alle nach vorne bringen
menu-help =
    .label = Hilfe
    .accesskey = H
menu-get-help =
    .label = Hilfe erhalten
    .accesskey = H
menu-help-more-troubleshooting-info =
    .label = Weitere Informationen zur Fehlerbehebung
    .accesskey = W
menu-help-share-ideas =
    .label = Ideen und Feedback teilen…
    .accesskey = I
menu-help-enter-troubleshoot-mode2 =
    .label = Fehlerbehebungsmodus…
    .accesskey = F
menu-help-exit-troubleshoot-mode =
    .label = Fehlerbehebungsmodus deaktivieren
    .accesskey = F
menu-help-switch-device =
    .label = Auf ein neues Gerät umsteigen
    .accesskey = A
menu-help-report-deceptive-site =
    .label = Betrügerische Website melden…
    .accesskey = B
menu-help-not-deceptive =
    .label = Das ist keine betrügerische Website…
    .accesskey = b
menu-report-broken-site =
    .label = Problem mit Website melden

### en-US

# NOTE: For English locales, strings in this file should be in APA-style Title Case.
# See https://apastyle.apa.org/style-grammar-guidelines/capitalization/title-case
#
# NOTE: For Engineers, please don't reuse these strings outside of the menubar.

## Application Menu (macOS only)

##

## File Menu

## Edit Menu

## View Menu

## These should match what Safari and other Apple applications
## use on macOS.

## These menu items may use the same accesskey.

##

## History Menu

## Bookmarks Menu

## Profiles Menu

## Tools Menu

## Window Menu

## Help Menu

# NOTE: For Engineers, any additions or changes to Help menu strings should
# also be reflected in the related strings in appmenu.ftl. Those strings, by
# convention, will have the same ID as these, but prefixed with "app".
# Example: appmenu-get-help
#
# These strings are duplicated to allow for different casing depending on
# where the strings appear.
