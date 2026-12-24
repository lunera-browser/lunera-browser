# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

aboutDialog-title =
    .title = O programie { -brand-full-name }
releaseNotes-link = Co nowego
update-checkForUpdatesButton =
    .label = Sprawdź aktualizacje
    .accesskey = S
update-updateButton =
    .label = Uruchom ponownie, by zaktualizować { -brand-shorter-name }
    .accesskey = U
update-checkingForUpdates = Sprawdzanie dostępności aktualizacji…
settings-update-checking-for-updates =
    .label = Sprawdzanie dostępności aktualizacji…
settings-update-downloading-2 =
    .label = Pobieranie aktualizacji — { $transfer }
aboutdialog-update-downloading = Pobieranie aktualizacji — <label data-l10n-name="download-status">{ $transfer }</label>
update-applying = Instalowanie aktualizacji…
settings-update-applying =
    .label = Instalowanie aktualizacji…
update-failed = Aktualizacja się nie powiodła. <label data-l10n-name="failed-link">Pobierz najnowszą wersję</label>
update-failed-main = Aktualizacja się nie powiodła. <a data-l10n-name="failed-link-main">Pobierz najnowszą wersję</a>
update-policy-disabled = Aktualizacje zostały wyłączone przez organizację
settings-update-policy-disabled =
    .label = Aktualizacje zostały wyłączone przez organizację
update-noUpdatesFound = { -brand-short-name } jest aktualny
settings-update-no-updates-found =
    .label = { -brand-short-name } jest aktualny
aboutdialog-update-checking-failed = Nie udało się sprawdzić dostępności aktualizacji.
settings-update-checking-failed =
    .label = Nie udało się sprawdzić dostępności aktualizacji.
update-otherInstanceHandlingUpdates = { -brand-short-name } jest aktualizowany przez inną instancję
settings-update-other-instance-handling-updates =
    .label = { -brand-short-name } jest aktualizowany przez inną instancję
aboutdialog-update-manual-with-link = Aktualizacje są dostępne pod adresem <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-manual-with-link = Aktualizacje są dostępne pod adresem <a data-l10n-name="manual-link">{ $displayUrl }</a>
update-unsupported = Na tym systemie nie można wykonywać dalszych aktualizacji. <label data-l10n-name="unsupported-link">Więcej informacji</label>
settings-update-unsupported = Na tym systemie nie można wykonywać dalszych aktualizacji. <a data-l10n-name="unsupported-link">Więcej informacji</a>
update-restarting = Ponowne uruchamianie…
settings-update-restarting =
    .label = Ponowne uruchamianie…
update-internal-error2 = Nie można sprawdzić aktualizacji z powodu błędu wewnętrznego. Aktualizacje są dostępne pod adresem <label data-l10n-name="manual-link">{ $displayUrl }</label>
settings-update-internal-error = Nie można sprawdzić aktualizacji z powodu błędu wewnętrznego. Aktualizacje są dostępne pod adresem <a data-l10n-name="manual-link">{ $displayUrl }</a>
aboutdialog-channel-description = Obecnie używasz kanału aktualizacji <label data-l10n-name="current-channel">{ $channel }</label>.
warningDesc-version = { -brand-short-name } jest wersją eksperymentalną i może działać niestabilnie.
aboutdialog-help-user = Pomoc programu { -brand-product-name }
aboutdialog-submit-feedback = Prześlij opinię
community-exp = <label data-l10n-name="community-exp-mozillaLink">{ -vendor-short-name }</label> to <label data-l10n-name="community-exp-creditsLink">globalna społeczność</label> działająca na rzecz tego, by Internet pozostał otwarty, publiczny i dostępny dla każdego.
community-2 = { -brand-short-name } jest tworzony przez organizację <label data-l10n-name="community-mozillaLink">{ -vendor-short-name }</label>, <label data-l10n-name="community-creditsLink">globalną społeczność</label> działającą na rzecz tego, by Internet pozostał otwarty, publiczny i dostępny dla każdego.
helpus = Chcesz pomóc? <label data-l10n-name="helpus-donateLink">Przekaż darowiznę</label> lub <label data-l10n-name="helpus-getInvolvedLink">dołącz do nas.</label>
bottomLinks-license = Informacje o licencji
bottom-links-terms = Warunki korzystania
bottom-links-privacy = Zasady ochrony prywatności
aboutDialog-version = { $version } ({ $bits }-bitowy)
aboutDialog-version-nightly = { $version } ({ $isodate }) ({ $bits }-bitowy)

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
