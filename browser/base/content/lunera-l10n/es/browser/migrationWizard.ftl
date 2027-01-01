# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

migration-wizard-selection-header = Importar datos del navegador
migration-wizard-selection-list = Selecciona los datos que quieres importar.
migration-wizard-migrator-display-name-file-password-csv = Contraseñas desde archivo CSV
migration-wizard-migrator-display-name-file-bookmarks = Marcadores desde archivo HTML
migration-imported-safari-reading-list = Lista de lectura (de Safari)
migration-imported-edge-reading-list = Lista de lectura (de Edge)
migration-no-permissions-message = { -brand-short-name } no tiene acceso a los perfiles de otros navegadores instalados en este dispositivo.
migration-no-permissions-instructions = Para seguir importando datos de otro navegador, concede a { -brand-short-name } acceso a su carpeta de perfil.
migration-no-permissions-instructions-step1 = Selecciona “Continuar”
migration-no-permissions-instructions-step2 = En el selector de archivos, ve a <code>{ $permissionsPath }</code> y elige “Seleccionar”
migration-all-available-data-label = Importar todos los datos disponibles
migration-no-selected-data-label = No hay datos seleccionados para importar
migration-selected-data-label = Importar los datos seleccionados
migration-select-all-option-label = Seleccionar todo
migration-bookmarks-option-label = Marcadores
migration-favorites-option-label = Favoritos
migration-passwords-option-label = Contraseñas guardadas
migration-history-option-label = Historial de navegación
migration-extensions-option-label = Extensiones
migration-form-autofill-option-label = Datos de autocompletado de formularios
migration-payment-methods-option-label = Métodos de pago
migration-session-option-label = Ventanas y pestañas
migration-otherdata-option-label = Otros datos
migration-passwords-from-file-progress-header = Importar archivo de contraseñas
migration-passwords-from-file-success-header = Contraseñas importadas correctamente
migration-passwords-from-file = Buscando contraseñas en el archivo
migration-passwords-new = Contraseñas nuevas
migration-passwords-updated = Contraseñas existentes
migration-passwords-from-file-no-valid-data = El archivo no incluye datos de contraseñas válidos. Elige otro archivo.
migration-passwords-from-file-picker-title = Importar archivo de contraseñas
migration-passwords-from-file-csv-filter-title =
    { PLATFORM() ->
        [macos] Documento CSV
       *[other] Archivo CSV
    }
migration-passwords-from-file-tsv-filter-title =
    { PLATFORM() ->
        [macos] Documento TSV
       *[other] Archivo TSV
    }
migration-wizard-progress-success-new-passwords =
    { $newEntries ->
        [one] { $newEntries } añadida
       *[other] { $newEntries } añadidas
    }
migration-wizard-progress-success-updated-passwords =
    { $updatedEntries ->
        [one] { $updatedEntries } actualizada
       *[other] { $updatedEntries } actualizadas
    }
migration-bookmarks-from-file-picker-title = Importar archivo de marcadores
migration-bookmarks-from-file-progress-header = Importando marcadores
migration-bookmarks-from-file = Marcadores
migration-bookmarks-from-file-success-header = Marcadores importados correctamente
migration-bookmarks-from-file-no-valid-data = El archivo no incluye ningún marcador. Elige otro archivo.
migration-bookmarks-from-file-html-filter-title =
    { PLATFORM() ->
        [macos] Documento HTML
       *[other] Archivo HTML
    }
migration-bookmarks-from-file-json-filter-title = Archivo JSON
migration-wizard-progress-success-new-bookmarks =
    { $newEntries ->
        [one] { $newEntries } marcador
       *[other] { $newEntries } marcadores
    }
migration-import-button-label = Importar
migration-choose-to-import-from-file-button-label = Importar desde archivo
migration-import-from-file-button-label = Seleccionar archivo
migration-cancel-button-label = Cancelar
migration-done-button-label = Hecho
migration-continue-button-label = Continuar
migration-wizard-import-browser-no-browsers = { -brand-short-name } no ha encontrado ningún programa con datos de marcadores, historial o contraseñas.
migration-wizard-import-browser-no-resources = Se ha producido un error. { -brand-short-name } no encuentra datos que importar de ese perfil de navegador.
migration-list-bookmark-label = marcadores
migration-list-favorites-label = favoritos
migration-list-password-label = contraseñas
migration-list-history-label = historial
migration-list-extensions-label = extensiones
migration-list-autofill-label = datos de autocompletado
migration-list-payment-methods-label = métodos de pago
migration-wizard-progress-header = Importando datos
migration-wizard-progress-done-header = Datos importados correctamente
migration-wizard-progress-done-with-warnings-header = Importación de datos completada
migration-wizard-progress-icon-in-progress =
    .aria-label = Importando…
