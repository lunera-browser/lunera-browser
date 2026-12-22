# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xpinstall-prompt = { -brand-short-name } hat diese Website daran gehindert, Sie zur Installation von Software auf Ihrem Computer aufzufordern.
xpinstall-prompt-header = { $host } die Installation eines Add-ons erlauben?
xpinstall-prompt-message = Sie möchten ein Add-on von { $host } installieren. Fahren Sie nur fort, wenn Sie dieser Website vertrauen.
xpinstall-prompt-header-unknown = Einer unbekannten Website die Installation eines Add-ons erlauben?
xpinstall-prompt-message-unknown = Sie möchten ein Add-on von einer unbekannten Website installieren. Fahren Sie nur fort, wenn Sie dieser Website vertrauen.
xpinstall-prompt-dont-allow =
    .label = Nicht erlauben
    .accesskey = N
xpinstall-prompt-never-allow =
    .label = Nie erlauben
    .accesskey = i
xpinstall-prompt-never-allow-and-report =
    .label = Verdächtige Website melden
    .accesskey = V
xpinstall-prompt-install =
    .label = Weiter zur Installation
    .accesskey = W
site-permission-install-first-prompt-midi-header = Diese Website möchte auf Ihre MIDI-Geräte (Musical Instrument Digital Interface) zugreifen. Der Gerätezugriff kann durch Installation eines Add-ons ermöglicht werden.
site-permission-install-first-prompt-midi-message = Dieser Zugriff ist nicht garantiert sicher. Fahren Sie nur fort, wenn Sie dieser Website vertrauen.
site-permission-install-first-prompt-serial-header = Diese Website möchte auf Ihre seriellen Geräte zugreifen. Der Gerätezugriff kann durch Installation eines Add-ons ermöglicht werden.
site-permission-install-first-prompt-serial-message = Dieser Zugriff ist nicht garantiert sicher. Fahren Sie nur fort, wenn Sie dieser Website vertrauen.
xpinstall-disabled-by-policy = Die Installation von Software wurde von Ihrer Organisation deaktiviert.
xpinstall-disabled = Die Installation von Software ist derzeit deaktiviert. Klicken Sie auf „Aktivieren“ und versuchen Sie es erneut.
xpinstall-disabled-button =
    .label = Aktivieren
    .accesskey = A
addon-installation-blocked-by-policy = { $addonName } ({ $addonId }) wird von Ihrer Organisation blockiert.
addon-install-domain-blocked-by-policy = Ihre Organisation hat diese Website daran gehindert, Sie zur Installation von Software auf Ihrem Computer aufzufordern.
addon-install-full-screen-blocked = Im Vollbildmodus oder kurz vor dem Wechsel in den Vollbildmodus können keine Add-ons installiert werden.
webext-perms-sideload-menu-item = { $addonName } zu { -brand-short-name } hinzugefügt
webext-perms-update-menu-item = { $addonName } erfordert neue Berechtigungen
webext-imported-addons = Installation der in { -brand-short-name } importierten Erweiterungen abschließen
addon-removal-title = { $name } entfernen?
addon-removal-button = Entfernen
addon-removal-abuse-report-checkbox = Diese Erweiterung an { -vendor-short-name } melden
addon-mlmodel-removal-body = Wenn Sie die Funktionen oder Erweiterungen verwenden, die dieses Modell nutzen, wird es erneut hinzugefügt.
addon-downloading-and-verifying =
    { $addonCount ->
        [1] Add-on wird heruntergeladen und überprüft…
       *[other] { $addonCount } Add-ons werden heruntergeladen und überprüft…
    }
addon-download-verifying = Wird überprüft
addon-install-cancel-button =
    .label = Abbrechen
    .accesskey = A
addon-install-accept-button =
    .label = Hinzufügen
    .accesskey = H
addon-confirm-install-message =
    { $addonCount ->
        [1] Diese Website möchte ein Add-on in { -brand-short-name } installieren:
       *[other] Diese Website möchte { $addonCount } Add-ons in { -brand-short-name } installieren:
    }
addon-confirm-install-unsigned-message =
    { $addonCount ->
        [1] Achtung: Diese Website möchte ein nicht verifiziertes Add-on in { -brand-short-name } installieren. Fortfahren auf eigenes Risiko.
       *[other] Achtung: Diese Website möchte { $addonCount } nicht verifizierte Add-ons in { -brand-short-name } installieren. Fortfahren auf eigenes Risiko.
    }
addon-confirm-install-some-unsigned-message =
    { $addonCount ->
       *[other] Achtung: Diese Website möchte { $addonCount } Add-ons in { -brand-short-name } installieren, von denen einige nicht verifiziert sind. Fortfahren auf eigenes Risiko.
    }
addon-install-error-network-failure = Das Add-on konnte wegen eines Verbindungsfehlers nicht heruntergeladen werden.
addon-install-error-incorrect-hash = Das Add-on konnte nicht installiert werden, da es nicht dem von { -brand-short-name } erwarteten Add-on entspricht.
addon-install-error-corrupt-file = Das von dieser Website heruntergeladene Add-on konnte nicht installiert werden, da es beschädigt zu sein scheint.
addon-install-error-file-access = { $addonName } konnte nicht installiert werden, da { -brand-short-name } die benötigte Datei nicht ändern kann.
addon-install-error-not-signed = { -brand-short-name } hat diese Website daran gehindert, ein nicht verifiziertes Add-on zu installieren.
addon-install-error-invalid-domain = Das Add-on { $addonName } kann nicht von dieser Adresse installiert werden.
addon-install-error-no-addon-name-file-access = Das Add-on konnte nicht installiert werden, da { -brand-short-name } die benötigte Datei nicht ändern kann.
addon-local-install-error-network-failure = Dieses Add-on konnte wegen eines Dateisystemfehlers nicht installiert werden.
addon-local-install-error-incorrect-hash = Dieses Add-on konnte nicht installiert werden, da es nicht dem von { -brand-short-name } erwarteten Add-on entspricht.
addon-local-install-error-corrupt-file = Dieses Add-on konnte nicht installiert werden, da es beschädigt zu sein scheint.
addon-local-install-error-file-access = { $addonName } konnte nicht installiert werden, da { -brand-short-name } die benötigte Datei nicht ändern kann.
addon-local-install-error-not-signed = Dieses Add-on konnte nicht installiert werden, da es nicht verifiziert ist.
addon-local-install-no-addon-name-error-file-access = Das Add-on konnte nicht installiert werden, da { -brand-short-name } die benötigte Datei nicht ändern kann.
addon-install-error-incompatible = { $addonName } konnte nicht installiert werden, da es nicht mit { -brand-short-name } { $appVersion } kompatibel ist.
addon-install-error-hard-blocked = { $addonName } verstößt gegen die Add-on-Richtlinien und kann nicht in { -brand-short-name } installiert werden.
addon-install-error-soft-blocked2 = { $addonName } ist eingeschränkt und kann nicht in { -brand-short-name } installiert werden.
addon-install-error-admin-install-only = Sie können { $addonName } nicht als Endbenutzer installieren. Es kann nur von einer Organisation über Unternehmensrichtlinien installiert werden.

### en-US

## Variables:
##   $host (String): The hostname of the site the add-on is being installed from.

##

# These messages are shown when a website invokes navigator.requestMIDIAccess.

##

## Add-on removal warning

## Variables:
##   $addonCount (Number): the number of add-ons being installed

## Add-on install errors
## Variables:
##   $addonName (String): the add-on name.
