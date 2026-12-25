# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

about-logging-title = À propos de la journalisation
about-logging-page-title = Gestionnaire de journalisation
about-logging-current-log-file = Fichier journal actuel :
about-logging-new-log-file = Nouveau fichier journal :
about-logging-currently-enabled-log-modules = Modules de journalisation activés :
about-logging-log-tutorial =
    Consultez <a data-l10n-name="logging">la journalisation HTTP</a>
    pour savoir comment utiliser cet outil.
about-logging-open-log-file-dir = Ouvrir le dossier
about-logging-set-log-file = Définir le fichier journal
about-logging-set-log-modules = Définir les modules
about-logging-start-logging = Démarrer la journalisation
about-logging-stop-logging = Arrêter la journalisation
about-logging-copy-as-url = Copier les réglages actuels sous forme d’URL
about-logging-url-copied = Réglages de journalisation copiés dans le presse-papiers sous forme d’URL préréglée
about-logging-buttons-disabled = Journalisation configurée par des variables d’environnement, configuration dynamique indisponible.
about-logging-some-elements-disabled = Journalisation configurée par URL, certaines options sont indisponibles
about-logging-info = Infos :
about-logging-log-modules-selection = Sélection des modules
about-logging-new-log-modules = Nouveaux modules :
about-logging-logging-output-selection = Sortie de la journalisation
about-logging-logging-to-file = Journaliser dans un fichier
about-logging-logging-to-profiler = Journaliser dans le { -profiler-brand-name }
about-logging-no-log-modules = Aucun
about-logging-no-log-file = Aucun
about-logging-logging-preset-selector-text = Préréglage :
about-logging-with-profiler-stacks-checkbox = Activer les traces de pile pour les messages
about-logging-with-javascript-tracing-checkbox = Activer le traçage JavaScript
about-logging-menu =
    .title = Options avancées
about-logging-preset-networking-label = Réseau
about-logging-preset-networking-description = Modules pour diagnostiquer les problèmes réseau
about-logging-preset-networking-cookie-description = Modules pour diagnostiquer les problèmes de cookies
about-logging-preset-networking-websocket-description = Modules pour diagnostiquer les problèmes de WebSocket
about-logging-preset-networking-http3-description = Modules pour diagnostiquer les problèmes HTTP/3 et QUIC
about-logging-preset-networking-http3-upload-speed-label = Vitesse d’envoi HTTP/3
about-logging-preset-networking-http3-upload-speed-description = Modules pour diagnostiquer les problèmes de vitesse d’envoi HTTP/3
about-logging-preset-media-playback-label = Lecture multimédia
about-logging-preset-media-playback-description = Modules pour diagnostiquer les problèmes de lecture multimédia (hors visioconférence)
about-logging-preset-webrtc-description = Modules pour diagnostiquer les appels WebRTC
about-logging-preset-webcodecs-description = Modules pour diagnostiquer les problèmes des décodeurs et encodeurs audio/vidéo WebCodecs et des décodeurs d’images
about-logging-preset-ml-label = Apprentissage automatique
about-logging-preset-ml-description = Modules pour diagnostiquer les problèmes d’apprentissage automatique
about-logging-preset-web-compat-label = Compatibilité web
about-logging-preset-web-compat-description = Modules pour diagnostiquer les problèmes de compatibilité web
about-logging-preset-navigation-description = Modules pour diagnostiquer les problèmes de navigation et d’historique de session
about-logging-preset-webgpu-description = Modules pour diagnostiquer les problèmes WebGPU
about-logging-preset-gfx-label = Graphismes
about-logging-preset-gfx-description = Modules pour diagnostiquer les problèmes graphiques
about-logging-preset-windows-description = Modules pour diagnostiquer les problèmes propres à Microsoft Windows
about-logging-preset-custom-label = Personnalisé
about-logging-preset-custom-description = Modules sélectionnés manuellement
about-logging-error = Erreur :
about-logging-invalid-output = Valeur « { $v } » non valide pour la clé « { $k } »
about-logging-unknown-logging-preset = Préréglage de journalisation inconnu « { $v } »
about-logging-unknown-profiler-preset = Préréglage du profileur inconnu « { $v } »
about-logging-unknown-option = Option about:logging inconnue « { $k } »
about-logging-configuration-url-ignored = URL de configuration ignorée
about-logging-file-and-profiler-override = Impossible de forcer la sortie dans un fichier et de remplacer les options du profileur en même temps
about-logging-unknown-error = Une erreur s’est produite : { $errorText }
about-logging-configured-via-url = Option configurée par URL
about-logging-upload-question = Les données du profil ont été capturées. Voulez-vous les enregistrer ou les envoyer ?
about-logging-save-button = Enregistrer
about-logging-upload-button = Envoyer
about-logging-saved = Enregistré dans { $path }
about-logging-uploading-progress = Envoi des données du profil : { NUMBER($percent, maximumSignificantDigits: 2, style: "percent") }
about-logging-uploaded = Envoyé à <a data-l10n-name="uploaded-message-url">{ $url }</a>
about-logging-share-uploaded-url = <img data-l10n-name="share-image"/> Partager l’URL
about-logging-upload-error = Une erreur s’est produite lors de l’envoi du profil : { $errorText }
about-logging-profile-storage-error = Une erreur s’est produite lors du stockage du profil envoyé : { $errorText }
about-logging-save-error = Une erreur s’est produite lors de l’enregistrement du fichier : { $errorText }
about-logging-uploaded-profile-name = Profil { DATETIME($date, dateStyle: "short", timeStyle: "medium") }
about-logging-uploaded-profiles-title = Profils envoyés
about-logging-no-uploaded-profiles = Aucun profil envoyé pour l’instant.
about-logging-delete-uploaded-profile = Supprimer
about-logging-view-uploaded-profile = Voir le profil
about-logging-delete-profile-confirm-title = Supprimer le profil
about-logging-delete-profile-confirm = Voulez-vous vraiment supprimer le profil « { $profileName } » ? Cette action est irréversible.
about-logging-deleting-profile = Suppression…

### en-US

## Logging presets

about-logging-preset-networking-cookie-label = Cookies

about-logging-preset-networking-websocket-label = WebSockets

about-logging-preset-networking-http3-label = HTTP/3

about-logging-preset-webrtc-label = WebRTC

about-logging-preset-webcodecs-label = WebCodecs

about-logging-preset-navigation = Navigation

about-logging-preset-webgpu-label = WebGPU

# This is specifically "Microsoft Windows". Microsoft normally doesn't localize it, and we should follow their convention here.
about-logging-preset-windows-label = Windows

## Variables:
##   $k (String) - Variable name
##   $v (String) - Variable value

##

## The upload interface is shown only with the preference toolkit.aboutLogging.uploadProfileToCloud
## set to true. It is false by default, except on Android.

## Uploaded Profiles section
