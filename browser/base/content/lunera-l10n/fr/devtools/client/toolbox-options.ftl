# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

options-select-default-tools-label = Outils de développement par défaut
options-tool-not-supported-label = * Non pris en charge par la cible actuelle de la boîte à outils
options-select-additional-tools-label = Outils de développement installés par des modules
options-select-enabled-toolbox-buttons-label = Boutons disponibles dans la boîte à outils
options-select-dev-tools-theme-label = Thèmes
options-context-inspector = Inspecteur
options-show-user-agent-styles-label = Afficher les styles du navigateur
options-show-user-agent-styles-tooltip =
    .title = Activer cette option affiche les styles par défaut chargés par le navigateur.
options-show-user-agent-shadow-dom-label = Afficher le Shadow DOM du navigateur
options-show-user-agent-shadow-dom-tooltip =
    .title = Activer cette option affiche les éléments du Shadow DOM gérés par le navigateur.
options-collapse-attrs-label = Tronquer les attributs DOM
options-collapse-attrs-tooltip =
    .title = Tronquer les attributs longs dans l’inspecteur
options-show-comments-label = Afficher les commentaires
options-show-comments-tooltip =
    .title = Afficher les nœuds de commentaire dans l’inspecteur
options-inspector-draggable-properties-label = Cliquer-glisser pour modifier les tailles
options-inspector-draggable-properties-tooltip =
    .title = Cliquez et faites glisser pour modifier les valeurs de taille dans la vue des règles de l’inspecteur.
options-inspector-simplified-highlighters-label = Surligneurs simplifiés avec prefers-reduced-motion
options-inspector-simplified-highlighters-tooltip =
    .title = Active des surligneurs simplifiés lorsque prefers-reduced-motion est activé. Dessine des lignes au lieu de rectangles pleins autour des éléments surlignés pour éviter les effets de clignotement.
options-inspector-rules-focus-next-on-enter-label = Passer au champ suivant avec <kbd>Entrée</kbd>
options-inspector-rules-focus-next-on-enter-tooltip =
    .title = Si cette option est activée, la touche Entrée déplace le focus vers le champ suivant lors de la modification d’un sélecteur, d’un nom de propriété ou d’une valeur.
options-default-color-unit-label = Unité de couleur par défaut
options-default-color-unit-authored = Telle que rédigée
options-default-color-unit-hex = Hexadécimal
options-default-color-unit-name = Noms de couleurs
options-webconsole-label = Console web
options-webconsole-split-console-label = Activer la console scindée
options-webconsole-split-console-tooltip =
    .title = Ouvrir la console scindée avec la touche Échap
options-styleeditor-label = Éditeur de style
options-stylesheet-autocompletion-label = Autocomplétion CSS
options-stylesheet-autocompletion-tooltip =
    .title = Compléter automatiquement les propriétés, valeurs et sélecteurs CSS pendant la saisie dans l’éditeur de style
options-screenshot-label = Comportement de la capture d’écran
options-screenshot-clipboard-only-label = Capturer dans le presse-papiers uniquement
options-screenshot-clipboard-tooltip2 =
    .title = Enregistre la capture d’écran directement dans le presse-papiers
options-screenshot-audio-label = Jouer le son d’obturateur
options-screenshot-audio-tooltip =
    .title = Active le son d’appareil photo lors d’une capture d’écran
options-sourceeditor-label = Préférences de l’éditeur
options-sourceeditor-detectindentation-tooltip =
    .title = Deviner l’indentation à partir du contenu source
options-sourceeditor-detectindentation-label = Détecter l’indentation
options-sourceeditor-autoclosebrackets-tooltip =
    .title = Insérer automatiquement les parenthèses et crochets fermants
options-sourceeditor-autoclosebrackets-label = Fermer automatiquement les parenthèses
options-sourceeditor-expandtab-tooltip =
    .title = Utiliser des espaces au lieu du caractère de tabulation
