# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

perftools-intro-title = Paramètres du profileur
perftools-intro-description =
    Les enregistrements ouvrent profiler.firefox.com dans un nouvel onglet. Toutes les données
    sont stockées localement, mais vous pouvez choisir de les envoyer pour les partager.
perftools-heading-settings = Paramètres complets
perftools-heading-buffer = Paramètres du tampon
perftools-heading-features = Fonctionnalités
perftools-heading-features-default = Fonctionnalités (activation par défaut recommandée)
perftools-heading-features-disabled = Fonctionnalités désactivées
perftools-heading-features-experimental = Expérimentales
perftools-heading-threads = Fils d’exécution
perftools-heading-threads-jvm = Fils d’exécution JVM
perftools-heading-local-build = Compilation locale
perftools-description-intro =
    Les enregistrements ouvrent <a>profiler.firefox.com</a> dans un nouvel onglet. Toutes les données
    sont stockées localement, mais vous pouvez choisir de les envoyer pour les partager.
perftools-description-local-build =
    Si vous profilez une version que vous avez compilée vous-même sur cette
    machine, ajoutez le dossier objdir de votre compilation à la liste ci-dessous
    afin qu’il puisse être utilisé pour rechercher les informations de symboles.
perftools-pick-local-build-directory = Choisir le dossier de compilation
perftools-range-interval-label = Intervalle d’échantillonnage :
perftools-memory-unit-b = { NUMBER($num, maxFractionalUnits: 2) } o
perftools-memory-unit-kib = { NUMBER($num, maxFractionalUnits: 2) } Kio
perftools-memory-unit-mib = { NUMBER($num, maxFractionalUnits: 2) } Mio
perftools-memory-unit-gib = { NUMBER($num, maxFractionalUnits: 2) } Gio
perftools-memory-unit-tib = { NUMBER($num, maxFractionalUnits: 2) } Tio
perftools-memory-unit-pib = { NUMBER($num, maxFractionalUnits: 2) } Pio
perftools-memory-unit-eib = { NUMBER($num, maxFractionalUnits: 2) } Eio
perftools-memory-unit-zib = { NUMBER($num, maxFractionalUnits: 2) } Zio
perftools-memory-unit-yib = { NUMBER($num, maxFractionalUnits: 2) } Yio
perftools-range-entries-label = Taille du tampon :
perftools-custom-threads-label = Ajouter des fils d’exécution personnalisés par nom :
perftools-devtools-interval-label = Intervalle :
perftools-devtools-threads-label = Fils d’exécution :
perftools-devtools-settings-label = Paramètres
perftools-status-recording-stopped-by-another-tool = L’enregistrement a été arrêté par un autre outil.
perftools-status-restart-required = Le navigateur doit être redémarré pour activer cette fonctionnalité.
perftools-request-to-stop-profiler = Arrêt de l’enregistrement
perftools-request-to-get-profile-and-stop-profiler = Capture du profil
perftools-button-start-recording = Démarrer l’enregistrement
perftools-button-capture-recording = Capturer l’enregistrement
perftools-button-cancel-recording = Annuler l’enregistrement
perftools-button-save-settings = Enregistrer les paramètres et revenir
perftools-button-restart = Redémarrer
perftools-button-add-directory = Ajouter un dossier
perftools-button-remove-directory = Retirer la sélection
perftools-button-edit-settings = Modifier les paramètres…
perftools-menu-more-actions-button =
    .title = Plus d’actions
perftools-menu-more-actions-restart-with-profiling = Redémarrer { -brand-shorter-name } avec le profilage au démarrage
perftools-menu-more-actions-copy-for-startup = Copier les variables d’environnement pour le profilage au démarrage
perftools-menu-more-actions-copy-for-perf-tests = Copier les paramètres pour les tests de performances
perftools-thread-gecko-main =
    .title = Processus principaux du processus parent et des processus de contenu
perftools-thread-compositor =
    .title = Assemble les différents éléments dessinés sur la page
perftools-thread-dom-worker =
    .title = Gère les web workers et les service workers
perftools-thread-renderer =
    .title = Quand WebRender est activé, fil d’exécution qui effectue les appels OpenGL
perftools-thread-render-backend =
    .title = Fil d’exécution RenderBackend de WebRender
perftools-thread-timer =
    .title = Fil d’exécution qui gère les minuteurs (setTimeout, setInterval, nsITimer)
perftools-thread-style-thread =
    .title = Le calcul des styles est réparti sur plusieurs fils d’exécution
