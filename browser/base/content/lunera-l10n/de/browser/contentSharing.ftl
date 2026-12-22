# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-sharing-modal-more-tabs =
    { $count ->
       *[other] +{ $count } weitere
    }
content-sharing-tabs-title =
    { $count ->
        [one] { $count } Tab
       *[other] { $count } Tabs
    }
content-sharing-modal-view-page-2 =
    .label = Seitenvorschau
content-sharing-modal-copy-link =
    .label = Link kopieren
content-sharing-modal-generating-page =
    .label = Seite wird erstellt…
content-sharing-modal-link-copied =
    .label = Link kopiert
content-sharing-modal-sign-in-2 =
    .label = Zum Teilen anmelden
content-sharing-modal-title-2 = Diese Seiten mit anderen teilen
content-sharing-modal-title-signed-in = Ihre Links können geteilt werden
content-sharing-modal-description-2 = Melden Sie sich an, um eine einfach zu teilende Seite mit Links zu erstellen. Sie kann nicht bearbeitet oder gelöscht werden und läuft nach 7 Tagen ab.
content-sharing-modal-description-signed-in = Eine einfach zu teilende Seite mit Ihren Links wurde erstellt. Sie kann nicht bearbeitet oder gelöscht werden und läuft nach 7 Tagen ab.
content-sharing-modal-policy = Durch das Teilen stimmen Sie unseren <a data-l10n-name="aup-link">Regeln zur akzeptablen Nutzung</a> zu
content-sharing-modal-too-many-links-2 =
    { $count ->
       *[other] Nur { $count } Links werden aufgenommen
    }
content-sharing-modal-no-shareable-links =
    .heading = Keine teilbaren Links enthalten
    .message = Nur Links zu Webinhalten können geteilt werden.
content-sharing-modal-too-many-pages =
    .heading =
        { $count ->
            [one] Sie haben { $count } Seite geteilt
           *[other] Sie haben { $count } Seiten geteilt
        }
    .message = Versuchen Sie es erneut, sobald eine Ihrer Seiten abgelaufen ist.
content-sharing-modal-some-invalid-links = Einige Links können nicht geteilt werden.
content-sharing-modal-generic-error-2 =
    .heading = Etwas ist schiefgelaufen
    .message = Ihre geteilte Seite konnte nicht erstellt werden. Versuchen Sie es später erneut.

### en-US

## Variables
##   $count (number) - The number of tabs
