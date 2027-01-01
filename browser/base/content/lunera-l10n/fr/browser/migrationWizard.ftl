# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

migration-wizard-selection-header = Importer des données de navigateur
migration-wizard-selection-list = Sélectionne les données à importer.
migration-wizard-migrator-display-name-file-password-csv = Mots de passe depuis un fichier CSV
migration-wizard-migrator-display-name-file-bookmarks = Marque-pages depuis un fichier HTML
migration-imported-safari-reading-list = Liste de lecture (importée)
migration-imported-edge-reading-list = Liste de lecture (importée)
migration-no-permissions-message = { -brand-short-name } n’a pas accès aux profils d’autres navigateurs installés sur cet appareil.
migration-no-permissions-instructions = Pour continuer l’importation depuis un autre navigateur, autorise { -brand-short-name } à accéder à son dossier de profil.
migration-no-permissions-instructions-step1 = Sélectionne « Continuer »
migration-no-permissions-instructions-step2 = Dans le sélecteur de fichiers, accède à <code>{ $permissionsPath }</code> et choisis « Sélectionner »
migration-all-available-data-label = Importer toutes les données disponibles
migration-no-selected-data-label = Aucune donnée à importer sélectionnée
migration-selected-data-label = Importer les données sélectionnées
migration-select-all-option-label = Tout sélectionner
migration-bookmarks-option-label = Marque-pages
migration-favorites-option-label = Favoris
migration-passwords-option-label = Mots de passe enregistrés
migration-history-option-label = Historique de navigation
migration-form-autofill-option-label = Données de saisie automatique
migration-payment-methods-option-label = Moyens de paiement
migration-session-option-label = Fenêtres et onglets
migration-otherdata-option-label = Autres données
migration-passwords-from-file-progress-header = Importation du fichier de mots de passe
migration-passwords-from-file-success-header = Mots de passe importés
migration-passwords-from-file = Recherche de mots de passe dans le fichier
migration-passwords-new = Nouveaux mots de passe
migration-passwords-updated = Mots de passe existants
migration-passwords-from-file-no-valid-data = Le fichier ne contient aucun mot de passe valide. Choisis un autre fichier.
migration-passwords-from-file-picker-title = Importer un fichier de mots de passe
migration-passwords-from-file-csv-filter-title =
    { PLATFORM() ->
        [macos] Document CSV
       *[other] Fichier CSV
    }
migration-passwords-from-file-tsv-filter-title =
    { PLATFORM() ->
        [macos] Document TSV
       *[other] Fichier TSV
    }
migration-wizard-progress-success-new-passwords =
    { $newEntries ->
        [one] { $newEntries } ajouté
       *[other] { $newEntries } ajoutés
    }
migration-wizard-progress-success-updated-passwords =
    { $updatedEntries ->
        [one] { $updatedEntries } mis à jour
       *[other] { $updatedEntries } mis à jour
    }
migration-bookmarks-from-file-picker-title = Importer un fichier de marque-pages
migration-bookmarks-from-file-progress-header = Importation des marque-pages
migration-bookmarks-from-file = Marque-pages
migration-bookmarks-from-file-success-header = Marque-pages importés
migration-bookmarks-from-file-no-valid-data = Le fichier ne contient aucun marque-page. Choisis un autre fichier.
migration-bookmarks-from-file-html-filter-title =
    { PLATFORM() ->
        [macos] Document HTML
       *[other] Fichier HTML
    }
migration-bookmarks-from-file-json-filter-title = Fichier JSON
migration-wizard-progress-success-new-bookmarks =
    { $newEntries ->
        [one] { $newEntries } marque-page
       *[other] { $newEntries } marque-pages
    }
migration-import-button-label = Importer
migration-choose-to-import-from-file-button-label = Importer depuis un fichier
migration-import-from-file-button-label = Sélectionner un fichier
migration-cancel-button-label = Annuler
migration-done-button-label = Terminé
migration-continue-button-label = Continuer
migration-wizard-import-browser-no-browsers = { -brand-short-name } n’a trouvé aucun programme contenant des marque-pages, un historique ou des mots de passe.
migration-wizard-import-browser-no-resources = Une erreur s’est produite. { -brand-short-name } ne trouve aucune donnée à importer dans ce profil de navigateur.
migration-list-bookmark-label = marque-pages
migration-list-favorites-label = favoris
migration-list-password-label = mots de passe
migration-list-history-label = historique
migration-list-autofill-label = données de saisie automatique
migration-list-payment-methods-label = moyens de paiement
migration-wizard-progress-header = Importation des données
migration-wizard-progress-done-header = Données importées
migration-wizard-progress-done-with-warnings-header = Importation des données terminée
migration-wizard-progress-icon-in-progress =
    .aria-label = Importation…
