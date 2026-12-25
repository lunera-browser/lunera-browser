# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

profiles-title = Über Profile
profiles-subtitle = Diese Seite hilft Ihnen bei der Verwaltung Ihrer Profile. Jedes Profil ist eine eigene Welt mit eigenem Verlauf sowie eigenen Lesezeichen, Einstellungen und Add-ons.
profiles-create = Neues Profil erstellen
profiles-restart-title = Neu starten
profiles-restart-in-safe-mode = Mit deaktivierten Add-ons neu starten…
profiles-restart-normal = Normal neu starten…
profiles-conflict = Eine andere Kopie von { -brand-product-name } hat Änderungen an Profilen vorgenommen. Sie müssen { -brand-short-name } neu starten, bevor Sie weitere Änderungen vornehmen.
profiles-flush-fail-title = Änderungen nicht gespeichert
profiles-flush-failed = Ein unerwarteter Fehler hat das Speichern Ihrer Änderungen verhindert.
profiles-flush-restart-button = { -brand-short-name } neu starten
profiles-name = Profil: { $name }
profiles-is-default = Standardprofil
profiles-rootdir = Wurzelverzeichnis
profiles-localdir = Lokales Verzeichnis
profiles-current-profile = Dieses Profil wird derzeit verwendet und kann nicht gelöscht werden.
profiles-in-use-profile = Dieses Profil wird von einer anderen Anwendung verwendet und kann nicht gelöscht werden.
profiles-cannot-delete-profile = Ein mit anderen Profilen verknüpftes Profil kann nicht gelöscht werden.
profiles-rename = Umbenennen
profiles-remove = Entfernen
profiles-set-as-default = Als Standardprofil festlegen
profiles-launch-profile = Profil in neuem Browser starten
profiles-cannot-set-as-default-title = Standard kann nicht festgelegt werden
profiles-cannot-set-as-default-message = Das Standardprofil für { -brand-short-name } kann nicht geändert werden.
profiles-yes = ja
profiles-no = nein
profiles-rename-profile-title = Profil umbenennen
profiles-rename-profile = Profil { $name } umbenennen
profiles-invalid-profile-name-title = Ungültiger Profilname
profiles-invalid-profile-name = Der Profilname „{ $name }“ ist nicht erlaubt.
profiles-delete-profile-title = Profil löschen
profiles-delete-profile-confirm =
    Das Löschen eines Profils entfernt es aus der Liste der verfügbaren Profile und kann nicht rückgängig gemacht werden.
    Sie können auch die Dateien mit den Profildaten löschen, einschließlich Ihrer Einstellungen, Zertifikate und anderer Benutzerdaten. Dabei wird der Ordner „{ $dir }“ gelöscht, was nicht rückgängig gemacht werden kann.
    Möchten Sie die Dateien mit den Profildaten löschen?
profiles-delete-files = Dateien löschen
profiles-dont-delete-files = Dateien nicht löschen
profiles-delete-profile-failed-title = Fehler
profiles-delete-profile-failed-message = Beim Löschen dieses Profils ist ein Fehler aufgetreten.
profiles-opendir =
    { PLATFORM() ->
        [macos] Im Finder anzeigen
        [windows] Ordner öffnen
       *[other] Ordner öffnen
    }

### en-US

profiles-flush-conflict = { profiles-conflict }
