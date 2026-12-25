# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

xpinstall-prompt = { -brand-short-name } zabránil tomuto serveru požádat vás o instalaci softwaru do počítače.
xpinstall-prompt-header = Povolit serveru { $host } instalaci doplňku?
xpinstall-prompt-message = Pokoušíte se nainstalovat doplněk ze serveru { $host }. Než budete pokračovat, ujistěte se, že tomuto serveru důvěřujete.
xpinstall-prompt-header-unknown = Povolit neznámému serveru instalaci doplňku?
xpinstall-prompt-message-unknown = Pokoušíte se nainstalovat doplněk z neznámého serveru. Než budete pokračovat, ujistěte se, že tomuto serveru důvěřujete.
xpinstall-prompt-dont-allow =
    .label = Nepovolit
    .accesskey = N
xpinstall-prompt-never-allow =
    .label = Nikdy nepovolovat
    .accesskey = d
xpinstall-prompt-never-allow-and-report =
    .label = Nahlásit podezřelý server
    .accesskey = h
xpinstall-prompt-install =
    .label = Pokračovat k instalaci
    .accesskey = P
site-permission-install-first-prompt-midi-header = Tento server požaduje přístup k vašim zařízením MIDI (Musical Instrument Digital Interface). Přístup k zařízením lze povolit instalací doplňku.
site-permission-install-first-prompt-midi-message = U tohoto přístupu není zaručeno, že je bezpečný. Pokračujte jen tehdy, pokud tomuto serveru důvěřujete.
site-permission-install-first-prompt-serial-header = Tento server požaduje přístup k vašim sériovým zařízením. Přístup k zařízením lze povolit instalací doplňku.
site-permission-install-first-prompt-serial-message = U tohoto přístupu není zaručeno, že je bezpečný. Pokračujte jen tehdy, pokud tomuto serveru důvěřujete.
xpinstall-disabled-by-policy = Instalaci softwaru zakázala vaše organizace.
xpinstall-disabled = Instalace softwaru je momentálně zakázána. Klepněte na Povolit a zkuste to znovu.
xpinstall-disabled-button =
    .label = Povolit
    .accesskey = v
addon-installation-blocked-by-policy = Doplněk { $addonName } ({ $addonId }) zablokovala vaše organizace.
addon-install-domain-blocked-by-policy = Vaše organizace zabránila tomuto serveru požádat vás o instalaci softwaru do počítače.
addon-install-full-screen-blocked = Instalace doplňků není povolena v režimu celé obrazovky ani při přechodu do něj.
webext-perms-sideload-menu-item = Doplněk { $addonName } byl přidán do aplikace { -brand-short-name }
webext-perms-update-menu-item = Doplněk { $addonName } vyžaduje nová oprávnění
webext-imported-addons = Dokončete instalaci rozšíření importovaných do aplikace { -brand-short-name }
addon-removal-title = Odebrat { $name }?
addon-removal-button = Odebrat
addon-removal-abuse-report-checkbox = Nahlásit toto rozšíření organizaci { -vendor-short-name }
addon-mlmodel-removal-body = Pokud budete používat funkce nebo rozšíření, které tento model využívají, bude přidán znovu.
addon-downloading-and-verifying =
    { $addonCount ->
        [1] Stahování a ověřování doplňku…
        [few] Stahování a ověřování { $addonCount } doplňků…
       *[other] Stahování a ověřování { $addonCount } doplňků…
    }
addon-download-verifying = Ověřování
addon-install-cancel-button =
    .label = Zrušit
    .accesskey = Z
addon-install-accept-button =
    .label = Přidat
    .accesskey = P
addon-confirm-install-message =
    { $addonCount ->
        [1] Tento server chce do aplikace { -brand-short-name } nainstalovat doplněk:
        [few] Tento server chce do aplikace { -brand-short-name } nainstalovat { $addonCount } doplňky:
       *[other] Tento server chce do aplikace { -brand-short-name } nainstalovat { $addonCount } doplňků:
    }
addon-confirm-install-unsigned-message =
    { $addonCount ->
        [1] Pozor: Tento server chce do aplikace { -brand-short-name } nainstalovat neověřený doplněk. Pokračujete na vlastní nebezpečí.
        [few] Pozor: Tento server chce do aplikace { -brand-short-name } nainstalovat { $addonCount } neověřené doplňky. Pokračujete na vlastní nebezpečí.
       *[other] Pozor: Tento server chce do aplikace { -brand-short-name } nainstalovat { $addonCount } neověřených doplňků. Pokračujete na vlastní nebezpečí.
    }
addon-confirm-install-some-unsigned-message =
    { $addonCount ->
        [few] Pozor: Tento server chce do aplikace { -brand-short-name } nainstalovat { $addonCount } doplňky, z nichž některé nejsou ověřené. Pokračujete na vlastní nebezpečí.
       *[other] Pozor: Tento server chce do aplikace { -brand-short-name } nainstalovat { $addonCount } doplňků, z nichž některé nejsou ověřené. Pokračujete na vlastní nebezpečí.
    }
addon-install-error-network-failure = Doplněk se nepodařilo stáhnout kvůli chybě připojení.
addon-install-error-incorrect-hash = Doplněk nelze nainstalovat, protože neodpovídá doplňku, který { -brand-short-name } očekával.
addon-install-error-corrupt-file = Doplněk stažený z tohoto serveru nelze nainstalovat, protože je zřejmě poškozený.
addon-install-error-file-access = Doplněk { $addonName } nelze nainstalovat, protože { -brand-short-name } nemůže upravit potřebný soubor.
addon-install-error-not-signed = { -brand-short-name } zabránil tomuto serveru v instalaci neověřeného doplňku.
addon-install-error-invalid-domain = Doplněk { $addonName } nelze z tohoto umístění nainstalovat.
addon-install-error-no-addon-name-file-access = Doplněk nelze nainstalovat, protože { -brand-short-name } nemůže upravit potřebný soubor.
addon-local-install-error-network-failure = Tento doplněk nelze nainstalovat kvůli chybě souborového systému.
addon-local-install-error-incorrect-hash = Tento doplněk nelze nainstalovat, protože neodpovídá doplňku, který { -brand-short-name } očekával.
addon-local-install-error-corrupt-file = Tento doplněk nelze nainstalovat, protože je zřejmě poškozený.
addon-local-install-error-file-access = Doplněk { $addonName } nelze nainstalovat, protože { -brand-short-name } nemůže upravit potřebný soubor.
addon-local-install-error-not-signed = Tento doplněk nelze nainstalovat, protože nebyl ověřen.
addon-local-install-no-addon-name-error-file-access = Doplněk nelze nainstalovat, protože { -brand-short-name } nemůže upravit potřebný soubor.
addon-install-error-incompatible = Doplněk { $addonName } nelze nainstalovat, protože není kompatibilní s aplikací { -brand-short-name } { $appVersion }.
addon-install-error-hard-blocked = Doplněk { $addonName } porušuje pravidla pro doplňky a nelze ho do aplikace { -brand-short-name } nainstalovat.
addon-install-error-soft-blocked2 = Doplněk { $addonName } je omezený a nelze ho do aplikace { -brand-short-name } nainstalovat.
addon-install-error-admin-install-only = Doplněk { $addonName } nemůžete jako běžný uživatel nainstalovat. Může ho nainstalovat jen organizace pomocí firemních pravidel.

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
