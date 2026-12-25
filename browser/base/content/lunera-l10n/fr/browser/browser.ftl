# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

browser-main-private-window-title =
    { PLATFORM() ->
        [macos] { -brand-full-name } — Navigation privée
       *[other] Navigation privée de { -brand-full-name }
    }
browser-main-private-suffix-for-content = Navigation privée
private-browsing-shortcut-text-2 = Navigation privée de { -brand-shortcut-name }
urlbar-identity-button =
    .aria-label = Voir les informations du site
urlbar-services-notification-anchor =
    .tooltiptext = Ouvrir le panneau du message d’installation
urlbar-web-notification-anchor =
    .tooltiptext = Autoriser ou non les notifications de ce site
urlbar-midi-notification-anchor =
    .tooltiptext = Ouvrir le panneau MIDI
urlbar-serial-notification-anchor =
    .tooltiptext = Ouvrir le panneau des ports série
urlbar-eme-notification-anchor =
    .tooltiptext = Gérer l’utilisation des logiciels DRM
urlbar-web-authn-anchor =
    .tooltiptext = Ouvrir le panneau d’authentification web
urlbar-canvas-notification-anchor =
    .tooltiptext = Gérer l’autorisation d’extraction du canevas
urlbar-web-rtc-share-microphone-notification-anchor =
    .tooltiptext = Gérer le partage de votre microphone avec le site
urlbar-default-notification-anchor =
    .tooltiptext = Ouvrir le panneau de message
urlbar-geolocation-notification-anchor =
    .tooltiptext = Ouvrir le panneau de demande de localisation
urlbar-localhost-notification-anchor =
    .tooltiptext = Gérer l’accès de ce site aux appareils locaux
urlbar-local-network-notification-anchor =
    .tooltiptext = Gérer le partage de l’accès à votre réseau local avec ce site
urlbar-xr-notification-anchor =
    .tooltiptext = Ouvrir le panneau d’autorisation de réalité virtuelle
urlbar-storage-access-anchor =
    .tooltiptext = Ouvrir le panneau d’autorisation de l’activité de navigation
urlbar-web-rtc-share-screen-notification-anchor =
    .tooltiptext = Gérer le partage de vos fenêtres ou de votre écran avec le site
urlbar-indexed-db-notification-anchor =
    .tooltiptext = Ouvrir le panneau du stockage hors connexion
urlbar-password-notification-anchor =
    .tooltiptext = Ouvrir le panneau d’enregistrement du mot de passe
urlbar-web-rtc-share-devices-notification-anchor =
    .tooltiptext = Gérer le partage de votre caméra et/ou microphone avec le site
urlbar-web-rtc-share-speaker-notification-anchor =
    .tooltiptext = Gérer le partage d’autres haut-parleurs avec le site
urlbar-autoplay-notification-anchor =
    .tooltiptext = Ouvrir le panneau de lecture automatique
urlbar-persistent-storage-notification-anchor =
    .tooltiptext = Conserver des données dans le stockage persistant
urlbar-addons-notification-anchor =
    .tooltiptext = Ouvrir le panneau d’installation de module
urlbar-search-tips-confirm = OK, j’ai compris
urlbar-search-tips-confirm-short = J’ai compris
urlbar-result-menu-button =
    .title = Ouvrir le menu
urlbar-result-menu-button-feedback = Commentaires
    .title = Ouvrir le menu
urlbar-result-menu-learn-more =
    .label = En savoir plus
    .accesskey = s
urlbar-result-menu-remove-from-history =
    .label = Supprimer de l’historique
urlbar-result-menu-tip-get-help =
    .label = Obtenir de l’aide
    .accesskey = O
urlbar-result-menu-dismiss-suggestion =
    .label = Ignorer cette suggestion
    .accesskey = I
urlbar-result-menu-manage-firefox-suggest =
    .label = Gérer { -firefox-suggest-brand-name }
    .accesskey = G
urlbar-result-menu-report-inaccurate-location =
    .label = Signaler une localisation incorrecte
urlbar-result-menu-show-less-frequently =
    .label = Afficher moins souvent
urlbar-result-menu-dont-show-weather-suggestions =
    .label = Ne plus suggérer la météo
urlbar-splitbutton-dropmarker =
    .title = Ouvrir le menu
urlbar-feedback-acknowledgment = Merci pour votre commentaire
urlbar-dismissal-acknowledgment-weather = Merci pour votre commentaire. Les suggestions météo ne s’afficheront plus.
urlbar-search-tips-onboard = Tapez moins, trouvez plus : lancez une recherche { $engineName } depuis la barre d’adresse.
urlbar-search-tips-redirect-2 = Lancez votre recherche dans la barre d’adresse pour voir les suggestions de { $engineName } et votre historique de navigation.
urlbar-tabtosearch-onboard = Sélectionnez ce raccourci pour trouver plus vite ce qu’il vous faut.
urlbar-search-mode-bookmarks = Marque-pages
urlbar-search-mode-tabs = Onglets
urlbar-search-mode-history = Historique
urlbar-geolocation-blocked =
    .tooltiptext = Vous avez bloqué la localisation pour ce site web.
urlbar-localhost-blocked =
    .tooltiptext = Vous avez bloqué les connexions aux appareils locaux pour ce site web.
urlbar-local-network-blocked =
    .tooltiptext = Vous avez bloqué les connexions au réseau local pour ce site web.
urlbar-xr-blocked =
    .tooltiptext = Vous avez bloqué l’accès aux appareils de réalité virtuelle pour ce site web.
urlbar-web-notifications-blocked =
    .tooltiptext = Vous avez bloqué les notifications pour ce site web.
urlbar-camera-blocked =
    .tooltiptext = Vous avez bloqué votre caméra pour ce site web.
urlbar-microphone-blocked =
    .tooltiptext = Vous avez bloqué votre microphone pour ce site web.
urlbar-screen-blocked =
    .tooltiptext = Vous avez interdit à ce site web de partager votre écran.
urlbar-persistent-storage-blocked =
    .tooltiptext = Vous avez bloqué le stockage persistant pour ce site web.
urlbar-popup-blocked2 =
    .tooltiptext = Vous avez bloqué les fenêtres popup et les redirections tierces pour ce site web.
urlbar-autoplay-media-blocked =
    .tooltiptext = Vous avez bloqué la lecture automatique des médias avec son pour ce site web.
urlbar-canvas-blocked =
    .tooltiptext = Vous avez bloqué l’extraction des données de canevas pour ce site web.
urlbar-midi-blocked =
    .tooltiptext = Vous avez bloqué l’accès MIDI pour ce site web.
urlbar-serial-blocked =
    .tooltiptext = Vous avez bloqué l’accès aux ports série pour ce site web.
urlbar-install-blocked =
    .tooltiptext = Vous avez bloqué l’installation de modules pour ce site web.
