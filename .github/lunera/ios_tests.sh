#!/bin/bash
# ios_tests.sh <ios-Klon> <ergebnisordner> <liste>: einzelne Bedientests im Simulator, Liste z. B. "iphone:LuneraTests,testGlas ipad:testPadStart iphone:testLeiste"
# Baut einmal, danach je Test ein Aufruf in genau dieser Reihenfolge. LuneraTests meint alle Tests ohne Oberflaeche.
# Bildschirmtastatur ist an. Nach jeder Gruppe liegen Bilder und Protokolle auf ios-bilder und ios-log.
set -uo pipefail
mkdir -p "$2"; ziel="$(cd "$2" && pwd)"; cd "$1" || exit 1; liste="$3"; SECONDS=0
B="$ziel/bilder"; L="$ziel/log"; mkdir -p "$B" "$L"; server= geraete= ipad= iphone= ok=0
sag() { echo "$SECONDS s: $*" | tee -a "$L/kurz.txt"; }
ende() {
  trap - EXIT; [ -n "$server" ] && kill "$server" 2>/dev/null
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
  for t in $namen; do
    ziele="LuneraUITests/AppTests/$t"
    if [ "$t" = LuneraTests ]; then ziele=LuneraTests; else grep -q "func $t()" UITests/AppTests.swift || { sag "$t: fehlt in ios-quelle"; ok=1; continue; }; fi
    p="$L/$t.log"
    TEST_RUNNER_SHOTS="$B/$art" lim 600 xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$g" -derivedDataPath dd -parallel-testing-enabled NO \
      "-only-testing:$ziele" CODE_SIGNING_ALLOWED=NO test-without-building >"$p" 2>&1; c=$?
    grep -E "error:|Ladezeit|Helligkeit" "$p" | cut -c1-500 | tee -a "$L/kurz.txt"
    if [ "$t" = LuneraTests ]; then
      sag "$t: $(grep -cE "Test Case .* passed" "$p") bestanden, $(grep -cE "Test Case .* failed" "$p") nicht bestanden, Ende $c"
      grep -E "Test Case .* failed" "$p" | cut -c1-200 | tee -a "$L/kurz.txt"; [ $c = 0 ] && grep -qE "Test Case .* passed" "$p" || ok=1
    elif grep -qE "Test Case .* passed" "$p"; then sag "$t: bestanden"
    elif grep -qE "Test Case .* skipped" "$p"; then sag "$t: uebersprungen"; ok=1
    else sag "$t: nicht bestanden"; ok=1; fi
    xcrun simctl terminate "$g" lu.lunera.browser >/dev/null 2>&1
  done
  xcrun simctl shutdown "$g"; ablage
done
exit
