# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-sharing-modal-more-tabs =
    { $count ->
       *[other] +{ $count } więcej
    }
content-sharing-tabs-title =
    { $count ->
        [one] { $count } karta
        [few] { $count } karty
       *[many] { $count } kart
    }
content-sharing-modal-view-page-2 =
    .label = Podgląd strony
content-sharing-modal-copy-link =
    .label = Kopiuj odnośnik
content-sharing-modal-generating-page =
    .label = Tworzenie strony…
content-sharing-modal-link-copied =
    .label = Skopiowano odnośnik
content-sharing-modal-sign-in-2 =
    .label = Zaloguj się, by udostępnić
content-sharing-modal-title-2 = Udostępnij te strony dowolnej osobie
content-sharing-modal-title-signed-in = Odnośniki są gotowe do udostępnienia
content-sharing-modal-description-2 = Zaloguj się, aby utworzyć łatwą do udostępnienia stronę z odnośnikami. Nie można jej edytować ani usunąć, a wygasa po 7 dniach.
content-sharing-modal-description-signed-in = Utworzyliśmy łatwą do udostępnienia stronę z Twoimi odnośnikami. Nie można jej edytować ani usunąć, a wygasa po 7 dniach.
content-sharing-modal-policy = Udostępniając, akceptujesz nasze <a data-l10n-name="aup-link">zasady dopuszczalnego użytkowania</a>
content-sharing-modal-too-many-links-2 =
    { $count ->
        [one] Uwzględniony zostanie tylko { $count } odnośnik
        [few] Uwzględnione zostaną tylko { $count } odnośniki
       *[many] Uwzględnionych zostanie tylko { $count } odnośników
    }
content-sharing-modal-no-shareable-links =
    .heading = Brak odnośników do udostępnienia
    .message = Można udostępniać tylko odnośniki do treści internetowych.
content-sharing-modal-too-many-pages =
    .heading =
        { $count ->
            [one] Udostępniono { $count } stronę
            [few] Udostępniono { $count } strony
           *[many] Udostępniono { $count } stron
        }
    .message = Spróbuj ponownie, gdy jedna z Twoich stron wygaśnie.
content-sharing-modal-some-invalid-links = Niektórych odnośników nie można udostępnić.
content-sharing-modal-generic-error-2 =
    .heading = Coś się nie powiodło
    .message = Tym razem nie udało się utworzyć udostępnionej strony. Spróbuj ponownie później.

### en-US

## Variables
##   $count (number) - The number of tabs