migration-wizard-progress-icon-completed =
    .aria-label = Terminé
migration-safari-password-import-header = Importer les mots de passe de l’autre navigateur
migration-safari-password-import-post-sequoia-step1 = Ouvre l’<a data-l10n-name="macos-passwords-app">app Mots de passe</a> sur ton Mac
migration-safari-password-import-post-sequoia-step2 = Dans la barre des menus en haut de l’écran, choisis Fichier > Exporter tous les mots de passe vers un fichier…
migration-safari-password-import-post-sequoia-step3 = Enregistre le fichier
migration-safari-password-import-post-sequoia-step4 = Sélectionne le fichier enregistré
migration-safari-password-import-steps-header = Pour importer les mots de passe :
migration-safari-password-import-step1 = Dans l’autre navigateur, ouvre le menu de l’application et va dans Préférences > Mots de passe
migration-safari-password-import-step2 = Sélectionne le bouton <img data-l10n-name="safari-icon-3dots"/> et choisis « Exporter tous les mots de passe »
migration-safari-password-import-step3 = Enregistre le fichier de mots de passe
migration-safari-password-import-step4 = Utilise « Sélectionner un fichier » ci-dessous pour choisir le fichier enregistré
migration-chrome-windows-password-import-header = Comment importer les mots de passe de l’autre navigateur
migration-chrome-windows-password-import-steps-header = Dans l’autre navigateur :
migration-chrome-windows-password-import-step1 = Ouvre le menu principal <img data-l10n-name="chrome-icon-3dots"/> et va dans Mots de passe et saisie automatique > Gestionnaire de mots de passe.
migration-chrome-windows-password-import-step2 = Sélectionne « Paramètres » dans le menu.
migration-chrome-windows-password-import-step3 = Choisis « Télécharger le fichier » et enregistre-le sur ton appareil.
migration-chrome-windows-password-import-step4 = Reviens ici et utilise « Sélectionner un fichier » pour terminer l’importation.
migration-manual-password-import-skip-button = Ignorer
migration-manual-password-import-cancel-button = Annuler
migration-manual-password-import-select-button = Sélectionner un fichier
migration-wizard-progress-success-bookmarks =
    { $quantity ->
        [one] { $quantity } marque-page
       *[other] { $quantity } marque-pages
    }
migration-wizard-progress-success-favorites =
    { $quantity ->
        [one] { $quantity } favori
       *[other] { $quantity } favoris
    }
migration-wizard-progress-success-extensions =
    { $quantity ->
        [one] { $quantity } extension
       *[other] { $quantity } extensions
    }
migration-wizard-progress-partial-success-extensions = { $matched } extensions sur { $quantity }
migration-wizard-progress-extensions-support-link = Comment { -brand-product-name } trouve les extensions correspondantes
migration-wizard-progress-no-matched-extensions = Aucune extension correspondante
migration-wizard-progress-extensions-addons-link = Parcourir les extensions pour { -brand-short-name }
migration-wizard-progress-success-passwords =
    { $quantity ->
        [one] { $quantity } mot de passe
       *[other] { $quantity } mots de passe
    }
migration-wizard-progress-success-history =
    { $maxAgeInDays ->
        [one] Depuis le dernier jour
       *[other] Depuis les { $maxAgeInDays } derniers jours
    }
migration-wizard-progress-success-formdata = Historique des formulaires
migration-wizard-progress-success-payment-methods =
    { $quantity ->
        [one] { $quantity } moyen de paiement
       *[other] { $quantity } moyens de paiement
    }
migration-wizard-safari-permissions-sub-header = Pour importer les marque-pages et l’historique :
migration-wizard-safari-instructions-continue = Sélectionne « Continuer »
migration-wizard-safari-instructions-folder = Sélectionne le dossier de l’autre navigateur dans la liste et choisis « Ouvrir »

### en-US

# Shown in the new migration wizard's dropdown selector for choosing the browser
# to import from. This variant is shown when the selected browser doesn't support
# user profiles, and so we only show the browser name.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
migration-wizard-selection-option-without-profile = { $sourceBrowser }

