# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webconsole-commands-usage-trace3 =
    :trace
    
    Przełącza śledzenie JavaScriptu.
    
    Śledzenie wyświetla wszystkie funkcje wywoływane przez stronę.
    
      Obsługiwane argumenty:
        --logMethod ‘console’ zapisuje do konsoli internetowej (domyślnie), a ‘stdout’ na standardowe wyjście.
    
        --return Opcjonalna flaga, aby zapisywać także powroty z funkcji.
    
        --values Opcjonalna flaga, aby zapisywać argumenty wywołań funkcji oraz zwracane wartości (gdy włączone są ramki powrotu).
    
        --on-next-interaction Opcjonalna flaga; po ustawieniu śledzenie rozpocznie się dopiero przy następnym zdarzeniu mousedown lub keydown.
    
        --dom-mutations Opcjonalna flaga; po ustawieniu śledzenie zapisuje wszystkie mutacje DOM.
                        Po podaniu wartości można ograniczyć się do wybranych typów mutacji, rozdzielonych przecinkami:
                         - ‘add’ śledzi tylko dodawane węzły DOM,
                         - ‘attributes’ śledzi tylko węzły DOM, których atrybuty się zmieniły,
                         - ‘remove’ śledzi tylko usuwane węzły DOM.
    
        --max-depth Opcjonalna flaga; ogranicza zapisywane śledzenie do głębokości podanej w argumencie.
    
        --max-records Opcjonalna flaga; automatycznie zatrzymuje śledzenie po zapisaniu podanej liczby ramek najwyższego poziomu.
    
        --prefix Opcjonalny ciąg dopisywany na początku wszystkich wpisów śledzenia.
    
        --help lub --usage wyświetla ten komunikat.

### en-US

# These strings aren't translated and are meant to be used for experimental commands
# which may frequently update their documentations
