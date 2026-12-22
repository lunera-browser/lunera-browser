# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = Kreator tworzenia profilu
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] Wprowadzenie
       *[other] { create-profile-window2.title } – początek
    }
profile-creation-explanation-1 = { -brand-short-name } przechowuje ustawienia i preferencje użytkownika w jego osobistym profilu.
profile-creation-explanation-2 = Jeśli z tej kopii programu { -brand-short-name } korzysta więcej osób, można użyć profili, aby oddzielić dane poszczególnych użytkowników. Każdy użytkownik powinien wtedy utworzyć własny profil.
profile-creation-explanation-3 = Jeśli z tej kopii programu { -brand-short-name } korzysta tylko jedna osoba, musi istnieć co najmniej jeden profil. Można też utworzyć kilka profili, aby przechowywać różne zestawy ustawień i preferencji, na przykład osobne do pracy i do użytku prywatnego.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Aby rozpocząć tworzenie profilu, kliknij Dalej.
       *[other] Aby rozpocząć tworzenie profilu, kliknij Dalej.
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Zakończenie
       *[other] { create-profile-window2.title } – zakończenie
    }
profile-creation-intro = Jeśli utworzysz kilka profili, można je rozróżniać po nazwach. Możesz użyć podanej tu nazwy lub wpisać własną.
profile-prompt = Wpisz nazwę nowego profilu:
    .accesskey = W
profile-default-name =
    .value = Domyślny użytkownik
profile-directory-explanation = Ustawienia, preferencje i inne dane użytkownika będą przechowywane w:
create-profile-choose-folder =
    .label = Wybierz folder…
    .accesskey = b
create-profile-use-default =
    .label = Użyj domyślnego folderu
    .accesskey = U

### en-US

## First wizard page

## Second wizard page