urlbar-star-edit-bookmark =
    .tooltiptext = Modifier ce marque-page ({ $shortcut })
urlbar-star-add-bookmark =
    .tooltiptext = Marquer cette page ({ $shortcut })
urlbar-split-view-button =
    .tooltiptext = Vue scindée
    .aria-label = Vue scindée
clear-search-history =
    .label = Effacer l’historique de recherche
    .accesskey = h
page-action-manage-extension2 =
    .label = Gérer l’extension…
    .accesskey = G
page-action-remove-extension2 =
    .label = Supprimer l’extension
    .accesskey = m
full-screen-autohide =
    .label = Masquer les barres d’outils
    .accesskey = M
full-screen-exit =
    .label = Quitter le mode plein écran
    .accesskey = Q
search-one-offs-with-title = Cette fois-ci, rechercher avec :
search-one-offs-change-settings-compact-button =
    .tooltiptext = Modifier les paramètres de recherche
search-one-offs-context-open-new-tab =
    .label = Rechercher dans un nouvel onglet
    .accesskey = t
search-one-offs-context-set-as-default =
    .label = Définir comme moteur de recherche par défaut
    .accesskey = D
search-one-offs-context-set-as-default-private =
    .label = Définir comme moteur par défaut en navigation privée
    .accesskey = p
search-one-offs-add-engine =
    .label = Ajouter « { $engineName } »
    .tooltiptext = Ajouter le moteur de recherche « { $engineName } »
    .aria-label = Ajouter le moteur de recherche « { $engineName } »
search-one-offs-add-engine-menu =
    .label = Ajouter un moteur de recherche
search-one-offs-bookmarks =
    .tooltiptext = Marque-pages ({ $restrict })
search-one-offs-tabs =
    .tooltiptext = Onglets ({ $restrict })
search-one-offs-history =
    .tooltiptext = Historique ({ $restrict })
quickactions-addons = Voir les modules
quickactions-cmd-addons3 = extensions, thèmes, modules, modules complémentaires
quickactions-bookmarks2 = Gérer les marque-pages
quickactions-cmd-bookmarks = marque-pages
quickactions-clearrecenthistory = Effacer l’historique récent
quickactions-cmd-clearrecenthistory2 = cookies, effacer les cookies, cache, vider le cache, données de navigation, effacer les données de navigation, historique, effacer l’historique récent
quickactions-downloads2 = Voir les téléchargements
quickactions-cmd-downloads = téléchargements
quickactions-extensions = Gérer les extensions
quickactions-cmd-extensions2 = extensions, modules, modules complémentaires
quickactions-firefoxview = Ouvrir { -firefoxview-brand-name }
quickactions-cmd-firefoxview = ouvrir { -firefoxview-brand-name }, { -firefoxview-brand-name }, ouvrir la vue, vue
quickactions-help = Aide de { -brand-product-name }
quickactions-cmd-help = aide, assistance
quickactions-inspector2 = Ouvrir les outils de développement
quickactions-cmd-inspector2 = inspecteur, devtools, outils de développement
quickactions-colorpicker = Choisir une couleur
quickactions-cmd-colorpicker = sélecteur de couleurs, pipette, choisir une couleur
quickactions-cmd-library = bibliothèque
quickactions-library = Ouvrir la bibliothèque
quickactions-logins2 = Gérer les mots de passe
quickactions-cmd-logins = identifiants, mots de passe
quickactions-mute = Couper le son des onglets
quickactions-cmd-mute = couper le son, muet, chut
quickactions-print2 = Imprimer la page
quickactions-cmd-print = imprimer
quickactions-savepdf = Enregistrer la page en PDF
quickactions-cmd-savepdf2 = pdf, enregistrer la page
quickactions-private2 = Ouvrir une fenêtre privée
quickactions-cmd-private = navigation privée
quickactions-refresh = Réparer { -brand-short-name }
quickactions-cmd-refresh = réparer, réinitialiser
quickactions-restart = Redémarrer { -brand-short-name }
quickactions-cmd-restart = redémarrer
quickactions-screenshot3 = Capturer l’écran
quickactions-cmd-screenshot2 = capture d’écran, capturer l’écran
quickactions-translate = Traduire
quickactions-cmd-translate = traduire
quickactions-settings2 = Gérer les paramètres
quickactions-cmd-settings2 = paramètres, préférences, options, gérer
quickactions-themes = Gérer les thèmes
quickactions-cmd-themes2 = thèmes, modules, modules complémentaires
quickactions-update = Mettre à jour { -brand-short-name }
quickactions-cmd-update = mettre à jour, mise à jour
quickactions-viewsource2 = Code source de la page
quickactions-cmd-viewsource2 = code source, source, source de la page
quickactions-labs = Ouvrir { -firefoxlabs-brand-name }
quickactions-cmd-labs = labs, expérience
quickactions-learn-more =
    .title = En savoir plus sur les actions rapides
press-tab-label = Appuyez sur Tab pour sélectionner :
bookmarks-add-bookmark = Ajouter un marque-page
bookmarks-edit-bookmark = Modifier le marque-page
bookmark-panel-cancel =
    .label = Annuler
    .accesskey = A
bookmark-panel-remove =
    .label =
        { $count ->
            [1] Supprimer le marque-page
           *[other] Supprimer { $count } marque-pages
        }
    .accesskey = S
bookmark-panel-show-editor-checkbox =
    .label = Afficher l’éditeur lors de l’enregistrement
    .accesskey = f
bookmark-panel-save-button =
    .label = Enregistrer
identity-site-information = Informations sur { $host }
identity-header-security-with-host =
    .title = Sécurité de la connexion pour { $host }
identity-connection-not-secure = Connexion non sécurisée
identity-connection-secure = Connexion sécurisée
identity-connection-failure = Échec de la connexion
identity-connection-internal = Ceci est une page { -brand-short-name } sécurisée.
identity-connection-file = Cette page est enregistrée sur votre ordinateur.
identity-connection-associated = Cette page est chargée depuis une autre page.
identity-extension-page = Cette page est chargée depuis une extension.
identity-active-blocked = { -brand-short-name } a bloqué des parties non sécurisées de cette page.
identity-custom-root = Connexion vérifiée par un émetteur de certificats non reconnu par Lunera.
identity-passive-loaded = Des parties de cette page ne sont pas sécurisées (les images, par exemple).
identity-active-loaded = Vous avez désactivé la protection sur cette page.
identity-weak-encryption = Cette page utilise un chiffrement faible.
identity-https-only-connection-upgraded = (convertie en HTTPS)
identity-https-only-label2 = Passer automatiquement ce site en connexion sécurisée
identity-https-only-dropdown-on =
    .label = Activé
identity-https-only-dropdown-off =
    .label = Désactivé
identity-https-only-dropdown-off-temporarily =
    .label = Désactivé temporairement