options-sourceeditor-expandtab-label = Indenter avec des espaces
options-sourceeditor-tabsize-label = Taille des tabulations
options-sourceeditor-keybinding-label = Raccourcis clavier
options-sourceeditor-keybinding-default-label = Par défaut
options-local-mode-label = Mode local
options-local-mode-only-work-locally = Le mode local ne fonctionne que localement et est désactivé lors du débogage de contextes distants
options-local-mode-behavior = Le mode local permet de charger des fichiers locaux via une URL https sans aucune dépendance externe. Les URL ne peuvent être chargées que depuis des onglets dont les outils de développement sont ouverts.
options-local-mode-domain-label = Domaine personnalisé :
options-local-mode-origin-input =
    .placeholder = Origine de la correspondance locale
options-local-mode-origin-conflict = Cette origine est en conflit avec une autre correspondance existante
options-local-mode-origin-invalid = Cette origine n’est pas valide
options-local-mode-folder-label = Dossier local :
options-local-mode-choose-folder = Parcourir…
    .title = Choisir un dossier local à servir pour cette correspondance
options-local-mode-choose-folder-picker-title = Choisir le dossier du mode local pour : { $url }
options-local-mode-folder-invalid = Ce dossier n’existe pas ou n’est pas valide.
options-local-mode-toggle =
    .title = Activer ou désactiver cette correspondance locale
options-local-mode-toggle-enable = Activer
options-local-mode-toggle-disable = Désactiver
options-local-mode-navigate-to =
    .title = Accéder à l’URL de cette correspondance
options-local-mode-confirm-deletion = Voulez-vous supprimer la correspondance « { $mappingOrigin } » ?
options-local-mode-new-mapping = Ajouter une correspondance locale
options-context-advanced-settings = Paramètres avancés
options-disable-http-cache-label = Désactiver le cache HTTP (quand la boîte à outils est ouverte)
options-disable-http-cache-tooltip =
    .title = Activer cette option désactive le cache HTTP pour tous les onglets dont la boîte à outils est ouverte. Les service workers ne sont pas concernés.
options-disable-javascript-label-2 = Désactiver JavaScript
options-disable-javascript-tooltip =
    .title = Activer cette option désactive JavaScript pour l’onglet actuel. Si l’onglet ou la boîte à outils est fermé, ce réglage est oublié.
options-enable-chrome-label = Activer les boîtes à outils de débogage de l’interface du navigateur et des modules
options-enable-chrome-tooltip =
    .title = Activer cette option permet d’utiliser divers outils de développement dans le contexte du navigateur (via Outils > Développement web > Boîte à outils du navigateur) et de déboguer les modules depuis le gestionnaire de modules
options-enable-remote-label = Activer le débogage distant
options-enable-remote-tooltip2 =
    .title = Activer cette option permet de déboguer à distance cette instance du navigateur
options-enable-f12-label = Utiliser la touche F12 pour ouvrir ou fermer les outils de développement
options-enable-f12-tooltip =
    .title = Activer cette option associe la touche F12 à l’ouverture et à la fermeture de la boîte à outils de développement
options-enable-custom-formatters-label = Activer les formateurs personnalisés
options-enable-custom-formatters-tooltip =
    .title = Activer cette option permet aux sites de définir des formateurs personnalisés pour les objets DOM
options-enable-service-workers-http-label = Activer les service workers via HTTP (quand la boîte à outils est ouverte)
options-enable-service-workers-http-tooltip =
    .title = Activer cette option active les service workers via HTTP pour tous les onglets dont la boîte à outils est ouverte.
options-source-maps-label = Activer les source maps
options-source-maps-tooltip =
    .title = Si vous activez cette option, les sources seront mises en correspondance dans les outils.
options-context-triggers-page-refresh-temporary = (session actuelle uniquement, recharge la page)
options-context-triggers-page-refresh-persists = (recharge la page)
options-auto-theme-label = Automatique
options-deprecation-notice = Obsolète. En savoir plus…

### en-US

### Localization for Developer Tools options

## Default Developer Tools section

## Inspector section

## "Default Color Unit" options for the Inspector

options-default-color-unit-hsl = HSL(A)
options-default-color-unit-rgb = RGB(A)
options-default-color-unit-hwb = HWB

## Web Console section

## Style Editor section

## Screenshot section

## Editor section

## Local Mode section

## Advanced section

# This is used to add a * marker to the label for the Options Panel tool checkbox for the
# tool which is not supported for the current toolbox target.
# Variables:
#   $toolLabel (String): The name of the tool not being supported
options-tool-not-supported-marker = { $toolLabel } *
