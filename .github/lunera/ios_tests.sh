#!/bin/bash
# ios_tests.sh <ios-Klon> <ergebnisordner> <liste>: einzelne Bedientests im Simulator, Liste z. B. "iphone:LuneraTests,testGlas ipad:testPadStart iphone:testLeiste"
# Baut einmal, danach je Test ein Aufruf in genau dieser Reihenfolge. LuneraTests meint alle Tests ohne Oberflaeche.
# "KurzTest.testX" nimmt den Test aus dem Kurztest; auf Apple-Chips hat ihn kurztest.sh schon gemacht.
# Bildschirmtastatur ist an. Nach jeder Gruppe liegen Bilder und Protokolle auf ios-bilder und ios-log.
set -uo pipefail
mkdir -p "$2"; ziel="$(cd "$2" && pwd)"; cd "$1" || exit 1; liste="$3"; SECONDS=0
B="$ziel/bilder"; L="$ziel/log"; mkdir -p "$B" "$L"; server= zwischen= geraete= ipad= iphone= ok=0
sag() { echo "$SECONDS s: $*" | tee -a "$L/kurz.txt"; }
ende() {
  trap - EXIT; [ -n "$server" ] && kill "$server" 2>/dev/null
  [ -n "$zwischen" ] && kill "$zwischen" 2>/dev/null
  sag "Bilder: $(find "$B" -type f | wc -l | tr -d ' '), Ergebnis $ok"
  for g in $geraete; do xcrun simctl delete "$g" >/dev/null 2>&1; done
  ablage; exit $ok
}
ablage() { bash tools/ablegen.sh ios-bilder "$B"; bash tools/ablegen.sh ios-log "$L"; }
trap ende EXIT
lim() { perl -e '$s = shift; $p = fork; if (!$p) { exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", $p) : kill("TERM", $p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; exit($n ? 142 : $? >> 8 || ($? ? 1 : 0))' "$@"; }
xc() { xcodebuild -version 2>/dev/null | awk 'NR==1{print int($2)}'; }
if [ "$(xc)" != 26 ]; then
  x=$(ls -d /Applications/Xcode_26*.app /Applications/Xcode-26*.app 2>/dev/null | grep -vi beta | sort -V | tail -1)
  [ -n "$x" ] && export DEVELOPER_DIR="$x/Contents/Developer"
fi
[ "$(xc)" = 26 ] || { sag "Xcode 26 fehlt"; ok=1; exit; }
sag "ios-quelle: $(git log -1 --format='%H %s'), $(uname -m), macOS $(sw_vers -productVersion)"
rt=$(bash tools/laufzeit.sh); sag "Simulator: $rt"; [ -n "$rt" ] || { ok=1; exit; }
python3 demo/server.py 8080 >"$L/server.log" 2>&1 & server=$!
lim 1500 xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination 'generic/platform=iOS Simulator' -derivedDataPath dd ARCHS="$(uname -m)" CODE_SIGNING_ALLOWED=NO \
  build-for-testing >"$L/bau.log" 2>&1 || { sag "Baufehler"; grep -E 'error:' "$L/bau.log" | sort -u | tee -a "$L/kurz.txt"; tail -5 "$L/bau.log"; ok=1; exit; }
