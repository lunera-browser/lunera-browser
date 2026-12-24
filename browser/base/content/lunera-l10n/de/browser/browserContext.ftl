# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

navbar-tooltip-instruction =
    .value =
        { PLATFORM() ->
            [macos] Nach unten ziehen, um den Verlauf anzuzeigen
           *[other] Rechtsklicken oder nach unten ziehen, um den Verlauf anzuzeigen
        }
main-context-menu-back-2 =
    .tooltiptext = Eine Seite zurück ({ $shortcut })
    .aria-label = Zurück
    .accesskey = Z
main-context-menu-back-mac =
    .label = Zurück
    .accesskey = Z
navbar-tooltip-back-2 =
    .value = { main-context-menu-back-2.tooltiptext }
toolbar-button-back-2 =
    .label = { main-context-menu-back-2.aria-label }
main-context-menu-forward-2 =
    .tooltiptext = Eine Seite vor ({ $shortcut })
    .aria-label = Vor
    .accesskey = V
main-context-menu-forward-mac =
    .label = Vor
    .accesskey = V
navbar-tooltip-forward-2 =
    .value = { main-context-menu-forward-2.tooltiptext }
toolbar-button-forward-2 =
    .label = { main-context-menu-forward-2.aria-label }
main-context-menu-reload =
    .aria-label = Neu laden
    .accesskey = N
main-context-menu-reload-mac =
    .label = Neu laden
    .accesskey = N
toolbar-button-reload =
    .label = { main-context-menu-reload.aria-label }
main-context-menu-stop =
    .aria-label = Stopp
    .accesskey = S
main-context-menu-stop-mac =
    .label = Stopp
    .accesskey = S
toolbar-button-stop =
    .label = { main-context-menu-stop.aria-label }
toolbar-button-stop-reload =
    .title = { main-context-menu-reload.aria-label }
toolbar-button-account =
    .label = Konto
    .tooltiptext = Konto
main-context-menu-page-save =
    .label = Seite speichern unter…
    .accesskey = p
main-context-menu-bookmark-page =
    .aria-label = Lesezeichen hinzufügen…
    .accesskey = L
    .tooltiptext = Lesezeichen hinzufügen
main-context-menu-bookmark-page-mac =
    .label = Lesezeichen hinzufügen…
    .accesskey = L
main-context-menu-edit-bookmark-mac =
    .label = Lesezeichen bearbeiten…
    .accesskey = L
main-context-menu-bookmark-page-with-shortcut =
    .aria-label = Lesezeichen hinzufügen…
    .accesskey = L
    .tooltiptext = Lesezeichen hinzufügen ({ $shortcut })
main-context-menu-edit-bookmark =
    .aria-label = Lesezeichen bearbeiten…
    .accesskey = L
    .tooltiptext = Lesezeichen bearbeiten
main-context-menu-edit-bookmark-with-shortcut =
    .aria-label = Lesezeichen bearbeiten…
    .accesskey = L
    .tooltiptext = Lesezeichen bearbeiten ({ $shortcut })
main-context-menu-open-link =
    .label = Link öffnen
    .accesskey = ö
main-context-menu-open-link-new-tab =
    .label = Link in neuem Tab öffnen
    .accesskey = T
main-context-menu-open-link-split-view =
    .label = Link in geteilter Ansicht öffnen
    .accesskey = g
main-context-menu-open-link-container-tab =
    .label = Link in neuem Container-Tab öffnen
    .accesskey = C
main-context-menu-open-link-new-window =
    .label = Link in neuem Fenster öffnen
    .accesskey = F
main-context-menu-open-link-new-private-window =
    .label = Link in neuem privaten Fenster öffnen
    .accesskey = I
main-context-menu-bookmark-link-2 =
    .label = Lesezeichen für Link hinzufügen…
    .accesskey = L
main-context-menu-save-link =
    .label = Link speichern unter…
    .accesskey = p
main-context-menu-copy-email =
    .label = E-Mail-Adresse kopieren
    .accesskey = k
main-context-menu-copy-link-simple =
    .label = Link kopieren
    .accesskey = k
main-context-menu-copy-phone =
    .label = Telefonnummer kopieren
    .accesskey = o
main-context-menu-preview-link =
    .label = Linkvorschau
    .accesskey = v
main-context-menu-copy-clean-link =
    .label = Bereinigten Link kopieren
    .accesskey = B
