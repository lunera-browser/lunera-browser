# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-copy =
    .label = Kopiëren
    .accesskey = K
menu-select-all =
    .label = Alles selecteren
    .accesskey = A
general-tab =
    .label = Algemeen
    .accesskey = g
general-title =
    .value = Titel:
general-url =
    .value = Adres:
general-mode =
    .value = Weergavemodus:
general-size =
    .value = Grootte:
general-referrer =
    .value = Verwijzende URL:
general-modified =
    .value = Gewijzigd:
general-encoding =
    .value = Tekstcodering:
general-meta-name =
    .label = Naam
general-meta-content =
    .label = Inhoud
media-location =
    .value = Locatie:
media-text =
    .value = Bijbehorende tekst:
media-alt-header =
    .label = Alternatieve tekst
media-address =
    .label = Adres
media-size =
    .label = Grootte
media-count =
    .label = Aantal
media-dimension =
    .value = Afmetingen:
media-long-desc =
    .value = Lange beschrijving:
media-select-all =
    .label = Alles selecteren
    .accesskey = e
media-save-as =
    .label = Opslaan als…
    .accesskey = a
media-save-image-as =
    .label = Opslaan als…
    .accesskey = p
perm-tab =
    .label = Toestemmingen
    .accesskey = T
permissions-for =
    .value = Toestemmingen voor:
security-tab =
    .label = Beveiliging
    .accesskey = B
security-view =
    .label = Certificaat bekijken
    .accesskey = C
security-view-unknown = Onbekend
    .value = Onbekend
security-view-identity =
    .value = Website-identiteit
security-view-identity-owner =
    .value = Eigenaar:
security-view-identity-verifier =
    .value = Geverifieerd door:
security-view-identity-validity =
    .value = Verloopt op:
security-view-privacy =
    .value = Privacy en geschiedenis
security-view-qwac =
    .label = Gekwalificeerd certificaat bekijken
    .accesskey = G
security-view-privacy-history-value = Heb ik deze website vóór vandaag bezocht?
security-view-privacy-sitedata-value = Slaat deze website informatie op mijn computer op?
security-view-privacy-clearsitedata =
    .label = Cookies en websitegegevens wissen
    .accesskey = w
security-view-privacy-passwords-value = Heb ik wachtwoorden voor deze website opgeslagen?
security-view-privacy-viewpasswords =
    .label = Opgeslagen wachtwoorden bekijken
    .accesskey = O
security-view-technical =
    .value = Technische details
security-site-data-cookies = Ja, cookies en { $value } { $unit } aan websitegegevens
security-site-data-only = Ja, { $value } { $unit } aan websitegegevens
security-site-data-cookies-only = Ja, cookies
security-site-data-no = Nee
image-size-unknown = Onbekend
page-info-not-specified =
    .value = Niet opgegeven
not-set-alternative-text = Niet opgegeven
not-set-date = Niet opgegeven
media-img = Afbeelding
media-bg-img = Achtergrond
media-border-img = Rand
media-list-img = Opsommingsteken
media-embed = Ingesloten object
media-link = Pictogram
media-input = Invoer
saved-passwords-yes = Ja
saved-passwords-no = Nee
no-page-title =
    .value = Naamloze pagina:
general-quirks-mode =
    .value = Quirks-modus
general-strict-mode =
    .value = Standaardencompatibele modus
page-info-security-no-owner =
    .value = Deze website verstrekt geen eigendomsinformatie.
media-select-folder = Selecteer een map om de afbeeldingen in op te slaan
media-unknown-not-cached =
    .value = Onbekend (niet in buffer)
permissions-use-default =
    .label = Standaard gebruiken
security-visits-number =
    { $visits ->
        [0] Nee
        [one] Ja, één keer
       *[other] Ja, { $visits } keer
    }
media-animated-image-type =
    .value =
        { $frames ->
            [one] { $type }-afbeelding (geanimeerd, { $frames } frame)
           *[other] { $type }-afbeelding (geanimeerd, { $frames } frames)
        }
media-image-type =
    .value = { $type }-afbeelding
media-dimensions-scaled =
    .value = { $dimx }px × { $dimy }px (geschaald naar { $scaledx }px × { $scaledy }px)
page-info-page =
    .title = Pagina-info — { $website }
page-info-frame =
    .title = Frame-info — { $website }

### en-US

page-info-window =
    .style = width: 600px; min-height: 550px;

copy =
    .key = C

select-all =
    .key = A

close-dialog =
    .key = w

general-type =
    .value = Type:

media-tab =
    .label = Media
    .accesskey = M

media-type =
    .label = Type

security-view-identity-domain =
    .value = Website:

help-button =
    .label = Help

## These strings are used to tell the user if the website is storing cookies
## and data on the users computer in the security tab of pageInfo
## Variables:
##   $value (number) - Amount of data being stored
##   $unit (string) - The unit of data being stored (Usually KB)

##

media-cursor = Cursor
media-object = Object

media-video = Video
media-audio = Audio

# This string is used to display the number of meta tags
# in the General Tab
# Variables:
#   $tags (number) - The number of meta tags
general-meta-tags =
    .value =
        { $tags ->
             [one] Meta (1 tag)
            *[other] Meta ({ $tags } tags)
        }

# This string is used to display the size of a media file
# Variables:
#   $kb (number) - The size of an image in Kilobytes
#   $bytes (number) - The size of an image in Bytes
properties-general-size =
    .value = { $bytes ->
         [one] { $kb } KB ({ $bytes } byte)
        *[other] { $kb } KB ({ $bytes } bytes)
    }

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
