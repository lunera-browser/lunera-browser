# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = Asistente para crear perfiles
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] Introducción
       *[other] Le damos la bienvenida al { create-profile-window2.title }
    }
profile-creation-explanation-1 = { -brand-short-name } almacena la información sobre sus ajustes y preferencias en su perfil personal.
profile-creation-explanation-2 = Si comparte esta copia de { -brand-short-name } con otros usuarios, puede usar perfiles para mantener separada la información de cada uno. Para ello, cada usuario debe crear su propio perfil.
profile-creation-explanation-3 = Si es la única persona que usa esta copia de { -brand-short-name }, debe tener al menos un perfil. Si quiere, puede crear varios perfiles para guardar distintos conjuntos de ajustes y preferencias. Por ejemplo, puede tener perfiles separados para el trabajo y el uso personal.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Para empezar a crear su perfil, haga clic en Continuar.
       *[other] Para empezar a crear su perfil, haga clic en Siguiente.
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Conclusión
       *[other] Finalización del { create-profile-window2.title }
    }
profile-creation-intro = Si crea varios perfiles, puede distinguirlos por sus nombres. Puede usar el nombre propuesto aquí u otro propio.
profile-prompt = Escriba el nombre del nuevo perfil:
    .accesskey = E
profile-default-name =
    .value = Usuario predeterminado
profile-directory-explanation = Sus ajustes de usuario, preferencias y demás datos personales se guardarán en:
create-profile-choose-folder =
    .label = Elegir carpeta…
    .accesskey = l
create-profile-use-default =
    .label = Usar carpeta predeterminada
    .accesskey = U

### en-US

## First wizard page

## Second wizard page
