# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

profiles-title = Acerca de los perfiles
profiles-subtitle = Esta página te ayuda a gestionar tus perfiles. Cada perfil es un mundo aparte con su propio historial, marcadores, ajustes y complementos.
profiles-create = Crear un perfil nuevo
profiles-restart-title = Reiniciar
profiles-restart-in-safe-mode = Reiniciar con los complementos desactivados…
profiles-restart-normal = Reiniciar normalmente…
profiles-conflict = Otra copia de { -brand-product-name } ha modificado los perfiles. Debes reiniciar { -brand-short-name } antes de hacer más cambios.
profiles-flush-fail-title = Cambios no guardados
profiles-flush-failed = Un error inesperado ha impedido guardar los cambios.
profiles-flush-restart-button = Reiniciar { -brand-short-name }
profiles-name = Perfil: { $name }
profiles-is-default = Perfil predeterminado
profiles-rootdir = Directorio raíz
profiles-localdir = Directorio local
profiles-current-profile = Este es el perfil en uso y no se puede eliminar.
profiles-in-use-profile = Este perfil está en uso en otra aplicación y no se puede eliminar.
profiles-cannot-delete-profile = No se puede eliminar un perfil vinculado a otros perfiles.
profiles-rename = Cambiar nombre
profiles-remove = Eliminar
profiles-set-as-default = Establecer como perfil predeterminado
profiles-launch-profile = Abrir perfil en un navegador nuevo
profiles-cannot-set-as-default-title = No se puede establecer como predeterminado
profiles-cannot-set-as-default-message = No se puede cambiar el perfil predeterminado de { -brand-short-name }.
profiles-yes = sí
profiles-no = no
profiles-rename-profile-title = Cambiar nombre del perfil
profiles-rename-profile = Cambiar nombre del perfil { $name }
profiles-invalid-profile-name-title = Nombre de perfil no válido
profiles-invalid-profile-name = El nombre de perfil «{ $name }» no está permitido.
profiles-delete-profile-title = Eliminar perfil
profiles-delete-profile-confirm =
    Al eliminar un perfil se quitará de la lista de perfiles disponibles y no se podrá deshacer.
    También puedes eliminar los archivos de datos del perfil, incluidos sus ajustes, certificados y otros datos de usuario. Esta opción eliminará la carpeta «{ $dir }» y no se puede deshacer.
    ¿Quieres eliminar los archivos de datos del perfil?
profiles-delete-files = Eliminar archivos
profiles-dont-delete-files = No eliminar archivos
profiles-delete-profile-failed-message = Se ha producido un error al intentar eliminar este perfil.
profiles-opendir =
    { PLATFORM() ->
        [macos] Mostrar en Finder
        [windows] Abrir carpeta
       *[other] Abrir directorio
    }

### en-US

profiles-flush-conflict = { profiles-conflict }

profiles-delete-profile-failed-title = Error
