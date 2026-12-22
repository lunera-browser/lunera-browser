# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webconsole-commands-usage-trace3 =
    :trace
    
    Zapne nebo vypne trasování JavaScriptu.
    
    Trasování zobrazí všechny funkce volané vaší stránkou.
    
      Podporuje tyto argumenty:
        --logMethod nastavte na ‘console’ pro výpis do webové konzole (výchozí), nebo na ‘stdout’ pro výpis na standardní výstup.
    
        --return Volitelný přepínač, který vypisuje i návraty z funkcí.
    
        --values Volitelný přepínač, který vypisuje argumenty volání funkcí i návratové hodnoty (jsou-li povoleny návratové rámce).
    
        --on-next-interaction Volitelný přepínač; je-li nastaven, trasování začne až při další události mousedown nebo keydown.
    
        --dom-mutations Volitelný přepínač; je-li nastaven, trasování vypisuje všechny mutace DOM.
                        Předáním hodnoty se lze omezit na určitý typ mutace pomocí seznamu odděleného čárkami:
                         - ‘add’ sleduje jen přidávání uzlů DOM,
                         - ‘attributes’ sleduje jen uzly DOM se změněnými atributy,
                         - ‘remove’ sleduje jen odebírání uzlů DOM.
    
        --max-depth Volitelný přepínač, který omezí výpis trasování na hloubku zadanou argumentem.
    
        --max-records Volitelný přepínač, který trasování automaticky zastaví po vypsání zadaného počtu rámců nejvyšší úrovně.
    
        --prefix Volitelný řetězec, který se vypíše před všemi záznamy trasování.
    
        --help nebo --usage zobrazí tuto zprávu.

### en-US

# These strings aren't translated and are meant to be used for experimental commands
# which may frequently update their documentations