migration-wizard-progress-icon-completed =
    .aria-label = Completado
migration-safari-password-import-header = Importar contraseñas de Safari
migration-safari-password-import-post-sequoia-step1 = Abre la <a data-l10n-name="macos-passwords-app">app Contraseñas</a> en tu Mac
migration-safari-password-import-post-sequoia-step2 = En la barra de menús de la parte superior de la pantalla, elige Archivo > Exportar todas las contraseñas a un archivo…
migration-safari-password-import-post-sequoia-step3 = Guarda el archivo
migration-safari-password-import-post-sequoia-step4 = Selecciona el archivo que has guardado
migration-safari-password-import-steps-header = Para importar las contraseñas de Safari:
migration-safari-password-import-step1 = En Safari, abre el menú “Safari” y ve a Preferencias > Contraseñas
migration-safari-password-import-step2 = Selecciona el botón <img data-l10n-name="safari-icon-3dots"/> y elige “Exportar todas las contraseñas”
migration-safari-password-import-step3 = Guarda el archivo de contraseñas
migration-safari-password-import-step4 = Usa “Seleccionar archivo” más abajo para elegir el archivo de contraseñas que has guardado
migration-chrome-windows-password-import-header = Cómo importar contraseñas de Chrome
migration-chrome-windows-password-import-steps-header = En Chrome:
migration-chrome-windows-password-import-step1 = Abre el menú principal <img data-l10n-name="chrome-icon-3dots"/> y ve a Contraseñas y autocompletar > Gestor de contraseñas de Google.
migration-chrome-windows-password-import-step2 = Selecciona “Ajustes” en el menú.
migration-chrome-windows-password-import-step3 = Elige “Descargar archivo” y guárdalo en tu dispositivo.
migration-chrome-windows-password-import-step4 = Vuelve aquí y usa “Seleccionar archivo” para terminar la importación.
migration-manual-password-import-skip-button = Omitir
migration-manual-password-import-cancel-button = Cancelar
migration-manual-password-import-select-button = Seleccionar archivo
migration-wizard-progress-success-bookmarks =
    { $quantity ->
        [one] { $quantity } marcador
       *[other] { $quantity } marcadores
    }
migration-wizard-progress-success-favorites =
    { $quantity ->
        [one] { $quantity } favorito
       *[other] { $quantity } favoritos
    }
migration-wizard-progress-success-extensions =
    { $quantity ->
        [one] { $quantity } extensión
       *[other] { $quantity } extensiones
    }
migration-wizard-progress-partial-success-extensions = { $matched } de { $quantity } extensiones
migration-wizard-progress-extensions-support-link = Cómo busca { -brand-product-name } extensiones equivalentes
migration-wizard-progress-no-matched-extensions = No hay extensiones equivalentes
migration-wizard-progress-extensions-addons-link = Explorar extensiones para { -brand-short-name }
migration-wizard-progress-success-passwords =
    { $quantity ->
        [one] { $quantity } contraseña
       *[other] { $quantity } contraseñas
    }
migration-wizard-progress-success-history =
    { $maxAgeInDays ->
        [one] Del último día
       *[other] De los últimos { $maxAgeInDays } días
    }
migration-wizard-progress-success-formdata = Historial de formularios
migration-wizard-progress-success-payment-methods =
    { $quantity ->
        [one] { $quantity } método de pago
       *[other] { $quantity } métodos de pago
    }
migration-wizard-safari-permissions-sub-header = Para importar los marcadores y el historial de navegación de Safari:
migration-wizard-safari-instructions-continue = Selecciona “Continuar”
migration-wizard-safari-instructions-folder = Selecciona la carpeta Safari en la lista y elige “Abrir”

### en-US

# Shown in the new migration wizard's dropdown selector for choosing the browser
# to import from. This variant is shown when the selected browser doesn't support
# user profiles, and so we only show the browser name.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
migration-wizard-selection-option-without-profile = { $sourceBrowser }

