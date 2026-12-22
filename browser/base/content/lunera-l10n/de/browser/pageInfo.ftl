# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-copy =
    .label = Kopieren
    .accesskey = K
menu-select-all =
    .label = Alles auswählen
    .accesskey = A
general-tab =
    .label = Allgemein
    .accesskey = A
general-title =
    .value = Titel:
general-url =
    .value = Adresse:
general-type =
    .value = Typ:
general-mode =
    .value = Anzeigemodus:
general-size =
    .value = Größe:
general-referrer =
    .value = Verweisende URL:
general-modified =
    .value = Geändert:
general-encoding =
    .value = Textkodierung:
general-meta-name =
    .label = Name
general-meta-content =
    .label = Inhalt
media-tab =
    .label = Medien
    .accesskey = M
media-location =
    .value = Adresse:
media-text =
    .value = Zugehöriger Text:
media-alt-header =
    .label = Alternativtext
media-address =
    .label = Adresse
media-type =
    .label = Typ
media-size =
    .label = Größe
media-count =
    .label = Anzahl
media-dimension =
    .value = Abmessungen:
media-long-desc =
    .value = Lange Beschreibung:
media-select-all =
    .label = Alles auswählen
    .accesskey = w
media-save-as =
    .label = Speichern unter…
    .accesskey = u
media-save-image-as =
    .label = Speichern unter…
    .accesskey = n
perm-tab =
    .label = Berechtigungen
    .accesskey = B
permissions-for =
    .value = Berechtigungen für:
security-tab =
    .label = Sicherheit
    .accesskey = S
security-view =
    .label = Zertifikat anzeigen
    .accesskey = Z
security-view-unknown = Unbekannt
    .value = Unbekannt
security-view-identity =
    .value = Website-Identität
security-view-identity-owner =
    .value = Besitzer:
security-view-identity-domain =
    .value = Website:
security-view-identity-verifier =
    .value = Validiert von:
security-view-identity-validity =
    .value = Gültig bis:
security-view-privacy =
    .value = Datenschutz & Verlauf
security-view-qwac =
    .label = Qualifiziertes Zertifikat anzeigen
    .accesskey = Q
security-view-privacy-history-value = Habe ich diese Website früher schon einmal besucht?
security-view-privacy-sitedata-value = Speichert diese Website Daten auf meinem Computer?
security-view-privacy-clearsitedata =
    .label = Cookies und Website-Daten löschen
    .accesskey = C
security-view-privacy-passwords-value = Habe ich Passwörter für diese Website gespeichert?
security-view-privacy-viewpasswords =
    .label = Gespeicherte Passwörter anzeigen
    .accesskey = G
security-view-technical =
    .value = Technische Details
help-button =
    .label = Hilfe
security-site-data-cookies = Ja, Cookies und { $value } { $unit } an Website-Daten
security-site-data-only = Ja, { $value } { $unit } an Website-Daten
security-site-data-cookies-only = Ja, Cookies
security-site-data-no = Nein
image-size-unknown = Unbekannt
page-info-not-specified =
    .value = Nicht angegeben
not-set-alternative-text = Nicht angegeben
not-set-date = Nicht angegeben
media-img = Grafik
media-bg-img = Hintergrund
media-border-img = Rahmen
media-list-img = Aufzählungszeichen
media-cursor = Mauszeiger
media-object = Objekt
media-embed = Eingebettet
media-link = Symbol
media-input = Eingabe
media-video = Video
media-audio = Audio
saved-passwords-yes = Ja
saved-passwords-no = Nein
no-page-title =
    .value = Seite ohne Titel:
general-quirks-mode =
    .value = Kompatibilitätsmodus (Quirks)
general-strict-mode =
    .value = Standardkonformer Modus
page-info-security-no-owner =
    .value = Diese Website stellt keine Informationen über den Besitzer zur Verfügung.
media-select-folder = Ordner zum Speichern der Grafiken auswählen
media-unknown-not-cached =
    .value = Unbekannt (nicht im Cache)
permissions-use-default =
    .label = Standard verwenden
general-meta-tags =
    .value =
        { $tags ->
            [one] Meta (1 Tag)
           *[other] Meta ({ $tags } Tags)
        }
security-visits-number =
    { $visits ->
        [0] Nein
        [one] Ja, einmal
       *[other] Ja, { $visits }-mal
    }
properties-general-size =
    .value =
        { $bytes ->
            [one] { $kb } KB ({ $bytes } Byte)
           *[other] { $kb } KB ({ $bytes } Bytes)
        }
media-animated-image-type =
    .value =
        { $frames ->
            [one] { $type }-Grafik (animiert, { $frames } Bild)
           *[other] { $type }-Grafik (animiert, { $frames } Bilder)
        }
media-image-type =
    .value = { $type }-Grafik
media-dimensions-scaled =
    .value = { $dimx }px × { $dimy }px (skaliert auf { $scaledx }px × { $scaledy }px)
page-info-page =
    .title = Seiteninformationen — { $website }
page-info-frame =
    .title = Frame-Informationen — { $website }

### en-US

page-info-window =
    .style = width: 600px; min-height: 550px;

copy =
    .key = C

select-all =
    .key = A

close-dialog =
    .key = w

## These strings are used to tell the user if the website is storing cookies
## and data on the users computer in the security tab of pageInfo
## Variables:
##   $value (number) - Amount of data being stored
##   $unit (string) - The unit of data being stored (Usually KB)

##

# This string is used to display the size of an image in pixels
# Variables:
#   $dimx (number) - The horizontal size of an image
#   $dimy (number) - The vertical size of an image
media-dimensions =
    .value = { $dimx }px × { $dimy }px

# This string is used to display the size of a media
# file in kilobytes
# Variables:
#   $size (number) - The size of the media file in kilobytes
media-file-size = { $size } KB

## Variables:
##   $website (string) — The url of the website pageInfo is getting info for
