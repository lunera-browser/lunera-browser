# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

aboutDialog-title =
    .title = Über { -brand-full-name }
releaseNotes-link = Neuerungen
update-checkForUpdatesButton =
    .label = Nach Updates suchen
    .accesskey = N
update-updateButton =
    .label = Zum Aktualisieren von { -brand-shorter-name } neu starten
    .accesskey = u
update-checkingForUpdates = Suche nach Updates…
settings-update-checking-for-updates =
    .label = Suche nach Updates…
settings-update-downloading-2 =
    .label = Update wird heruntergeladen — { $transfer }
aboutdialog-update-downloading = Update wird heruntergeladen — <label data-l10n-name="download-status">{ $transfer }</label>
update-applying = Update wird installiert…
settings-update-applying =
    .label = Update wird installiert…
update-failed = Update fehlgeschlagen. <label data-l10n-name="failed-link">Neueste Version herunterladen</label>
update-failed-main = Update fehlgeschlagen. <a data-l10n-name="failed-link-main">Neueste Version herunterladen</a>
update-policy-disabled = Updates von Ihrer Organisation deaktiviert
settings-update-policy-disabled =
    .label = Updates von Ihrer Organisation deaktiviert
update-noUpdatesFound = { -brand-short-name } ist aktuell
settings-update-no-updates-found =
    .label = { -brand-short-name } ist aktuell
aboutdialog-update-checking-failed = Suche nach Updates fehlgeschlagen.
settings-update-checking-failed =
    .label = Suche nach Updates fehlgeschlagen.
update-otherInstanceHandlingUpdates = { -brand-short-name } wird durch eine andere Instanz aktualisiert
settings-update-other-instance-handling-updates =
    .label = { -brand-short-name } wird durch eine andere Instanz aktualisiert
aboutdialog-update-manual-with-link = Updates verfügbar unter <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-manual-with-link = Updates verfügbar unter <a data-l10n-name="manual-link">{ $displayUrl }</a>
update-unsupported = Auf diesem System können keine weiteren Updates installiert werden. <label data-l10n-name="unsupported-link">Weitere Informationen</label>
settings-update-unsupported = Auf diesem System können keine weiteren Updates installiert werden. <a data-l10n-name="unsupported-link">Weitere Informationen</a>
update-restarting = Wird neu gestartet…
settings-update-restarting =
    .label = Wird neu gestartet…
update-internal-error2 = Suche nach Updates wegen eines internen Fehlers nicht möglich. Updates verfügbar unter <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-internal-error = Suche nach Updates wegen eines internen Fehlers nicht möglich. Updates verfügbar unter <a data-l10n-name="manual-link">{ $displayUrl }</a>
aboutdialog-channel-description = Sie befinden sich derzeit auf dem Update-Kanal <label data-l10n-name="current-channel">{ $channel }</label>.
warningDesc-version = { -brand-short-name } ist experimentell und möglicherweise instabil.
aboutdialog-help-user = Hilfe zu { -brand-product-name }
aboutdialog-submit-feedback = Feedback senden
community-exp = <label data-l10n-name="community-exp-mozillaLink">{ -vendor-short-name }</label> ist eine <label data-l10n-name="community-exp-creditsLink">globale Gemeinschaft</label>, die daran arbeitet, dass das Internet frei, öffentlich und für alle zugänglich bleibt.
community-2 = { -brand-short-name } wird entwickelt von <label data-l10n-name="community-mozillaLink">{ -vendor-short-name }</label>, einer <label data-l10n-name="community-creditsLink">globalen Gemeinschaft</label>, die daran arbeitet, dass das Internet frei, öffentlich und für alle zugänglich bleibt.
helpus = Möchten Sie helfen? <label data-l10n-name="helpus-donateLink">Spenden Sie</label> oder <label data-l10n-name="helpus-getInvolvedLink">machen Sie mit.</label>
bottomLinks-license = Lizenzinformationen
bottom-links-terms = Nutzungsbedingungen
bottom-links-privacy = Datenschutzhinweis
aboutDialog-version = { $version } ({ $bits }-Bit)
aboutDialog-version-nightly = { $version } ({ $isodate }) ({ $bits }-Bit)

### en-US

## Variables:
##   $transfer (string) - Transfer progress.

##

## Variables:
##   $displayUrl (String): URL to page with download instructions. Example: www.mozilla.org/firefox/nightly/

##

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
