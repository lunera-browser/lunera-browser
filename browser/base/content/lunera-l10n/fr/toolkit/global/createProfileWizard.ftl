# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = Assistant de création de profil
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] Introduction
       *[other] Bienvenue dans l’{ create-profile-window2.title }
    }
profile-creation-explanation-1 = { -brand-short-name } conserve les informations sur vos paramètres et préférences dans votre profil personnel.
profile-creation-explanation-2 = Si vous partagez cette copie de { -brand-short-name } avec d’autres utilisateurs, vous pouvez utiliser des profils pour séparer les informations de chacun. Pour cela, chaque utilisateur doit créer son propre profil.
profile-creation-explanation-3 = Si vous êtes la seule personne à utiliser cette copie de { -brand-short-name }, vous devez avoir au moins un profil. Si vous le souhaitez, vous pouvez créer plusieurs profils pour vous-même afin de conserver différents ensembles de paramètres et de préférences. Par exemple, vous pouvez avoir des profils distincts pour le travail et pour un usage personnel.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Pour commencer à créer votre profil, cliquez sur Continuer.
       *[other] Pour commencer à créer votre profil, cliquez sur Suivant.
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Conclusion
       *[other] Fin de l’{ create-profile-window2.title }
    }
profile-creation-intro = Si vous créez plusieurs profils, vous pouvez les distinguer par leur nom. Vous pouvez utiliser le nom proposé ici ou en choisir un autre.
profile-prompt = Saisissez le nom du nouveau profil :
    .accesskey = S
profile-default-name =
    .value = Utilisateur par défaut
profile-directory-explanation = Vos paramètres, préférences et autres données utilisateur seront enregistrés dans :
create-profile-choose-folder =
    .label = Choisir le dossier…
    .accesskey = C
create-profile-use-default =
    .label = Utiliser le dossier par défaut
    .accesskey = U

### en-US

## First wizard page

## Second wizard page