main-context-menu-media-play =
    .label = Wiedergabe
    .accesskey = W
main-context-menu-media-pause =
    .label = Pause
    .accesskey = P
main-context-menu-media-mute =
    .label = Ton aus
    .accesskey = o
main-context-menu-media-unmute =
    .label = Ton an
    .accesskey = o
main-context-menu-media-play-speed-2 =
    .label = Geschwindigkeit
    .accesskey = G
main-context-menu-media-play-speed-slow-2 =
    .label = 0,5×
main-context-menu-media-play-speed-normal-2 =
    .label = 1,0×
main-context-menu-media-play-speed-fast-2 =
    .label = 1,25×
main-context-menu-media-play-speed-faster-2 =
    .label = 1,5×
main-context-menu-media-loop =
    .label = Endlosschleife
    .accesskey = E
main-context-menu-media-show-controls =
    .label = Steuerelemente anzeigen
    .accesskey = t
main-context-menu-media-hide-controls =
    .label = Steuerelemente ausblenden
    .accesskey = t
main-context-menu-media-video-fullscreen =
    .label = Vollbild
    .accesskey = V
main-context-menu-media-video-leave-fullscreen =
    .label = Vollbild beenden
    .accesskey = V
main-context-menu-media-watch-pip =
    .label = Als Bild-im-Bild ansehen
    .accesskey = m
main-context-menu-image-reload =
    .label = Bild neu laden
    .accesskey = l
main-context-menu-image-view-new-tab =
    .label = Bild in neuem Tab öffnen
    .accesskey = d
main-context-menu-video-view-new-tab =
    .label = Video in neuem Tab öffnen
    .accesskey = i
main-context-menu-image-copy =
    .label = Bild kopieren
    .accesskey = e
main-context-menu-image-copy-link =
    .label = Bildlink kopieren
    .accesskey = o
main-context-menu-video-copy-link =
    .label = Videolink kopieren
    .accesskey = k
main-context-menu-audio-copy-link =
    .label = Audiolink kopieren
    .accesskey = k
main-context-menu-image-save-as =
    .label = Bild speichern unter…
    .accesskey = s
main-context-menu-image-email =
    .label = Bild per E-Mail senden…
    .accesskey = M
main-context-menu-image-set-image-as-background =
    .label = Bild als Desktophintergrund…
    .accesskey = h
main-context-menu-image-copy-text =
    .label = Text aus Bild kopieren
    .accesskey = x
main-context-menu-image-info =
    .label = Bildinformationen anzeigen
    .accesskey = a
main-context-menu-image-desc =
    .label = Beschreibung anzeigen
    .accesskey = z
main-context-menu-visual-search-2 =
    .label = Bild mit { $engine } suchen
    .accesskey = c
main-context-menu-video-save-as =
    .label = Video speichern unter…
    .accesskey = s
main-context-menu-audio-save-as =
    .label = Audio speichern unter…
    .accesskey = s
main-context-menu-video-take-snapshot =
    .label = Standbild aufnehmen…
    .accesskey = b
main-context-menu-video-email =
    .label = Video per E-Mail senden…
    .accesskey = r
main-context-menu-audio-email =
    .label = Audio per E-Mail senden…
    .accesskey = r
main-context-menu-send-to-device-2 =
    .label = An Gerät senden
    .accesskey = n
main-context-menu-send-to-mobile-2 =
    .label = An Mobilgerät senden
    .accesskey = n
main-context-menu-send-to-mobile-sign-in = Zum Senden von Tabs anmelden
main-context-menu-send-to-mobile-enable-sync2 = Synchronisation aktivieren, um einen Tab zu senden
main-context-menu-send-to-mobile-connect-phone2 = Smartphone verbinden
main-context-menu-send-to-mobile-device-missing2 = Gerät nicht dabei?
main-context-menu-send-to-mobile-sign-in-from-link = Zum Senden eines Links anmelden
main-context-menu-send-to-mobile-sign-in-from-page = Zum Senden einer Seite anmelden
main-context-menu-send-to-mobile-enable-sync3 = Synchronisation aktivieren, um Tabs zu senden
main-context-menu-send-to-mobile-enable-sync-from-link = Synchronisation aktivieren, um einen Link zu senden
main-context-menu-send-to-mobile-enable-sync-from-page = Synchronisation aktivieren, um eine Seite zu senden
main-context-menu-send-to-mobile-connect-phone3 = Gerät verbinden, um Tabs zu senden
main-context-menu-send-to-mobile-connect-phone-from-link = Gerät verbinden, um einen Link zu senden
main-context-menu-send-to-mobile-connect-phone-from-page = Gerät verbinden, um eine Seite zu senden
main-context-menu-use-saved-password =
    .label = Gespeichertes Passwort verwenden
    .accesskey = G
