# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

webext-perms-header2 = Přidat { $extension }
webext-perms-list-intro-unsigned = Toto neověřené rozšíření může ohrozit tvoje soukromí nebo napadnout tvoje zařízení. Přidej ho pouze v případě, že zdroji důvěřuješ.
webext-perms-sideload-header = Rozšíření { $extension } bylo přidáno
webext-perms-optional-perms-header2 = Rozšíření { $extension } žádá o další oprávnění
webext-perms-header-required-perms = Vyžadovaná oprávnění:
webext-perms-header-optional-settings = Volitelná nastavení:
webext-perms-header-update-required-perms = Nově vyžadovaná oprávnění:
webext-perms-header-optional-required-perms = Nová oprávnění:
webext-perms-header-data-collection-perms = Vyžadovaný sběr dat:
webext-perms-header-data-collection-is-none = Sběr dat:
webext-perms-header-update-data-collection-perms = Nově vyžadovaný sběr dat:
webext-perms-header-optional-data-collection-perms = Nový sběr dat:
webext-perms-add =
    .label = Přidat
    .accesskey = P
webext-perms-cancel =
    .label = Zrušit
    .accesskey = Z
webext-perms-sideload-text = Jiný program ve tvém počítači nainstaloval doplněk, který může ovlivnit tvůj prohlížeč. Zkontroluj prosím oprávnění, o která doplněk žádá, a zvol Povolit, nebo Zrušit (doplněk zůstane zakázaný).
webext-perms-sideload-text-no-perms = Jiný program ve tvém počítači nainstaloval doplněk, který může ovlivnit tvůj prohlížeč. Zvol prosím Povolit, nebo Zrušit (doplněk zůstane zakázaný).
webext-perms-sideload-enable =
    .label = Povolit
    .accesskey = P
webext-perms-sideload-cancel =
    .label = Zrušit
    .accesskey = Z
webext-perms-update-text2 = Rozšíření { $extension } bylo aktualizováno. Než se nová verze nainstaluje, musíš schválit nová oprávnění. Volbou „Zrušit“ si ponecháš současnou verzi rozšíření.
webext-perms-update-accept =
    .label = Aktualizovat
    .accesskey = A
webext-perms-optional-perms-list-intro = Požaduje:
webext-perms-optional-perms-allow =
    .label = Povolit
    .accesskey = P
webext-perms-optional-perms-deny =
    .label = Zamítnout
    .accesskey = Z
webext-perms-host-description-all-urls = Přistupovat k tvým datům na všech webech
webext-perms-host-description-file-urls = Přistupovat k místním souborům ve tvém počítači
webext-perms-host-description-wildcard = Přistupovat k tvým datům na serverech v doméně { $domain }
webext-perms-host-description-one-site = Přistupovat k tvým datům na serveru { $domain }
webext-perms-host-description-one-domain = Přistupovat k tvým datům na serverech v doménách { $domain }
webext-perms-host-description-multiple-domains =
    { $domainCount ->
       *[other] Přistupovat k tvým datům na serverech v { $domainCount } doménách
    }
webext-perms-description-data-none = Podle vývojáře toto rozšíření nevyžaduje sběr dat.
webext-perms-description-data-some = Podle vývojáře toto rozšíření shromažďuje: { $permissions }
webext-perms-description-data-some-update = Podle vývojáře bude rozšíření shromažďovat: { $permissions }
webext-perms-description-data-some-optional = Podle vývojáře chce rozšíření shromažďovat: { $permissions }
webext-perms-update-text-with-data-collection = Rozšíření { $extension } vyžaduje k aktualizaci nová nastavení
webext-perms-update-list-intro-with-data-collection = Volbou Zrušit si ponecháš současnou verzi a nastavení, aktualizací získáš novou verzi a schválíš změny.
webext-perms-optional-text-with-data-collection = Rozšíření { $extension } žádá o další nastavení
webext-perms-optional-text-with-data-collection-only = Rozšíření { $extension } žádá o další sběr dat
webext-site-perms-header-with-gated-perms-midi = Tento doplněk umožní serveru { $hostname } přístup k tvým zařízením MIDI.
webext-site-perms-header-with-gated-perms-midi-sysex = Tento doplněk umožní serveru { $hostname } přístup k tvým zařízením MIDI (s podporou SysEx).
webext-site-perms-header-with-gated-perms-serial = Tento doplněk umožní serveru { $hostname } přístup k tvým sériovým zařízením.
webext-site-perms-description-gated-perms-midi =
    Obvykle jde o připojitelná zařízení, například zvukové syntezátory, mohou však být i součástí tvého počítače.
    
    Weby běžně k zařízením MIDI přístup nemají. Nesprávné použití může způsobit škodu nebo ohrozit bezpečnost.
webext-site-perms-description-gated-perms-webserial =
    Jde o zařízení, jako jsou mikrokontroléry, 3D tiskárny a další zařízení připojená přes USB, sériové porty nebo Bluetooth.
    
    Budeš moci vybrat, ke kterým zařízením bude mít web přístup.
    
    Weby běžně k sériovým zařízením přístup nemají. Nesprávné použití může způsobit škodu nebo ohrozit bezpečnost.
webext-site-perms-header-with-perms = Přidat { $extension }? Toto rozšíření poskytne serveru { $hostname } následující možnosti:
webext-site-perms-header-unsigned-with-perms = Přidat { $extension }? Toto rozšíření není ověřené. Škodlivá rozšíření mohou odcizit tvoje soukromé údaje nebo napadnout tvůj počítač. Přidej ho pouze v případě, že zdroji důvěřuješ. Toto rozšíření poskytne serveru { $hostname } následující možnosti:
webext-site-perms-midi = Přístup k zařízením MIDI
webext-site-perms-midi-sysex = Přístup k zařízením MIDI s podporou SysEx
webext-site-perms-serial = Přístup k sériovým zařízením
webext-colorway-theme-migration-notification-message = <b>Tvůj barevný motiv byl odstraněn.</b> { -brand-shorter-name } aktualizoval svou kolekci barevných motivů. Nejnovější verze najdeš na webu s doplňky.
webext-colorway-theme-migration-notification-button = Získat aktualizované barevné motivy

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
