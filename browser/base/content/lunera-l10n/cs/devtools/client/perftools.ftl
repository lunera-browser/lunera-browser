# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

perftools-intro-title = Nastavení profileru
perftools-intro-description =
    Po nahrávání se v novém panelu otevře profiler.firefox.com. Všechna data se ukládají
    místně, můžete je ale nahrát pro sdílení.
perftools-heading-settings = Úplné nastavení
perftools-heading-buffer = Nastavení vyrovnávací paměti
perftools-heading-features = Funkce
perftools-heading-features-default = Funkce (doporučené jako výchozí)
perftools-heading-features-disabled = Zakázané funkce
perftools-heading-features-experimental = Experimentální
perftools-heading-threads = Vlákna
perftools-heading-threads-jvm = Vlákna JVM
perftools-heading-local-build = Místní sestavení
perftools-description-intro =
    Po nahrávání se v novém panelu otevře <a>profiler.firefox.com</a>. Všechna data se ukládají
    místně, můžete je ale nahrát pro sdílení.
perftools-description-local-build =
    Pokud profilujete sestavení, které jste sami zkompilovali na tomto
    počítači, přidejte do seznamu níže složku objdir tohoto sestavení,
    aby z ní bylo možné dohledat informace o symbolech.
perftools-pick-local-build-directory = Vybrat složku sestavení
perftools-range-interval-label = Interval vzorkování:
perftools-range-entries-label = Velikost vyrovnávací paměti:
perftools-custom-threads-label = Přidat vlastní vlákna podle názvu:
perftools-devtools-interval-label = Interval:
perftools-devtools-threads-label = Vlákna:
perftools-devtools-settings-label = Nastavení
perftools-status-recording-stopped-by-another-tool = Nahrávání zastavil jiný nástroj.
perftools-status-restart-required = K povolení této funkce je nutné prohlížeč restartovat.
perftools-request-to-stop-profiler = Zastavování nahrávání
perftools-request-to-get-profile-and-stop-profiler = Získávání profilu
perftools-button-start-recording = Spustit nahrávání
perftools-button-capture-recording = Zachytit nahrávku
perftools-button-cancel-recording = Zrušit nahrávání
perftools-button-save-settings = Uložit nastavení a vrátit se
perftools-button-restart = Restartovat
perftools-button-add-directory = Přidat složku
perftools-button-remove-directory = Odebrat vybrané
perftools-button-edit-settings = Upravit nastavení…
perftools-menu-more-actions-button =
    .title = Další akce
perftools-menu-more-actions-restart-with-profiling = Restartovat { -brand-shorter-name } s profilováním spouštění
perftools-menu-more-actions-copy-for-startup = Kopírovat proměnné prostředí pro profilování spouštění
perftools-menu-more-actions-copy-for-perf-tests = Kopírovat parametry pro výkonnostní testy
perftools-thread-gecko-main =
    .title = Hlavní procesy rodičovského procesu i procesů obsahu
perftools-thread-compositor =
    .title = Skládá dohromady jednotlivé vykreslené prvky stránky
perftools-thread-dom-worker =
    .title = Obsluhuje web workery i service workery
perftools-thread-renderer =
    .title = Je-li povolen WebRender, vlákno provádějící volání OpenGL
perftools-thread-render-backend =
    .title = Vlákno RenderBackend modulu WebRender
perftools-thread-timer =
    .title = Vlákno obsluhující časovače (setTimeout, setInterval, nsITimer)
perftools-thread-style-thread =
    .title = Výpočet stylů je rozdělen do více vláken
pref-thread-stream-trans =
    .title = Přenos síťových proudů
perftools-thread-socket-thread =
    .title = Vlákno, ve kterém síťový kód provádí blokující volání socketů
perftools-thread-img-decoder =
    .title = Vlákna pro dekódování obrázků
perftools-thread-dns-resolver =
    .title = V tomto vlákně probíhá překlad DNS
perftools-thread-task-controller =
    .title = Vlákna z fondu vláken TaskController
perftools-thread-jvm-gecko =
    .title = Hlavní vlákno Gecko JVM
perftools-thread-jvm-nimbus =
    .title = Hlavní vlákna SDK experimentů Nimbus
perftools-thread-jvm-default-dispatcher =
    .title = Výchozí dispečer knihovny korutin jazyka Kotlin
perftools-thread-jvm-glean =
    .title = Hlavní vlákna telemetrického SDK Glean
perftools-thread-jvm-arch-disk-io =
    .title = Dispečer IO knihovny korutin jazyka Kotlin
