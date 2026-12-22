# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webconsole-commands-usage-trace3 =
    :trace
    
    Active ou désactive le traceur JavaScript.
    
    Le traceur affiche toutes les fonctions appelées par votre page.
    
      Il accepte les arguments suivants :
        --logMethod à définir sur « console » pour journaliser dans la console web (par défaut), ou « stdout » pour la sortie standard.
    
        --return Option facultative pour journaliser aussi les retours de fonction.
    
        --values Option facultative pour journaliser les arguments des appels de fonction et les valeurs renvoyées (quand les retours sont activés).
    
        --on-next-interaction Option facultative : si elle est définie, le traceur ne démarre qu’au prochain évènement mousedown ou keydown.
    
        --dom-mutations Option facultative : si elle est définie, le traceur journalise toutes les mutations du DOM.
                        En passant une valeur, vous pouvez vous limiter à certains types de mutation avec une liste séparée par des virgules :
                         - « add » ne suit que les nœuds DOM ajoutés,
                         - « attributes » ne suit que les nœuds DOM dont les attributs ont changé,
                         - « remove » ne suit que les nœuds DOM supprimés.
    
        --max-depth Option facultative, limite la trace à la profondeur passée en argument.
    
        --max-records Option facultative, arrête automatiquement le traceur après avoir journalisé le nombre indiqué de frames de premier niveau.
    
        --prefix Chaîne facultative affichée devant tous les messages de trace.
    
        --help ou --usage pour afficher ce message.

### en-US

# These strings aren't translated and are meant to be used for experimental commands
# which may frequently update their documentations
