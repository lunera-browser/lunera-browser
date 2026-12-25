# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

menu-application-preferences =
    .label = Préférences
menu-application-settings =
    .label = Paramètres…
menu-application-set-as-default =
    .label = Définir { -brand-shorter-name } comme navigateur par défaut
menu-application-hide-this =
    .label = Masquer { -brand-shorter-name }
menu-application-hide-other =
    .label = Masquer les autres
menu-application-show-all =
    .label = Tout afficher
menu-application-touch-bar =
    .label = Personnaliser la Touch Bar…
menu-quit =
    .label =
        { PLATFORM() ->
            [windows] Quitter
           *[other] Quitter
        }
    .accesskey =
        { PLATFORM() ->
            [windows] Q
           *[other] Q
        }
menu-quit-mac =
    .label = Quitter { -brand-shorter-name }
menu-about =
    .label = À propos de { -brand-shorter-name }
    .accesskey = p
menu-file =
    .label = Fichier
    .accesskey = F
menu-file-new-tab =
    .label = Nouvel onglet
    .accesskey = t
menu-file-new-container-tab =
    .label = Nouvel onglet contextuel
    .accesskey = x
menu-file-new-window =
    .label = Nouvelle fenêtre
    .accesskey = N
menu-file-new-private-window =
    .label = Nouvelle fenêtre privée
    .accesskey = p
menu-file-open-location =
    .label = Ouvrir une adresse…
menu-file-open-file =
    .label = Ouvrir un fichier…
    .accesskey = O
menu-file-close-tab =
    .label =
        { $tabCount ->
            [1] Fermer l’onglet
           *[other] Fermer { $tabCount } onglets
        }
    .accesskey = F
menu-file-close-window =
    .label = Fermer la fenêtre
    .accesskey = m
menu-file-save-page =
    .label = Enregistrer la page sous…
    .accesskey = E
menu-file-email-link =
    .label = Envoyer un lien par e-mail…
    .accesskey = v
menu-file-share-url =
    .label = Partager
    .accesskey = g
menu-file-share-qrcode =
    .label = Générer un code QR…
    .accesskey = Q
menu-file-share-qrcode2 =
    .label = Générer un code QR
    .accesskey = Q
menu-file-print-setup =
    .label = Mise en page…
    .accesskey = M
menu-file-print =
    .label = Imprimer…
    .accesskey = I
menu-file-import-from-another-browser =
    .label = Importer d’un autre navigateur…
    .accesskey = u
menu-file-go-offline =
    .label = Travailler hors connexion
    .accesskey = h
menu-edit =
    .label = Édition
    .accesskey = d
menu-edit-find-in-page =
    .label = Rechercher dans la page…
    .accesskey = R
menu-edit-find-again =
    .label = Rechercher le suivant
    .accesskey = s
menu-edit-bidi-switch-text-direction =
    .label = Changer le sens du texte
    .accesskey = x
menu-view =
    .label = Affichage
    .accesskey = A
menu-view-toolbars-menu =
    .label = Barres d’outils
    .accesskey = B
menu-view-customize-toolbar2 =
    .label = Personnaliser la barre d’outils…
    .accesskey = P
menu-view-sidebar =
    .label = Barre latérale
    .accesskey = l
menu-view-bookmarks =
    .label = Marque-pages
menu-view-history-button =
    .label = Historique
menu-view-synced-tabs-sidebar =
    .label = Onglets synchronisés
menu-view-full-zoom =
    .label = Zoom
    .accesskey = Z
menu-view-full-zoom-enlarge =
    .label = Zoom avant
    .accesskey = v
menu-view-full-zoom-reduce =
    .label = Zoom arrière
    .accesskey = r
menu-view-full-zoom-actual-size =
    .label = Taille réelle
    .accesskey = T
menu-view-full-zoom-toggle =
    .label = Zoom texte seulement
    .accesskey = x
menu-view-page-style-menu =
    .label = Style de la page
    .accesskey = S
menu-view-page-style-no-style =
    .label = Aucun style
    .accesskey = u
menu-view-page-basic-style =
    .label = Style de base de la page
    .accesskey = b
menu-view-repair-text-encoding =
    .label = Réparer l’encodage du texte
    .accesskey = c
menu-view-enter-full-screen =
    .label = Activer le plein écran
    .accesskey = n
menu-view-exit-full-screen =
    .label = Quitter le plein écran
    .accesskey = n
menu-view-full-screen =
    .label = Plein écran
    .accesskey = n
menu-view-enter-readerview =
    .label = Activer le mode lecture
    .accesskey = m
menu-view-close-readerview =
    .label = Fermer le mode lecture
    .accesskey = m
menu-view-show-all-tabs =
    .label = Afficher tous les onglets
    .accesskey = o
