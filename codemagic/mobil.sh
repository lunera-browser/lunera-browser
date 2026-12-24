#!/bin/bash
# mobil.sh <ergebnisordner> [sekunden]: zuerst die unsignierte .ipa, danach Tests auf iPad und iPhone. Die .ipa haengt nicht an den Tests.
# Jeder Test ist ein eigener Aufruf mit eigener Grenze, sonst sortiert XCTest selbst. Bei knapper Zeit faellt das Ende der Listen weg.
# STAND: erwarteter Commit von ios-quelle, sonst endet der Lauf sofort. REIHE ersetzt die Listen, der Reihe nach: "iphone:testA ipad:testB,testC iphone:testD".
# Bilder schreibt der Test selbst sofort in den Ergebnisordner. Bei einem Baufehler ist sofort Schluss.
set -uo pipefail
mkdir -p "$1"; ziel="$(cd "$1" && pwd)"; grenze="${2:-1050}"; je_test=240; laeuft=; SECONDS=0
B="$ziel/bilder"; L="$ziel/log"; mkdir -p "$B/iphone" "$B/ipad" "$L" "$ziel/ipa"
arbeit="$(mktemp -d "${TMPDIR:-/tmp}/lunera-mobil.XXXXXX")"; server= iphone= ipad= ok=0
sag() { echo "$SECONDS s: $*" | tee -a "$L/kurz.txt"; }
ende() {
  trap - EXIT; [ -n "$server" ] && kill "$server" 2>/dev/null
  sag "Bilder iPhone $(ls "$B/iphone" | wc -l | tr -d ' '), iPad $(ls "$B/ipad" | wc -l | tr -d ' ')"
  rm -f "$ziel/../mobil-alles.zip"; ditto -c -k "$ziel" "$ziel/../mobil-alles.zip"
  for g in $iphone $ipad; do xcrun simctl delete "$g" >/dev/null 2>&1; done; cd /; rm -rf "$arbeit"
}
trap ende EXIT; trap 'exit 1' TERM INT
rest() { echo $((grenze - SECONDS)); }
# lim <sekunden> <befehl>...: danach beenden, nach 5 s hart
lim() { perl -e '$s = shift; $p = fork; if (!$p) { exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", $p) : kill("TERM", $p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; exit($n ? 142 : $? >> 8 || ($? ? 1 : 0))' "$@"; }
hoch() {
  xcrun simctl boot "$1"; lim "$(n=$(rest); [ $n -gt 400 ] && n=400; [ $n -lt 5 ] && n=5; echo $n)" xcrun simctl bootstatus "$1" -b >/dev/null
  xcrun simctl status_bar "$1" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
  xcrun simctl spawn "$1" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true
}
# an <geraet> <art>: genau ein Simulator zugleich, zwei bremsen sich gegenseitig aus
an() {
  [ "$laeuft" = "$1" ] && return
  [ -n "$laeuft" ] && lim 60 xcrun simctl shutdown "$laeuft" >/dev/null 2>&1
  laeuft=$1; hoch "$1" >"$L/start-$2.log" 2>&1
}
# tests <iphone|ipad> <geraet> <Test>...
tests() {
  local art=$1 g=$2 t p s gut=0 r=0; shift 2
  for t in "$@"; do
    grep -q "func $t()" UITests/AppTests.swift || { sag "$t: fehlt in ios-quelle"; r=1; continue; }
    s=$(($(rest) - 25)); [ $s -gt $je_test ] && s=$je_test
    [ $s -ge 60 ] || { sag "$t: ausgelassen, Zeit zu knapp"; r=1; continue; }
    p="$L/$art-$t.log"
    TEST_RUNNER_SHOTS="$B/$art" lim "$s" xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$g" -derivedDataPath dd -parallel-testing-enabled NO \
      $(nur "$t") CODE_SIGNING_ALLOWED=NO test-without-building >"$p" 2>&1
    grep -E "error:|Ladezeit|Helligkeit" "$p" | cut -c1-500 | tee -a "$L/kurz.txt"
    if grep -qE "Test Case .* passed" "$p"; then sag "$t: bestanden"; gut=$((gut + 1))
    elif grep -qE "Test Case .* skipped" "$p"; then sag "$t: uebersprungen"; r=1
    else sag "$t: nicht bestanden"; r=1; fi
    # Nach einer Zeitgrenze darf nichts im Simulator weiterlaufen
    for a in lu.lunera.browser lu.lunera.browser.uitests.xctrunner; do xcrun simctl terminate "$g" $a >/dev/null 2>&1; done
  done
  sag "$art bestanden: $gut von $#"; return $r
}

