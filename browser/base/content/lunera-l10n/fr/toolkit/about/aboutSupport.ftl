# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

page-title = Informations de dépannage
page-subtitle =
    Cette page contient des informations techniques qui peuvent être utiles pour
    résoudre un problème. Si vous cherchez des réponses aux questions courantes
    sur { -brand-short-name }, consultez notre <a data-l10n-name="support-link">site d’assistance</a>.
crashes-title = Rapports de plantage
crashes-id = Identifiant du rapport
crashes-send-date = Envoyé
crashes-all-reports = Tous les rapports de plantage
crashes-no-config = Cette application n’a pas été configurée pour afficher les rapports de plantage.
support-addons-title = Modules
support-addons-name = Nom
support-addons-enabled = Activé
support-addons-location-name = Emplacement
legacy-user-stylesheets-title = Feuilles de style utilisateur héritées
legacy-user-stylesheets-enabled = Actives
legacy-user-stylesheets-stylesheet-types = Feuilles de style
legacy-user-stylesheets-no-stylesheets-found = Aucune feuille de style trouvée
security-software-title = Logiciels de sécurité
security-software-name = Nom
security-software-antispyware = Anti-logiciel espion
security-software-firewall = Pare-feu
processes-title = Processus distants
processes-count = Nombre
app-basics-title = Paramètres de base de l’application
app-basics-name = Nom
app-basics-build-id = Identifiant de compilation
app-basics-distribution-id = Identifiant de distribution
app-basics-update-channel = Canal de mise à jour
app-basics-update-dir =
    { PLATFORM() ->
        [linux] Répertoire des mises à jour
       *[other] Dossier des mises à jour
    }
app-basics-update-history = Historique des mises à jour
app-basics-show-update-history = Afficher l’historique des mises à jour
app-basics-binary = Binaire de l’application
app-basics-profile-dir =
    { PLATFORM() ->
        [linux] Répertoire du profil
       *[other] Dossier du profil
    }
app-basics-build-config = Configuration de compilation
app-basics-user-agent = Agent utilisateur
app-basics-os = Système d’exploitation
app-basics-os-theme = Thème du système
app-basics-rosetta = Traduit par Rosetta
app-basics-memory-use = Utilisation de la mémoire
app-basics-service-workers = Service workers enregistrés
app-basics-third-party = Modules tiers
app-basics-profiles = Profils
app-basics-launcher-process-status = Processus de lancement
app-basics-multi-process-support = Fenêtres multiprocessus
app-basics-fission-support = Fenêtres Fission
app-basics-remote-processes-count = Processus distants
app-basics-enterprise-policies = Stratégies d’entreprise
app-basics-location-service-key-google = Clé du service de géolocalisation Google
app-basics-safebrowsing-key-google = Clé Google Safebrowsing
app-basics-key-mozilla = Clé du service de géolocalisation Mozilla
app-basics-safe-mode = Mode sans échec
app-basics-memory-size = Taille de la mémoire (RAM)
app-basics-disk-available = Espace disque disponible
app-basics-pointing-devices = Dispositifs de pointage
show-dir-label =
    { PLATFORM() ->
        [macos] Afficher dans le Finder
        [windows] Ouvrir le dossier
       *[other] Ouvrir le répertoire
    }
