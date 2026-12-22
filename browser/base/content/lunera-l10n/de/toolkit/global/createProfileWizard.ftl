# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = Profil-Assistent
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] Einführung
       *[other] Einführung: { create-profile-window2.title }
    }
profile-creation-explanation-1 = { -brand-short-name } speichert Informationen über Ihre Einstellungen und Vorlieben in Ihrem persönlichen Profil.
profile-creation-explanation-2 = Wenn Sie diese Kopie von { -brand-short-name } mit anderen Benutzern teilen, können Sie Profile verwenden, um die Informationen der einzelnen Benutzer getrennt zu halten. Dazu sollte jeder Benutzer ein eigenes Profil erstellen.
profile-creation-explanation-3 = Wenn nur Sie diese Kopie von { -brand-short-name } verwenden, benötigen Sie mindestens ein Profil. Sie können auch mehrere Profile für sich erstellen, um verschiedene Einstellungen und Vorlieben zu speichern, zum Beispiel getrennte Profile für die geschäftliche und die private Nutzung.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Klicken Sie auf „Fortfahren“, um Ihr Profil zu erstellen.
       *[other] Klicken Sie auf „Weiter“, um Ihr Profil zu erstellen.
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Abschluss
       *[other] Abschluss: { create-profile-window2.title }
    }
profile-creation-intro = Wenn Sie mehrere Profile erstellen, können Sie sie anhand der Profilnamen unterscheiden. Sie können den hier vorgeschlagenen oder einen eigenen Namen verwenden.
profile-prompt = Neuen Profilnamen eingeben:
    .accesskey = N
profile-default-name =
    .value = Standardbenutzer
profile-directory-explanation = Ihre Benutzereinstellungen und andere benutzerbezogene Daten werden gespeichert in:
create-profile-choose-folder =
    .label = Ordner wählen…
    .accesskey = O
create-profile-use-default =
    .label = Standardordner verwenden
    .accesskey = S

### en-US

## First wizard page

## Second wizard page