identity-https-only-info-turn-on3 = Activez la conversion HTTPS pour ce site si vous voulez que { -brand-short-name } sécurise la connexion quand c’est possible.
identity-https-only-info-turn-off3 = Si la page semble défaillante, vous pouvez désactiver la conversion HTTPS pour ce site afin de la recharger en HTTP non sécurisé.
identity-https-only-info-no-upgrade = Impossible de convertir la connexion HTTP.
identity-permissions-storage-access-header = Cookies intersites
identity-permissions-storage-access-hint = Ces tiers peuvent utiliser des cookies intersites et des données de site pendant que vous êtes sur ce site.
identity-permissions-storage-access-learn-more = En savoir plus
identity-permissions-reload-hint = Vous devrez peut-être actualiser la page pour appliquer les changements.
identity-clear-site-data =
    .label = Effacer les cookies et les données de sites…
identity-connection-not-secure-security-view = Vous n’êtes pas connecté de façon sécurisée à ce site.
identity-connection-verified = Vous êtes connecté de façon sécurisée à ce site.
identity-ev-owner-label = Certificat délivré à :
identity-verifier-label = Vérifié par :
identity-etsi = Qualifié au sens du règlement (UE) 2024/1183.
identity-description-custom-root2 = Lunera ne reconnaît pas cet émetteur de certificats. Il a peut-être été ajouté par votre système d’exploitation ou par un administrateur.
identity-cert-exception-overridden = Vous avez ajouté une exception de sécurité pour ce site.
identity-remove-cert-exception =
    .label = Supprimer l’exception
    .accesskey = S
identity-description-insecure = Votre connexion à ce site n’est pas privée. Les informations que vous envoyez (mots de passe, messages, cartes bancaires, etc.) peuvent être vues par d’autres.
identity-description-weak-cipher-intro = Votre connexion à ce site web utilise un chiffrement faible et n’est pas privée.
identity-description-weak-cipher-risk = D’autres personnes peuvent voir vos informations ou modifier le comportement du site web.
identity-description-active-blocked2 = { -brand-short-name } a bloqué des parties non sécurisées de cette page.
identity-description-passive-loaded = Votre connexion n’est pas privée et les informations que vous partagez avec le site peuvent être vues par d’autres.
identity-description-passive-loaded-insecure2 = Ce site web comporte du contenu non sécurisé (des images, par exemple).
identity-description-passive-loaded-mixed2 = Bien que { -brand-short-name } ait bloqué du contenu, la page contient encore des éléments non sécurisés (des images, par exemple).
identity-description-active-loaded = Ce site web comporte du contenu non sécurisé (des scripts, par exemple) et votre connexion n’est pas privée.
identity-description-active-loaded-insecure = Les informations que vous partagez avec ce site (mots de passe, messages, cartes bancaires, etc.) peuvent être vues par d’autres.
identity-more-info-link-text =
    .label = Plus d’informations
browser-window-minimize-button =
    .tooltiptext = Réduire
browser-window-maximize-button =
    .tooltiptext = Agrandir
browser-window-restore-down-button =
    .tooltiptext = Niveau inférieur
browser-window-close-button =
    .tooltiptext = Fermer
browser-window-return-to-opener =
    .tooltiptext = Retour
browser-import-button2 =
    .label = Importer les marque-pages…
    .tooltiptext = Importer dans { -brand-short-name } les marque-pages d’un autre navigateur.
bookmarks-toolbar-empty-message = Pour un accès rapide, placez vos marque-pages ici, sur la barre personnelle. <a data-l10n-name="manage-bookmarks">Gérer les marque-pages…</a>
popup-select-camera-device =
    .value = Caméra :
    .accesskey = C
popup-select-camera-icon =
    .tooltiptext = Caméra
popup-select-microphone-device =
    .value = Microphone :
    .accesskey = M
popup-select-speaker-icon =
    .tooltiptext = Haut-parleurs
popup-select-window-or-screen =
    .label = Fenêtre ou écran :
    .accesskey = F
popup-all-windows-shared = Toutes les fenêtres visibles à l’écran seront partagées.
sharing-warning-window = Vous partagez { -brand-short-name }. Les autres peuvent voir quand vous passez à un nouvel onglet.
sharing-warning-screen = Vous partagez tout votre écran. Les autres peuvent voir quand vous passez à un nouvel onglet.
sharing-warning-proceed-to-tab =
    .label = Aller à l’onglet
sharing-warning-disable-for-session =
    .label = Désactiver la protection du partage pour cette session
webserial-select-port-label = Sélectionnez un port série :
webserial-no-ports-available = Aucun port série disponible
urlbar-search-mode-indicator-close =
    .aria-label = Fermer
urlbar-placeholder =
    .placeholder = Rechercher ou saisir une adresse
urlbar-placeholder-keyword-disabled =
    .placeholder = Saisir une adresse
urlbar-placeholder-search-mode-web-2 =
    .placeholder = Rechercher sur le Web
    .aria-label = Rechercher avec { $name }
urlbar-placeholder-search-mode-other-engine =
    .placeholder = Saisir des termes de recherche
    .aria-label = Rechercher sur { $name }
urlbar-placeholder-search-mode-other-bookmarks =
    .placeholder = Saisir des termes de recherche
    .aria-label = Rechercher dans les marque-pages
urlbar-placeholder-search-mode-other-history =
    .placeholder = Saisir des termes de recherche
    .aria-label = Rechercher dans l’historique
urlbar-placeholder-search-mode-other-tabs =
    .placeholder = Saisir des termes de recherche
    .aria-label = Rechercher des onglets
urlbar-placeholder-search-mode-other-actions =
    .placeholder = Saisir des termes de recherche
    .aria-label = Rechercher des actions
urlbar-placeholder-with-name =
    .placeholder = Rechercher avec { $name } ou saisir une adresse
urlbar-remote-control-notification-anchor2 =
    .tooltiptext = Le navigateur est contrôlé à distance (raison : { $component })
urlbar-permissions-granted =
    .tooltiptext = Vous avez accordé des permissions supplémentaires à ce site web.
urlbar-switch-to-tab =
    .value = Aller à l’onglet :
urlbar-extension =
    .value = Extension :
urlbar-go-button2 =
    .title = Aller à l’adresse de la barre d’adresse
urlbar-page-action-button =
    .tooltiptext = Actions de la page
urlbar-revert-button =
    .tooltiptext = Afficher l’adresse dans la barre d’adresse
