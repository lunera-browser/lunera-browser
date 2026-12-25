# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-debugging-page-title-setup-page = Débogage - Configuration
about-debugging-page-title-runtime-page = Débogage - Environnement / { $selectedRuntimeId }
about-debugging-this-firefox-runtime-name = Ce { -brand-shorter-name }
about-debugging-sidebar-setup =
    .name = Configuration
about-debugging-sidebar-usb-enabled = USB activé
about-debugging-sidebar-usb-disabled = USB désactivé
aboutdebugging-sidebar-runtime-connection-status-connected = Connecté
aboutdebugging-sidebar-runtime-connection-status-disconnected = Déconnecté
about-debugging-sidebar-no-devices = Aucun appareil détecté
about-debugging-sidebar-item-connect-button = Connecter
about-debugging-sidebar-item-connect-button-connecting = Connexion…
about-debugging-sidebar-item-connect-button-connection-failed = Échec de la connexion
about-debugging-sidebar-item-connect-button-connection-not-responding = Connexion toujours en attente, recherchez des messages sur le navigateur cible
about-debugging-sidebar-item-connect-button-connection-timeout = Délai de connexion dépassé
about-debugging-sidebar-runtime-item-waiting-for-browser = En attente du navigateur…
about-debugging-sidebar-runtime-item-unplugged = Débranché
about-debugging-sidebar-support = Aide au débogage
about-debugging-sidebar-support-icon =
    .alt = Icône d’aide
about-debugging-refresh-usb-devices-button = Actualiser les appareils
about-debugging-setup-title = Configuration
about-debugging-setup-intro = Configurez la méthode de connexion à utiliser pour déboguer votre appareil à distance.
about-debugging-setup-this-firefox2 = Utilisez <a>{ about-debugging-this-firefox-runtime-name }</a> pour déboguer les extensions et les service workers de cette version de { -brand-shorter-name }.
about-debugging-setup-connect-heading = Connecter un appareil
about-debugging-setup-usb-disabled = Si vous activez cette option, les composants de débogage USB Android nécessaires seront téléchargés et ajoutés à { -brand-shorter-name }.
about-debugging-setup-usb-enable-button = Activer les périphériques USB
about-debugging-setup-usb-disable-button = Désactiver les périphériques USB
about-debugging-setup-usb-updating-button = Mise à jour…
about-debugging-setup-usb-status-enabled = Activé
about-debugging-setup-usb-status-disabled = Désactivé
about-debugging-setup-usb-status-updating = Mise à jour…
about-debugging-setup-usb-step-enable-dev-menu2 = Activez le menu Développeur sur votre appareil Android.
about-debugging-setup-usb-step-enable-debug2 = Activez le débogage USB dans le menu Développeur d’Android.
about-debugging-setup-usb-step-enable-file-transfer = Activez le transfert de fichiers et vérifiez que votre appareil n’est pas en mode recharge uniquement.
about-debugging-setup-usb-step-enable-debug-firefox2 = Activez le débogage USB dans { -brand-short-name } sur l’appareil Android.
about-debugging-setup-usb-step-plug-device = Connectez l’appareil Android à votre ordinateur.
about-debugging-setup-usb-troubleshoot = Des problèmes de connexion au périphérique USB ? <a>Dépannage</a>
about-debugging-setup-network =
    .title = Emplacement réseau
about-debugging-setup-network-troubleshoot = Des problèmes de connexion par emplacement réseau ? <a>Dépannage</a>
about-debugging-network-locations-add-button = Ajouter
about-debugging-network-locations-host-input-label = Hôte
about-debugging-network-locations-remove-button = Retirer
about-debugging-network-location-form-invalid = Hôte « { $host-value } » non valide. Le format attendu est « nomdhôte:numérodeport ».
about-debugging-network-location-form-duplicate = L’hôte « { $host-value } » est déjà enregistré
about-debugging-runtime-temporary-extensions =
    .name = Extensions temporaires
about-debugging-runtime-tabs =
    .name = Onglets
about-debugging-runtime-service-workers =
    .name = Service workers
about-debugging-runtime-shared-workers =
    .name = Shared workers
about-debugging-runtime-other-workers =
    .name = Autres workers
about-debugging-runtime-processes =
    .name = Processus
