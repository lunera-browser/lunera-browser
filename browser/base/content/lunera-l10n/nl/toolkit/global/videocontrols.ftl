# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

videocontrols-buffer-bar-label = Laden:
videocontrols-volume-control =
    .aria-label = Volume
videocontrols-closed-caption-button =
    .aria-label = Ondertiteling
videocontrols-play-button =
    .aria-label = Afspelen
videocontrols-pause-button =
    .aria-label = Pauzeren
videocontrols-mute-button =
    .aria-label = Dempen
videocontrols-unmute-button =
    .aria-label = Dempen opheffen
videocontrols-enterfullscreen-button =
    .aria-label = Volledig scherm
videocontrols-exitfullscreen-button =
    .aria-label = Volledig scherm sluiten
videocontrols-casting-button-label =
    .aria-label = Casten naar scherm
videocontrols-closed-caption-off =
    .offlabel = Uit
videocontrols-picture-in-picture-toggle-label2 = Deze video in een apart venster openen
videocontrols-picture-in-picture-explainer3 = Meer schermen zijn leuker. Speel deze video af terwijl je andere dingen doet.
videocontrols-error-aborted = Laden van video gestopt.
videocontrols-error-network = Afspelen van video afgebroken door een netwerkfout.
videocontrols-error-decode = De video kan niet worden afgespeeld omdat het bestand beschadigd is.
videocontrols-error-src-not-supported = Videoformaat of MIME-type wordt niet ondersteund.
videocontrols-error-no-source = Geen video met ondersteund formaat en MIME-type gevonden.
videocontrols-error-generic = Afspelen van video afgebroken door een onbekende fout.
videocontrols-status-picture-in-picture = Deze video wordt afgespeeld in de Picture-in-Picture-modus.
videocontrols-scrubber-position-and-duration =
    .aria-label = Positie
    .aria-valuetext = { $position } / { $duration }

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