urlbar-result-action-ai-chat = Demander
urlbar-result-action-search-in-private-w-engine = Rechercher avec { $engine } dans une fenêtre privée
urlbar-result-action-search-in-private = Rechercher dans une fenêtre privée
urlbar-result-action-search-w-engine = Rechercher avec { $engine }
urlbar-result-action-sponsored = Sponsorisé
urlbar-result-action-switch-tab = Aller à l’onglet
urlbar-result-action-move-tab-to-split-view = Déplacer l’onglet vers la vue scindée
urlbar-result-action-visit = Ouvrir
urlbar-result-action-switch-tab-with-container = Aller à l’onglet · <span>{ $container }</span>
urlbar-result-action-tab-group-unnamed = Dossier sans nom
urlbar-result-action-visit-from-clipboard = Ouvrir depuis le presse-papiers
urlbar-result-action-before-tabtosearch-web = Appuyez sur Tab pour rechercher avec { $engine }
urlbar-result-action-before-tabtosearch-other = Appuyez sur Tab pour rechercher dans { $engine }
urlbar-result-action-tabtosearch-web = Rechercher avec { $engine } depuis la barre d’adresse
urlbar-result-action-tabtosearch-other-engine = Rechercher dans { $engine } depuis la barre d’adresse
urlbar-result-action-copy-to-clipboard = Copier
urlbar-result-action-undefined-calculator-result = indéfini
urlbar-result-explanation-last-visited-relative = Dernière visite : { $date }
urlbar-result-explanation-last-visited-days =
    { $daysAgo ->
        [one] Dernière visite il y a { $daysAgo } jour
       *[other] Dernière visite il y a { $daysAgo } jours
    }
urlbar-result-explanation-last-visited-weeks =
    { $weeksAgo ->
        [one] Dernière visite il y a { $weeksAgo } semaine
       *[other] Dernière visite il y a { $weeksAgo } semaines
    }
urlbar-result-explanation-last-visited-months =
    { $monthsAgo ->
        [one] Dernière visite il y a { $monthsAgo } mois
       *[other] Dernière visite il y a { $monthsAgo } mois
    }
urlbar-result-explanation-last-visited-absolute = Dernière visite le { $date }
urlbar-result-explanation-bookmarked = Ajouté aux marque-pages : { $date }
urlbar-result-addons-subtitle = Extension { -brand-product-name }
urlbar-result-suggestion-recommended = Recommandé
urlbar-result-weather-title = <strong>{ $temperature }°{ $unit }</strong> à { $city }, { $region }
urlbar-result-weather-title-with-country = <strong>{ $temperature }°{ $unit }</strong> à { $city }, { $region }, { $country }
urlbar-result-weather-title-city-only = <strong>{ $temperature }°{ $unit }</strong> à { $city }
urlbar-result-weather-provider-sponsored = { $provider } · Sponsorisé
urlbar-result-market-opt-in-title = Les cours de la bourse dans votre barre de recherche
urlbar-result-market-opt-in-description = Affichez les actualités des marchés et plus de la part de nos partenaires en partageant vos requêtes de recherche avec { -vendor-short-name }. <a data-l10n-name="learn-more-link">En savoir plus</a>
urlbar-result-realtime-opt-in-allow = Afficher les suggestions
urlbar-result-realtime-opt-in-not-now = Plus tard
urlbar-result-realtime-opt-in-dismiss = Ignorer
urlbar-result-realtime-opt-in-dismiss-all =
    .label = Ne plus afficher ces suggestions
urlbar-result-menu-dont-show-market =
    .label = Ne plus suggérer la bourse
urlbar-result-dismissal-acknowledgment-market = Merci pour votre commentaire. Les suggestions boursières ne s’afficheront plus.
urlbar-result-aria-group-market =
    .aria-label = Suggestions boursières
urlbar-result-dismissal-acknowledgment-all = Merci pour votre commentaire. Ces suggestions ne s’afficheront plus.
urlbar-result-dates-countdown =
    { $daysUntilStart ->
        [one] { $name } · Dans { $daysUntilStart } jour
       *[other] { $name } · Dans { $daysUntilStart } jours
    }
urlbar-result-dates-countdown-range =
    { $daysUntilStart ->
        [one] { $name } · Commence dans { $daysUntilStart } jour
       *[other] { $name } · Commence dans { $daysUntilStart } jours
    }
urlbar-result-dates-ongoing =
    { $daysUntilEnd ->
        [one] { $name } · Se termine dans { $daysUntilEnd } jour
       *[other] { $name } · Se termine dans { $daysUntilEnd } jours
    }
urlbar-result-dates-today = { $name } · Aujourd’hui
urlbar-result-dates-ends-today = { $name } · Se termine aujourd’hui
urlbar-searchmode-button3 =
    .title = { $engine }, choisir un moteur de recherche
urlbar-searchmode-button-no-engine2 =
    .title = Aucun raccourci sélectionné, choisissez-en un
urlbar-searchmode-no-keyword2 =
    .title = La recherche par mots-clés est désactivée
urlbar-searchmode-dropmarker2 =
    .title = Choisir un moteur de recherche
urlbar-searchmode-bookmarks3 = Marque-pages
urlbar-searchmode-tabs3 = Onglets
urlbar-searchmode-history3 = Historique
urlbar-searchmode-actions3 = Actions
urlbar-searchmode-exit-button2 =
    .title = Fermer
urlbar-searchmode-default2 =
    .title = Moteur de recherche par défaut
urlbar-searchmode-popup-add-engine = Ajouter « { $engineName } »
    .title = Ajouter le moteur de recherche « { $engineName } »
urlbar-searchmode-popup-one-off-header = Cette fois, rechercher avec :
urlbar-searchmode-popup-header = Rechercher avec :
urlbar-searchmode-popup-search-settings = Paramètres de recherche
    .accesskey = P
urlbar-searchmode-popup-settings = Paramètres
    .accesskey = P
urlbar-result-search-with = Rechercher avec { $engine }
urlbar-result-search-with-local-search-mode =
    { $keywords } – { $localSearchMode ->
        [bookmarks] Rechercher dans les marque-pages
        [history] Rechercher dans l’historique
        [actions] Rechercher dans les actions
       *[other] Rechercher dans les onglets
    }
urlbar-result-search-with-engine-keywords = { $keywords } – Rechercher avec { $engine }
urlbar-result-action-search-bookmarks = Rechercher dans les marque-pages
urlbar-result-action-search-history = Rechercher dans l’historique
urlbar-result-action-search-tabs = Rechercher dans les onglets
urlbar-result-action-search-actions = Rechercher dans les actions
urlbar-result-action-switch-to-tabgroup = Aller à { $group }
urlbar-result-action-open-saved-tabgroup = Ouvrir { $group }
urlbar-view-context-menu-open-in-tab =
    .label = Ouvrir dans un nouvel onglet
    .accesskey = t
urlbar-view-context-menu-open-in-container-tab =
    .label = Ouvrir dans un nouvel onglet contextuel
    .accesskey = x
urlbar-view-context-menu-open-in-window =
    .label = Ouvrir dans une nouvelle fenêtre
    .accesskey = f
urlbar-view-context-menu-open-in-private-window =
    .label = Ouvrir dans une nouvelle fenêtre privée
    .accesskey = p
urlbar-group-firefox-suggest =
    .label = Suggestions
urlbar-group-search-suggestions =
    .label = Suggestions de { $engine }
