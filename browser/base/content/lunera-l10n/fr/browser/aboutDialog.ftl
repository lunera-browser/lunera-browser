# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

aboutDialog-title =
    .title = À propos de { -brand-full-name }
releaseNotes-link = Quoi de neuf
update-checkForUpdatesButton =
    .label = Rechercher des mises à jour
    .accesskey = R
update-updateButton =
    .label = Redémarrer pour mettre à jour { -brand-shorter-name }
    .accesskey = d
update-checkingForUpdates = Recherche de mises à jour…
settings-update-checking-for-updates =
    .label = Recherche de mises à jour…
settings-update-downloading-2 =
    .label = Téléchargement de la mise à jour — { $transfer }
aboutdialog-update-downloading = Téléchargement de la mise à jour — <label data-l10n-name="download-status">{ $transfer }</label>
update-applying = Application de la mise à jour…
settings-update-applying =
    .label = Application de la mise à jour…
update-failed = Échec de la mise à jour. <label data-l10n-name="failed-link">Télécharger la dernière version</label>
update-failed-main = Échec de la mise à jour. <a data-l10n-name="failed-link-main">Télécharger la dernière version</a>
update-policy-disabled = Mises à jour désactivées par votre organisation
settings-update-policy-disabled =
    .label = Mises à jour désactivées par votre organisation
update-noUpdatesFound = { -brand-short-name } est à jour
settings-update-no-updates-found =
    .label = { -brand-short-name } est à jour
aboutdialog-update-checking-failed = Échec de la recherche de mises à jour.
settings-update-checking-failed =
    .label = Échec de la recherche de mises à jour.
update-otherInstanceHandlingUpdates = { -brand-short-name } est en cours de mise à jour par une autre instance
settings-update-other-instance-handling-updates =
    .label = { -brand-short-name } est en cours de mise à jour par une autre instance
aboutdialog-update-manual-with-link = Mises à jour disponibles sur <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-manual-with-link = Mises à jour disponibles sur <a data-l10n-name="manual-link">{ $displayUrl }</a>
update-unsupported = Vous ne pouvez plus effectuer de mises à jour sur ce système. <label data-l10n-name="unsupported-link">En savoir plus</label>
settings-update-unsupported = Vous ne pouvez plus effectuer de mises à jour sur ce système. <a data-l10n-name="unsupported-link">En savoir plus</a>
update-restarting = Redémarrage…
settings-update-restarting =
    .label = Redémarrage…
update-internal-error2 = Impossible de rechercher des mises à jour en raison d’une erreur interne. Mises à jour disponibles sur <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-internal-error = Impossible de rechercher des mises à jour en raison d’une erreur interne. Mises à jour disponibles sur <a data-l10n-name="manual-link">{ $displayUrl }</a>
aboutdialog-channel-description = Vous utilisez actuellement le canal de mise à jour <label data-l10n-name="current-channel">{ $channel }</label>.
warningDesc-version = { -brand-short-name } est expérimental et peut être instable.
aboutdialog-help-user = Aide de { -brand-product-name }
aboutdialog-submit-feedback = Donner votre avis
community-exp = <label data-l10n-name="community-exp-mozillaLink">{ -vendor-short-name }</label> est une <label data-l10n-name="community-exp-creditsLink">communauté mondiale</label> qui œuvre pour que le Web reste ouvert, public et accessible à tous.
community-2 = { -brand-short-name } est conçu par <label data-l10n-name="community-mozillaLink">{ -vendor-short-name }</label>, une <label data-l10n-name="community-creditsLink">communauté mondiale</label> qui œuvre pour que le Web reste ouvert, public et accessible à tous.
helpus = Envie d’aider ? <label data-l10n-name="helpus-donateLink">Faites un don</label> ou <label data-l10n-name="helpus-getInvolvedLink">impliquez-vous.</label>
bottomLinks-license = Informations de licence
bottom-links-terms = Conditions d’utilisation
bottom-links-privacy = Politique de confidentialité
aboutDialog-version = { $version } ({ $bits } bits)
aboutDialog-version-nightly = { $version } ({ $isodate }) ({ $bits } bits)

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
