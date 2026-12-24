# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webext-perms-header2 = { $extension } hinzufügen
webext-perms-list-intro-unsigned = Diese nicht verifizierte Erweiterung könnte deine Privatsphäre gefährden oder dein Gerät beeinträchtigen. Füge sie nur hinzu, wenn du der Quelle vertraust.
webext-perms-sideload-header = { $extension } hinzugefügt
webext-perms-optional-perms-header2 = { $extension } fordert zusätzliche Berechtigungen an
webext-perms-header-required-perms = Erforderliche Berechtigungen:
webext-perms-header-optional-settings = Optionale Einstellungen:
webext-perms-header-update-required-perms = Neue erforderliche Berechtigungen:
webext-perms-header-optional-required-perms = Neue Berechtigungen:
webext-perms-header-data-collection-perms = Erforderliche Datenerhebung:
webext-perms-header-data-collection-is-none = Datenerhebung:
webext-perms-header-update-data-collection-perms = Neue erforderliche Datenerhebung:
webext-perms-header-optional-data-collection-perms = Neue Datenerhebung:
webext-perms-add =
    .label = Hinzufügen
    .accesskey = H
webext-perms-cancel =
    .label = Abbrechen
    .accesskey = A
webext-perms-sideload-text = Ein anderes Programm auf deinem Computer hat ein Add-on installiert, das deinen Browser beeinflussen könnte. Bitte überprüfe die angeforderten Berechtigungen des Add-ons und wähle „Aktivieren“ oder „Abbrechen“ (um es deaktiviert zu lassen).
webext-perms-sideload-text-no-perms = Ein anderes Programm auf deinem Computer hat ein Add-on installiert, das deinen Browser beeinflussen könnte. Bitte wähle „Aktivieren“ oder „Abbrechen“ (um es deaktiviert zu lassen).
webext-perms-sideload-enable =
    .label = Aktivieren
    .accesskey = k
webext-perms-sideload-cancel =
    .label = Abbrechen
    .accesskey = A
webext-perms-update-text2 = { $extension } wurde aktualisiert. Du musst neuen Berechtigungen zustimmen, bevor die aktualisierte Version installiert wird. Mit „Abbrechen“ behältst du die aktuelle Version der Erweiterung.
webext-perms-update-accept =
    .label = Aktualisieren
    .accesskey = k
webext-perms-optional-perms-list-intro = Die Erweiterung möchte:
webext-perms-optional-perms-allow =
    .label = Erlauben
    .accesskey = E
webext-perms-optional-perms-deny =
    .label = Ablehnen
    .accesskey = A
webext-perms-host-description-all-urls = Auf deine Daten für alle Websites zugreifen
webext-perms-host-description-file-urls = Auf lokale Dateien auf deinem Computer zugreifen
webext-perms-host-description-wildcard = Auf deine Daten für Websites der Domain { $domain } zugreifen
webext-perms-host-description-one-site = Auf deine Daten für { $domain } zugreifen
webext-perms-host-description-one-domain = Auf deine Daten für Websites in { $domain }-Domains zugreifen
webext-perms-host-description-multiple-domains =
    { $domainCount ->
       *[other] Auf deine Daten für Websites in { $domainCount } Domains zugreifen
    }
webext-perms-description-data-none = Laut Entwickler erfordert diese Erweiterung keine Datenerhebung.
webext-perms-description-data-some = Laut Entwickler erhebt diese Erweiterung: { $permissions }
webext-perms-description-data-some-update = Laut Entwickler wird die Erweiterung Folgendes erheben: { $permissions }
webext-perms-description-data-some-optional = Laut Entwickler möchte die Erweiterung Folgendes erheben: { $permissions }
webext-perms-update-text-with-data-collection = { $extension } erfordert neue Einstellungen für die Aktualisierung
webext-perms-update-list-intro-with-data-collection = Brich ab, um deine aktuelle Version und Einstellungen zu behalten, oder aktualisiere, um die neue Version zu erhalten und den Änderungen zuzustimmen.
webext-perms-optional-text-with-data-collection = { $extension } fordert zusätzliche Einstellungen an
webext-perms-optional-text-with-data-collection-only = { $extension } fordert zusätzliche Datenerhebung an
webext-site-perms-header-with-gated-perms-midi = Dieses Add-on gibt { $hostname } Zugriff auf deine MIDI-Geräte.
webext-site-perms-header-with-gated-perms-midi-sysex = Dieses Add-on gibt { $hostname } Zugriff auf deine MIDI-Geräte (mit SysEx-Unterstützung).
webext-site-perms-header-with-gated-perms-serial = Dieses Add-on gibt { $hostname } Zugriff auf deine seriellen Geräte.
webext-site-perms-description-gated-perms-midi =
    Dies sind normalerweise externe Geräte wie Synthesizer, sie können aber auch in deinen Computer eingebaut sein.
    
    Websites dürfen normalerweise nicht auf MIDI-Geräte zugreifen. Unsachgemäße Verwendung könnte Schäden verursachen oder die Sicherheit beeinträchtigen.
webext-site-perms-description-gated-perms-webserial =
    Dies sind Geräte wie Mikrocontroller, 3D-Drucker und andere Geräte, die über USB, serielle Anschlüsse oder Bluetooth verbunden werden.
    
    Du kannst auswählen, auf welche Geräte die Website zugreifen darf.
    
    Websites dürfen normalerweise nicht auf serielle Geräte zugreifen. Unsachgemäße Verwendung könnte Schäden verursachen oder die Sicherheit beeinträchtigen.
webext-site-perms-header-with-perms = { $extension } hinzufügen? Diese Erweiterung gewährt { $hostname } folgende Berechtigungen:
webext-site-perms-header-unsigned-with-perms = { $extension } hinzufügen? Diese Erweiterung ist nicht verifiziert. Schädliche Erweiterungen können deine privaten Daten stehlen oder deinen Computer beeinträchtigen. Füge sie nur hinzu, wenn du der Quelle vertraust. Diese Erweiterung gewährt { $hostname } folgende Berechtigungen:
webext-site-perms-midi = Auf MIDI-Geräte zugreifen
webext-site-perms-midi-sysex = Auf MIDI-Geräte mit SysEx-Unterstützung zugreifen
webext-site-perms-serial = Auf serielle Geräte zugreifen
webext-colorway-theme-migration-notification-message = <b>Dein Farbwelten-Theme wurde entfernt.</b> { -brand-shorter-name } hat die Farbwelten-Sammlung aktualisiert. Die neuesten Versionen findest du auf der Add-ons-Website.
webext-colorway-theme-migration-notification-button = Aktualisierte Farbwelten holen

### en-US

## Headers used in the webextension permissions dialog,
## See https://bug1308309.bmoattachments.org/attachment.cgi?id=8814612
## for an example of the full dialog.
## Note: This string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $extension (String): replaced with the localized name of the extension.

## Headers used in the webextension permissions dialog, inside the content.

##

## Strings for data collection permissions in the permission prompt.

## Headers used in the webextension permissions dialog for synthetic add-ons.
## The part of the string describing what privileges the extension gives should be consistent
## with the value of webext-site-perms-description-gated-perms-{sitePermission}.
## Note, this string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $hostname (String): the hostname of the site the add-on is being installed from.

##

## Headers used in the webextension permissions dialog.
## Note: This string will be used as raw markup. Avoid characters like <, >, &
## Variables:
##   $extension (String): replaced with the localized name of the extension being installed.
##   $hostname (String): will be replaced by the DNS host name for which a webextension enables permissions.

## These should remain in sync with permissions.NAME.label in sitePermissions.properties

## Colorway theme migration