main-context-menu-use-relay-mask =
    .label = E-Mail-Maske von { -relay-brand-short-name } verwenden
    .accesskey = E
main-context-menu-suggest-strong-password =
    .label = Starkes Passwort vorschlagen…
    .accesskey = S
main-context-menu-manage-passwords =
    .label = Passwörter verwalten
    .accesskey = w
main-context-menu-add-engine =
    .label = Suchmaschine hinzufügen
    .accesskey = m
main-context-menu-link-send-to-device =
    .label = Link an Gerät senden
    .accesskey = n
main-context-menu-link-send-to-mobile =
    .label = Link an Mobilgerät senden
    .accesskey = n
main-context-menu-frame =
    .label = Aktueller Frame
    .accesskey = A
main-context-menu-frame-show-this =
    .label = Nur diesen Frame anzeigen
    .accesskey = N
main-context-menu-frame-open-tab =
    .label = Frame in neuem Tab öffnen
    .accesskey = T
main-context-menu-frame-open-window =
    .label = Frame in neuem Fenster öffnen
    .accesskey = F
main-context-menu-frame-reload =
    .label = Frame neu laden
    .accesskey = l
main-context-menu-frame-add-bookmark =
    .label = Lesezeichen für Frame hinzufügen…
    .accesskey = z
main-context-menu-frame-save-as =
    .label = Frame speichern unter…
    .accesskey = s
main-context-menu-frame-print =
    .label = Frame drucken…
    .accesskey = d
main-context-menu-frame-view-source =
    .label = Frame-Quelltext anzeigen
    .accesskey = Q
main-context-menu-frame-view-info =
    .label = Frame-Informationen anzeigen
    .accesskey = I
main-context-menu-print-selection-2 =
    .label = Auswahl drucken…
    .accesskey = d
main-context-menu-view-selection-source =
    .label = Auswahl-Quelltext anzeigen
    .accesskey = Q
main-context-menu-take-screenshot =
    .label = Bildschirmfoto aufnehmen
    .accesskey = c
main-context-menu-view-page-source =
    .label = Seitenquelltext anzeigen
    .accesskey = q
main-context-menu-bidi-switch-text =
    .label = Textrichtung ändern
    .accesskey = x
main-context-menu-bidi-switch-page =
    .label = Seitenrichtung ändern
    .accesskey = i
main-context-menu-inspect =
    .label = Untersuchen
    .accesskey = U
main-context-menu-inspect-a11y-properties =
    .label = Barrierefreiheit-Eigenschaften untersuchen
main-context-menu-eme-learn-more =
    .label = Weitere Informationen zu DRM…
    .accesskey = D
main-context-menu-open-link-in-container-tab =
    .label = Link in neuem Tab ({ $containerName }) öffnen
    .accesskey = T
main-context-menu-reveal-password =
    .label = Passwort anzeigen
    .accesskey = z
main-context-menu-new-feature-badge = Neu
main-context-menu-pdfjs-copy-page =
    .label = Seite kopieren
main-context-menu-pdfjs-cut-page =
    .label = Seite ausschneiden
main-context-menu-pdfjs-delete-page =
    .label = Seite löschen
main-context-menu-pdfjs-save-page =
    .label = Auswahl speichern unter…

### en-US

## Back

## Forward

## Reload

## Stop

## Stop-Reload Button

## Account toolbar Button

## Save Page

## Simple menu items

## The access keys for "Copy Link" and "Copy Email Address"
## should be the same if possible; the two context menu items
## are mutually exclusive.

##

## Media (video/audio) controls
##
## The accesskey for "Play" and "Pause" are the
## same because the two context-menu items are
## mutually exclusive.

##

main-context-menu-media-play-speed-fastest-2 =
    .label = 2×

## The access keys for "Show Controls" and "Hide Controls" are the same
## because the two context-menu items are mutually exclusive.

##

## Displayed within the send tab submenu to prompt users to sign in, enable sync, pair a device, or troubleshoot device issues.

##
