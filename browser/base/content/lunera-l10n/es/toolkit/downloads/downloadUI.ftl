# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = ¿Cancelar todas las descargas?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Si sales ahora, se cancelará 1 descarga. ¿Seguro que quieres salir?
       *[other] Si sales ahora, se cancelarán { $downloadsCount } descargas. ¿Seguro que quieres salir?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Si sales ahora, se cancelará 1 descarga. ¿Seguro que quieres salir?
       *[other] Si sales ahora, se cancelarán { $downloadsCount } descargas. ¿Seguro que quieres salir?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] No salir
       *[other] No salir
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Si te desconectas ahora, se cancelará 1 descarga. ¿Seguro que quieres desconectarte?
       *[other] Si te desconectas ahora, se cancelarán { $downloadsCount } descargas. ¿Seguro que quieres desconectarte?
    }
download-ui-dont-go-offline-button = Seguir conectado
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Si cierras ahora todas las ventanas privadas, se cancelará 1 descarga. ¿Seguro que quieres salir de la navegación privada?
       *[other] Si cierras ahora todas las ventanas privadas, se cancelarán { $downloadsCount } descargas. ¿Seguro que quieres salir de la navegación privada?
    }
download-ui-dont-leave-private-browsing-button = Seguir en la navegación privada
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] Cancelar 1 descarga
       *[other] Cancelar { $downloadsCount } descargas
    }
download-ui-file-executable-security-warning-title = ¿Abrir archivo ejecutable?
download-ui-file-executable-security-warning = «{ $executable }» es un archivo ejecutable. Los archivos ejecutables pueden contener virus u otro código malicioso que podría dañar tu equipo. Ten cuidado al abrir este archivo. ¿Seguro que quieres ejecutar «{ $executable }»?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
