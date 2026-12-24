# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

create-profile-window2 =
    .title = Asistente para crear perfiles
    .style = min-width: 45em; min-height: 32em;
create-profile-first-page-header2 =
    { PLATFORM() ->
        [macos] Introducción
       *[other] Te damos la bienvenida al { create-profile-window2.title }
    }
profile-creation-explanation-1 = { -brand-short-name } almacena la información sobre tus ajustes y preferencias en tu perfil personal.
profile-creation-explanation-2 = Si compartes esta copia de { -brand-short-name } con otros usuarios, puedes usar perfiles para mantener separada la información de cada uno. Para ello, cada usuario debe crear su propio perfil.
profile-creation-explanation-3 = Si eres la única persona que usa esta copia de { -brand-short-name }, debes tener al menos un perfil. Si quieres, puedes crear varios perfiles para guardar distintos conjuntos de ajustes y preferencias. Por ejemplo, puedes tener perfiles separados para el trabajo y el uso personal.
profile-creation-explanation-4 =
    { PLATFORM() ->
        [macos] Para empezar a crear tu perfil, haz clic en Continuar.
       *[other] Para empezar a crear tu perfil, haz clic en Siguiente.
    }
create-profile-last-page-header2 =
    { PLATFORM() ->
        [macos] Conclusión
       *[other] Finalización del { create-profile-window2.title }
    }
profile-creation-intro = Si creas varios perfiles, puedes distinguirlos por sus nombres. Puedes usar el nombre propuesto aquí u otro propio.
profile-prompt = Escribe el nombre del nuevo perfil:
    .accesskey = E
profile-default-name =
    .value = Usuario predeterminado
profile-directory-explanation = Tus ajustes de usuario, preferencias y demás datos personales se guardarán en:
create-profile-choose-folder =
    .label = Elegir carpeta…
    .accesskey = l
create-profile-use-default =
    .label = Usar carpeta predeterminada
    .accesskey = U

### en-US

## First wizard page

## Second wizard page