environment-variables-title = Variables d’environnement
environment-variables-name = Nom
environment-variables-value = Valeur
modified-key-prefs-title = Préférences importantes modifiées
modified-prefs-name = Nom
modified-prefs-value = Valeur
user-js-title = Préférences de user.js
user-js-description = Votre dossier de profil contient un <a data-l10n-name="user-js-link">fichier user.js</a>, qui comprend des préférences non créées par { -brand-short-name }.
locked-key-prefs-title = Préférences importantes verrouillées
locked-prefs-name = Nom
locked-prefs-value = Valeur
graphics-title = Graphismes
graphics-features-title = Fonctionnalités
graphics-diagnostics-title = Diagnostics
graphics-failure-log-title = Journal des échecs
graphics-decision-log-title = Journal des décisions
graphics-crash-guards-title = Fonctionnalités désactivées par la protection contre les plantages
graphics-workarounds-title = Contournements
graphics-device-pixel-ratios = Rapports de pixels des fenêtres
graphics-window-protocol = Protocole de fenêtrage
graphics-desktop-environment = Environnement de bureau
place-database-title = Base de données Places
place-database-stats = Statistiques
place-database-stats-show = Afficher les statistiques
place-database-stats-hide = Masquer les statistiques
place-database-stats-entity = Entité
place-database-stats-count = Nombre
place-database-stats-size-kib = Taille (Kio)
place-database-stats-size-perc = Taille (%)
place-database-stats-efficiency-perc = Efficacité (%)
place-database-stats-sequentiality-perc = Séquentialité (%)
place-database-integrity = Intégrité
place-database-verify-integrity = Vérifier l’intégrité
place-database-last-idle-maintenance-data = Dernière maintenance en période d’inactivité
place-database-last-vacuum-date = Dernier compactage
place-database-last-integrity-corruption-date = Dernière corruption d’intégrité
a11y-title = Accessibilité
a11y-activated = Activée
a11y-force-disabled = Empêcher l’accessibilité
a11y-handler-used = Gestionnaire d’accessibilité utilisé
a11y-instantiator = Instanciateur d’accessibilité
library-version-title = Versions des bibliothèques
copy-text-to-clipboard-label = Copier le texte dans le presse-papiers
copy-raw-data-to-clipboard-label = Copier les données brutes dans le presse-papiers
sandbox-title = Bac à sable
sandbox-sys-call-log-title = Appels système refusés
sandbox-sys-call-age = Il y a (secondes)
sandbox-sys-call-proc-type = Type de processus
sandbox-sys-call-number = Appel système
troubleshoot-mode-title = Diagnostiquer des problèmes
restart-in-troubleshoot-mode-label = Mode de dépannage…
clear-startup-cache-title = Essayez de vider le cache de démarrage
clear-startup-cache-label = Vider le cache de démarrage…
startup-cache-dialog-title2 = Redémarrer { -brand-short-name } pour vider le cache de démarrage ?
startup-cache-dialog-body2 = Vos paramètres ne seront pas modifiés et vos extensions seront conservées.
restart-button-label = Redémarrer
audio-backend = Moteur audio
max-audio-channels = Nombre maximal de canaux
sample-rate = Fréquence d’échantillonnage préférée
roundtrip-latency = Latence aller-retour (écart type)
media-title = Médias
media-output-devices-title = Périphériques de sortie
media-input-devices-title = Périphériques d’entrée
media-device-name = Nom
media-device-group = Groupe
media-device-vendor = Fournisseur
media-device-state = État
media-device-preferred = Préféré
media-device-channels = Canaux
media-device-rate = Fréquence
media-device-latency = Latence
media-capabilities-title = Capacités multimédias
media-codec-support-info = Prise en charge des codecs
media-capabilities-enumerate = Énumérer la base de données
media-codec-support-sw-decoding = Décodage logiciel
media-codec-support-hw-decoding = Décodage matériel
media-codec-support-sw-encoding = Encodage logiciel
media-codec-support-hw-encoding = Encodage matériel
media-codec-support-codec-name = Nom du codec
media-codec-support-supported = Pris en charge
media-codec-support-unsupported = Non pris en charge
media-codec-support-error = Informations sur les codecs indisponibles. Réessayez après avoir lu un fichier multimédia.
media-codec-support-lack-of-extension = Installer l’extension
media-content-decryption-modules-title = Informations sur les modules de déchiffrement de contenu
media-key-system-name = Nom du système de clés
media-video-robustness = Robustesse vidéo
media-audio-robustness = Robustesse audio
media-cdm-capabilities = Capacités
media-cdm-clear-lead = Début non chiffré (Clear Lead)
intl-title = Internationalisation et localisation
intl-app-title = Paramètres de l’application
intl-locales-requested = Locales demandées
intl-locales-available = Locales disponibles
intl-locales-supported = Locales de l’application
intl-locales-default = Locale par défaut
intl-os-title = Système d’exploitation
intl-os-prefs-system-locales = Locales du système
intl-regional-prefs = Préférences régionales
remote-debugging-title = Débogage distant (protocole CDP)
remote-debugging-accepting-connections = Connexions acceptées
report-crash-for-days =
    { $days ->
        [one] Rapports de plantage du dernier { $days } jour
       *[other] Rapports de plantage des { $days } derniers jours
    }
crashes-time-minutes =
    { $minutes ->
        [one] il y a { $minutes } minute
       *[other] il y a { $minutes } minutes
    }
crashes-time-hours =
    { $hours ->
        [one] il y a { $hours } heure
       *[other] il y a { $hours } heures
    }
crashes-time-days =
    { $days ->
        [one] il y a { $days } jour
       *[other] il y a { $days } jours
    }
pending-reports =
    { $reports ->
        [one] Tous les rapports de plantage (dont { $reports } plantage en attente sur la période)
       *[other] Tous les rapports de plantage (dont { $reports } plantages en attente sur la période)
    }
