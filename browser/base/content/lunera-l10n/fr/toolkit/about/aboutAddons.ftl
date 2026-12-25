# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

addons-page-title = Gestionnaire de modules complémentaires
search-header =
    .placeholder = Rechercher sur addons.mozilla.org
    .searchbuttonlabel = Rechercher
list-empty-get-extensions-message = Obtenez des extensions et des thèmes sur <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-get-dictionaries-message = Obtenez des dictionnaires sur <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-get-language-packs-message = Obtenez des paquetages linguistiques sur <a data-l10n-name="get-extensions">{ $domain }</a>
list-empty-installed =
    .value = Aucun module de ce type n’est installé
list-empty-available-updates =
    .value = Aucune mise à jour trouvée
list-empty-recent-updates =
    .value = Vous n’avez mis à jour aucun module récemment
list-empty-find-updates =
    .label = Rechercher des mises à jour
list-empty-button =
    .label = En savoir plus sur les modules
help-button = Assistance pour les modules
sidebar-help-button-title =
    .title = Assistance pour les modules
addons-settings-button = Paramètres de { -brand-short-name }
sidebar-settings-button-title =
    .title = Paramètres de { -brand-short-name }
show-unsigned-extensions-button =
    .label = Certaines extensions n’ont pas pu être vérifiées
show-all-extensions-button =
    .label = Afficher toutes les extensions
detail-last-updated =
    .label = Dernière mise à jour
addon-detail-description-expand = Afficher plus
addon-detail-description-collapse = Afficher moins
detail-contributions-description = Le développeur de ce module vous demande de soutenir la poursuite de son développement par une petite contribution.
detail-contributions-button = Contribuer
    .title = Contribuer au développement de ce module
    .accesskey = C
detail-update-type =
    .value = Mises à jour automatiques
detail-update-default =
    .label = Par défaut
    .tooltiptext = Installer automatiquement les mises à jour seulement si c’est le réglage par défaut
detail-update-automatic =
    .label = Activées
    .tooltiptext = Installer automatiquement les mises à jour
detail-update-manual =
    .label = Désactivées
    .tooltiptext = Ne pas installer automatiquement les mises à jour
detail-private-browsing-label = Exécuter dans les fenêtres privées
detail-private-disallowed-label = Non autorisé dans les fenêtres privées
detail-private-disallowed-description2 = Cette extension ne fonctionne pas en navigation privée. <a data-l10n-name="learn-more">En savoir plus</a>
detail-private-required-label = Nécessite l’accès aux fenêtres privées
detail-private-required-description2 = Cette extension a accès à vos activités en ligne pendant la navigation privée. <a data-l10n-name="learn-more">En savoir plus</a>
detail-private-browsing-on =
    .label = Autoriser
    .tooltiptext = Activer en navigation privée
detail-private-browsing-off =
    .label = Ne pas autoriser
    .tooltiptext = Désactiver en navigation privée
detail-home =
    .label = Page d’accueil
detail-home-value =
    .value = { detail-home.label }
detail-repository =
    .label = Profil du module
detail-repository-value =
    .value = { detail-repository.label }
detail-check-for-updates =
    .label = Rechercher des mises à jour
    .accesskey = m
    .tooltiptext = Rechercher des mises à jour pour ce module
detail-show-preferences =
    .label =
        { PLATFORM() ->
            [windows] Options
           *[other] Préférences
        }
    .accesskey =
        { PLATFORM() ->
            [windows] O
           *[other] P
        }
    .tooltiptext =
        { PLATFORM() ->
            [windows] Modifier les options de ce module
           *[other] Modifier les préférences de ce module
        }
detail-rating =
    .value = Note
addon-restart-now =
    .label = Redémarrer maintenant
disabled-unsigned-heading =
    .value = Certains modules ont été désactivés
disabled-unsigned-description =
    Les modules suivants n’ont pas été vérifiés pour être utilisés dans { -brand-short-name }. Vous pouvez
    <label data-l10n-name="find-addons">chercher des remplaçants</label> ou demander au développeur de les faire vérifier.
disabled-unsigned-learn-more = En savoir plus sur nos efforts pour vous protéger en ligne.
disabled-unsigned-devinfo =
    Les développeurs souhaitant faire vérifier leurs modules peuvent poursuivre en lisant notre
    <label data-l10n-name="learn-more">manuel</label>.
plugin-deprecation-description = Il manque quelque chose ? Certains plugins ne sont plus pris en charge par { -brand-short-name }. <label data-l10n-name="learn-more">En savoir plus.</label>
legacy-warning-show-legacy = Afficher les extensions héritées
legacy-extensions =
    .value = Extensions héritées
