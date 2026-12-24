#!/bin/bash
# Im Klon von ios-quelle aufrufen: kurztest.sh <ergebnisordner> [sekunden]
# Zuerst die unsignierte .ipa, danach aus demselben Commit der Pflichttest im Simulator, erst iPhone, dann iPad.
# Am Ende steht eine kleine Uebersicht aller Bilder als JPEG in einer base64-Zeile im Protokoll.
set -uo pipefail
mkdir -p "$1"; ziel="$(cd "$1" && pwd)"; grenze="${2:-1080}"; SECONDS=0
cd "$(dirname "$0")/.." || exit 1
B="$ziel/bilder"; L="$ziel/log"; mkdir -p "$B/iphone" "$B/ipad" "$L"
server= iphone= ipad= ok=0
sag() { echo "$SECONDS s: $*" | tee -a "$L/kurz.txt"; }
ende() {
  trap - EXIT; [ -n "$server" ] && kill "$server" 2>/dev/null
  # Auch nach einem Fehler, dann zeigt sie, was zu sehen war.
  if ls "$B"/*/*.png >/dev/null 2>&1 && lim 90 swift tools/bogen.swift "$ziel/uebersicht.jpg" "$B/iphone" "$B/ipad" >"$L/bogen.log" 2>&1; then
    echo BILD-ANFANG; base64 <"$ziel/uebersicht.jpg" | tr -d '\r\n'; echo; echo BILD-ENDE
  else sag "Keine Uebersicht der Bilder"; tail -n 3 "$L/bogen.log" 2>/dev/null; fi
  sag "Bilder iPhone $(ls "$B/iphone" | wc -l | tr -d ' '), iPad $(ls "$B/ipad" | wc -l | tr -d ' ')"
  for g in $iphone $ipad; do xcrun simctl delete "$g" >/dev/null 2>&1; done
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
# teste <iphone|ipad> <geraet> <hoechstens> <mindestens> <Test>...
teste() {
  local art=$1 g=$2 s=$(($(rest) - 15)) p="$L/$1-$5.log" t r=0 min=$4 nur=()
  [ $s -gt "$3" ] && s=$3; shift 4
  [ $s -ge "$min" ] || { sag "$art $*: ausgelassen, Zeit zu knapp"; return 1; }
  for t in "$@"; do nur+=("-only-testing:LuneraUITests/KurzTest/$t"); done
  TEST_RUNNER_SHOTS="$B/$art" lim "$s" xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$g" -derivedDataPath dd -parallel-testing-enabled NO \
    "${nur[@]}" CODE_SIGNING_ALLOWED=NO test-without-building >"$p" 2>&1
  grep -E "error:|Ladezeit" "$p" | cut -c1-400 | tee -a "$L/kurz.txt"
  for t in "$@"; do
    if grep -qE "Test Case .*$t.* passed" "$p"; then sag "$art $t: bestanden"; else sag "$art $t: nicht bestanden"; r=1; fi
  done
  return $r
}

sag "App: $(git log -1 --format='%H %s')"
# Waehlt auch Xcode 26 aus und erzeugt das Projekt.
. tools/xcode.sh || { sag "Xcode 26 fehlt"; exit 1; }
bash tools/kurz.sh "$ziel" 420 || { sag "Keine .ipa, deshalb kein Test"; exit 1; }
sag ".ipa: $(cd "$ziel/ipa" && shasum -a 256 *.ipa)"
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
teste iphone "$iphone" 300 90 testEinsHell testZweiDunkel || ok=1
# Dem iPad bleiben immer 420 Sekunden.
f=240; [ -z "$ipad" ] || [ $(($(rest) - 420)) -ge $f ] || f=$(($(rest) - 420))
teste iphone "$iphone" $f 90 testFuenfAdresse || ok=1
f=160; [ -z "$ipad" ] || [ $(($(rest) - 420)) -ge $f ] || f=$(($(rest) - 420))
teste iphone "$iphone" $f 60 testSechsAuswahl || ok=1
# Messungen ohne Einfluss auf das Ergebnis, nur solange dem iPad genug Zeit bleibt.
[ -z "$ipad" ] || teste iphone "$iphone" $(($(rest) - 420)) 90 testDreiSprung testVierChat
if [ -n "$ipad" ]; then
  lim 40 xcrun simctl shutdown "$iphone" >/dev/null 2>&1
  hoch "$ipad" >"$L/start-ipad.log" 2>&1; sag "iPad bereit"
  teste ipad "$ipad" 330 90 testEinsHell testZweiDunkel || ok=1
  teste ipad "$ipad" 160 60 testSechsAuswahl || ok=1
  teste ipad "$ipad" 200 90 testVierChat
fi
sag "Ende, Ergebnis $ok"; exit $ok
