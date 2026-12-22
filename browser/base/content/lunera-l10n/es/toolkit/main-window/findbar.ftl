# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

findbar-next =
    .tooltiptext = Buscar la siguiente aparición de la frase
findbar-previous =
    .tooltiptext = Buscar la anterior aparición de la frase
findbar-find-button-close =
    .tooltiptext = Cerrar barra de búsqueda
findbar-highlight-all2 =
    .label = Resaltar todo
    .accesskey =
        { PLATFORM() ->
            [macos] l
           *[other] a
        }
    .tooltiptext = Resaltar todas las apariciones de la frase
findbar-case-sensitive =
    .label = Coincidir mayúsculas
    .accesskey = C
    .tooltiptext = Buscar distinguiendo mayúsculas y minúsculas
findbar-match-diacritics =
    .label = Coincidir diacríticos
    .accesskey = d
    .tooltiptext = Distinguir las letras acentuadas de sus letras base (por ejemplo, al buscar «resume», no se encontrará «résumé»)
findbar-entire-word =
    .label = Palabras completas
    .accesskey = P
    .tooltiptext = Buscar solo palabras completas
findbar-not-found = No se ha encontrado la frase
findbar-wrapped-to-top = Se ha llegado al final de la página, se continúa desde el principio
findbar-wrapped-to-bottom = Se ha llegado al principio de la página, se continúa desde el final
findbar-normal-find =
    .placeholder = Buscar en la página
findbar-fast-find =
    .placeholder = Búsqueda rápida
findbar-fast-find-links =
    .placeholder = Búsqueda rápida (solo enlaces)
findbar-case-sensitive-status =
    .value = (Distingue mayúsculas)
findbar-match-diacritics-status =
    .value = (Coincidiendo diacríticos)
findbar-entire-word-status =
    .value = (Solo palabras completas)
findbar-found-matches =
    .value =
        { $total ->
            [one] { $current } de { $total } coincidencia
           *[other] { $current } de { $total } coincidencias
        }
findbar-found-matches-count-limit =
    .value =
        { $limit ->
            [one] Más de { $limit } coincidencia
           *[other] Más de { $limit } coincidencias
        }

### en-US

### This file contains the entities needed to use the Find Bar.