about-debugging-runtime-profile-button2 = Profiler les performances
about-debugging-runtime-service-workers-not-compatible = La configuration de votre navigateur n’est pas compatible avec les service workers. <a>En savoir plus</a>
about-debugging-browser-version-too-old = Le navigateur connecté utilise une ancienne version ({ $runtimeVersion }). La version minimale prise en charge est ({ $minVersion }). Cette configuration n’est pas prise en charge et peut entraîner des défaillances des outils de développement. Veuillez mettre à jour le navigateur connecté. <a>Dépannage</a>
about-debugging-browser-version-too-old-fennec = Cette version de { -brand-short-name } ne peut pas déboguer { -brand-short-name } pour Android (68). Nous recommandons d’installer { -brand-short-name } pour Android Nightly sur votre téléphone pour les tests. <a>Plus de détails</a>
about-debugging-browser-version-too-recent = Le navigateur connecté est plus récent ({ $runtimeVersion }, buildID { $runtimeID }) que votre { -brand-shorter-name } ({ $localVersion }, buildID { $localID }). Cette configuration n’est pas prise en charge et peut entraîner des défaillances des outils de développement. Veuillez mettre à jour { -brand-short-name }. <a>Dépannage</a>
about-debugging-runtime-disconnect-button = Déconnecter
about-debugging-connection-prompt-enable-button = Activer la demande de connexion
about-debugging-connection-prompt-disable-button = Désactiver la demande de connexion
about-debugging-profiler-dialog-title2 = Profileur
about-debugging-collapse-expand-debug-targets = Réduire / développer
about-debugging-debug-target-list-empty = Rien pour l’instant.
about-debugging-debug-target-inspect-button = Inspecter
about-debugging-tmp-extension-install-button = Charger un module temporaire…
about-debugging-tmp-extension-install-error = Une erreur s’est produite pendant l’installation du module temporaire.
about-debugging-tmp-extension-reload-button = Actualiser
about-debugging-tmp-extension-remove-button = Retirer
about-debugging-tmp-extension-terminate-bgscript-button = Arrêter le script d’arrière-plan
about-debugging-tmp-extension-install-message = Sélectionnez un fichier manifest.json ou une archive .xpi/.zip
about-debugging-tmp-extension-temporary-id = Cette WebExtension a un identifiant temporaire. <a>En savoir plus</a>
about-debugging-extension-manifest-url =
    .label = Adresse du manifeste
about-debugging-extension-uuid =
    .label = UUID interne
about-debugging-extension-location =
    .label = Emplacement
about-debugging-extension-id =
    .label = Identifiant de l’extension
about-debugging-extension-backgroundscript =
    .label = Script d’arrière-plan
about-debugging-extension-backgroundscript-status-running = En cours d’exécution
about-debugging-extension-backgroundscript-status-stopped = Arrêté
about-debugging-worker-action-push2 = Push
    .disabledTitle = Le push des service workers est actuellement désactivé pour { -brand-shorter-name } en mode multiprocessus
about-debugging-worker-action-start2 = Démarrer
    .disabledTitle = Le démarrage des service workers est actuellement désactivé pour { -brand-shorter-name } en mode multiprocessus
about-debugging-worker-action-unregister = Désinscrire
about-debugging-worker-fetch-listening =
    .label = Fetch
    .value = À l’écoute des événements fetch
about-debugging-worker-fetch-not-listening =
    .label = Fetch
    .value = Pas à l’écoute des événements fetch
about-debugging-worker-status-running = En cours d’exécution
about-debugging-worker-status-stopped = Arrêté
about-debugging-worker-status-registering = Enregistrement
about-debugging-worker-scope =
    .label = Portée
about-debugging-worker-push-service =
    .label = Service push
about-debugging-worker-origin =
    .label = Origine
about-debugging-worker-inspect-action-disabled =
    .title = L’inspection des service workers est actuellement désactivée pour { -brand-shorter-name } en mode multiprocessus
about-debugging-zombie-tab-inspect-action-disabled =
    .title = L’onglet n’est pas entièrement chargé et ne peut pas être inspecté
about-debugging-multiprocess-toolbox-name = Boîte à outils multiprocessus
about-debugging-multiprocess-toolbox-description = Processus principal et processus de contenu du navigateur cible
about-debugging-message-close-icon =
    .alt = Fermer le message
about-debugging-message-details-label-error = Détails de l’erreur
about-debugging-message-details-label-warning = Détails de l’avertissement
about-debugging-message-details-label = Détails

### en-US

### These strings are used inside the about:debugging UI.

# Page Title strings

# Sidebar strings

# Sidebar heading for selecting the currently running instance of Firefox
# .name is processed by fluent-react / SidebarFixedItem
about-debugging-sidebar-this-firefox =
  .name = { about-debugging-this-firefox-runtime-name }

# Title for runtime sidebar items that are related to a specific device (USB, WiFi).
# Variables:
#   $displayName (string) - Displayed name
#   $deviceName (string) - Name of the device
about-debugging-sidebar-runtime-item-name =
  .title = { $displayName } ({ $deviceName })
# Title for runtime sidebar items where we cannot get device information (network
# locations).
# Variables:
#   $displayName (string) - Displayed name
about-debugging-sidebar-runtime-item-name-no-device =
  .title = { $displayName }

# Setup Page strings

# USB section of the Setup page
about-debugging-setup-usb-title = USB

# Runtime Page strings

# Title of the extensions category.
# .name is processed by fluent-react / DebugTargetPane
about-debugging-runtime-extensions =
  .name = Extensions

# Displayed for runtime info in runtime pages.
# { $name } is brand name such as "Firefox Nightly"
# { $version } is version such as "64.0a1"
about-debugging-runtime-name = { $name } ({ $version })

# Debug Targets strings
