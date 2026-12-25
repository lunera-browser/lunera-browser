# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

download-ui-confirm-title = ¿Cancelar todas las descargas?
download-ui-confirm-quit-cancel-downloads =
    { $downloadsCount ->
        [1] Si sale ahora, se cancelará 1 descarga. ¿Seguro que quiere salir?
       *[other] Si sale ahora, se cancelarán { $downloadsCount } descargas. ¿Seguro que quiere salir?
    }
download-ui-confirm-quit-cancel-downloads-mac =
    { $downloadsCount ->
        [1] Si sale ahora, se cancelará 1 descarga. ¿Seguro que quiere salir?
       *[other] Si sale ahora, se cancelarán { $downloadsCount } descargas. ¿Seguro que quiere salir?
    }
download-ui-dont-quit-button =
    { PLATFORM() ->
        [mac] No salir
       *[other] No salir
    }
download-ui-confirm-offline-cancel-downloads =
    { $downloadsCount ->
        [1] Si se desconecta ahora, se cancelará 1 descarga. ¿Seguro que quiere desconectarse?
       *[other] Si se desconecta ahora, se cancelarán { $downloadsCount } descargas. ¿Seguro que quiere desconectarse?
    }
download-ui-dont-go-offline-button = Seguir conectado
download-ui-confirm-leave-private-browsing-windows-cancel-downloads =
    { $downloadsCount ->
        [1] Si cierra ahora todas las ventanas de incógnito, se cancelará 1 descarga. ¿Seguro que quiere salir del modo incógnito?
       *[other] Si cierra ahora todas las ventanas de incógnito, se cancelarán { $downloadsCount } descargas. ¿Seguro que quiere salir del modo incógnito?
    }
download-ui-dont-leave-private-browsing-button = Seguir en modo incógnito
download-ui-cancel-downloads-ok =
    { $downloadsCount ->
        [1] Cancelar 1 descarga
       *[other] Cancelar { $downloadsCount } descargas
    }
download-ui-file-executable-security-warning-title = ¿Abrir archivo ejecutable?
download-ui-file-executable-security-warning = «{ $executable }» es un archivo ejecutable. Los archivos ejecutables pueden contener virus u otro código malicioso que podría dañar su equipo. Tenga cuidado al abrir este archivo. ¿Seguro que quiere ejecutar «{ $executable }»?

### en-US

## Variables:
##   $downloadsCount (Number): The current downloads count.

##