legacy-extensions-description = Ces extensions ne respectent pas les normes actuelles de { -brand-short-name } et ont donc été désactivées. <label data-l10n-name="legacy-learn-more">En savoir plus sur les changements concernant les modules</label>
private-browsing-description2 =
    { -brand-short-name } change le fonctionnement des extensions en navigation privée. Les nouvelles extensions que vous ajoutez à
    { -brand-short-name } ne s’exécutent pas par défaut dans les fenêtres privées. Sauf autorisation dans les paramètres,
    l’extension ne fonctionne pas en navigation privée et n’a pas accès à vos activités en ligne.
    Nous avons fait ce changement pour que votre navigation privée reste privée.
    <label data-l10n-name="private-browsing-learn-more">Découvrir comment gérer les paramètres des extensions</label>
aboutaddons-sidebar =
    .heading = Modules
addon-category-discover = Recommandations
addon-category-discover-title =
    .title = Recommandations
addon-category-theme = Thèmes
addon-category-theme-title =
    .title = Thèmes
addon-category-dictionary = Dictionnaires
addon-category-dictionary-title =
    .title = Dictionnaires
addon-category-locale = Langues
addon-category-locale-title =
    .title = Langues
addon-category-available-updates = Mises à jour disponibles
addon-category-available-updates-title =
    .title = Mises à jour disponibles
addon-category-recent-updates = Mises à jour récentes
addon-category-recent-updates-title =
    .title = Mises à jour récentes
addon-category-sitepermission = Permissions de sites
addon-category-sitepermission-title =
    .title = Permissions de sites
addon-sitepermission-host = Permissions de site pour { $host }
extensions-warning-safe-mode3 =
    .message = Tous les modules ont été désactivés par le mode de dépannage.
extensions-warning-check-compatibility2 =
    .message = La vérification de compatibilité des modules est désactivée. Vous avez peut-être des modules incompatibles.
extensions-warning-check-compatibility-button = Activer
    .title = Activer la vérification de compatibilité des modules
extensions-warning-update-security2 =
    .message = La vérification de sécurité des mises à jour de modules est désactivée. Des mises à jour pourraient compromettre votre sécurité.
extensions-warning-update-security-button = Activer
    .title = Activer la vérification de sécurité des mises à jour de modules
extensions-warning-imported-addons2 =
    .message = Veuillez terminer l’installation des extensions importées dans { -brand-short-name }.
extensions-warning-imported-addons-button = Installer les extensions
addon-updates-check-for-updates = Rechercher des mises à jour
    .accesskey = R
addon-updates-view-updates = Voir les mises à jour récentes
    .accesskey = V
addon-updates-update-addons-automatically = Mettre à jour les modules automatiquement
    .accesskey = M
addon-updates-reset-updates-to-automatic = Réactiver la mise à jour automatique de tous les modules
    .accesskey = a
addon-updates-reset-updates-to-manual = Passer tous les modules en mise à jour manuelle
    .accesskey = a
addon-updates-updating = Mise à jour des modules
addon-updates-installed = Vos modules ont été mis à jour.
addon-updates-none-found = Aucune mise à jour trouvée
addon-updates-manual-updates-found = Voir les mises à jour disponibles
addon-install-from-file = Installer un module depuis un fichier…
    .accesskey = I
addon-install-or-update-from-file = Installer ou mettre à jour un module depuis un fichier…
    .accesskey = I
addon-install-from-file-dialog-title = Sélectionner le module à installer
addon-install-from-file-filter-name = Modules
addon-open-about-debugging = Déboguer des modules
    .accesskey = b
addon-manage-extensions-shortcuts = Gérer les raccourcis d’extensions
    .accesskey = G
shortcuts-no-addons = Aucune extension n’est activée.
shortcuts-no-commands = Les extensions suivantes n’ont pas de raccourcis :
shortcuts-input =
    .placeholder = Saisissez un raccourci
shortcuts-remove-button =
    .aria-label = Supprimer le raccourci
shortcuts-browserAction2 = Activer le bouton de la barre d’outils
shortcuts-pageAction = Activer l’action de page
shortcuts-sidebarAction = Afficher/Masquer la barre latérale
shortcuts-modifier-mac = Incluez Ctrl, Alt ou ⌘
shortcuts-modifier-other = Incluez Ctrl ou Alt
shortcuts-invalid = Combinaison non valide
shortcuts-letter = Saisissez une lettre
shortcuts-system = Impossible de remplacer un raccourci de { -brand-short-name }
shortcuts-duplicate = Raccourci en double
shortcuts-duplicate-warning-message2 =
    .message = { $shortcut } est utilisé comme raccourci dans plusieurs cas. Les raccourcis en double peuvent provoquer des comportements inattendus.