menu-view-bidi-switch-page-direction =
    .label = Changer le sens de la page
    .accesskey = g
menu-history =
    .label = Historique
    .accesskey = H
menu-history-show-all-history =
    .label = Afficher tout l’historique
menu-history-clear-recent-history =
    .label = Effacer l’historique récent…
menu-history-synced-tabs =
    .label = Onglets synchronisés
menu-history-restore-last-session =
    .label = Restaurer la session précédente
menu-history-hidden-tabs =
    .label = Onglets masqués
menu-history-undo-menu =
    .label = Onglets récemment fermés
menu-history-undo-window-menu =
    .label = Fenêtres récemment fermées
menu-history-search =
    .label = Rechercher dans l’historique
menu-bookmarks-menu =
    .label = Marque-pages
    .accesskey = M
menu-bookmarks-manage =
    .label = Gérer les marque-pages
menu-bookmark-tab =
    .label = Marquer l’onglet courant…
menu-edit-bookmark =
    .label = Modifier ce marque-page…
menu-bookmarks-search =
    .label = Rechercher dans les marque-pages
menu-bookmarks-all-tabs =
    .label = Marquer tous les onglets…
menu-bookmarks-toolbar =
    .label = Barre personnelle
menu-bookmarks-other =
    .label = Autres marque-pages
menu-bookmarks-mobile =
    .label = Marque-pages des appareils mobiles
menu-profiles-menu =
    .label = Profils
    .accesskey = P
menu-profiles-manage-profiles =
    .label = Gérer les profils
menu-profiles-new-profile =
    .label = Nouveau profil
menu-profiles-current =
    .label = { $profileName } (actuel)
menu-tools =
    .label = Outils
    .accesskey = O
menu-tools-downloads =
    .label = Téléchargements
    .accesskey = T
menu-tools-extensions-and-themes =
    .label = Extensions et thèmes
    .accesskey = E
menu-tools-fxa-sign-in2 =
    .label = Connexion
    .accesskey = C
menu-tools-turn-on-sync2 =
    .label = Activer la synchronisation…
    .accesskey = A
menu-tools-sync-now =
    .label = Synchroniser maintenant
    .accesskey = S
menu-tools-fxa-re-auth =
    .label = Se reconnecter à { -brand-product-name }…
    .accesskey = r
menu-tools-browser-tools =
    .label = Outils du navigateur
    .accesskey = n
menu-tools-task-manager =
    .label = Gestionnaire de tâches
    .accesskey = G
menu-tools-page-source =
    .label = Code source de la page
    .accesskey = u
menu-tools-page-info =
    .label = Informations sur la page
    .accesskey = I
menu-settings =
    .label = Paramètres
    .accesskey =
        { PLATFORM() ->
            [windows] P
           *[other] P
        }
menu-tools-layout-debugger =
    .label = Débogueur de mise en page
    .accesskey = D
menu-window-menu =
    .label = Fenêtre
menu-window-bring-all-to-front =
    .label = Tout ramener au premier plan
menu-help =
    .label = Aide
    .accesskey = i
menu-get-help =
    .label = Obtenir de l’aide
    .accesskey = O
menu-help-more-troubleshooting-info =
    .label = Informations de dépannage
    .accesskey = I
menu-help-share-ideas =
    .label = Partager des idées et des commentaires…
    .accesskey = P
menu-help-enter-troubleshoot-mode2 =
    .label = Mode de dépannage…
    .accesskey = M
menu-help-exit-troubleshoot-mode =
    .label = Désactiver le mode de dépannage
    .accesskey = m
menu-help-switch-device =
    .label = Passer à un nouvel appareil
    .accesskey = n
menu-help-report-deceptive-site =
    .label = Signaler un site trompeur…
    .accesskey = t
menu-help-not-deceptive =
    .label = Ceci n’est pas un site trompeur…
    .accesskey = t
menu-report-broken-site =
    .label = Signaler un site défaillant

### en-US

# NOTE: For English locales, strings in this file should be in APA-style Title Case.
# See https://apastyle.apa.org/style-grammar-guidelines/capitalization/title-case
#
# NOTE: For Engineers, please don't reuse these strings outside of the menubar.

## Application Menu (macOS only)

menu-application-services =
    .label = Services

##

## File Menu

## Edit Menu

## View Menu

## These should match what Safari and other Apple applications
## use on macOS.

## These menu items may use the same accesskey.

##

## History Menu

## Bookmarks Menu

## Profiles Menu

## Tools Menu

## Window Menu

## Help Menu

# NOTE: For Engineers, any additions or changes to Help menu strings should
# also be reflected in the related strings in appmenu.ftl. Those strings, by
# convention, will have the same ID as these, but prefixed with "app".
# Example: appmenu-get-help
#
# These strings are duplicated to allow for different casing depending on
# where the strings appear.
