#!/bin/bash
# kurztest.sh <ergebnisordner> [sekunden]: Pflichttest der App im Simulator, erst iPhone, dann iPad. Baut keine .ipa.
# STAND: Commit der App. Der Test liegt daneben in KurzTest.swift und kommt nur fuer diesen Lauf dazu.
set -uo pipefail
hier="$(cd "$(dirname "$0")" && pwd)"; mkdir -p "$1"; ziel="$(cd "$1" && pwd)"; grenze="${2:-780}"; SECONDS=0
: "${STAND:?STAND fehlt}"
B="$ziel/bilder"; L="$ziel/log"; mkdir -p "$B/iphone" "$B/ipad" "$L"
arbeit="$(mktemp -d "${TMPDIR:-/tmp}/lunera-kurz.XXXXXX")"; server= iphone= ipad= ok=0
sag() { echo "$SECONDS s: $*" | tee -a "$L/kurz.txt"; }
ende() {
  trap - EXIT; [ -n "$server" ] && kill "$server" 2>/dev/null
  sag "Bilder iPhone $(ls "$B/iphone" | wc -l | tr -d ' '), iPad $(ls "$B/ipad" | wc -l | tr -d ' ')"
  for g in $iphone $ipad; do xcrun simctl delete "$g" >/dev/null 2>&1; done; cd /; rm -rf "$arbeit"
}
trap ende EXIT; trap 'exit 1' TERM INT
rest() { local r=$((grenze - SECONDS)); [ $r -gt 5 ] && echo $r || echo 5; }
# lim <sekunden> <befehl>...: danach beenden, nach 5 s hart
lim() { perl -e '$s = shift; $p = fork; if (!$p) { exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", $p) : kill("TERM", $p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; exit($n ? 142 : $? >> 8 || ($? ? 1 : 0))' "$@"; }
hoch() {
  xcrun simctl boot "$1"; lim "$(rest)" xcrun simctl bootstatus "$1" -b >/dev/null
  xcrun simctl status_bar "$1" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
  xcrun simctl spawn "$1" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true
}
# teste <iphone|ipad> <geraet> <hoechstens>
teste() {
  local art=$1 g=$2 s=$(($(rest) - 15)) p="$L/$1.log" t r=0
  [ $s -gt "$3" ] && s=$3
  [ $s -ge 90 ] || { sag "$art: ausgelassen, Zeit zu knapp"; return 1; }
  TEST_RUNNER_SHOTS="$B/$art" lim "$s" xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$g" -derivedDataPath dd -parallel-testing-enabled NO \
    -only-testing:LuneraUITests/KurzTest CODE_SIGNING_ALLOWED=NO test-without-building >"$p" 2>&1
  grep -E "error:|Ladezeit" "$p" | cut -c1-400 | tee -a "$L/kurz.txt"
  for t in testEinsHell testZweiDunkel; do
    if grep -qE "Test Case .*$t.* passed" "$p"; then sag "$art $t: bestanden"; else sag "$art $t: nicht bestanden"; r=1; fi
  done
  return $r
}

[ "$(xcodebuild -version | awk 'NR==1{print int($2)}')" = 26 ] || { sag "Xcode 26 fehlt"; exit 1; }
mkdir "$arbeit/ios" && cd "$arbeit/ios" && git init -q && git fetch -q --depth 1 https://github.com/lunera-browser/lunera-browser.git "$STAND" &&
  git checkout -q FETCH_HEAD && [ "$(git rev-parse HEAD)" = "$STAND" ] || { sag "Stand $STAND nicht geladen"; exit 1; }
sag "App: $(git log -1 --format='%H %s')"
cp "$hier/KurzTest.swift" UITests/ || exit 1
curl -fsSL --retry 3 --max-time 120 -o "$arbeit/xg.zip" https://github.com/yonaskolb/XcodeGen/releases/latest/download/xcodegen.zip &&
  unzip -q "$arbeit/xg.zip" -d "$arbeit/xg" && "$arbeit/xg/xcodegen/bin/xcodegen" generate >"$L/projekt.log" 2>&1 || { sag "Projekt nicht erzeugt"; exit 1; }
rt=$(bash tools/laufzeit.sh); sag "Simulator: $rt"; [ -n "$rt" ] || exit 1
# Bildschirmtastatur statt der angeschlossenen Tastatur, vor dem Start des Simulators
defaults write com.apple.iphonesimulator ConnectHardwareKeyboard -bool false
iphone=$(xcrun simctl create Lunera-iPhone com.apple.CoreSimulator.SimDeviceType.iPhone-17 "$rt") || exit 1
ipad=$(xcrun simctl create Lunera-iPad "$(bash tools/ipad.sh)" "$rt") || { ipad=; sag "Kein iPad-Simulator"; ok=1; }
python3 demo/server.py 8080 >"$L/server.log" 2>&1 & server=$!
hoch "$iphone" >"$L/start-iphone.log" 2>&1 & h=$!
lim 400 xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$iphone" -derivedDataPath dd ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO \
  build-for-testing >"$L/bau.log" 2>&1 || { sag "Baufehler"; grep -E 'error:' "$L/bau.log" | sort -u | tee -a "$L/kurz.txt"; tail -5 "$L/bau.log"; exit 1; }
sag "Gebaut"; wait $h; sag "iPhone bereit"
teste iphone "$iphone" 300 || ok=1
if [ -n "$ipad" ]; then
  lim 40 xcrun simctl shutdown "$iphone" >/dev/null 2>&1
  hoch "$ipad" >"$L/start-ipad.log" 2>&1; sag "iPad bereit"
  teste ipad "$ipad" 300 || ok=1
fi
sag "Ende, Ergebnis $ok"; exit $ok
