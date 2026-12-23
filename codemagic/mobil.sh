#!/bin/bash
# mobil.sh <ergebnisordner> [sekunden]: einmal bauen, dann iPad, iPhone und unsignierte .ipa. Das Wichtigste zuerst, der Rest nur bei uebriger Zeit.
# Bilder schreibt der Test selbst sofort in den Ergebnisordner. Bei einem Baufehler ist sofort Schluss.
set -uo pipefail
mkdir -p "$1"; ziel="$(cd "$1" && pwd)"; grenze="${2:-1050}"; fuer_ipa=140; mindestens=240; wechsel=60; laeuft=; SECONDS=0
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
# zeit <reserve> <mindestens>: Rest ohne Reserve, aber die Mindestzeit geht der Reserve vor
zeit() { local r=$(($(rest) - 15)) z=$(($(rest) - $1)); [ $z -lt $2 ] && z=$2; [ $z -gt $r ] && z=$r; echo $z; }
# lim <sekunden> <befehl>...: danach beenden, nach 5 s hart
lim() { perl -e '$s = shift; $p = fork; if (!$p) { exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", $p) : kill("TERM", $p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; exit($n ? 142 : $? >> 8 || ($? ? 1 : 0))' "$@"; }
hoch() {
  xcrun simctl boot "$1"; lim 400 xcrun simctl bootstatus "$1" -b >/dev/null
  xcrun simctl status_bar "$1" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
  xcrun simctl spawn "$1" defaults write com.apple.keyboard.preferences DidShowContinuousPathIntroduction -bool true
}
# an <geraet> <art>: genau ein Simulator zugleich, zwei bremsen sich gegenseitig aus
an() {
  [ "$laeuft" = "$1" ] && return
  [ -n "$laeuft" ] && lim 60 xcrun simctl shutdown "$laeuft" >/dev/null 2>&1
  laeuft=$1; hoch "$1" >"$L/start-$2.log" 2>&1
}
# tests <iphone|ipad> <geraet> <hoechstens Sekunden> <Test>...
tests() {
  local art=$1 g=$2 s=$3 t p="$L/tests-$1-$4.log"; shift 3
  # Ein umbenannter Test darf nicht den ganzen Aufruf scheitern lassen
  for t in "$@"; do shift; if grep -q "func $t()" UITests/AppTests.swift; then set -- "$@" "$t"; else sag "Test fehlt in ios-quelle: $t"; ok=1; fi; done
  [ $# -gt 0 ] || return 1
  [ "$s" -ge 40 ] || { sag "$art ausgelassen, Zeit zu knapp: $*"; return 1; }
  sag "$art, hoechstens $s s: $*"
  TEST_RUNNER_SHOTS="$B/$art" lim "$s" xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$g" -derivedDataPath dd -parallel-testing-enabled NO \
    $(nur "$@") CODE_SIGNING_ALLOWED=NO test-without-building >"$p" 2>&1
  grep -E "Test Case .*(passed|failed)|error:|Ladezeit" "$p" | cut -c1-500 | tee -a "$L/kurz.txt"
  t=$(grep -cE "Test Case .* passed" "$p"); sag "$art bestanden: $t von $#"
  # Nach einer Zeitgrenze darf nichts im Simulator weiterlaufen
  for a in lu.lunera.browser lu.lunera.browser.uitests.xctrunner; do xcrun simctl terminate "$g" $a >/dev/null 2>&1; done
  [ "$t" = $# ]
}
film() {
  local art=$1 g=$2 pid s=100; [ "$(rest)" -gt 210 ] && s=${4:-100}
  [ "$(rest)" -gt 130 ] || { sag "Video $art ausgelassen, Zeit zu knapp"; return; }
  # Im Hintergrund wird INT sonst ignoriert, dann bliebe das Video unvollstaendig
  perl -e '$SIG{INT} = "DEFAULT"; exec @ARGV' xcrun simctl io "$g" recordVideo --codec h264 --force "$B/$art/glas-film.mp4" >"$L/film-$art.log" 2>&1 & pid=$!
  tests "$art" "$g" $s "$3" && sag "Video $art fertig" || sag "Video $art unvollstaendig"
  # simctl schliesst die Datei bei INT sauber ab, darf aber nicht den Lauf aufhalten
  kill -INT $pid; for a in $(seq 20); do kill -0 $pid 2>/dev/null || break; sleep 1; done; kill -9 $pid 2>/dev/null; wait $pid 2>/dev/null
}

[ "$(xcodebuild -version | awk 'NR==1{print int($2)}')" = 26 ] || { echo "Xcode 26 fehlt"; exit 1; }
git clone -q --depth 1 -b ios-quelle https://github.com/lunera-browser/lunera-browser.git "$arbeit/ios" && cd "$arbeit/ios" || exit 1
sag "ios-quelle: $(git log -1 --format='%H %cI %s')"
curl -fsSL --retry 3 --max-time 120 -o "$arbeit/xg.zip" https://github.com/yonaskolb/XcodeGen/releases/latest/download/xcodegen.zip &&
  unzip -q "$arbeit/xg.zip" -d "$arbeit/xg" && "$arbeit/xg/xcodegen/bin/xcodegen" generate || exit 1
rt=$(bash tools/laufzeit.sh); sag "Simulator: $rt"; [ -n "$rt" ] || { xcrun simctl list runtimes; exit 1; }
iphone=$(xcrun simctl create Lunera-iPhone com.apple.CoreSimulator.SimDeviceType.iPhone-17 "$rt") || exit 1
ipad=$(xcrun simctl create Lunera-iPad "$(bash tools/ipad.sh)" "$rt") || { ipad=; sag "Kein iPad-Simulator"; ok=1; }
. tools/tests.sh || exit 1
python3 demo/server.py 8080 >"$L/server.log" 2>&1 & server=$!
if [ -n "$ipad" ]; then erst=$ipad; an=ipad; else erst=$iphone; an=iphone; fi
laeuft=$erst; hoch "$erst" >"$L/start-$an.log" 2>&1 & h=$!
lim $(($(rest) - fuer_ipa)) xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$erst" -derivedDataPath dd ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO \
  build-for-testing >"$L/bau.log" 2>&1 || { sag "Baufehler"; grep -E 'error:' "$L/bau.log" | sort -u | tee -a "$L/kurz.txt"; tail -5 "$L/bau.log"; exit 1; }
sag "Gebaut"; wait $h; sag "$an bereit"

if [ -n "$ipad" ]; then tests ipad "$ipad" $(zeit $((fuer_ipa + wechsel + mindestens)) $mindestens) "${ipad_zuerst[@]}" || ok=1; fi
an "$iphone" iphone; sag "iPhone bereit"
tests iphone "$iphone" $(zeit $fuer_ipa $mindestens) "${iphone_zuerst[@]}" || ok=1
# Waehrend die .ipa baut, startet schon das iPad fuer den zweiten Teil
h=; [ -n "$ipad" ] && [ "$(rest)" -gt $((fuer_ipa + 60)) ] && { lim 60 xcrun simctl shutdown "$iphone" >/dev/null 2>&1; laeuft=$ipad; hoch "$ipad" >"$L/start-ipad2.log" 2>&1 & h=$!; }
if lim $(($(rest) > 20 ? $(rest) : 20)) xcodebuild -project Lunera.xcodeproj -scheme Lunera -configuration Release -sdk iphoneos -destination 'generic/platform=iOS' \
  -derivedDataPath dd-ipa CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY= build >"$L/ipa.log" 2>&1 &&
  bash tools/ipa.sh dd-ipa/Build/Products/Release-iphoneos/Lunera.app "$ziel/ipa" >"$L/ipa-inhalt.txt" 2>&1; then sag ".ipa gebaut"
else rm -f "$ziel/ipa/"*; sag ".ipa fehlt"; grep -E 'error:' "$L/ipa.log" | sort -u; ok=1; fi

# Ab hier nur, was noch in die Zeit passt. Es entscheidet nicht ueber das Ergebnis.
rot=$ok
if [ -n "$h" ]; then wait $h; tests ipad "$ipad" $(($(rest) - 15)) "${ipad_dann[@]}"; fi
if [ "$(rest)" -gt 120 ]; then an "$iphone" iphone; tests iphone "$iphone" $(($(rest) - 15)) "${iphone_dann[@]}"; fi
if [ "$(rest)" -gt 130 ]; then an "$iphone" iphone; film iphone "$iphone" testGlasFilm; fi
if [ -n "$ipad" ] && [ "$(rest)" -gt 190 ]; then an "$ipad" ipad; film ipad "$ipad" testPadGlasFilm 180; fi
sag "Ende, Ergebnis $rot"; exit $rot