pref-thread-stream-trans =
    .title = Transport des flux réseau
perftools-thread-socket-thread =
    .title = Fil d’exécution où le code réseau effectue les appels bloquants aux sockets
perftools-thread-img-decoder =
    .title = Fils d’exécution de décodage d’images
perftools-thread-dns-resolver =
    .title = La résolution DNS s’effectue sur ce fil d’exécution
perftools-thread-task-controller =
    .title = Fils d’exécution du groupe TaskController
perftools-thread-jvm-gecko =
    .title = Fil d’exécution JVM principal de Gecko
perftools-thread-jvm-nimbus =
    .title = Fils d’exécution principaux du SDK d’expérimentations Nimbus
perftools-thread-jvm-default-dispatcher =
    .title = Répartiteur Default de la bibliothèque de coroutines Kotlin
perftools-thread-jvm-glean =
    .title = Fils d’exécution principaux du SDK de télémétrie Glean
perftools-thread-jvm-arch-disk-io =
    .title = Répartiteur IO de la bibliothèque de coroutines Kotlin
perftools-thread-jvm-pool =
    .title = Fils d’exécution créés dans un groupe sans nom
perftools-record-all-registered-threads = Ignorer les sélections ci-dessus et enregistrer tous les fils d’exécution déclarés
perftools-tools-threads-input-label =
    .title = Ces noms de fils d’exécution forment une liste séparée par des virgules qui sert à activer leur profilage dans le profileur. Une correspondance partielle avec le nom suffit pour inclure un fil d’exécution. Les espaces sont pris en compte.
perftools-onboarding-message = <b>Nouveau</b> : { -profiler-brand-name } est désormais intégré aux outils de développement. <a>En savoir plus</a> sur ce nouvel outil puissant.
perftools-onboarding-close-button =
    .aria-label = Fermer le message de présentation
perftools-presets-web-developer-label = Développement web
perftools-presets-web-developer-description = Préréglage recommandé pour le débogage de la plupart des applications web, avec une faible surcharge.
perftools-presets-firefox-description = Préréglage recommandé pour le profilage de { -brand-shorter-name }.
perftools-presets-graphics-label = Graphismes
perftools-presets-graphics-description = Préréglage pour analyser les bogues graphiques dans { -brand-shorter-name }.
perftools-presets-media-label = Médias
perftools-presets-media-description2 = Préréglage pour analyser les bogues audio et vidéo dans { -brand-shorter-name }.
perftools-presets-ml-label = Apprentissage automatique
perftools-presets-ml-description2 = Préréglage pour analyser les bogues d’apprentissage automatique dans { -brand-shorter-name }.
perftools-presets-networking-label = Réseau
perftools-presets-networking-description = Préréglage pour analyser les bogues réseau dans { -brand-shorter-name }.
perftools-presets-power-label = Énergie
perftools-presets-power-description = Préréglage pour analyser les bogues de consommation d’énergie dans { -brand-shorter-name }, avec une faible surcharge.
perftools-presets-debug-label = Débogage
perftools-presets-debug-description = Préréglage pour le débogage dans { -brand-shorter-name }. Surcharge élevée : ne l’utilisez pas pour l’analyse des performances, mais pour comprendre le comportement du navigateur.
perftools-presets-web-compat-label = Compatibilité web
perftools-presets-web-compat-description = Préréglage recommandé pour déboguer les problèmes de compatibilité des sites web plutôt que pour suivre les performances.
perftools-presets-custom-label = Personnalisé

### en-US

### These strings are used in DevTools’ performance-new panel, about:profiling, and
### the remote profiling panel. There are additional profiler strings in the appmenu.ftl
### file that are used for the profiler popup.

## All of the headings for the various sections.

##

## The controls for the interval at which the profiler samples the code.

perftools-range-interval-milliseconds = {NUMBER($interval, maxFractionalUnits: 2)} ms

## Generic memory units that can be used in various places, eg for the buffer size.

##

## Various statuses that affect the current state of profiling, not typically displayed.

## These are shown briefly when the user is waiting for the profiler to respond.

##

## More actions menu

## These messages are descriptions of the threads that can be enabled for the profiler.

##

## Onboarding UI labels. These labels are displayed in the new performance panel UI, when
## devtools.performance.new-panel-onboarding preference is true.

## Profiler presets

# Presets and their l10n IDs are defined in the file
# devtools/client/performance-new/shared/background.sys.mjs
# The same labels and descriptions are also defined in appmenu.ftl.

perftools-presets-firefox-label = { -brand-shorter-name }

##
