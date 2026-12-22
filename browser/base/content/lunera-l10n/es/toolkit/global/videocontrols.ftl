# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

videocontrols-buffer-bar-label = Cargando:
videocontrols-volume-control =
    .aria-label = Volumen
videocontrols-closed-caption-button =
    .aria-label = Subtítulos
videocontrols-play-button =
    .aria-label = Reproducir
videocontrols-pause-button =
    .aria-label = Pausar
videocontrols-mute-button =
    .aria-label = Silenciar
videocontrols-unmute-button =
    .aria-label = Activar sonido
videocontrols-enterfullscreen-button =
    .aria-label = Pantalla completa
videocontrols-exitfullscreen-button =
    .aria-label = Salir de pantalla completa
videocontrols-casting-button-label =
    .aria-label = Enviar a pantalla
videocontrols-closed-caption-off =
    .offlabel = No
videocontrols-picture-in-picture-toggle-label2 = Sacar este vídeo en una ventana
videocontrols-picture-in-picture-explainer3 = Más pantallas, más diversión. Reproduzca este vídeo mientras hace otras cosas.
videocontrols-error-aborted = Se ha detenido la carga del vídeo.
videocontrols-error-network = Se ha interrumpido la reproducción del vídeo por un error de red.
videocontrols-error-decode = No se puede reproducir el vídeo porque el archivo está dañado.
videocontrols-error-src-not-supported = El formato de vídeo o el tipo MIME no son compatibles.
videocontrols-error-no-source = No se ha encontrado ningún vídeo con un formato y un tipo MIME compatibles.
videocontrols-error-generic = Se ha interrumpido la reproducción del vídeo por un error desconocido.
videocontrols-status-picture-in-picture = Este vídeo se está reproduciendo en modo Picture-in-Picture.
videocontrols-scrubber-position-and-duration =
    .aria-label = Posición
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