[ "$(xcodebuild -version | awk 'NR==1{print int($2)}')" = 26 ] || { echo "Xcode 26 fehlt"; exit 1; }
git clone -q --depth 1 -b ios-quelle https://github.com/lunera-browser/lunera-browser.git "$arbeit/ios" && cd "$arbeit/ios" || exit 1
sag "ios-quelle: $(git log -1 --format='%H %cI %s')"
[ -z "${STAND:-}" ] || [ "$(git rev-parse HEAD)" = "$STAND" ] || { sag "Falscher Stand, erwartet $STAND"; exit 1; }
curl -fsSL --retry 3 --max-time 120 -o "$arbeit/xg.zip" https://github.com/yonaskolb/XcodeGen/releases/latest/download/xcodegen.zip &&
  unzip -q "$arbeit/xg.zip" -d "$arbeit/xg" && "$arbeit/xg/xcodegen/bin/xcodegen" generate || exit 1
. tools/tests.sh || exit 1
if lim 600 xcodebuild -project Lunera.xcodeproj -scheme Lunera -configuration Release -sdk iphoneos -destination 'generic/platform=iOS' \
  -derivedDataPath dd-ipa CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY= build >"$L/ipa.log" 2>&1 &&
  bash tools/ipa.sh dd-ipa/Build/Products/Release-iphoneos/Lunera.app "$ziel/ipa" >"$L/ipa-inhalt.txt" 2>&1; then sag ".ipa gebaut"
else rm -f "$ziel/ipa/"*; sag ".ipa fehlt"; grep -E 'error:' "$L/ipa.log" | sort -u | tee -a "$L/kurz.txt"; tail -n 5 "$L/ipa.log"; tail -n 5 "$L/ipa-inhalt.txt"; exit 1; fi

rt=$(bash tools/laufzeit.sh); sag "Simulator: $rt"; [ -n "$rt" ] || { xcrun simctl list runtimes; exit 1; }
# Bildschirmtastatur statt der angeschlossenen Tastatur, vor dem Start des Simulators
defaults write com.apple.iphonesimulator ConnectHardwareKeyboard -bool false
iphone=$(xcrun simctl create Lunera-iPhone com.apple.CoreSimulator.SimDeviceType.iPhone-17 "$rt") || exit 1
ipad=$(xcrun simctl create Lunera-iPad "$(bash tools/ipad.sh)" "$rt") || { ipad=; sag "Kein iPad-Simulator"; ok=1; }
python3 demo/server.py 8080 >"$L/server.log" 2>&1 & server=$!
REIHE="${REIHE:-ipad:testPadLeiste,testPadBreit,testPadSuchfeld,testPadStart,testPadWechsel,testPadErzwungen iphone:testGlas,testGlasDunkel,testLeisteWechsel,testLeisteErzwungen}"
if [ -n "$ipad" ] && [ "${REIHE%%:*}" = ipad ]; then erst=$ipad; an=ipad; else erst=$iphone; an=iphone; fi
laeuft=$erst; hoch "$erst" >"$L/start-$an.log" 2>&1 & h=$!
lim 500 xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$erst" -derivedDataPath dd ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO \
  build-for-testing >"$L/bau.log" 2>&1 || { sag "Baufehler"; grep -E 'error:' "$L/bau.log" | sort -u | tee -a "$L/kurz.txt"; tail -5 "$L/bau.log"; exit 1; }
sag "Gebaut"; wait $h; sag "$an bereit"

for teil in $REIHE; do
  art=${teil%%:*}; g=${!art}; [ -n "$g" ] || continue
  [ "$(rest)" -ge 150 ] || { sag "$teil: ausgelassen, Zeit zu knapp"; ok=1; continue; }
  an "$g" "$art"; sag "$art bereit"; tests "$art" "$g" $(echo "${teil#*:}" | tr ',' ' ') || ok=1
done
sag "Ende, Ergebnis $ok"; exit $ok
