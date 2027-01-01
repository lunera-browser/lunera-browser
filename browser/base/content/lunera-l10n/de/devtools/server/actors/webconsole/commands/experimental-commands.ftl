# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webconsole-commands-usage-trace3 =
    :trace
    
    Schaltet die JavaScript-Ablaufverfolgung um.
    
    Die Ablaufverfolgung zeigt alle Funktionen an, die von deiner Seite aufgerufen werden.
    
      Folgende Argumente werden unterstützt:
        --logMethod ‚console‘ für die Protokollierung in der Web-Konsole (Standard) oder ‚stdout‘ für die Protokollierung in der Standardausgabe.
    
        --return Optional: protokolliert auch, wenn Funktionen zurückkehren.
    
        --values Optional: protokolliert die Argumente von Funktionsaufrufen sowie die Rückgabewerte (wenn --return aktiviert ist).
    
        --on-next-interaction Optional: Die Ablaufverfolgung startet erst beim nächsten mousedown- oder keydown-Ereignis.
    
        --dom-mutations Optional: Die Ablaufverfolgung protokolliert alle DOM-Änderungen.
                        Mit einem Wert kannst du dies über eine kommagetrennte Liste auf bestimmte Änderungsarten beschränken:
                         - ‚add‘ verfolgt nur hinzugefügte DOM-Knoten,
                         - ‚attributes‘ verfolgt nur DOM-Knoten, deren Attribute geändert wurden,
                         - ‚remove‘ verfolgt nur entfernte DOM-Knoten.
    
        --max-depth Optional: beschränkt die Protokollierung auf die als Argument angegebene Tiefe.
    
        --max-records Optional: hält die Ablaufverfolgung automatisch an, nachdem die angegebene Anzahl von Frames der obersten Ebene protokolliert wurde.
    
        --prefix Optionale Zeichenfolge, die allen Protokolleinträgen der Ablaufverfolgung vorangestellt wird.
    
        --help oder --usage zeigt diese Nachricht an.

### en-US

# These strings aren't translated and are meant to be used for experimental commands
# which may frequently update their documentations