urlbar-group-quickactions =
    .label = Actions rapides
urlbar-group-recent-searches =
    .label = Recherches récentes
urlbar-group-trending =
    .label = Tendances sur { $engine }
urlbar-result-menu-trending-dont-show =
    .label = Ne plus afficher les tendances
    .accesskey = N
urlbar-trending-dismissal-acknowledgment = Merci pour votre commentaire. Les recherches tendance ne s’afficheront plus.
reader-view-enter-button =
    .aria-label = Activer le mode lecture
reader-view-close-button =
    .aria-label = Fermer le mode lecture
picture-in-picture-urlbar-button-open =
    .tooltiptext = Ouvrir en Picture-in-Picture ({ $shortcut })
picture-in-picture-urlbar-button-close =
    .tooltiptext = Fermer le Picture-in-Picture ({ $shortcut })
picture-in-picture-panel-headline = Ce site web déconseille le Picture-in-Picture
picture-in-picture-panel-body = Avec le Picture-in-Picture, les vidéos pourraient ne pas s’afficher comme prévu par le développeur.
picture-in-picture-enable-toggle =
    .label = Activer quand même
fullscreen-warning-domain = <span data-l10n-name="domain">{ $domain }</span> est maintenant en plein écran
fullscreen-warning-no-domain = Ce document est maintenant en plein écran
fullscreen-exit-button = Quitter le plein écran (Échap)
fullscreen-exit-mac-button = Quitter le plein écran (esc)
fullscreen-keyboardlock-exit-button = Quitter le plein écran (maintenez Échap enfoncée)
fullscreen-keyboardlock-exit-mac-button = Quitter le plein écran (maintenez esc enfoncée)
pointerlock-warning-domain = <span data-l10n-name="domain">{ $domain }</span> contrôle votre pointeur. Appuyez sur Échap pour reprendre le contrôle.
pointerlock-warning-no-domain = Ce document contrôle votre pointeur. Appuyez sur Échap pour reprendre le contrôle.
bookmarks-manage-bookmarks =
    .label = Gérer les marque-pages
bookmarks-recent-bookmarks-panel-subheader = Marque-pages récents
bookmarks-toolbar-chevron =
    .tooltiptext = Afficher plus de marque-pages
bookmarks-sidebar-content =
    .aria-label = Marque-pages
bookmarks-menu-button =
    .label = Menu des marque-pages
bookmarks-other-bookmarks-menu =
    .label = Autres marque-pages
bookmarks-mobile-bookmarks-menu =
    .label = Marque-pages des appareils mobiles
bookmarks-tools-sidebar-visibility =
    .label =
        { $isVisible ->
            [true] Masquer la barre latérale des marque-pages
           *[other] Afficher la barre latérale des marque-pages
        }
bookmarks-tools-toolbar-visibility-menuitem =
    .label =
        { $isVisible ->
            [true] Masquer la barre personnelle
           *[other] Afficher la barre personnelle
        }
bookmarks-tools-toolbar-visibility-panel =
    .label =
        { $isVisible ->
            [true] Masquer la barre personnelle
           *[other] Afficher la barre personnelle
        }
bookmarks-search =
    .label = Rechercher dans les marque-pages
bookmarks-tools =
    .label = Outils de marque-pages
bookmarks-subview-edit-bookmark =
    .label = Modifier ce marque-page…
bookmarks-toolbar =
    .toolbarname = Barre personnelle
    .accesskey = B
    .aria-label = Marque-pages
bookmarks-toolbar-menu =
    .label = Barre personnelle
bookmarks-toolbar-placeholder =
    .title = Éléments de la barre personnelle
bookmarks-toolbar-placeholder-button =
    .label = Éléments de la barre personnelle
bookmarks-subview-bookmark-tab =
    .label = Marquer l’onglet courant…
library-bookmarks-menu =
    .label = Marque-pages
repair-text-encoding-button =
    .label = Réparer l’encodage du texte
    .tooltiptext = Deviner l’encodage du texte d’après le contenu de la page
toolbar-settings-button =
    .label = Paramètres
    .tooltiptext =
        { PLATFORM() ->
            [macos] Ouvrir les paramètres ({ $shortcut })
           *[other] Ouvrir les paramètres
        }
toolbar-overflow-customize-button =
    .label = Personnaliser la barre d’outils…
    .accesskey = P
toolbar-button-email-link =
    .label = Envoyer le lien
    .tooltiptext = Envoyer un lien vers cette page par e-mail
toolbar-button-logins =
    .label = Mots de passe
    .tooltiptext = Afficher et gérer vos mots de passe enregistrés
qrcode-panel-error =
    .message = Impossible de générer le code QR. Veuillez réessayer.
qrcode-copy-button =
    .label = Copier
qrcode-copy-success =
    .message = Code QR copié dans le presse-papiers.
qrcode-copy-error =
    .message = Impossible de copier le code QR.
qrcode-save-button =
    .label = Enregistrer
qrcode-save-filename-base = code-qr
qrcode-save-filename-with-domain-base = code-qr-{ $domain }
qrcode-window-title = Code QR
qrcode-dialog-title = Code QR
qrcode-image =
    .aria-label = Code QR
qrcode-close-button =
    .aria-label = Fermer
toolbar-button-save-page =
    .label = Enregistrer la page
    .tooltiptext = Enregistrer cette page ({ $shortcut })
toolbar-button-open-file =
    .label = Ouvrir un fichier
    .tooltiptext = Ouvrir un fichier ({ $shortcut })
toolbar-button-synced-tabs =
    .label = Onglets synchronisés
    .tooltiptext = Afficher les onglets d’autres appareils
toolbar-button-send-tab =
    .label = Envoyer l’onglet
    .tooltiptext = Envoyer l’onglet courant à un autre appareil
toolbar-button-new-private-window =
    .label = Nouvelle fenêtre privée
    .tooltiptext = Ouvrir une nouvelle fenêtre de navigation privée ({ $shortcut })
toolbar-button-share-tab =
    .label = Partager
    .tooltiptext = Partager cette page
toolbar-button-tab-groups =
    .label = Dossiers
    .tooltiptext = Afficher vos dossiers
eme-notifications-drm-content-playing = Certains contenus audio ou vidéo de ce site utilisent un logiciel DRM, ce qui peut limiter ce que { -brand-short-name } vous permet d’en faire.
eme-notifications-drm-content-playing-manage = Gérer les paramètres
eme-notifications-drm-content-playing-manage-accesskey = G
eme-notifications-drm-content-playing-dismiss = Ignorer
eme-notifications-drm-content-playing-dismiss-accesskey = I
panel-save-update-username-2 =
    .label = Nom d’utilisateur
panel-save-update-password-2 =
    .label = Mot de passe
menu-share-more =
    .label = Plus…
menu-share-windows =
    .label = Plus d’options
