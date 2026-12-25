# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

profiles-title = À propos des profils
profiles-subtitle = Cette page vous aide à gérer vos profils. Chaque profil est un monde à part avec son propre historique, ses marque-pages, ses paramètres et ses modules.
profiles-create = Créer un nouveau profil
profiles-restart-title = Redémarrer
profiles-restart-in-safe-mode = Redémarrer avec les modules désactivés…
profiles-restart-normal = Redémarrer normalement…
profiles-conflict = Une autre copie de { -brand-product-name } a modifié les profils. Vous devez redémarrer { -brand-short-name } avant d’apporter d’autres modifications.
profiles-flush-fail-title = Modifications non enregistrées
profiles-flush-failed = Une erreur inattendue a empêché l’enregistrement de vos modifications.
profiles-flush-restart-button = Redémarrer { -brand-short-name }
profiles-name = Profil : { $name }
profiles-is-default = Profil par défaut
profiles-rootdir = Dossier racine
profiles-localdir = Dossier local
profiles-current-profile = Ce profil est en cours d’utilisation et ne peut pas être supprimé.
profiles-in-use-profile = Ce profil est utilisé par une autre application et ne peut pas être supprimé.
profiles-cannot-delete-profile = Impossible de supprimer un profil lié à d’autres profils.
profiles-rename = Renommer
profiles-remove = Supprimer
profiles-set-as-default = Définir comme profil par défaut
profiles-launch-profile = Lancer le profil dans un nouveau navigateur
profiles-cannot-set-as-default-title = Impossible de définir le profil par défaut
profiles-cannot-set-as-default-message = Le profil par défaut ne peut pas être changé pour { -brand-short-name }.
profiles-yes = oui
profiles-no = non
profiles-rename-profile-title = Renommer le profil
profiles-rename-profile = Renommer le profil { $name }
profiles-invalid-profile-name-title = Nom de profil non valide
profiles-invalid-profile-name = Le nom de profil « { $name } » n’est pas autorisé.
profiles-delete-profile-title = Supprimer le profil
profiles-delete-profile-confirm =
    La suppression d’un profil le retire de la liste des profils disponibles et est irréversible.
    Vous pouvez aussi supprimer les fichiers de données du profil, dont vos paramètres, certificats et autres données personnelles. Cette option supprime le dossier « { $dir } » et est irréversible.
    Voulez-vous supprimer les fichiers de données du profil ?
profiles-delete-files = Supprimer les fichiers
profiles-dont-delete-files = Conserver les fichiers
profiles-delete-profile-failed-title = Erreur
profiles-delete-profile-failed-message = Une erreur s’est produite lors de la suppression de ce profil.
profiles-opendir =
    { PLATFORM() ->
        [macos] Afficher dans le Finder
        [windows] Ouvrir le dossier
       *[other] Ouvrir le répertoire
    }

### en-US

profiles-flush-conflict = { profiles-conflict }
