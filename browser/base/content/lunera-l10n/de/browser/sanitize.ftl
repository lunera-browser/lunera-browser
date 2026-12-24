# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

sanitize-prefs2 =
    .title = Einstellungen für das Löschen des Verlaufs
    .style = min-width: 34em
sanitize-dialog-title2 =
    .title = Browserdaten und Cookies löschen
    .style = min-width: 34em
sanitize-dialog-title =
    .title = Neuesten Verlauf löschen
    .style = min-width: 34em
sanitize-dialog-title-everything =
    .title = Gesamten Verlauf löschen
    .style = min-width: 34em
clear-data-settings-label = Beim Schließen soll { -brand-short-name } automatisch Folgendes löschen
sanitize-on-shutdown-description = Alle ausgewählten Einträge beim Schließen von { -brand-short-name } automatisch löschen.
clear-time-duration-prefix =
    .value = Zu löschender Zeitraum:{ " " }
    .accesskey = Z
clear-time-duration-prefix2 =
    .value = Zeitraum:
    .accesskey = Z
clear-time-duration-value-last-hour =
    .label = Letzte Stunde
clear-time-duration-value-last-2-hours =
    .label = Letzte zwei Stunden
clear-time-duration-value-last-4-hours =
    .label = Letzte vier Stunden
clear-time-duration-value-since-midnight =
    .label = Seit { $midnightTime }
clear-time-duration-value-today =
    .label = Heute
clear-time-duration-value-everything =
    .label = Alles
history-section-label = Verlauf
item-history-and-downloads =
    .label = Besuchte Seiten & Download-Verlauf
    .accesskey = B
item-history-and-downloads-description2 = Löscht besuchte Seiten und Download-Verlauf
item-cookies =
    .label = Cookies
    .accesskey = C
item-cookies-site-data-with-size =
    .label = Cookies und Website-Daten ({ $amount } { $unit })
    .accesskey = o
item-cookies-site-data =
    .label = Cookies und Website-Daten
    .accesskey = o
item-cookies-site-data-description = Kann dich von Websites abmelden oder Warenkörbe leeren
item-active-logins =
    .label = Aktive Logins
    .accesskey = L
item-cache =
    .label = Cache
    .accesskey = a
item-cached-content-with-size =
    .label = Temporäre Dateien und Seiten im Cache ({ $amount } { $unit })
    .accesskey = T
item-cached-content =
    .label = Temporäre Dateien und Seiten im Cache
    .accesskey = T
item-cached-content-description = Löscht Elemente, durch die Websites schneller laden
item-form-search-history =
    .label = Formulardaten & Suchverlauf
    .accesskey = F
item-site-prefs =
    .label = Website-Einstellungen
    .accesskey = W
item-formdata-prefs =
    .label = Gespeicherte Formulardaten
    .accesskey = G
item-formdata-description = Löscht Namen, E-Mail-Adressen und andere Angaben, die du in Formulare eingibst
item-site-prefs-description = Setzt Berechtigungen und Website-Einstellungen auf den Standard zurück
data-section-label = Daten
item-site-settings =
    .label = Website-Einstellungen
    .accesskey = E
item-offline-apps =
    .label = Offline-Website-Daten
    .accesskey = O
sanitize-everything-undo-warning = Diese Aktion kann nicht rückgängig gemacht werden.
sanitize-button-ok =
    .label = Jetzt löschen
sanitize-button-ok2 =
    .label = Löschen
sanitize-button-ok-on-shutdown =
    .label = Änderungen speichern
sanitize-button-clearing =
    .label = Wird gelöscht
sanitize-everything-warning = Der gesamte Verlauf wird gelöscht.
sanitize-selected-warning = Alle ausgewählten Einträge werden gelöscht.
sanitize-calculating-size = Wird berechnet…

### en-US

sanitize-prefs-style =
    .style = width: 17em

## clear-time-duration-prefix is followed by a dropdown list, with
## values localized using clear-time-duration-value-* messages.
## clear-time-duration-suffix is left empty in English, but can be
## used in other languages to change the structure of the message.
##
## This results in English:
## Time range to clear: (Last Hour, Today, etc.)

clear-time-duration-suffix =
    .value = { "" }

## These strings are used as section comments and checkboxes
## to select the items to remove

window-close =
    .key = w
