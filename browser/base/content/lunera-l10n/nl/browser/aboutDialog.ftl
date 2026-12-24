# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

aboutDialog-title =
    .title = Over { -brand-full-name }
releaseNotes-link = Wat is er nieuw
update-checkForUpdatesButton =
    .label = Controleren op updates
    .accesskey = C
update-updateButton =
    .label = Herstarten om { -brand-shorter-name } bij te werken
    .accesskey = H
update-checkingForUpdates = Controleren op updates…
settings-update-checking-for-updates =
    .label = Controleren op updates…
settings-update-downloading-2 =
    .label = Update downloaden — { $transfer }
aboutdialog-update-downloading = Update downloaden — <label data-l10n-name="download-status">{ $transfer }</label>
update-applying = Update toepassen…
settings-update-applying =
    .label = Update toepassen…
update-failed = Bijwerken mislukt. <label data-l10n-name="failed-link">Download de nieuwste versie</label>
update-failed-main = Bijwerken mislukt. <a data-l10n-name="failed-link-main">Download de nieuwste versie</a>
update-policy-disabled = Updates uitgeschakeld door je organisatie
settings-update-policy-disabled =
    .label = Updates uitgeschakeld door je organisatie
update-noUpdatesFound = { -brand-short-name } is up-to-date
settings-update-no-updates-found =
    .label = { -brand-short-name } is up-to-date
aboutdialog-update-checking-failed = Controleren op updates mislukt.
settings-update-checking-failed =
    .label = Controleren op updates mislukt.
update-otherInstanceHandlingUpdates = { -brand-short-name } wordt door een ander exemplaar bijgewerkt
settings-update-other-instance-handling-updates =
    .label = { -brand-short-name } wordt door een ander exemplaar bijgewerkt
aboutdialog-update-manual-with-link = Updates beschikbaar op <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-manual-with-link = Updates beschikbaar op <a data-l10n-name="manual-link">{ $displayUrl }</a>
update-unsupported = Je kunt op dit systeem geen verdere updates uitvoeren. <label data-l10n-name="unsupported-link">Meer info</label>
settings-update-unsupported = Je kunt op dit systeem geen verdere updates uitvoeren. <a data-l10n-name="unsupported-link">Meer info</a>
update-restarting = Herstarten…
settings-update-restarting =
    .label = Herstarten…
update-internal-error2 = Kan niet op updates controleren door een interne fout. Updates beschikbaar op <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-internal-error = Kan niet op updates controleren door een interne fout. Updates beschikbaar op <a data-l10n-name="manual-link">{ $displayUrl }</a>
aboutdialog-channel-description = Je gebruikt momenteel het updatekanaal <label data-l10n-name="current-channel">{ $channel }</label>.
warningDesc-version = { -brand-short-name } is experimenteel en kan instabiel zijn.
aboutdialog-help-user = Help voor { -brand-product-name }
aboutdialog-submit-feedback = Feedback verzenden
community-exp = <label data-l10n-name="community-exp-mozillaLink">{ -vendor-short-name }</label> is een <label data-l10n-name="community-exp-creditsLink">wereldwijde gemeenschap</label> die samenwerkt om het web open, openbaar en voor iedereen toegankelijk te houden.
community-2 = { -brand-short-name } is ontworpen door <label data-l10n-name="community-mozillaLink">{ -vendor-short-name }</label>, een <label data-l10n-name="community-creditsLink">wereldwijde gemeenschap</label> die samenwerkt om het web open, openbaar en voor iedereen toegankelijk te houden.
helpus = Wil je helpen? <label data-l10n-name="helpus-donateLink">Doneer</label> of <label data-l10n-name="helpus-getInvolvedLink">doe mee!</label>
bottomLinks-license = Licentie-informatie
bottom-links-terms = Gebruiksvoorwaarden
bottom-links-privacy = Privacyverklaring

### en-US

## Variables:
##   $transfer (string) - Transfer progress.

##

## Variables:
##   $displayUrl (String): URL to page with download instructions. Example: www.mozilla.org/firefox/nightly/

##

# Example of resulting string: 66.0.1 (64-bit)
# Variables:
#   $version (String): version of Firefox, e.g. 66.0.1
#   $bits (Number): bits of the architecture (32 or 64)
aboutDialog-version = { $version } ({ $bits }-bit)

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
