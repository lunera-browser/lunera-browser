# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

videocontrols-buffer-bar-label = Chargement :
videocontrols-volume-control =
    .aria-label = Volume sonore
videocontrols-closed-caption-button =
    .aria-label = Sous-titres
videocontrols-play-button =
    .aria-label = Lecture
videocontrols-pause-button =
    .aria-label = Mettre en pause
videocontrols-mute-button =
    .aria-label = Couper le son
videocontrols-unmute-button =
    .aria-label = Réactiver le son
videocontrols-enterfullscreen-button =
    .aria-label = Plein écran
videocontrols-exitfullscreen-button =
    .aria-label = Quitter le plein écran
videocontrols-casting-button-label =
    .aria-label = Diffuser sur un écran
videocontrols-closed-caption-off =
    .offlabel = Désactivés
videocontrols-picture-in-picture-toggle-label2 = Détacher cette vidéo
videocontrols-picture-in-picture-explainer3 = Plusieurs écrans, c’est plus agréable. Regardez cette vidéo tout en faisant autre chose.
videocontrols-error-aborted = Chargement de la vidéo interrompu.
videocontrols-error-network = Lecture de la vidéo interrompue en raison d’une erreur réseau.
videocontrols-error-decode = Impossible de lire la vidéo, car le fichier est corrompu.
videocontrols-error-src-not-supported = Format vidéo ou type MIME non pris en charge.
videocontrols-error-no-source = Aucune vidéo avec un format et un type MIME pris en charge n’a été trouvée.
videocontrols-error-generic = Lecture de la vidéo interrompue en raison d’une erreur inconnue.
videocontrols-status-picture-in-picture = Cette vidéo est lue en mode Picture-in-Picture.

### en-US

# This string is used as part of the Picture-in-Picture video toggle button when
# the mouse is hovering it.
videocontrols-picture-in-picture-label = Picture-in-Picture

# This message shows the current position and total video duration
#
# Variables:
#   $position (String): The current media position
#   $duration (String): The total video duration
#
# For example, when at the 5 minute mark in a 6 hour long video,
# $position would be "5:00" and $duration would be "6:00:00", result
# string would be "5:00 / 6:00:00". Note that $duration is not always
# available. For example, when at the 5 minute mark in an unknown
# duration video, $position would be "5:00" and the string which is
# surrounded by <span> would be deleted, result string would be "5:00".
videocontrols-position-and-duration-labels = { $position }<span data-l10n-name="position-duration-format"> / { $duration }</span>

# This is a plain text version of the videocontrols-position-and-duration-labels
# string, used by screenreaders.
#
# Variables:
#   $position (String): The current media position
#   $duration (String): The total video duration
videocontrols-scrubber-position-and-duration =
    .aria-label = Position
    .aria-valuetext = { $position } / { $duration }