perftools-thread-jvm-pool =
    .title = Vlákna vytvořená v nepojmenovaném fondu vláken
perftools-record-all-registered-threads = Ignorovat výběr výše a nahrávat všechna registrovaná vlákna
perftools-tools-threads-input-label =
    .title = Seznam názvů vláken oddělených čárkami, který slouží k zapnutí profilování vláken v profileru. K zahrnutí stačí částečná shoda s názvem vlákna. Záleží na mezerách.
perftools-onboarding-message = <b>Novinka</b>: { -profiler-brand-name } je nyní součástí nástrojů pro vývojáře. <a>Zjistit více</a> o tomto výkonném novém nástroji.
perftools-onboarding-close-button =
    .aria-label = Zavřít úvodní zprávu
perftools-presets-web-developer-label = Webový vývojář
perftools-presets-web-developer-description = Doporučená předvolba pro ladění většiny webových aplikací s nízkou režií.
perftools-presets-firefox-description = Doporučená předvolba pro profilování aplikace { -brand-shorter-name }.
perftools-presets-graphics-label = Grafika
perftools-presets-graphics-description = Předvolba pro zkoumání chyb grafiky v aplikaci { -brand-shorter-name }.
perftools-presets-media-label = Média
perftools-presets-media-description2 = Předvolba pro zkoumání chyb zvuku a videa v aplikaci { -brand-shorter-name }.
perftools-presets-ml-label = Strojové učení
perftools-presets-ml-description2 = Předvolba pro zkoumání chyb strojového učení v aplikaci { -brand-shorter-name }.
perftools-presets-networking-label = Síť
perftools-presets-networking-description = Předvolba pro zkoumání síťových chyb v aplikaci { -brand-shorter-name }.
perftools-presets-power-label = Spotřeba
perftools-presets-power-description = Předvolba pro zkoumání chyb ve spotřebě energie v aplikaci { -brand-shorter-name } s nízkou režií.
perftools-presets-debug-label = Ladění
perftools-presets-debug-description = Předvolba pro ladění v aplikaci { -brand-shorter-name }. Vysoká režie, nepoužívejte pro práci s výkonem, ale k pochopení chování prohlížeče.
perftools-presets-web-compat-label = Kompatibilita s webem
perftools-presets-web-compat-description = Doporučená předvolba pro ladění problémů s kompatibilitou webových stránek, ne pro sledování výkonu.
perftools-presets-custom-label = Vlastní

### en-US

### These strings are used in DevTools’ performance-new panel, about:profiling, and
### the remote profiling panel. There are additional profiler strings in the appmenu.ftl
### file that are used for the profiler popup.

## All of the headings for the various sections.

##

## The controls for the interval at which the profiler samples the code.

perftools-range-interval-milliseconds = {NUMBER($interval, maxFractionalUnits: 2)} ms

## Generic memory units that can be used in various places, eg for the buffer size.

# Byte
perftools-memory-unit-b = { NUMBER($num, maxFractionalUnits: 2) } B
# Kibibyte
perftools-memory-unit-kib = { NUMBER($num, maxFractionalUnits: 2) } KiB
# Mebibyte
perftools-memory-unit-mib = { NUMBER($num, maxFractionalUnits: 2) } MiB
# Gibibyte
perftools-memory-unit-gib = { NUMBER($num, maxFractionalUnits: 2) } GiB
# Tebibyte
perftools-memory-unit-tib = { NUMBER($num, maxFractionalUnits: 2) } TiB
# Pebibyte
perftools-memory-unit-pib = { NUMBER($num, maxFractionalUnits: 2) } PiB
# Exbibyte
perftools-memory-unit-eib = { NUMBER($num, maxFractionalUnits: 2) } EiB
# Zebibyte
perftools-memory-unit-zib = { NUMBER($num, maxFractionalUnits: 2) } ZiB
# Yobibyte
perftools-memory-unit-yib = { NUMBER($num, maxFractionalUnits: 2) } YiB

##

## Various statuses that affect the current state of profiling, not typically displayed.

## These are shown briefly when the user is waiting for the profiler to respond.

##

## More actions menu

## These messages are descriptions of the threads that can be enabled for the profiler.

##

## Onboarding UI labels. These labels are displayed in the new performance panel UI, when
## devtools.performance.new-panel-onboarding preference is true.

## Profiler presets

# Presets and their l10n IDs are defined in the file
# devtools/client/performance-new/shared/background.sys.mjs
# The same labels and descriptions are also defined in appmenu.ftl.

perftools-presets-firefox-label = { -brand-shorter-name }

##