menu-share-copy-links =
    .label =
        { $count ->
            [one] Copier le lien
           *[other] Copier { $count } liens
        }
    .accesskey = C
ui-tour-info-panel-close =
    .tooltiptext = Fermer
popups-infobar-allow2 =
    .label = Autoriser les popups et les redirections tierces pour { $uriHost }
    .accesskey = p
popups-infobar-dont-show-message2 =
    .label = Ne plus afficher ce message quand des popups ou des redirections tierces sont bloqués
    .accesskey = N
edit-popup-settings2 =
    .label = Gérer les paramètres des popups et redirections tierces…
    .accesskey = G
picture-in-picture-hide-toggle =
    .label = Masquer le bouton Picture-in-Picture
    .accesskey = M
picture-in-picture-move-toggle-right =
    .label = Déplacer le bouton Picture-in-Picture à droite
    .accesskey = d
picture-in-picture-move-toggle-left =
    .label = Déplacer le bouton Picture-in-Picture à gauche
    .accesskey = g
navbar-downloads =
    .label = Téléchargements
navbar-overflow-2 =
    .tooltiptext = Plus d’outils
navbar-print =
    .label = Imprimer
    .tooltiptext = Imprimer cette page… ({ $shortcut })
navbar-home =
    .label = Accueil
    .tooltiptext = Page d’accueil de { -brand-short-name }
navbar-library =
    .label = Bibliothèque
    .tooltiptext = Afficher l’historique, les marque-pages et plus encore
navbar-search =
    .title = Rechercher
tabs-toolbar =
    .aria-label = Onglets du navigateur
tabs-toolbar-new-tab =
    .label = Nouvel onglet
tabs-toolbar-list-all-tabs =
    .label = Lister tous les onglets
    .tooltiptext = Lister tous les onglets
pinned-tabs-drop-indicator = Déposez un onglet ici pour l’épingler
restore-session-startup-suggestion-message = <strong>Ouvrir les onglets précédents ?</strong> Vous pouvez restaurer votre session précédente depuis le menu de l’application { -brand-short-name } <img data-l10n-name="icon"/>, sous Historique.
restore-session-startup-suggestion-button = Montrez-moi comment
filepicker-blocked-infobar = Votre organisation a bloqué l’accès aux fichiers locaux sur cet ordinateur
data-reporting-notification-message = { -brand-short-name } envoie automatiquement certaines données à { -vendor-short-name } afin d’améliorer votre expérience.
data-reporting-notification-button =
    .label = Choisir les données à partager
    .accesskey = C
private-browsing-indicator-label = Navigation privée
private-browsing-indicator-tooltip =
    .tooltiptext = Navigation privée
content-analysis-indicator-tooltip =
    .tooltiptext = Prévention des pertes de données (DLP) par { $agentName }. Cliquez pour en savoir plus.
content-analysis-panel-title = Protection des données
content-analysis-panel-text-styled = Votre organisation utilise <b>{ $agentName }</b> pour se protéger contre les pertes de données. <a data-l10n-name="info">En savoir plus</a>
unified-extensions-button-permissions-needed =
    .label = Extensions
    .tooltiptext =
        Extensions
        Permissions nécessaires
unified-extensions-button-quarantined =
    .label = Extensions
    .tooltiptext =
        Extensions
        Certaines extensions ne sont pas autorisées
unified-extensions-button-blocklisted =
    .label = Extensions
    .tooltiptext =
        Extensions
        Certaines extensions sont désactivées
reset-pbm-toolbar-button2 =
    .label = Effacer la session privée
    .tooltiptext = Effacer la session privée
reset-pbm-panel-heading2 = Effacer les données et démarrer une nouvelle session privée ?
reset-pbm-panel-description2 = L’historique, les cookies et toutes les autres données de sites seront supprimés sans fermer votre fenêtre privée.
reset-pbm-panel-always-ask-checkbox =
    .label = Toujours me demander
    .accesskey = T
reset-pbm-panel-cancel-button =
    .label = Annuler
    .accesskey = A
reset-pbm-panel-confirm-button2 =
    .label = Effacer la session privée
    .accesskey = E
reset-pbm-panel-complete = Données de la session privée supprimées
refresh-blocked-refresh-label = { -brand-short-name } a empêché le rechargement automatique de cette page.
refresh-blocked-redirect-label = { -brand-short-name } a empêché cette page de vous rediriger automatiquement vers une autre page.
refresh-blocked-allow =
    .label = Autoriser
    .accesskey = A
firefox-relay-offer-why-to-use-relay = Nos alias sûrs et faciles à utiliser protègent votre identité et évitent le spam en masquant votre adresse e-mail.
firefox-relay-offer-what-relay-provides = Tous les e-mails envoyés à vos alias seront transférés à <strong>{ $useremail }</strong> (sauf si vous décidez de les bloquer).
firefox-relay-offer-legal-notice = En cliquant sur « Utiliser un alias e-mail », vous acceptez les <label data-l10n-name="tos-url">conditions d’utilisation</label> et la <label data-l10n-name="privacy-url">politique de confidentialité</label>.
firefox-relay-offer-legal-notice-1 = En vous inscrivant et en créant un alias e-mail, vous acceptez les <label data-l10n-name="tos-url">conditions d’utilisation</label> et la <label data-l10n-name="privacy-url">politique de confidentialité</label>.
popup-notification-addon-install-unsigned =
    .value = (non vérifié)
popup-notification-xpinstall-prompt-learn-more = En savoir plus sur l’installation de modules en toute sécurité
popup-notification-xpinstall-prompt-block-url = Voir les détails
popup-notification-addon-privatebrowsing-checkbox2 =
    .label = Autoriser l’extension dans les fenêtres privées
    .accesskey = p
popup-notification-addon-technical-and-interaction-checkbox =
    .label = Partager des données techniques et d’interaction avec le développeur de l’extension
    .accesskey = P
popup-warning-message =
    { $popupCount ->
        [1] { -brand-short-name } a empêché ce site d’ouvrir une fenêtre popup.
       *[other] { -brand-short-name } a empêché ce site d’ouvrir { $popupCount } fenêtres popup.
    }
redirect-warning-with-popup-message =
    { $popupCount ->
        [0] { -brand-short-name } a empêché ce site de vous rediriger.
        [1] { -brand-short-name } a empêché ce site d’ouvrir une fenêtre popup et de vous rediriger.
       *[other] { -brand-short-name } a empêché ce site d’ouvrir { $popupCount } fenêtres popup et de vous rediriger.
    }
popup-warning-exceeded-message =
    { $popupCount ->
       *[other] { -brand-short-name } a empêché ce site d’ouvrir plus de { $popupCount } fenêtres popup.
    }
popup-warning-exceeded-with-redirect-message =
    { $popupCount ->
       *[other] { -brand-short-name } a empêché ce site d’ouvrir plus de { $popupCount } fenêtres popup et de vous rediriger.
    }
