# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

aboutDialog-title =
    .title = O aplikaci { -brand-full-name }
releaseNotes-link = Co je nového
update-checkForUpdatesButton =
    .label = Zkontrolovat aktualizace
    .accesskey = Z
update-updateButton =
    .label = Restartovat a aktualizovat { -brand-shorter-name }
    .accesskey = R
update-checkingForUpdates = Kontrola aktualizací…
settings-update-checking-for-updates =
    .label = Kontrola aktualizací…
settings-update-downloading-2 =
    .label = Stahování aktualizace — { $transfer }
aboutdialog-update-downloading = Stahování aktualizace — <label data-l10n-name="download-status">{ $transfer }</label>
update-applying = Instalace aktualizace…
settings-update-applying =
    .label = Instalace aktualizace…
update-failed = Aktualizace se nezdařila. <label data-l10n-name="failed-link">Stáhnout nejnovější verzi</label>
update-failed-main = Aktualizace se nezdařila. <a data-l10n-name="failed-link-main">Stáhnout nejnovější verzi</a>
update-policy-disabled = Aktualizace zakázala vaše organizace
settings-update-policy-disabled =
    .label = Aktualizace zakázala vaše organizace
update-noUpdatesFound = { -brand-short-name } je aktuální
settings-update-no-updates-found =
    .label = { -brand-short-name } je aktuální
aboutdialog-update-checking-failed = Kontrola aktualizací se nezdařila.
settings-update-checking-failed =
    .label = Kontrola aktualizací se nezdařila.
update-otherInstanceHandlingUpdates = { -brand-short-name } právě aktualizuje jiná instance
settings-update-other-instance-handling-updates =
    .label = { -brand-short-name } právě aktualizuje jiná instance
aboutdialog-update-manual-with-link = Aktualizace jsou dostupné na <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-manual-with-link = Aktualizace jsou dostupné na <a data-l10n-name="manual-link">{ $displayUrl }</a>
update-unsupported = Na tomto systému již nelze instalovat další aktualizace. <label data-l10n-name="unsupported-link">Zjistit více</label>
settings-update-unsupported = Na tomto systému již nelze instalovat další aktualizace. <a data-l10n-name="unsupported-link">Zjistit více</a>
update-restarting = Restartování…
settings-update-restarting =
    .label = Restartování…
update-internal-error2 = Aktualizace nelze zkontrolovat kvůli vnitřní chybě. Aktualizace jsou dostupné na <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-internal-error = Aktualizace nelze zkontrolovat kvůli vnitřní chybě. Aktualizace jsou dostupné na <a data-l10n-name="manual-link">{ $displayUrl }</a>
aboutdialog-channel-description = Používáte aktualizační kanál <label data-l10n-name="current-channel">{ $channel }</label>.
warningDesc-version = { -brand-short-name } je experimentální a může být nestabilní.
aboutdialog-help-user = Nápověda aplikace { -brand-product-name }
aboutdialog-submit-feedback = Odeslat zpětnou vazbu
community-exp = <label data-l10n-name="community-exp-mozillaLink">{ -vendor-short-name }</label> je <label data-l10n-name="community-exp-creditsLink">celosvětová komunita</label>, která společně usiluje o to, aby web zůstal otevřený, veřejný a přístupný všem.
community-2 = { -brand-short-name } navrhuje <label data-l10n-name="community-mozillaLink">{ -vendor-short-name }</label>, <label data-l10n-name="community-creditsLink">celosvětová komunita</label>, která společně usiluje o to, aby web zůstal otevřený, veřejný a přístupný všem.
helpus = Chcete pomoci? <label data-l10n-name="helpus-donateLink">Přispějte</label> nebo <label data-l10n-name="helpus-getInvolvedLink">se zapojte</label>.
bottomLinks-license = Licenční informace
bottom-links-terms = Podmínky použití
bottom-links-privacy = Zásady ochrany osobních údajů
aboutDialog-version = { $version } ({ $bits }bitová)

### en-US

## Variables:
##   $transfer (string) - Transfer progress.

##

## Variables:
##   $displayUrl (String): URL to page with download instructions. Example: www.mozilla.org/firefox/nightly/

##

# Example of resulting string: 66.0a1 (2019-01-16) (64-bit)
# Variables:
#   $version (String): version of Firefox for Nightly builds, e.g. 66.0a1
#   $isodate (String): date in ISO format, e.g. 2019-01-16
#   $bits (Number): bits of the architecture (32 or 64)
aboutDialog-version-nightly = { $version } ({ $isodate }) ({ $bits }-bit)

# Example of resulting string: 131.0a1 (aarch64)
# Variables:
#   $version (String): version of Firefox, e.g. 66.0.1
#   $arch (String): name of the architecture (arm, aarch64, etc.)
aboutdialog-version-arch = { $version } ({ $arch })

# Example of resulting string: 131.0a1 (2024-08-27) (aarch64)
# Variables:
#   $version (String): version of Firefox for Nightly builds, e.g. 66.0a1
#   $isodate (String): date in ISO format, e.g. 2019-01-16
#   $arch (String): name of the architecture (arm, aarch64, etc.)
aboutdialog-version-arch-nightly = { $version } ({ $isodate }) ({ $arch })