shortcuts-exists = Déjà utilisé par { $addon }
shortcuts-card-expand-button =
    { $numberToShow ->
       *[other] Afficher { $numberToShow } de plus
    }
shortcuts-card-collapse-button = Afficher moins
header-back-button =
    .title = Retour
discopane-intro3 =
    Les extensions et les thèmes permettent de personnaliser { -brand-product-name }. Ils peuvent protéger votre vie privée,
    améliorer votre productivité, enrichir les médias, changer l’apparence de { -brand-product-name } et
    bien plus encore. Ces petits programmes sont souvent développés par des tiers. Voici
    une sélection que { -brand-short-name } <a data-l10n-name="learn-more-trigger">recommande</a> pour
    sa sécurité, ses performances et ses fonctionnalités exceptionnelles.
discopane-notice-recommendations2 =
    .message =
        Certaines de ces recommandations sont personnalisées. Elles s’appuient sur les autres
        extensions que vous avez installées, les préférences de votre profil et des statistiques d’utilisation.
discopane-notice-learn-more = En savoir plus
colorway-removal-notice-message =
    .heading = Votre ou vos thèmes de coloris ont été supprimés.
    .message =
        { -brand-product-name } a mis à jour sa collection de coloris. Nous avons retiré
        les anciennes versions de votre liste « Thèmes enregistrés ». Obtenez les nouvelles versions sur
        le site des modules.
colorway-removal-notice-learn-more = En savoir plus
colorway-removal-notice-button = Obtenir les thèmes de coloris à jour
forced-colors-theme-notice =
    .message = Les paramètres de contraste de Windows remplacent les thèmes de { -brand-short-name }. Désactivez-les pour utiliser des thèmes dans { -brand-short-name }.
privacy-policy = Politique de confidentialité
created-by-author = par <a data-l10n-name="author">{ $author }</a>
user-count = Utilisateurs : { $dailyUsers }
install-extension-button = Ajouter à { -brand-product-name }
install-theme-button = Installer le thème
manage-addon-button = Gérer
find-more-addons = Trouver d’autres modules
find-more-themes = Trouver d’autres thèmes
addon-options-button =
    .aria-label = Plus d’options
report-addon-button = Signaler
remove-addon-button = Supprimer
remove-addon-disabled-button = Suppression impossible <a data-l10n-name="link">Pourquoi ?</a>
disable-addon-button = Désactiver
enable-addon-button = Activer
extension-enable-addon-button-label =
    .aria-label = Activer
preferences-addon-button =
    { PLATFORM() ->
        [windows] Options
       *[other] Préférences
    }
details-addon-button = Détails
release-notes-addon-button = Notes de version
extension-enabled-heading = Activées
extension-disabled-heading = Désactivées
theme-enabled-heading = Activé
theme-disabled-heading2 = Thèmes enregistrés
plugin-enabled-heading = Activés
plugin-disabled-heading = Désactivés
dictionary-enabled-heading = Activés
dictionary-disabled-heading = Désactivés
locale-enabled-heading = Activées
locale-disabled-heading = Désactivées
sitepermission-enabled-heading = Activées
sitepermission-disabled-heading = Désactivées
always-activate-button = Toujours activer
never-activate-button = Ne jamais activer
addon-detail-author-label = Auteur
addon-detail-last-updated-label = Dernière mise à jour
addon-detail-homepage-label = Page d’accueil
addon-detail-rating-label = Note
install-postponed-message2 =
    .message = Cette extension sera mise à jour au redémarrage de { -brand-short-name }.
install-postponed-button = Mettre à jour maintenant
addon-name-disabled = { $name } (désactivé)
addon-detail-reviews-link =
    { $numberOfReviews ->
        [one] { $numberOfReviews } avis
       *[other] { $numberOfReviews } avis
    }
pending-uninstall-description2 =
    .message = { $addon } a été supprimé.
pending-uninstall-undo-button = Annuler
addon-detail-updates-label = Autoriser les mises à jour automatiques
addon-detail-updates-radio-default = Par défaut
addon-detail-updates-radio-on = Activées
addon-detail-updates-radio-off = Désactivées
addon-detail-update-check-label = Rechercher des mises à jour
install-update-button = Mettre à jour
addon-badge-private-browsing-allowed3 =
    .title = Autorisée dans les fenêtres privées