popup-warning-button =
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
popup-show-popup-menuitem =
    .label = Afficher « { $popupURI } »
popup-trigger-redirect-menuitem =
    .label = Afficher « { $redirectURI } »
file-picker-failed-open = La boîte de dialogue de fichiers de Windows n’a pas pu s’ouvrir. Aucun fichier ou dossier n’a pu être sélectionné.
file-picker-failed-save-somewhere = La boîte de dialogue de fichiers de Windows n’a pas pu s’ouvrir. Le fichier sera enregistré dans { $path }.
file-picker-failed-save-nowhere = La boîte de dialogue de fichiers de Windows n’a pas pu s’ouvrir. Aucun dossier par défaut n’a été trouvé ; le fichier ne sera pas enregistré.
file-picker-crashed-open = La boîte de dialogue de fichiers de Windows a planté. Aucun fichier ou dossier n’a pu être sélectionné.
file-picker-crashed-save-somewhere = La boîte de dialogue de fichiers de Windows a planté. Le fichier sera enregistré dans { $path }.
file-picker-crashed-save-nowhere = La boîte de dialogue de fichiers de Windows a planté. Aucun dossier par défaut n’a été trouvé ; le fichier ne sera pas enregistré.
file-picker-crashed-show-in-folder =
    .label = Afficher dans le dossier
    .accessKey = f
onboarding-aw-finish-setup-button =
    .label = Terminer la configuration
    .tooltiptext = Terminer la configuration de { -brand-short-name }
onboarding-checklist-button-label = Terminer la configuration
urlbar-trust-icon-notsecure-label = Non sécurisé
trustpanel-etp-label-enabled = La protection renforcée contre le pistage est activée
trustpanel-etp-label-disabled = La protection renforcée contre le pistage est désactivée
trustpanel-etp-toggle-on =
    .aria-label = Protection renforcée contre le pistage : activée pour { $host }
trustpanel-etp-toggle-off =
    .aria-label = Protection renforcée contre le pistage : désactivée pour { $host }
trustpanel-etp-description-enabled = Si quelque chose semble défaillant sur ce site, essayez de désactiver les protections.
trustpanel-etp-description-disabled = { -brand-product-name } estime que les entreprises devraient moins vous suivre. Lorsque les protections sont activées, nous bloquons autant de traqueurs que possible.
trustpanel-connection-label-secure = Connexion sécurisée
trustpanel-connection-label-insecure = Connexion non sécurisée
trustpanel-header-enabled = { -brand-product-name } monte la garde
trustpanel-description-enabled2 = Vous êtes protégé. Si nous détectons quelque chose, nous vous préviendrons.
trustpanel-header-enabled-insecure = Soyez prudent sur ce site
trustpanel-description-enabled-insecure = { -brand-product-name } a remarqué quelque chose de suspect.
trustpanel-header-disabled = Vous avez désactivé les protections
trustpanel-description-disabled = { -brand-product-name } n’est pas en service. Nous vous conseillons de réactiver les protections.
trustpanel-clear-cookies-button = Effacer les cookies et les données de sites
trustpanel-privacy-link = Paramètres de confidentialité
trustpanel-clear-cookies-header =
    .title = Effacer les cookies et les données de sites pour { $host }
trustpanel-clear-cookies-description = Supprimer les cookies et les données de sites peut vous déconnecter de sites web et vider des paniers d’achat.
trustpanel-clear-cookies-subview-button-clear = Effacer
trustpanel-clear-cookies-subview-button-cancel = Annuler
trustpanel-site-information-header =
    .title = Protections de la connexion pour { $host }
trustpanel-siteinformation-morelink = Plus d’informations sur le site
trustpanel-blocker-see-all = Tout voir
trustpanel-blocker-header =
    .title = Protections contre le pistage pour { $host }
trustpanel-blocker-section-header2 =
    { $count ->
        [one] <span data-l10n-name="count">{ $count }</span> traqueur bloqué sur ce site
       *[other] <span data-l10n-name="count">{ $count }</span> traqueurs bloqués sur ce site
    }
trustpanel-blocker-description = { -brand-product-name } estime que les entreprises devraient moins vous suivre. Nous en bloquons donc autant que possible.
trustpanel-blocked-header = { -brand-product-name } a bloqué ces éléments pour vous :
trustpanel-tracking-header = { -brand-product-name } a autorisé ces éléments pour éviter que des sites ne fonctionnent mal :
trustpanel-tracking-description = Sans traqueurs, certains boutons, formulaires et champs de connexion pourraient ne pas fonctionner.
trustpanel-insecure-section-header = Votre connexion n’est pas sécurisée
trustpanel-insecure-description = Les données que vous envoyez à ce site ne sont pas chiffrées. Elles peuvent être vues, volées ou modifiées.
trustpanel-list-label-tracking-cookies =
    { $count ->
        [one] { $count } cookie de pistage intersites
       *[other] { $count } cookies de pistage intersites
    }
trustpanel-list-label-tracking-content = Contenu utilisé pour le pistage
trustpanel-list-label-fingerprinter =
    { $count ->
        [one] { $count } détecteur d’empreinte numérique
       *[other] { $count } détecteurs d’empreinte numérique
    }
trustpanel-list-label-social-tracking =
    { $count ->
        [one] { $count } traqueur de réseaux sociaux
       *[other] { $count } traqueurs de réseaux sociaux
    }
trustpanel-list-label-cryptominer =
    { $count ->
        [one] { $count } mineur de cryptomonnaies
       *[other] { $count } mineurs de cryptomonnaies
    }
trustpanel-social-tracking-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a bloqué { $count } traqueur de réseaux sociaux
       *[other] { -brand-product-name } a bloqué { $count } traqueurs de réseaux sociaux
    }
trustpanel-social-tracking-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a autorisé { $count } traqueur de réseaux sociaux
       *[other] { -brand-product-name } a autorisé { $count } traqueurs de réseaux sociaux
    }
trustpanel-tracking-cookies-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a bloqué { $count } cookie de pistage intersites
       *[other] { -brand-product-name } a bloqué { $count } cookies de pistage intersites
    }
trustpanel-tracking-cookies-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a autorisé { $count } cookie de pistage intersites
       *[other] { -brand-product-name } a autorisé { $count } cookies de pistage intersites
    }
trustpanel-tracking-content-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a bloqué { $count } traqueur
       *[other] { -brand-product-name } a bloqué { $count } traqueurs
    }
trustpanel-tracking-content-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a autorisé { $count } traqueur
       *[other] { -brand-product-name } a autorisé { $count } traqueurs
    }
trustpanel-tracking-content-tab-list-header = Ces sites tentent de vous pister :
trustpanel-fingerprinter-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a bloqué { $count } détecteur d’empreinte numérique
       *[other] { -brand-product-name } a bloqué { $count } détecteurs d’empreinte numérique
    }
