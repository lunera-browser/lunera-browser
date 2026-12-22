# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

findbar-next =
    .tooltiptext = Trouver l’occurrence suivante de l’expression
findbar-previous =
    .tooltiptext = Trouver l’occurrence précédente de l’expression
findbar-find-button-close =
    .tooltiptext = Fermer la barre de recherche
findbar-highlight-all2 =
    .label = Tout surligner
    .accesskey =
        { PLATFORM() ->
            [macos] l
           *[other] T
        }
    .tooltiptext = Surligner toutes les occurrences de l’expression
findbar-case-sensitive =
    .label = Respecter la casse
    .accesskey = c
    .tooltiptext = Rechercher en respectant la casse
findbar-match-diacritics =
    .label = Respecter les accents
    .accesskey = a
    .tooltiptext = Distinguer les lettres accentuées de leurs lettres de base (par exemple, en cherchant « resume », « résumé » ne sera pas trouvé)
findbar-entire-word =
    .label = Mots entiers
    .accesskey = M
    .tooltiptext = Rechercher uniquement des mots entiers
findbar-not-found = Expression introuvable
findbar-wrapped-to-top = Fin de page atteinte, poursuite depuis le début
findbar-wrapped-to-bottom = Début de page atteint, poursuite depuis la fin
findbar-normal-find =
    .placeholder = Rechercher dans la page
findbar-fast-find =
    .placeholder = Recherche rapide
findbar-fast-find-links =
    .placeholder = Recherche rapide (liens uniquement)
findbar-case-sensitive-status =
    .value = (Respect de la casse)
findbar-match-diacritics-status =
    .value = (Respect des accents)
findbar-entire-word-status =
    .value = (Mots entiers uniquement)
findbar-found-matches =
    .value =
        { $total ->
            [one] Occurrence { $current } sur { $total }
           *[other] Occurrence { $current } sur { $total }
        }
findbar-found-matches-count-limit =
    .value =
        { $limit ->
            [one] Plus de { $limit } occurrence
           *[other] Plus de { $limit } occurrences
        }

### en-US

### This file contains the entities needed to use the Find Bar.