addon-detail-private-browsing-help = Si elle est autorisée, l’extension aura accès à vos activités en ligne pendant la navigation privée. <a data-l10n-name="learn-more">En savoir plus</a>
addon-detail-private-browsing-allow = Autoriser
addon-detail-private-browsing-disallow = Ne pas autoriser
addon-detail-quarantined-domains-label = Exécuter sur les sites soumis à des restrictions
addon-detail-quarantined-domains-help = Si elle est autorisée, l’extension aura accès aux sites restreints par { -vendor-short-name }. N’autorisez que si vous faites confiance à cette extension.
addon-detail-quarantined-domains-allow = Autoriser
addon-detail-quarantined-domains-disallow = Ne pas autoriser
addon-badge-recommended4 =
    .title = { -brand-short-name } ne recommande que les extensions qui respectent des normes de sécurité et de performance
addon-badge-line4 =
    .title = Extension officielle. Respecte les normes de sécurité et de performance
addon-badge-verified4 =
    .title = Cette extension a été examinée pour vérifier qu’elle respecte des normes de sécurité et de performance
available-updates-heading = Mises à jour disponibles
recent-updates-heading = Mises à jour récentes
release-notes-loading = Chargement…
release-notes-error = Désolé, une erreur est survenue lors du chargement des notes de version.
addon-permissions-empty2 = Cette extension ne nécessite aucune permission.
addon-permissions-required-label = Requises :
addon-permissions-optional-label = Facultatives :
addon-permissions-learnmore = En savoir plus sur les permissions
addon-permissions-managed-by-policy = Certaines permissions sont gérées par votre organisation.
recommended-extensions-heading = Extensions recommandées
recommended-themes-heading = Thèmes recommandés
addon-sitepermissions-required = Accorde les capacités suivantes à <span data-l10n-name="hostname">{ $hostname }</span> :
recommended-theme-1 = Envie de créativité ? <a data-l10n-name="link">Créez votre propre thème.</a>
extension-heading = Gérez vos extensions
theme-heading = Gérez vos thèmes
plugin-heading = Gérez vos plugins
dictionary-heading = Gérez vos dictionnaires
locale-heading = Gérez vos langues
updates-heading = Gérez vos mises à jour
sitepermission-heading = Gérez vos permissions de sites
discover-heading = Personnalisez { -brand-short-name }
shortcuts-heading = Gérer les raccourcis d’extensions
default-heading-search-label = Trouver d’autres modules
addons-heading-search-input =
    .placeholder = Rechercher sur addons.mozilla.org
addons-heading-search-button =
    .title = Rechercher sur addons.mozilla.org
    .aria-label = Rechercher sur addons.mozilla.org
addon-page-options-button =
    .title = Outils pour tous les modules
details-notification-incompatible2 =
    .message = { $name } est incompatible avec { -brand-short-name } { $version }.
details-notification-unsigned-and-disabled2 =
    .message = { $name } n’a pas pu être vérifié pour une utilisation dans { -brand-short-name } et a été désactivé.
details-notification-unsigned2 =
    .message = { $name } n’a pas pu être vérifié pour une utilisation dans { -brand-short-name }. Soyez prudent.
details-notification-hard-blocked-extension =
    .message = Cette extension est bloquée pour non-respect des règles applicables aux modules et a été désactivée.
details-notification-hard-blocked-other =
    .message = Ce module est bloqué pour non-respect des règles applicables aux modules et a été désactivé.
details-notification-blocked-link2 = Voir les détails
details-notification-soft-blocked-extension-disabled2 =
    .message = Cette extension est soumise à des restrictions et a été désactivée. Vous pouvez l’activer, mais cela peut être risqué.
details-notification-soft-blocked-extension-enabled2 =
    .message = Cette extension est soumise à des restrictions. Son utilisation peut être risquée.
details-notification-soft-blocked-other-disabled2 =
    .message = Ce module est soumis à des restrictions et a été désactivé. Vous pouvez l’activer, mais cela peut être risqué.
details-notification-soft-blocked-other-enabled2 =
    .message = Ce module est soumis à des restrictions. Son utilisation peut être risquée.
details-notification-softblocked-link2 = Voir les détails
details-notification-gmp-pending2 =
    .message = { $name } sera installé sous peu.
