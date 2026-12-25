# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

opensearch-error-duplicate-title = Error de instalación
opensearch-error-duplicate-desc = { -brand-short-name } no ha podido instalar el complemento de búsqueda desde “{ $location-url }” porque ya existe un buscador con el mismo nombre.
opensearch-error-format-title = Formato no válido
opensearch-error-format-desc = { -brand-short-name } no ha podido instalar el buscador desde: { $location-url }
opensearch-error-download-title = Error de descarga
opensearch-error-download-desc = { -brand-short-name } no ha podido descargar el complemento de búsqueda desde: { $location-url }
searchbar-submit =
    .tooltiptext = Enviar búsqueda
searchbar-input =
    .placeholder = Buscar
searchbar-icon =
    .tooltiptext = Buscar
removed-search-engine-message2 = <strong>Se ha cambiado su buscador predeterminado.</strong> { $oldEngine } ya no está disponible como buscador predeterminado en { -brand-short-name }. { $newEngine } es ahora su buscador predeterminado. Para elegir otro buscador predeterminado, vaya a los ajustes.
remove-search-engine-button = Aceptar
reset-search-settings-message = Debido a un problema técnico, su buscador predeterminado ha vuelto a ser { $newEngine }. Para cambiar el buscador predeterminado, vaya a los ajustes.
reset-search-settings-button = Aceptar
install-search-engine = ¿Añadir { $engineName } como buscador?
install-search-engine-add = Añadir
add-engine-window =
    .title = Añadir buscador
    .style = min-width: 32em;
edit-engine-window =
    .title = Editar buscador
    .style = min-width: 32em;
add-engine-button = Añadir buscador personalizado
add-engine-name = Nombre del buscador
add-engine-url2 = URL con %s en lugar del término de búsqueda
add-engine-keyword2 = Palabra clave (opcional)
add-engine-post-data = Datos POST con %s en lugar del término de búsqueda (dejar vacío para GET)
add-engine-suggest-url = URL de sugerencias con %s en lugar del término de búsqueda (opcional)
add-engine-name-placeholder =
    .placeholder = p. ej., Búsqueda de ejemplo
add-engine-url-placeholder =
    .placeholder = p. ej., https://www.example.com/search?q=%s
add-engine-keyword-placeholder =
    .placeholder = p. ej., @mdn
add-engine-keyword-exists = Esa palabra clave ya está en uso. Pruebe con otra.
add-engine-name-exists = Ese nombre ya está en uso. Elija otro.
add-engine-no-name = Añada un nombre.
add-engine-no-url = Escriba una URL.
add-engine-invalid-url = Esa URL no parece correcta. Revísela e inténtelo de nuevo.
add-engine-invalid-protocol = Esa URL no parece correcta. Use una URL que empiece por http o https.
add-engine-missing-terms-url = Pruebe a incluir %s en lugar del término de búsqueda.
add-engine-missing-terms-post-data = Pruebe a incluir %s en lugar del término de búsqueda.
add-engine-dialog2 =
    .buttonlabelaccept = Añadir buscador
    .buttonaccesskeyaccept = A
    .buttonlabelextra1 = Avanzado
edit-engine-dialog =
    .buttonlabelaccept = Guardar buscador
    .buttonaccesskeyaccept = G
    .buttonlabelextra1 = Avanzado

### en-US

## These strings are used for errors when installing OpenSearch engines, e.g.
## via "Add Search Engine" on the address bar or search bar.
## Variables
## $location-url (String) - the URL of the OpenSearch engine that was attempted to be installed.

##

## Infobar shown when search engine is removed and replaced.
## Variables
## $oldEngine (String) - the search engine to be removed.
## $newEngine (String) - the search engine to replace the removed search engine.

## Infobar shown when default search engine is reset due to an issue reading the settings file.
## Variables
## $newEngine (String) - the name of the new default search engine.

## Infobar shown when user is prompted to install search engine.
## Variables
## $engineName (String) - the name of the search engine to install.

install-search-engine-no = No

## These strings are used for the add engine dialog when adding a custom search engine
## in settings or when adding an HTML form as a search engine.

## The following strings are used as input labels.

## The following placeholders are shown in the inputs when adding a new engine.

## The following strings are used as error messages.

## The following strings are used as labels for the dialog's buttons.