trustpanel-fingerprinter-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a autorisé { $count } détecteur d’empreinte numérique
       *[other] { -brand-product-name } a autorisé { $count } détecteurs d’empreinte numérique
    }
trustpanel-fingerprinter-list-header = Ces sites tentent de relever votre empreinte numérique :
trustpanel-cryptominer-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a bloqué { $count } mineur de cryptomonnaies
       *[other] { -brand-product-name } a bloqué { $count } mineurs de cryptomonnaies
    }
trustpanel-cryptominer-not-blocking-tab-header =
    { $count ->
        [one] { -brand-product-name } a autorisé { $count } mineur de cryptomonnaies
       *[other] { -brand-product-name } a autorisé { $count } mineurs de cryptomonnaies
    }
trustpanel-cryptominer-tab-list-header = Ces sites tentent de miner des cryptomonnaies :
trustpanel-breachalerts-anonymous-breached-header = Vous avez un compte sur ce site ?
trustpanel-breachalerts-anonymous-breached-description = { -brand-product-name } a constaté que ce site a subi une fuite de données au cours des 12 derniers mois. Vérifiez si vous êtes concerné.
trustpanel-breachalerts-anonymous-breached-button-dismiss = Ignorer
trustpanel-breachalerts-anonymous-breached-button-check-monitor = Lancer une analyse gratuite
reduced-protection-infobar-message = <strong>Le site semble défaillant ?</strong> Actualisez la page pour réduire temporairement la protection contre le pistage.
reduced-protection-infobar-reload-button = Actualiser
    .accesskey = A
reduced-protection-infobar-never-show-button = Ne plus afficher
    .accesskey = N

### en-US

# This is the initial default title for the browser window.
# It gets updated based on loaded tabs or private browsing state.
browser-main-window-default-title = { -brand-full-name }

##

## Tooltips for images appearing in the address bar

## Prompts users to use the Urlbar when they open a new tab or visit the
## homepage of their default search engine.
## Variables:
##  $engineName (String): The name of the user's default search engine. e.g. "Google" or "DuckDuckGo".

## Local search mode indicator labels in the urlbar

urlbar-search-mode-actions = Actions

##

## Searchbar context menu

## Page Action Context Menu

## Auto-hide Context Menu

## Search Engine selection buttons (one-offs)

# Search engine one-off buttons with an @alias shortcut/keyword.
# Variables:
#  $engineName (String): The name of the engine.
#  $alias (String): The @alias shortcut/keyword.
search-one-offs-engine-with-alias =
    .tooltiptext = { $engineName } ({ $alias })

## Local search mode one-off buttons
## Variables:
##  $restrict (String): The restriction token corresponding to the search mode.
##    Restriction tokens are special characters users can type in the urlbar to
##    restrict their searches to certain sources (e.g., "*" to search only
##    bookmarks).

search-one-offs-actions =
    .tooltiptext = Actions ({ $restrict })

## QuickActions are shown in the urlbar as the user types a matching string
## The -cmd- strings are comma separated list of keywords that will match
## the action. English commas should be used, i.e. ,

## Bookmark Panel

# Width of the bookmark panel.
# Should be large enough to fully display the Done and
# Cancel/Remove Bookmark buttons.
bookmark-panel =
    .style = min-width: 23em

## Identity Panel

## Window controls

## Bookmarks toolbar items

## WebRTC Pop-up notifications

popup-select-microphone-icon =
    .tooltiptext = Microphone

## WebRTC window or screen share tab switch warning

## WebSerial "select a port" popup

## URL Bar

## Action text shown in urlbar results, usually appended after the search
## string or the url, like "result value - action text".

## "Last visited" and "bookmarked" explanation strings. For bookmarks and urlbar
## results with last-visited dates like history and top sites, these strings
## explain why the result is shown.

# The sub title of a mdn suggestion in the urlbar.
urlbar-result-mdn-subtitle = { -mdn-brand-name }

# The sub title of a Yelp suggestion in the urlbar.
urlbar-result-yelp-subtitle = { -yelp-brand-name }

## These strings are used for Realtime suggestions in the urlbar.
## Market refers to stocks, indexes, and funds.

## These strings are used for suggestions of important dates in the urlbar.

## Strings used for buttons in the urlbar

## Action text shown in urlbar results, usually appended after the search
## string or the url, like "result value - action text".
## In these actions "Search" is a verb, followed by where the search is performed.

## Used in the context menu in urlbar view.

## Labels shown above groups of urlbar results

## Reader View toolbar buttons

## Picture-in-Picture urlbar button
## Variables:
##   $shortcut (String) - Keyboard shortcut to execute the command.

picture-in-picture-panel-header = Picture-in-Picture

## Full Screen and Pointer Lock UI

## Bookmarks panels, menus and toolbar

## Variables:
##   $isVisible (boolean): if the specific element (e.g. bookmarks sidebar,
##                         bookmarks toolbar, etc.) is visible or not.

##

## Library Panel items

## Repair text encoding toolbar button

## Customize Toolbar Buttons

## Default filenames used when saving a QR code. The file extension (.png)
## is added automatically.

##

## EME notification panel

## Password save/update panel

##

## Variables:
##  $uriHost (String): URI host for which the popup was allowed or blocked.

##

## Since the default position for PiP controls does not change for RTL layout,
## right-to-left languages should use "Left" and "Right" as in the English strings,

##

# Navigator Toolbox

# This string is a spoken label that should not include
# the word "toolbar" or such, because screen readers already know that
# this container is a toolbar. This avoids double-speaking.
navbar-accessible =
    .aria-label = Navigation

## Drop indicator text for pinned tabs when no tabs are pinned.

## Infobar shown at startup to suggest session-restore

## Infobar shown when the user tries to open a file picker and file pickers are blocked by enterprise policy

## Mozilla data reporting notification (Telemetry, Firefox Health Report, etc)

## Unified extensions (toolbar) button

unified-extensions-button =
    .label = Extensions
    .tooltiptext = Extensions

## Unified extensions button when permission(s) are needed.
## Note that the new line is intentionally part of the tooltip.

## Unified extensions button when some extensions are quarantined.
## Note that the new line is intentionally part of the tooltip.

## Unified extensions button when some extensions are disabled (e.g. through add-ons blocklist).
## Note that the new line is intentionally part of the tooltip.

## Private browsing reset button

## Autorefresh blocker

## Firefox Relay integration

## Add-on Pop-up Notifications

## Pop-up warning

## File-picker crash notification ("FilePickerCrashed.sys.mjs")

# Button used with file-picker-crashed-save-default. Opens the folder in Windows
# Explorer, with the saved file selected and in focus.
#
# The wording here should be consistent with the Windows variant of
# `downloads-cmd-show-menuitem-2` and similar messages.

## Onboarding Finish Setup checklist

## The urlbar trust icon & panel

## Variables
##  $count (String): the number of trackers blocked.

## Reduced Protection Infobar ("ReducedProtectionNotification.sys.mjs")