# Shown in the new migration wizard's dropdown selector for choosing the browser
# and user profile to import from. This variant is shown when the selected browser
# supports user profiles.
#
# Variables:
#  $sourceBrowser (String): the name of the browser to import from.
#  $profileName (String): the name of the user profile to import from.
migration-wizard-selection-option-with-profile = { $sourceBrowser } — { $profileName }

# Each migrator is expected to include a display name string, and that display
# name string should have a key with "migration-wizard-migrator-display-name-"
# as a prefix followed by the unique identification key for the migrator.

migration-wizard-migrator-display-name-brave = Brave
migration-wizard-migrator-display-name-canary = Chrome Canary
migration-wizard-migrator-display-name-chrome = Chrome
migration-wizard-migrator-display-name-chrome-beta = Chrome Beta
migration-wizard-migrator-display-name-chrome-dev = Chrome Dev
migration-wizard-migrator-display-name-chromium = Chromium
migration-wizard-migrator-display-name-chromium-360se = 360 Secure Browser
migration-wizard-migrator-display-name-chromium-edge = Microsoft Edge
migration-wizard-migrator-display-name-chromium-edge-beta = Microsoft Edge Beta
migration-wizard-migrator-display-name-edge-legacy = Microsoft Edge Legacy
migration-wizard-migrator-display-name-firefox = Firefox

migration-wizard-migrator-display-name-ie = Microsoft Internet Explorer
migration-wizard-migrator-display-name-opera = Opera
migration-wizard-migrator-display-name-opera-gx = Opera GX
migration-wizard-migrator-display-name-safari = Safari
migration-wizard-migrator-display-name-vivaldi = Vivaldi

migration-source-name-ie = Internet Explorer
migration-source-name-edge = Microsoft Edge
migration-source-name-chrome = Google Chrome

## These strings are shown if the selected browser data directory is unreadable.
## In practice, this tends to only occur on Linux when Firefox
## is installed as a Snap.

## These strings will be displayed based on how many resources are selected to import

##

migration-cookies-option-label = Cookies

## These strings will be used to create a dynamic list of items that can be
## imported. The list will be created using Intl.ListFormat(), so it will
## follow each locale's rules, and the first item will be capitalized by code.
## When applicable, the resources should be in their plural form.
## For example, a possible list could be "Bookmarks, passwords and autofill data".

##

## These instructions only appear and are applicable on versions of macOS before
## Sequoia (macOS 15). They can be removed once importing on pre-Sequoia macOS
## is no longer supported.

##

## The import process identifies extensions installed in other supported
## browsers and installs the corresponding (matching) extensions compatible
## with Firefox, if available.

##

migration-wizard-migrator-display-name-chromium-edge-dev = Microsoft Edge Dev
migration-wizard-migrator-display-name-chromium-edge-canary = Microsoft Edge Canary
migration-wizard-migrator-display-name-helium = Helium
migration-wizard-migrator-display-name-yandex = Yandex Browser
migration-wizard-migrator-display-name-thorium = Thorium
migration-wizard-migrator-display-name-supermium = Supermium
migration-wizard-migrator-display-name-comet = Comet
migration-wizard-migrator-display-name-arc = Arc
migration-wizard-migrator-display-name-dia = Dia
migration-wizard-migrator-display-name-phi = Phi
migration-wizard-migrator-display-name-opera-air = Opera Air
migration-wizard-migrator-display-name-brave-beta = Brave Beta
migration-wizard-migrator-display-name-brave-nightly = Brave Nightly
migration-wizard-migrator-display-name-whale = Naver Whale
migration-wizard-migrator-display-name-coccoc = Cốc Cốc
migration-wizard-migrator-display-name-avg-secure = AVG Secure Browser
migration-wizard-migrator-display-name-ccleaner = CCleaner Browser
migration-wizard-migrator-display-name-slimjet = Slimjet
migration-wizard-migrator-display-name-iridium = Iridium
migration-wizard-migrator-display-name-avast-secure = Avast Secure Browser
migration-wizard-migrator-display-name-cent = Cent Browser
migration-wizard-migrator-display-name-mozilla-firefox = Firefox
migration-wizard-migrator-display-name-zen = Zen Browser
migration-wizard-migrator-display-name-librewolf = LibreWolf
migration-wizard-migrator-display-name-waterfox = Waterfox
migration-wizard-migrator-display-name-floorp = Floorp
