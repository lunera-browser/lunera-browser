# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

content-sharing-modal-more-tabs =
    { $count ->
        [one] +{ $count } další
        [few] +{ $count } další
       *[other] +{ $count } dalších
    }
content-sharing-tabs-title =
    { $count ->
        [one] { $count } panel
        [few] { $count } panely
       *[other] { $count } panelů
    }
content-sharing-modal-view-page-2 =
    .label = Náhled stránky
content-sharing-modal-copy-link =
    .label = Kopírovat odkaz
content-sharing-modal-generating-page =
    .label = Vytváření stránky…
content-sharing-modal-link-copied =
    .label = Odkaz zkopírován
content-sharing-modal-sign-in-2 =
    .label = Přihlásit se a sdílet
content-sharing-modal-title-2 = Sdílejte tyto stránky s kýmkoli
content-sharing-modal-title-signed-in = Vaše odkazy jsou připravené ke sdílení
content-sharing-modal-description-2 = Po přihlášení vytvoříte stránku s odkazy, kterou snadno nasdílíte. Nelze ji upravit ani smazat a její platnost vyprší po 7 dnech.
content-sharing-modal-description-signed-in = Vytvořili jsme stránku s vašimi odkazy, kterou snadno nasdílíte. Nelze ji upravit ani smazat a její platnost vyprší po 7 dnech.
content-sharing-modal-policy = Sdílením souhlasíte s našimi <a data-l10n-name="aup-link">zásadami přijatelného užívání</a>
content-sharing-modal-too-many-links-2 =
    { $count ->
        [one] Zahrne se jen { $count } odkaz
        [few] Zahrnou se jen { $count } odkazy
       *[other] Zahrne se jen { $count } odkazů
    }
content-sharing-modal-no-shareable-links =
    .heading = Žádné odkazy ke sdílení
    .message = Sdílet lze jen odkazy na webový obsah.
content-sharing-modal-too-many-pages =
    .heading =
        { $count ->
            [one] Sdíleli jste { $count } stránku
            [few] Sdíleli jste { $count } stránky
           *[other] Sdíleli jste { $count } stránek
        }
    .message = Zkuste to znovu, až některé z vašich stránek vyprší platnost.
content-sharing-modal-some-invalid-links = Některé odkazy nelze sdílet.
content-sharing-modal-generic-error-2 =
    .heading = Něco se pokazilo
    .message = Sdílenou stránku se tentokrát nepodařilo vytvořit. Zkuste to později.

### en-US

## Variables
##   $count (number) - The number of tabs