raw-data-copied = Données brutes copiées dans le presse-papiers
text-copied = Texte copié dans le presse-papiers
blocked-driver = Bloqué pour la version de votre pilote graphique.
blocked-gfx-card = Bloqué pour votre carte graphique en raison de problèmes de pilote non résolus.
blocked-os-version = Bloqué pour la version de votre système d’exploitation.
blocked-mismatched-version = Bloqué car la version de votre pilote graphique diffère entre le registre et la DLL.
try-newer-driver = Bloqué pour la version de votre pilote graphique. Essayez de le mettre à jour vers la version { $driverVersion } ou ultérieure.
clear-type-parameters = Paramètres ClearType
compositing = Composition
support-font-determination = Infos de débogage de visibilité des polices
hardware-h264 = Décodage matériel H264
main-thread-no-omtc = fil principal, sans OMTC
yes = Oui
no = Non
unknown = Inconnu
virtual-monitor-disp = Écran virtuel
found = Trouvée
missing = Manquante
gpu-vendor-id = Identifiant du fournisseur
gpu-device-id = Identifiant du périphérique
gpu-subsys-id = Identifiant du sous-système
gpu-drivers = Pilotes
gpu-driver-vendor = Fournisseur du pilote
gpu-driver-version = Version du pilote
gpu-driver-date = Date du pilote
gpu-active = Actif
webgl1-wsiinfo = Infos WSI du pilote WebGL 1
webgl1-renderer = Moteur de rendu du pilote WebGL 1
webgl1-version = Version du pilote WebGL 1
webgl1-driver-extensions = Extensions du pilote WebGL 1
webgl1-extensions = Extensions WebGL 1
webgl2-wsiinfo = Infos WSI du pilote WebGL 2
webgl2-renderer = Moteur de rendu du pilote WebGL 2
webgl2-version = Version du pilote WebGL 2
webgl2-driver-extensions = Extensions du pilote WebGL 2
webgl2-extensions = Extensions WebGL 2
webgpu-default-adapter = Adaptateur WebGPU par défaut
webgpu-fallback-adapter = Adaptateur WebGPU de secours
support-blocklisted-bug = Mis en liste de blocage en raison de problèmes connus : <a data-l10n-name="bug-link">bogue { $bugNumber }</a>
unknown-failure = Mis en liste de blocage ; code d’échec { $failureCode }
d3d11layers-crash-guard = Compositeur D3D11
wmfvpxvideo-crash-guard = Décodeur vidéo VPX WMF
reset-on-next-restart = Réinitialiser au prochain redémarrage
gpu-process-kill-button = Arrêter le processus GPU
gpu-device-reset = Réinitialisation du périphérique
gpu-device-reset-button = Déclencher la réinitialisation du périphérique
uses-tiling = Utilise le pavage
content-uses-tiling = Utilise le pavage (contenu)
off-main-thread-paint-enabled = Dessin hors fil principal activé
off-main-thread-paint-worker-count = Nombre de workers de dessin hors fil principal
target-frame-rate = Fréquence d’images cible
min-lib-versions = Version minimale attendue
loaded-lib-versions = Version utilisée
has-seccomp-bpf = Seccomp-BPF (filtrage des appels système)
has-seccomp-tsync = Synchronisation des fils Seccomp
has-user-namespaces = Espaces de noms utilisateur
has-privileged-user-namespaces = Espaces de noms utilisateur pour les processus privilégiés
support-user-namespaces-unavailable = { $status } — Cette fonctionnalité n’est pas autorisée par votre système. Cela peut restreindre les fonctions de sécurité de { -brand-short-name }.
can-sandbox-content = Bac à sable des processus de contenu
can-sandbox-media = Bac à sable des plugins multimédias
content-sandbox-level = Niveau de bac à sable du processus de contenu
effective-content-sandbox-level = Niveau effectif de bac à sable du processus de contenu
content-win32k-lockdown-state = État du verrouillage Win32k du processus de contenu
support-sandbox-gpu-level = Niveau de bac à sable du processus GPU
sandbox-proc-type-content = contenu
sandbox-proc-type-file = contenu de fichier
sandbox-proc-type-media-plugin = plugin multimédia
sandbox-proc-type-data-decoder = décodeur de données
startup-cache-title = Cache de démarrage
startup-cache-disk-cache-path = Chemin du cache disque
startup-cache-ignore-disk-cache = Ignorer le cache disque
startup-cache-found-disk-cache-on-init = Cache disque trouvé à l’initialisation
startup-cache-wrote-to-disk-cache = Écrit dans le cache disque
launcher-process-status-0 = Activé
launcher-process-status-1 = Désactivé à cause d’un échec
launcher-process-status-2 = Désactivé de force
launcher-process-status-unknown = État inconnu
fission-status-disabled-by-e10s-env = Désactivé par l’environnement
fission-status-enabled-by-env = Activé par l’environnement
fission-status-disabled-by-env = Désactivé par l’environnement
fission-status-enabled-by-default = Activé par défaut
fission-status-disabled-by-default = Désactivé par défaut
fission-status-enabled-by-user-pref = Activé par l’utilisateur
fission-status-disabled-by-user-pref = Désactivé par l’utilisateur
fission-status-disabled-by-e10s-other = E10s désactivé
async-pan-zoom = Panoramique et zoom asynchrones
apz-none = aucun
wheel-enabled = saisie à la molette activée
touch-enabled = saisie tactile activée
drag-enabled = glissement de la barre de défilement activé
keyboard-enabled = clavier activé
autoscroll-enabled = défilement automatique activé
zooming-enabled = zoom par pincement fluide activé
wheel-warning = saisie asynchrone à la molette désactivée à cause d’une préférence non prise en charge : { $preferenceKey }
touch-warning = saisie tactile asynchrone désactivée à cause d’une préférence non prise en charge : { $preferenceKey }
policies-inactive = Inactif
policies-active = Actif
policies-error = Erreur
support-printing-title = Impression
support-printing-troubleshoot = Dépannage
support-printing-clear-settings-button = Effacer les paramètres d’impression enregistrés
support-printing-modified-settings = Paramètres d’impression modifiés
support-printing-prefs-name = Nom
support-printing-prefs-value = Valeur
support-remote-settings-title = Paramètres distants
support-remote-settings-status = État
support-remote-settings-status-broken = Ne fonctionne pas
support-remote-settings-last-check = Dernière vérification
support-remote-settings-local-timestamp = Horodatage local
support-remote-settings-sync-history = Historique
support-remote-settings-sync-history-status = État
support-remote-settings-sync-history-datetime = Date
support-remote-settings-sync-history-infos = Informations
support-remote-experiments-title = Expériences distantes
support-remote-experiments-name = Nom
support-remote-experiments-branch = Branche de l’expérience
support-remote-experiments-see-about-studies = Consultez <a data-l10n-name="support-about-studies-link">about:studies</a> pour plus d’informations, notamment pour désactiver des expériences individuellement ou empêcher { -brand-short-name } de lancer ce type d’expérience à l’avenir.
support-remote-features-title = Fonctionnalités distantes
support-remote-features-name = Nom
support-remote-features-status = État
pointing-device-mouse = Souris
pointing-device-touchscreen = Écran tactile
pointing-device-pen-digitizer = Numériseur à stylet
pointing-device-none = Aucun dispositif de pointage
content-analysis-title = Analyse de contenu (DLP)
content-analysis-active = Active
content-analysis-connected-to-agent = Connecté à l’agent
content-analysis-agent-path = Chemin de l’agent
content-analysis-agent-failed-signature-verification = Échec de la vérification de la signature de l’agent
content-analysis-request-count = Nombre de requêtes

