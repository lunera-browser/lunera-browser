# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = Annuler tous les téléchargements ?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Si vous quittez maintenant, 1 téléchargement sera annulé. Voulez-vous vraiment quitter ?
       *[other] Si vous quittez maintenant, { $downloadsCount } téléchargements seront annulés. Voulez-vous vraiment quitter ?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Si vous quittez maintenant, 1 téléchargement sera annulé. Voulez-vous vraiment quitter ?
       *[other] Si vous quittez maintenant, { $downloadsCount } téléchargements seront annulés. Voulez-vous vraiment quitter ?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] Ne pas quitter
       *[other] Ne pas quitter
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Si vous passez hors connexion maintenant, 1 téléchargement sera annulé. Voulez-vous vraiment passer hors connexion ?
       *[other] Si vous passez hors connexion maintenant, { $downloadsCount } téléchargements seront annulés. Voulez-vous vraiment passer hors connexion ?
    }
download-ui-dont-go-offline-button = Rester en ligne
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Si vous fermez toutes les fenêtres privées maintenant, 1 téléchargement sera annulé. Voulez-vous vraiment quitter la navigation privée ?
       *[other] Si vous fermez toutes les fenêtres privées maintenant, { $downloadsCount } téléchargements seront annulés. Voulez-vous vraiment quitter la navigation privée ?
    }
download-ui-dont-leave-private-browsing-button = Rester en navigation privée
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] Annuler 1 téléchargement
       *[other] Annuler { $downloadsCount } téléchargements
    }
download-ui-file-executable-security-warning-title = Ouvrir le fichier exécutable ?
download-ui-file-executable-security-warning = « { $executable } » est un fichier exécutable. Les fichiers exécutables peuvent contenir des virus ou d’autres codes malveillants susceptibles d’endommager votre ordinateur. Soyez prudent en ouvrant ce fichier. Voulez-vous vraiment lancer « { $executable } » ?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