sag "Gebaut"
# Zeichnet auf, was der Hauptfaden der App tut, wenn er laenger als 2 s steht; endet mit diesem Skript
# Schreibt die App ihren Stapel selbst ins Protokoll, bleibt das weg, und die Tests warten auf einen ruhigen Rechner
selbst=; grep -q 'Stapel nach' Lunera/Demo.swift && selbst=1
[ -z "$selbst" ] && [ -f tools/stapel.sh ] && { bash tools/stapel.sh "$L/stapel" & }
last() { sysctl -n vm.loadavg | awk '{print $2}' | tr ',' '.'; }
ruhig() { local i; sag "Last $(last), warte auf unter 15"; for i in $(seq ${1:-80}); do [ "$(last | cut -d. -f1)" -lt 15 ] && break; sleep 15; done; sag "Last $(last), Tests beginnen"; }
# Faellt der Rechner mitten in einem Test aus, ist dessen Protokoll bis dahin trotzdem da
( while sleep 240; do bash tools/ablegen.sh ios-log "$L" >/dev/null 2>&1; done ) & zwischen=$!
for teil in $liste; do
  art=${teil%%:*}; namen=$(echo "${teil#*:}" | tr ',' ' ')
  g=${!art}; if [ -z "$g" ]; then
  if [ "$art" = ipad ]; then typ=$(bash tools/ipad.sh); else typ=com.apple.CoreSimulator.SimDeviceType.iPhone-17; fi
  g=$(xcrun simctl create "Lunera-$art" "$typ" "$rt") || { sag "Kein Simulator: $art"; ok=1; continue; }
  geraete="$geraete $g"; printf -v "$art" %s "$g"; fi
  # Bildschirmtastatur statt der angeschlossenen Tastatur
  defaults write com.apple.iphonesimulator ConnectHardwareKeyboard -bool false
  defaults write com.apple.iphonesimulator DevicePreferences -dict-add "$g" '<dict><key>ConnectHardwareKeyboard</key><false/></dict>'
  xcrun simctl boot "$g"; lim 600 xcrun simctl bootstatus "$g" -b >"$L/start-$art.log" 2>&1
  xcrun simctl spawn "$g" defaults write com.apple.Preferences AutomaticMinimizationEnabled -bool false
  xcrun simctl spawn "$g" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true
  xcrun simctl status_bar "$g" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
  sag "$art bereit"; mkdir -p "$B/$art"
  [ -z "$selbst" ] || ruhig
  for t in $namen; do
    k=AppTests; case "$t" in KurzTest.*) k=KurzTest; t=${t#*.}; [ "$(uname -m)" = x86_64 ] || continue ;; esac
    ziele="LuneraUITests/$k/$t"
    if [ "$t" = LuneraTests ]; then ziele=LuneraTests; else grep -q "func $t()" UITests/$k.swift || { sag "$t: fehlt in ios-quelle"; ok=1; continue; }; fi
    p="$L/$t.log"; [ $k = AppTests ] || p="$L/$art-$t.log"
    # Steht ein Test mehrmals in der Liste, bekommt jeder Durchgang eigene Bilder und ein eigenes Protokoll
    nr=; z="$B/$art"; if [ "$(echo "$liste" | tr ':, ' '\n\n\n' | sed 's/^KurzTest\.//' | grep -cx "$t")" -gt 1 ]; then
      n=1; while [ -e "$L/$t-$n.log" ]; do n=$((n + 1)); done; nr=" Durchgang $n"; p="$L/$t-$n.log"; z="$B/$art/$t-$n"; mkdir -p "$z"; sag "$t$nr beginnt"; fi
    [ -z "$selbst" ] || [ "$t" = "${namen%% *}" ] || [ "KurzTest.$t" = "${namen%% *}" ] || ruhig 20
    [ -z "$selbst" ] || sag "$t$nr: Last vorher $(last)"
    grenze=600; case "$t" in testEinsHell|testZweiDunkel|testSiebenMerkenLeer|testAchtMerkenVoll) grenze=900 ;; esac
    for lauf in 1 2 3; do
      TEST_RUNNER_SHOTS="$z" lim $grenze xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$g" -derivedDataPath dd -parallel-testing-enabled NO \
        "-only-testing:$ziele" CODE_SIGNING_ALLOWED=NO test-without-building >"$p" 2>&1; c=$?
      # Kommt die Testhilfe von Xcode nicht hoch, hat der Test gar nicht begonnen: nochmal
      grep -qE "Test Case .* (started|passed|failed)" "$p" || ! grep -q "failed to initialize for UI testing" "$p" || [ $lauf = 3 ] || { sag "$t: Testhilfe nicht gestartet, Versuch $((lauf + 1))"; cp "$p" "$p.$lauf"; sleep 20; continue; }
      break
    done
    grep -E "error:|Ladezeit|Helligkeit" "$p" | cut -c1-20000 | tee -a "$L/kurz.txt"
    if [ "$t" = LuneraTests ]; then
      sag "$t: $(grep -cE "Test Case .* passed" "$p") bestanden, $(grep -cE "Test Case .* failed" "$p") nicht bestanden, Ende $c"
      grep -E "Test Case .* failed" "$p" | cut -c1-200 | tee -a "$L/kurz.txt"; [ $c = 0 ] && grep -qE "Test Case .* passed" "$p" || ok=1
    elif grep -qE "Test Case .* passed" "$p"; then sag "$t$nr: bestanden"
    elif grep -qE "Test Case .* skipped" "$p"; then sag "$t: uebersprungen"; ok=1
    else sag "$t$nr: nicht bestanden"; ok=1; fi
    [ -d "$L/stapel" ] && sag "$t$nr: bisher $(ls "$L/stapel" | grep -c "[0-9]\.txt$") Aufzeichnungen, $(ls "$L/stapel" | grep -c fehler) Fehler"
    xcrun simctl terminate "$g" lu.lunera.browser >/dev/null 2>&1
    ablage
  done
  # Version aus der App, die auf diesem Simulator installiert ist
  app=$(xcrun simctl get_app_container "$g" lu.lunera.browser app 2>/dev/null)
  sag "$art: installierte App hat Version $(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$app/Info.plist" 2>/dev/null || echo unbekannt)"
  xcrun simctl shutdown "$g"; ablage
done
exit
