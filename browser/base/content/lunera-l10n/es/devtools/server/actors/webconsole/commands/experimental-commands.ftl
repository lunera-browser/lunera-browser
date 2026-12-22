# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webconsole-commands-usage-trace3 =
    :trace
    
    Activa o desactiva el rastreador de JavaScript.
    
    El rastreador mostrará todas las funciones a las que llame su página.
    
      Admite los siguientes argumentos:
        --logMethod puede ser ‘console’ para registrar en la consola web (predeterminado) o ‘stdout’ para registrar en la salida estándar.
    
        --return Indicador opcional para registrar también cuándo retornan las funciones.
    
        --values Indicador opcional para registrar los argumentos de las llamadas y los valores devueltos (cuando el registro de retornos está activado).
    
        --on-next-interaction Indicador opcional; si se define, el rastreador solo se iniciará en el siguiente evento mousedown o keydown.
    
        --dom-mutations Indicador opcional; si se define, el rastreador registrará todas las mutaciones del DOM.
                        Si se le pasa un valor, puede limitarlo a un tipo de mutación concreto con una lista separada por comas:
                         - ‘add’ solo seguirá los nodos DOM añadidos,
                         - ‘attributes’ solo seguirá los nodos DOM cuyos atributos cambien,
                         - ‘remove’ solo seguirá los nodos DOM eliminados.
    
        --max-depth Indicador opcional; limita el registro del rastreo a la profundidad indicada como argumento.
    
        --max-records Indicador opcional; detiene automáticamente el rastreador tras registrar el número indicado de marcos de nivel superior.
    
        --prefix Cadena opcional que se antepondrá a todos los registros del rastreo.
    
        --help o --usage para mostrar este mensaje.

### en-US

# These strings aren't translated and are meant to be used for experimental commands
# which may frequently update their documentations
