# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-sharing-modal-more-tabs =
    { $count ->
       *[other] +{ $count } meer
    }
content-sharing-tabs-title =
    { $count ->
        [one] { $count } tabblad
       *[other] { $count } tabbladen
    }
content-sharing-modal-view-page-2 =
    .label = Voorbeeld van pagina
content-sharing-modal-copy-link =
    .label = Koppeling kopiëren
content-sharing-modal-generating-page =
    .label = Pagina genereren…
content-sharing-modal-link-copied =
    .label = Koppeling gekopieerd
content-sharing-modal-sign-in-2 =
    .label = Aanmelden om te delen
content-sharing-modal-title-2 = Deel deze pagina’s met iedereen
content-sharing-modal-title-signed-in = Je koppelingen zijn klaar om te delen
content-sharing-modal-description-2 = Meld je aan om een eenvoudig te delen pagina met koppelingen te maken. Deze kan niet worden bewerkt of verwijderd en verloopt na 7 dagen.
content-sharing-modal-description-signed-in = We hebben een eenvoudig te delen pagina met je koppelingen gemaakt. Deze kan niet worden bewerkt of verwijderd en verloopt na 7 dagen.
content-sharing-modal-policy = Door te delen ga je akkoord met ons <a data-l10n-name="aup-link">Beleid voor acceptabel gebruik</a>
content-sharing-modal-too-many-links-2 =
    { $count ->
       *[other] Er worden maar { $count } koppelingen opgenomen
    }
content-sharing-modal-no-shareable-links =
    .heading = Geen deelbare koppelingen opgenomen
    .message = Alleen koppelingen naar webinhoud kunnen worden gedeeld.
content-sharing-modal-too-many-pages =
    .heading =
        { $count ->
            [one] Je hebt { $count } pagina gedeeld
           *[other] Je hebt { $count } pagina’s gedeeld
        }
    .message = Probeer het opnieuw nadat een van je pagina’s is verlopen.
content-sharing-modal-some-invalid-links = Sommige koppelingen kunnen niet worden gedeeld.
content-sharing-modal-generic-error-2 =
    .heading = Er is iets misgegaan
    .message = We konden je gedeelde pagina deze keer niet maken. Probeer het later opnieuw.

### en-US

## Variables
##   $count (number) - The number of tabs