### en-US

support-addons-type = Type

support-addons-version = Version
support-addons-id = ID

security-software-type = Type

security-software-antivirus = Antivirus

processes-type = Type

app-basics-version = Version

app-basics-performance = Performance

# Variables:
#   $value (number) - Amount of data being stored
#   $unit (string) - The unit of data being stored (e.g. MB)
app-basics-data-size = { $value } { $unit }

graphics-gpu1-title = GPU #1
graphics-gpu2-title = GPU #2

sandbox-sys-call-index = #

sandbox-sys-call-pid = PID
sandbox-sys-call-tid = TID

sandbox-sys-call-args = Arguments

## Media titles

media-device-format = Format

## Codec support table

## Media Content Decryption Modules (CDM)
## See EME Spec for more explanation for following technical terms
## https://w3c.github.io/encrypted-media/

##

## Remote Debugging
##
## The Firefox remote protocol provides low-level debugging interfaces
## used to inspect state and control execution of documents,
## browser instrumentation, user interaction simulation,
## and for subscribing to browser-internal events.
##
## See also https://firefox-source-docs.mozilla.org/remote/

remote-debugging-url = URL

##

## The verb "blocked" here refers to a graphics feature such as "Direct2D" or "OpenGL layers".

## The following strings indicate if an API key has been found.
## In some development versions, it's expected for some API keys that they are
## not found.

gpu-process-pid = GPUProcessPid
gpu-process = GPUProcess
gpu-description = Description

gpu-ram = RAM

glcontext-crash-guard = OpenGL

# Variables
# $remoteWindows (integer) - Number of remote windows
# $totalWindows (integer) - Number of total windows
multi-process-windows = { $remoteWindows }/{ $totalWindows }
# Variables
# $fissionWindows (integer) - Number of remote windows
# $totalWindows (integer) - Number of total windows
fission-windows = { $fissionWindows }/{ $totalWindows }

## Variables
## $preferenceKey (string) - String ID of preference

## Strings representing the status of the Enterprise Policies engine.

## Printing section

## Remote Settings sections

support-remote-settings-status-ok = OK

## Normandy sections

## Pointing devices

## Content Analysis (DLP)