# Shown in the new migration wizard's dropdown selector for choosing the browser
# and user profile to import from. This variant is shown when the selected browser
# supports user profiles.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
#  $profileName (String): the name of the user profile to import from.
migration-wizard-selection-option-with-profile = { $sourceBrowser } — { $profileName }

# Each migrator is expected to include a display name string, and that display
# name string should have a key with "migration-wizard-migrator-display-name-"
# as a prefix followed by the unique identification key for the migrator.

migration-wizard-migrator-display-name-brave = Brave
migration-wizard-migrator-display-name-canary = Chrome Canary
migration-wizard-migrator-display-name-chrome = Chrome
migration-wizard-migrator-display-name-chrome-beta = Chrome Beta
migration-wizard-migrator-display-name-chrome-dev = Chrome Dev
migration-wizard-migrator-display-name-chromium = Chromium
migration-wizard-migrator-display-name-chromium-360se = 360 Secure Browser
migration-wizard-migrator-display-name-chromium-edge = Microsoft Edge
migration-wizard-migrator-display-name-chromium-edge-beta = Microsoft Edge Beta
migration-wizard-migrator-display-name-edge-legacy = Microsoft Edge Legacy
migration-wizard-migrator-display-name-firefox = Firefox

migration-wizard-migrator-display-name-ie = Microsoft Internet Explorer
migration-wizard-migrator-display-name-opera = Opera
migration-wizard-migrator-display-name-opera-gx = Opera GX
migration-wizard-migrator-display-name-safari = Safari
migration-wizard-migrator-display-name-vivaldi = Vivaldi

migration-source-name-ie = Internet Explorer
migration-source-name-edge = Microsoft Edge
migration-source-name-chrome = Google Chrome

## These strings are shown if the selected browser data directory is unreadable.
## In practice, this tends to only occur on Linux when Firefox
## is installed as a Snap.

## These strings will be displayed based on how many resources are selected to import

##

migration-extensions-option-label = Extensions

migration-cookies-option-label = Cookies

## These strings will be used to create a dynamic list of items that can be
## imported. The list will be created using Intl.ListFormat(), so it will
## follow each locale's rules, and the first item will be capitalized by code.
## When applicable, the resources should be in their plural form.
## For example, a possible list could be "Bookmarks, passwords and autofill data".

migration-list-extensions-label = extensions

##

## These instructions only appear and are applicable on versions of macOS before
## Sequoia (macOS 15). They can be removed once importing on pre-Sequoia macOS
## is no longer supported.

##

## The import process identifies extensions installed in other supported
## browsers and installs the corresponding (matching) extensions compatible
## with Firefox, if available.

##

migration-wizard-migrator-display-name-chromium-edge-dev = Microsoft Edge Dev
migration-wizard-migrator-display-name-chromium-edge-canary = Microsoft Edge Canary
migration-wizard-migrator-display-name-helium = Helium
migration-wizard-migrator-display-name-yandex = Yandex Browser
migration-wizard-migrator-display-name-thorium = Thorium
migration-wizard-migrator-display-name-supermium = Supermium
migration-wizard-migrator-display-name-comet = Comet
migration-wizard-migrator-display-name-arc = Arc
migration-wizard-migrator-display-name-dia = Dia
migration-wizard-migrator-display-name-phi = Phi
migration-wizard-migrator-display-name-opera-air = Opera Air
migration-wizard-migrator-display-name-brave-beta = Brave Beta
migration-wizard-migrator-display-name-brave-nightly = Brave Nightly
migration-wizard-migrator-display-name-whale = Naver Whale
migration-wizard-migrator-display-name-coccoc = Cốc Cốc
migration-wizard-migrator-display-name-avg-secure = AVG Secure Browser
migration-wizard-migrator-display-name-ccleaner = CCleaner Browser
migration-wizard-migrator-display-name-slimjet = Slimjet
migration-wizard-migrator-display-name-iridium = Iridium
migration-wizard-migrator-display-name-avast-secure = Avast Secure Browser
migration-wizard-migrator-display-name-cent = Cent Browser
migration-wizard-migrator-display-name-mozilla-firefox = Firefox
migration-wizard-migrator-display-name-zen = Zen Browser
migration-wizard-migrator-display-name-librewolf = LibreWolf
migration-wizard-migrator-display-name-waterfox = Waterfox
migration-wizard-migrator-display-name-floorp = Floorp