plugins-gmp-license-info = Informations de licence
plugins-gmp-privacy-info = Informations sur la vie privée
plugins-openh264-name = Codec vidéo OpenH264 fourni par Cisco Systems, Inc.
plugins-openh264-description = Ce plugin est installé automatiquement pour respecter la spécification WebRTC et permettre les appels WebRTC avec les appareils qui exigent le codec vidéo H.264. Consultez https://www.openh264.org/ pour voir le code source du codec et en savoir plus sur son implémentation.
plugins-widevine-name = Module de déchiffrement de contenu Widevine fourni par Google Inc.
plugins-widevine-description = Ce plugin permet la lecture de médias chiffrés conformément à la spécification Encrypted Media Extensions. Les sites utilisent généralement le chiffrement des médias pour empêcher la copie de contenus premium. Consultez https://www.w3.org/TR/encrypted-media/ pour en savoir plus sur Encrypted Media Extensions.
addon-permissions-data-collection-heading = Collecte de données
addon-permissions-data-collection-empty = D’après le développeur, cette extension ne nécessite aucune collecte de données.
addon-data-collection-provided = Informations fournies par le développeur de l’extension
addon-data-collection-learnmore = En savoir plus sur la collecte de données
permissions-data-addon-button = Permissions et données
mlmodel-extension-label = Utilisé par l’extension { $extensionName }
mlmodel-about-inference = { -brand-short-name } l’utilise sur about:inference
mlmodel-link-preview = { -brand-short-name } l’utilise pour générer les points clés lors de l’aperçu des liens
mlmodel-pdfjs = { -brand-short-name } l’utilise pour créer un texte alternatif pour les images que vous ajoutez aux PDF
mlmodel-smart-tab-topic-engine = { -brand-short-name } l’utilise pour suggérer des noms à vos dossiers d’onglets
mlmodel-smart-tab-embedding-engine = { -brand-short-name } l’utilise pour suggérer des onglets pour vos dossiers d’onglets
mlmodel-formfill-engine = { -brand-short-name } l’utilise pour aider à remplir les formulaires d’adresse
addon-category-mlmodel = IA sur l’appareil
addon-category-mlmodel-title =
    .title = IA sur l’appareil
mlmodel-heading = Gérer les modèles d’IA sur l’appareil
mlmodel-description = Certaines fonctionnalités et extensions de { -brand-short-name } reposent sur des modèles d’IA qui fonctionnent localement sur votre appareil. Cette approche protège votre vie privée et améliore souvent les performances. <a data-l10n-name="learn-more">En savoir plus</a>
mlmodel-remove-addon-button =
    .aria-label = Supprimer
mlmodel-addon-detail-totalsize-label = Taille du fichier
mlmodel-addon-detail-last-used-label = Dernière utilisation
mlmodel-addon-detail-used-by-label = Utilisé par
mlmodel-addon-detail-model-card = Fiche du modèle
mlmodel-addon-detail-model-card-link-label = Voir sur Hugging Face

### en-US

## Variables
##   $domain - Domain name where add-ons are available (e.g. addons.mozilla.org)

##

detail-version =
    .label = Version

addon-category-extension = Extensions
addon-category-extension-title =
    .title = Extensions

addon-category-plugin = Plugins
addon-category-plugin-title =
    .title = Plugins

## These are global warnings

## Strings connected to add-on updates

# This menu item is a checkbox that toggles the default global behavior for
# add-on update checking.

## Specific add-ons can have custom update checking behaviors ("Manually",
## "Automatically", "Use default global behavior"). These menu items reset the
## update checking behavior for all add-ons to the default global behavior
## (which itself is either "Automatically" or "Manually", controlled by the
## extensions-updates-update-addons-automatically.label menu item).

## Status messages displayed when updating add-ons

## Add-on install/debug strings for page options menu

## Extension shortcut management

## Recommended add-ons page

## Add-on actions

permissions-addon-button = Permissions

addon-detail-version-label = Version

## Pending uninstall message bar

# aria-label associated to the updates row to help screen readers to announce the group
# of input controls being entered.
addon-detail-group-label-updates =
    .aria-label = { addon-detail-updates-label }

# aria-label associated to the private browsing row to help screen readers to announce the group
# of input controls being entered.
addon-detail-group-label-private-browsing =
    .aria-label = { detail-private-browsing-label }

## "sites with restrictions" (internally called "quarantined") are special domains
## where add-ons are normally blocked for security reasons.

# aria-label associated to the quarantined domains exempt row to help screen readers to announce the group.
addon-detail-group-label-quarantined-domains =
    .aria-label = { addon-detail-quarantined-domains-label }

## This is the tooltip text for the recommended badges for an extension in about:addons. The
## badge is a small icon displayed next to an extension when it is recommended on AMO.

##

addon-permissions-heading = Permissions

## Page headings

## Detail notifications
## Variables:
##   $name (string) - Name of the add-on.

## Gecko Media Plugins (GMPs)

## Headings for the Permissions tab in `about:addons` when the data collection
## feature is enabled.

## Mapping Engine IDs from AI models to how that feature represented by the engine Id is described in the used by section in local model management
