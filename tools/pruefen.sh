#!/bin/bash
# Baut fuer den Simulator, startet den Demo-Server und laesst alle Tests laufen.
set -uo pipefail
log=aus/log; bilder="$PWD/aus/bilder"
rt=$(xcrun simctl list runtimes -j | python3 -c "
import json,sys
r=[x for x in json.load(sys.stdin)['runtimes'] if x['isAvailable'] and x['platform']=='iOS']
print(sorted(r,key=lambda x:[int(v) for v in x['version'].split('.')])[-1]['identifier'])")
neu() { xcrun simctl create "$1" "$2" "$rt"; }
haupt=$(neu Lunera-Test com.apple.CoreSimulator.SimDeviceType.iPhone-17)
klein=$(neu Lunera-Klein com.apple.CoreSimulator.SimDeviceType.iPhone-SE-3rd-generation) || klein=
python3 demo/server.py 8080 >"$log/server.log" 2>&1 &
server=$!; trap "kill $server 2>/dev/null" EXIT
hoch() {
  local g="$1"
  xcrun simctl boot "$g"; xcrun simctl bootstatus "$g" -b >/dev/null
  xcrun simctl status_bar "$g" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
  xcrun simctl spawn "$g" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true || true
}
hoch "$haupt" & h1=$!
[ -n "$klein" ] && { hoch "$klein" & h2=$!; }
xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$haupt" -derivedDataPath dd build-for-testing CODE_SIGNING_ALLOWED=NO >"$log/simulator.log" 2>&1 || {
  grep -E 'error:' "$log/simulator.log" | sort -u; tail -5 "$log/simulator.log"; exit 1; }
wait $h1 ${h2:-}
export TEST_RUNNER_SHOTS="$bilder"
lauf() {
  local n="$1" g="$2"; shift 2
  xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$g" -derivedDataPath dd -parallel-testing-enabled NO -resultBundlePath "aus/$n.xcresult" \
    test-without-building CODE_SIGNING_ALLOWED=NO "$@" >"$log/$n.log" 2>&1
  local r=$?
  grep -E "Test Case .*(passed|failed)|error:|TEST " "$log/$n.log" | cut -c1-600 | tee "$log/$n-kurz.txt"
  return $r
}
ok=0; k=
if [ -n "$klein" ]; then lauf klein "$klein" -only-testing:LuneraUITests/AppTests/testKlein & k=$!; fi
lauf haupt "$haupt" -skip-testing:LuneraUITests/AppTests/testKlein || ok=1
if [ -n "$k" ]; then wait $k || ok=1; fi
ls "$bilder" | wc -l
exit $ok
