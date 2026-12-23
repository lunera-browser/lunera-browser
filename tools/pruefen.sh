#!/bin/bash
# Baut fuer den Simulator, startet den Demo-Server und laesst alle Tests laufen.
set -uo pipefail
log=aus/log; bilder="$PWD/aus/bilder"
rt=$(bash tools/laufzeit.sh)
neu() { xcrun simctl create "$1" "$2" "$rt"; }
haupt=$(neu Lunera-Test com.apple.CoreSimulator.SimDeviceType.iPhone-17)
klein=$(neu Lunera-Klein com.apple.CoreSimulator.SimDeviceType.iPhone-SE-3rd-generation) || klein=
ipad=$(neu Lunera-iPad "$(bash tools/ipad.sh)") || ipad=
python3 demo/server.py 8080 >"$log/server.log" 2>&1 &
server=$!; trap "kill $server 2>/dev/null" EXIT
hoch() {
  local g="$1"
  xcrun simctl boot "$g"; xcrun simctl bootstatus "$g" -b >/dev/null
  xcrun simctl status_bar "$g" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
  xcrun simctl spawn "$g" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true || true
}
hoch "$haupt" & h1=$!
xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$haupt" -derivedDataPath dd build-for-testing CODE_SIGNING_ALLOWED=NO >"$log/simulator.log" 2>&1 || {
  grep -E 'error:' "$log/simulator.log" | sort -u; tail -5 "$log/simulator.log"; exit 1; }
wait $h1
export TEST_RUNNER_SHOTS="$bilder"
lauf() {
  local n="$1" g="$2"; shift 2
  xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$g" -derivedDataPath dd -parallel-testing-enabled NO -resultBundlePath "aus/$n.xcresult" \
    -retry-tests-on-failure -test-iterations 2 test-without-building CODE_SIGNING_ALLOWED=NO "$@" >"$log/$n.log" 2>&1
  local r=$?
  grep -E "Test Case .*(passed|failed)|error:|TEST |Ladezeit" "$log/$n.log" | cut -c1-600 | tee "$log/$n-kurz.txt"
  return $r
}
# Nacheinander: zwei Simulatoren zugleich haben sich auf dem Intel-Mac gegenseitig ausgebremst.
ok=0
lauf haupt "$haupt" -skip-testing:LuneraUITests/AppTests/testKlein -skip-testing:LuneraUITests/AppTests/testGlasFilm || ok=1
if grep -q "Failed to initialize for UI testing" "$log/haupt.log"; then
  echo "Bedientests nicht gestartet, zweiter Anlauf"
  mv "$log/haupt.log" "$log/haupt-anlauf1.log"; mv aus/haupt.xcresult aus/haupt-anlauf1.xcresult
  xcrun simctl shutdown "$haupt"; hoch "$haupt"; sleep 20
  ok=0; lauf haupt "$haupt" -skip-testing:LuneraUITests/AppTests/testKlein -skip-testing:LuneraUITests/AppTests/testGlasFilm || ok=1
fi
# Video vom Glas, entscheidet nicht ueber das Ergebnis.
xcrun simctl io "$haupt" recordVideo --codec h264 --force "$bilder/glas-film.mp4" >"$log/film-aufnahme.log" 2>&1 & film=$!
lauf film "$haupt" -only-testing:LuneraUITests/AppTests/testGlasFilm || echo "Video unvollstaendig"
kill -INT $film 2>/dev/null; for _ in $(seq 20); do kill -0 $film 2>/dev/null || break; sleep 1; done; kill -9 $film 2>/dev/null; wait $film 2>/dev/null
xcrun simctl shutdown "$haupt"
if [ -n "$klein" ]; then
  hoch "$klein"
  lauf klein "$klein" -only-testing:LuneraUITests/AppTests/testKlein -only-testing:LuneraUITests/AppTests/testLeiste -only-testing:LuneraUITests/AppTests/testVieleSpaces || ok=1
  xcrun simctl shutdown "$klein"
else echo "Kleines iPhone fehlt"; ok=1; fi
if [ -n "$ipad" ]; then
  hoch "$ipad"
  p=LuneraUITests/AppTests
  lauf ipad "$ipad" -only-testing:LuneraTests -only-testing:$p/testPadLeiste -only-testing:$p/testPadEcke -only-testing:$p/testPadTastatur -only-testing:$p/testPadVoll || ok=1
else echo "iPad fehlt"; ok=1; fi
ls "$bilder" | wc -l
exit $ok
