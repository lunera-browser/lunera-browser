#!/bin/bash
# Startet Lunera im Simulator, macht Bilder und baut die unsignierte .ipa: simulator.sh <ergebnisordner> [sekunden] [iphone|ipad]
# Braucht Xcode 26 mit iOS-Simulator, git, python3. Bilder liegen sofort nach der Aufnahme im Ergebnisordner.
set -uo pipefail
mkdir -p "$1"; ziel="$(cd "$1" && pwd)"; grenze="${2:-1050}"; art="${3:-iphone}"; fuer_ipa=170; SECONDS=0
mkdir -p "$ziel/bilder" "$ziel/log" "$ziel/ipa"
arbeit="$(mktemp -d "${TMPDIR:-/tmp}/lunera-sim.XXXXXX")"; server= geraet=
ende() {
  rm -f "$ziel/../$art-alles.zip"; ditto -c -k "$ziel" "$ziel/../$art-alles.zip"
  [ -n "$server" ] && kill "$server" 2>/dev/null; [ -n "$geraet" ] && xcrun simctl delete "$geraet" >/dev/null 2>&1; cd /; rm -rf "$arbeit"
}
trap ende EXIT
rest() { local r=$((grenze - SECONDS)); [ $r -gt 5 ] && echo $r || echo 5; }
lim() { perl -e 'alarm shift; exec @ARGV' "$@"; }
[ "$(xcodebuild -version | awk 'NR==1{print int($2)}')" = 26 ] || { echo "Xcode 26 fehlt"; exit 1; }
git clone -q --depth 1 -b ios-quelle https://github.com/lunera-browser/lunera-browser.git "$arbeit/ios" && cd "$arbeit/ios" || exit 1
curl -fsSL --retry 3 --max-time 120 -o "$arbeit/xg.zip" https://github.com/yonaskolb/XcodeGen/releases/latest/download/xcodegen.zip &&
  unzip -q "$arbeit/xg.zip" -d "$arbeit/xg" && "$arbeit/xg/xcodegen/bin/xcodegen" generate || exit 1
rt=$(bash tools/laufzeit.sh); echo "Simulator: $rt"; [ -n "$rt" ] || { xcrun simctl list runtimes; exit 1; }
typ=com.apple.CoreSimulator.SimDeviceType.iPhone-17
. tools/tests.sh; zuerst=("${iphone_zuerst[@]}"); dann=("${iphone_dann[@]}"); film_test=testGlasFilm
if [ "$art" = ipad ]; then typ=$(bash tools/ipad.sh); zuerst=("${ipad_zuerst[@]}"); dann=("${ipad_dann[@]}"); film_test=testPadGlasFilm; fi
# Sonst gilt die Tastatur des Macs als angeschlossen und die Bildschirmtastatur bleibt weg.
defaults write com.apple.iphonesimulator ConnectHardwareKeyboard -bool false
geraet=$(xcrun simctl create Lunera-Bilder "$typ" "$rt") || exit 1
python3 demo/server.py 8080 >"$ziel/log/server.log" 2>&1 & server=$!
{ xcrun simctl boot "$geraet"; lim 400 xcrun simctl bootstatus "$geraet" -b >/dev/null
  xcrun simctl status_bar "$geraet" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
  xcrun simctl spawn "$geraet" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true; } & hoch=$!
lim "$(rest)" xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$geraet" -derivedDataPath dd ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO \
  build-for-testing >"$ziel/log/bau.log" 2>&1 || { grep -E 'error:' "$ziel/log/bau.log" | sort -u; tail -5 "$ziel/log/bau.log"; exit 1; }
wait $hoch; echo "Bau und Start: $SECONDS s"
export TEST_RUNNER_SHOTS="$ziel/bilder"
ok=0
# Zwei Aufrufe: Innerhalb eines Aufrufs bestimmt XCTest die Reihenfolge selbst. Die zweite Gruppe entscheidet nicht ueber das Ergebnis.
teste() {
  local n=$1 s; shift; s=$(($(rest) - fuer_ipa)); [ $s -ge 60 ] || { echo "$n ausgelassen, Zeit zu knapp" | tee -a "$ziel/log/kurz.txt"; return 1; }
  lim "$s" xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$geraet" -derivedDataPath dd -parallel-testing-enabled NO \
    $(nur "$@") CODE_SIGNING_ALLOWED=NO test-without-building >"$ziel/log/tests-$n.log" 2>&1
  grep -E "Test Case .*(passed|failed)|error:|Ladezeit" "$ziel/log/tests-$n.log" | cut -c1-500 | tee -a "$ziel/log/kurz.txt"
  s=$(grep -cE "Test Case .* passed" "$ziel/log/tests-$n.log"); echo "$n bestanden: $s von $#" | tee -a "$ziel/log/kurz.txt"
  [ "$s" = $# ]
}
teste zuerst "${zuerst[@]}" || ok=1
teste dann "${dann[@]}"
# Video vom Glas, nur wenn danach noch Zeit fuer die .ipa bleibt. Es entscheidet nicht ueber das Ergebnis.
if [ "$(rest)" -gt $((fuer_ipa + 130)) ]; then
  perl -e '$SIG{INT} = "DEFAULT"; exec @ARGV' xcrun simctl io "$geraet" recordVideo --codec h264 --force "$ziel/bilder/glas-film.mp4" >"$ziel/log/film.log" 2>&1 & film=$!
  lim 120 xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$geraet" -derivedDataPath dd -parallel-testing-enabled NO \
    -only-testing:LuneraUITests/AppTests/$film_test CODE_SIGNING_ALLOWED=NO test-without-building >>"$ziel/log/film.log" 2>&1 && echo "Video fertig" || echo "Video unvollstaendig"
  kill -INT $film 2>/dev/null; for _ in $(seq 20); do kill -0 $film 2>/dev/null || break; sleep 1; done; kill -9 $film 2>/dev/null; wait $film 2>/dev/null
else echo "Video ausgelassen, Zeit zu knapp"; fi | tee -a "$ziel/log/kurz.txt"
echo "Bilder: $(ls "$ziel/bilder" | wc -l | tr -d ' '), Dauer: $SECONDS s" | tee -a "$ziel/log/kurz.txt"
if lim "$(rest)" xcodebuild -project Lunera.xcodeproj -scheme Lunera -configuration Release -sdk iphoneos -destination 'generic/platform=iOS' \
  -derivedDataPath dd-ipa CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY= build >"$ziel/log/ipa.log" 2>&1 &&
  bash tools/ipa.sh dd-ipa/Build/Products/Release-iphoneos/Lunera.app "$ziel/ipa" >"$ziel/log/ipa-inhalt.txt" 2>&1; then
  echo ".ipa gebaut nach $SECONDS s" | tee -a "$ziel/log/kurz.txt"
else
  rm -f "$ziel/ipa/"*; echo ".ipa fehlt nach $SECONDS s" | tee -a "$ziel/log/kurz.txt"; grep -E 'error:' "$ziel/log/ipa.log" | sort -u; ok=1
fi
exit $ok
