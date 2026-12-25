# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

videocontrols-buffer-bar-label = Wird geladen:
videocontrols-volume-control =
    .aria-label = Lautstärke
videocontrols-closed-caption-button =
    .aria-label = Untertitel
videocontrols-play-button =
    .aria-label = Wiedergabe
videocontrols-pause-button =
    .aria-label = Pause
videocontrols-mute-button =
    .aria-label = Ton aus
videocontrols-unmute-button =
    .aria-label = Ton an
videocontrols-enterfullscreen-button =
    .aria-label = Vollbild
videocontrols-exitfullscreen-button =
    .aria-label = Vollbild beenden
videocontrols-casting-button-label =
    .aria-label = Auf Bildschirm übertragen
videocontrols-closed-caption-off =
    .offlabel = Aus
videocontrols-picture-in-picture-label = Bild-im-Bild
videocontrols-picture-in-picture-toggle-label2 = Dieses Video herauslösen
videocontrols-picture-in-picture-explainer3 = Lassen Sie dieses Video weiterlaufen, während Sie etwas anderes tun.
videocontrols-error-aborted = Laden des Videos wurde angehalten.
videocontrols-error-network = Videowiedergabe wurde wegen eines Netzwerkfehlers abgebrochen.
videocontrols-error-decode = Video kann nicht abgespielt werden, da die Datei beschädigt ist.
videocontrols-error-src-not-supported = Videoformat oder MIME-Typ wird nicht unterstützt.
videocontrols-error-no-source = Kein Video mit unterstütztem Format und MIME-Typ gefunden.
videocontrols-error-generic = Videowiedergabe wurde wegen eines unbekannten Fehlers abgebrochen.
videocontrols-status-picture-in-picture = Dieses Video wird im Bild-im-Bild-Modus wiedergegeben.

### en-US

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
