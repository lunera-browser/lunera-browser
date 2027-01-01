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
profile-creation-explanation-1 = { -brand-short-name } conserve les informations sur tes paramètres et préférences dans ton profil personnel.
profile-creation-explanation-2 = Si tu partages cette copie de { -brand-short-name } avec d’autres utilisateurs, tu peux utiliser des profils pour séparer les informations de chacun. Pour cela, chaque utilisateur doit créer son propre profil.
profile-creation-explanation-3 = Si tu es la seule personne à utiliser cette copie de { -brand-short-name }, tu dois avoir au moins un profil. Si tu le souhaites, tu peux créer plusieurs profils pour toi-même afin de conserver différents ensembles de paramètres et de préférences. Par exemple, tu peux avoir des profils distincts pour le travail et pour un usage personnel.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Pour commencer à créer ton profil, clique sur Continuer.
       *[other] Pour commencer à créer ton profil, clique sur Suivant.
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Conclusion
       *[other] Fin de l’{ create-profile-window2.title }
    }
profile-creation-intro = Si tu crées plusieurs profils, tu peux les distinguer par leur nom. Tu peux utiliser le nom proposé ici ou en choisir un autre.
profile-prompt = Saisis le nom du nouveau profil :
    .accesskey = S
profile-default-name =
    .value = Utilisateur par défaut
profile-directory-explanation = Tes paramètres, préférences et autres données utilisateur seront enregistrés dans :
create-profile-choose-folder =
    .label = Choisir le dossier…
    .accesskey = C
create-profile-use-default =
    .label = Utiliser le dossier par défaut
    .accesskey = U

### en-US

## First wizard page

## Second wizard page
