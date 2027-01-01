# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-copy =
    .label = Kopiuj
    .accesskey = K
menu-select-all =
    .label = Zaznacz wszystko
    .accesskey = Z
general-tab =
    .label = Ogólne
    .accesskey = O
general-title =
    .value = Tytuł:
general-url =
    .value = Adres:
general-type =
    .value = Typ:
general-mode =
    .value = Tryb renderowania:
general-size =
    .value = Rozmiar:
general-referrer =
    .value = Adres odsyłający:
general-modified =
    .value = Zmodyfikowano:
general-encoding =
    .value = Kodowanie tekstu:
general-meta-name =
    .label = Nazwa
general-meta-content =
    .label = Zawartość
media-tab =
    .label = Multimedia
    .accesskey = M
media-location =
    .value = Położenie:
media-text =
    .value = Powiązany tekst:
media-alt-header =
    .label = Tekst alternatywny
media-address =
    .label = Adres
media-type =
    .label = Typ
media-size =
    .label = Rozmiar
media-count =
    .label = Liczba
media-dimension =
    .value = Wymiary:
media-long-desc =
    .value = Długi opis:
media-select-all =
    .label = Zaznacz wszystko
    .accesskey = w
media-save-as =
    .label = Zapisz jako…
    .accesskey = s
media-save-image-as =
    .label = Zapisz jako…
    .accesskey = j
perm-tab =
    .label = Uprawnienia
    .accesskey = U
permissions-for =
    .value = Uprawnienia dla:
security-tab =
    .label = Bezpieczeństwo
    .accesskey = B
security-view =
    .label = Wyświetl certyfikat
    .accesskey = W
security-view-unknown = Nieznany
    .value = Nieznany
security-view-identity =
    .value = Tożsamość witryny
security-view-identity-owner =
    .value = Właściciel:
security-view-identity-domain =
    .value = Witryna:
security-view-identity-verifier =
    .value = Zweryfikowana przez:
security-view-identity-validity =
    .value = Wygasa:
security-view-privacy =
    .value = Prywatność i historia
security-view-qwac =
    .label = Wyświetl certyfikat kwalifikowany
    .accesskey = k
security-view-privacy-history-value = Czy ta witryna była odwiedzana przed dzisiejszym dniem?
security-view-privacy-sitedata-value = Czy ta witryna przechowuje informacje na komputerze?
security-view-privacy-clearsitedata =
    .label = Wyczyść ciasteczka i dane witryny
    .accesskey = c
security-view-privacy-passwords-value = Czy są zachowane hasła dla tej witryny?
security-view-privacy-viewpasswords =
    .label = Wyświetl zachowane hasła
    .accesskey = h
security-view-technical =
    .value = Szczegóły techniczne
help-button =
    .label = Pomoc
security-site-data-cookies = Tak, ciasteczka i { $value } { $unit } danych witryny
security-site-data-only = Tak, { $value } { $unit } danych witryny
security-site-data-cookies-only = Tak, ciasteczka
security-site-data-no = Nie
image-size-unknown = Nieznany
page-info-not-specified =
    .value = Nie określono
not-set-alternative-text = Nie określono
not-set-date = Nie określono
media-img = Obraz
media-bg-img = Tło
media-border-img = Obramowanie
media-list-img = Punktor
media-cursor = Kursor
media-object = Obiekt
media-embed = Element osadzony
media-link = Ikona
media-input = Pole formularza
media-video = Wideo
media-audio = Dźwięk
saved-passwords-yes = Tak
saved-passwords-no = Nie
no-page-title =
    .value = Strona bez tytułu:
general-quirks-mode =
    .value = Tryb zgodności wstecznej (quirks)
general-strict-mode =
    .value = Tryb zgodności ze standardami
page-info-security-no-owner =
    .value = Ta witryna nie dostarcza informacji o właścicielu.
media-select-folder = Wybierz folder, w którym zapisać obrazy
media-unknown-not-cached =
    .value = Nieznany (brak w pamięci podręcznej)
permissions-use-default =
    .label = Użyj domyślnych
general-meta-tags =
    .value =
        { $tags ->
            [one] Meta (1 znacznik)
            [few] Meta ({ $tags } znaczniki)
           *[many] Meta ({ $tags } znaczników)
        }
security-visits-number =
    { $visits ->
        [0] Nie
        [one] Tak, raz
        [few] Tak, { $visits } razy
       *[many] Tak, { $visits } razy
    }
properties-general-size =
    .value =
        { $bytes ->
            [one] { $kb } KB ({ $bytes } bajt)
            [few] { $kb } KB ({ $bytes } bajty)
           *[many] { $kb } KB ({ $bytes } bajtów)
        }
media-animated-image-type =
    .value =
        { $frames ->
            [one] Obraz { $type } (animowany, { $frames } klatka)
            [few] Obraz { $type } (animowany, { $frames } klatki)
           *[many] Obraz { $type } (animowany, { $frames } klatek)
        }
media-image-type =
    .value = Obraz { $type }
media-dimensions-scaled =
    .value = { $dimx }px × { $dimy }px (przeskalowany do { $scaledx }px × { $scaledy }px)
page-info-page =
    .title = Informacje o stronie — { $website }
page-info-frame =
    .title = Informacje o ramce — { $website }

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
