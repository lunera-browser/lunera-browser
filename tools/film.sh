#!/bin/bash
# Nimmt die Filme fuer iPhone und iPad auf, im Klon aufrufen: film.sh <ergebnisordner> [sekunden]
# Hell zuerst. Jeder Film ist eine eigene Datei und liegt sofort im Ergebnisordner. Es laeuft immer nur ein Simulator.
set -uo pipefail
mkdir -p "$1"; ziel="$(cd "$1" && pwd)"; grenze="${2:-1080}"; SECONDS=0
cd "$(dirname "$0")/.." || exit 1
L="$ziel/log"; mkdir -p "$L"; laeuft= iphone= ipad= ok=0
sag() { echo "$SECONDS s: $*" | tee -a "$L/kurz.txt"; }
rest() { echo $((grenze - SECONDS)); }
# lim <sekunden> <befehl>...: danach beenden, nach 5 s hart
lim() { perl -e '$s = shift; $p = fork; if (!$p) { exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", $p) : kill("TERM", $p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; exit($n ? 142 : $? >> 8 || ($? ? 1 : 0))' "$@"; }
ende() { trap - EXIT; for g in $iphone $ipad; do lim 30 xcrun simctl delete "$g" >/dev/null 2>&1; done; }
trap ende EXIT; trap 'exit 1' TERM INT
hoch() {
  xcrun simctl boot "$1"; lim 240 xcrun simctl bootstatus "$1" -b >/dev/null
  xcrun simctl status_bar "$1" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
}
an() {
  [ "$laeuft" = "$1" ] && return
  [ -n "$laeuft" ] && lim 60 xcrun simctl shutdown "$laeuft" >/dev/null 2>&1
  laeuft=$1; hoch "$1" >>"$L/start.log" 2>&1
}
# film <datei> <geraet> <Test> <hoechstens Sekunden>
film() {
  local n=$1 g=$2 t=$3 je=$4 pid s p="$L/$1.log"
  [ -n "$g" ] || { sag "$n ausgelassen, Geraet fehlt"; ok=1; return; }
  [ "$(rest)" -ge 110 ] || { sag "$n ausgelassen, Zeit zu knapp"; ok=1; return; }
  an "$g"; s=$(($(rest) - 25)); [ $s -gt "$je" ] && s=$je
  [ $s -ge 60 ] || { sag "$n ausgelassen, Zeit zu knapp"; ok=1; return; }
  # Hintergrundbefehle ignorieren INT sonst, dann waere das Video nicht abgeschlossen.
  perl -e '$SIG{INT} = "DEFAULT"; exec @ARGV' xcrun simctl io "$g" recordVideo --codec h264 --force "$ziel/$n.mp4" >"$L/$n-aufnahme.log" 2>&1 & pid=$!
  for _ in $(seq 10); do grep -qi "recording started" "$L/$n-aufnahme.log" && break; sleep 1; done
  echo "Aufnahme ab Uhr $(date +%s)" >"$L/$n-zeiten.txt"
  sag "$n, hoechstens $s s"
  lim $s xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$g" -derivedDataPath dd -parallel-testing-enabled NO \
    "-only-testing:LuneraUITests/FilmTests/$t" CODE_SIGNING_ALLOWED=NO test-without-building >"$p" 2>&1
  # simctl schliesst die Datei bei INT sauber ab
  kill -INT $pid 2>/dev/null; for _ in $(seq 20); do kill -0 $pid 2>/dev/null || break; sleep 1; done; kill -9 $pid 2>/dev/null; wait $pid 2>/dev/null
  for a in lu.lunera.browser lu.lunera.browser.uitests.xctrunner; do xcrun simctl terminate "$g" $a >/dev/null 2>&1; done
  grep "Filmzeit" "$p" >>"$L/$n-zeiten.txt"
  grep -E "Test Case .*(passed|failed)|error:|abgebrochen" "$p" | cut -c1-400 | tee -a "$L/kurz.txt"
  if grep -q "Test Case .* passed" "$p" && [ -s "$ziel/$n.mp4" ]; then sag "$n vollstaendig"; else sag "$n unvollstaendig"; ok=1; fi
}

[ "$(xcodebuild -version | awk 'NR==1{print int($2)}')" = 26 ] || { sag "Xcode 26 fehlt"; exit 1; }
sag "Stand: $(git log -1 --format='%H %s')"
xg="$(mktemp -d "${TMPDIR:-/tmp}/lunera-xg.XXXXXX")"
curl -fsSL --retry 3 --max-time 120 -o "$xg/xg.zip" https://github.com/yonaskolb/XcodeGen/releases/latest/download/xcodegen.zip &&
  unzip -q "$xg/xg.zip" -d "$xg" && "$xg/xcodegen/bin/xcodegen" generate >"$L/projekt.log" 2>&1 || { sag "Projekt nicht erzeugt"; exit 1; }
rt=$(bash tools/laufzeit.sh); sag "Simulator: $rt"; [ -n "$rt" ] || exit 1
iphone=$(xcrun simctl create Lunera-iPhone com.apple.CoreSimulator.SimDeviceType.iPhone-17 "$rt") || exit 1
ipad=$(xcrun simctl create Lunera-iPad "$(bash tools/ipad.sh)" "$rt") || ipad=
erst=${ipad:-$iphone}; laeuft=$erst; hoch "$erst" >>"$L/start.log" 2>&1 & h=$!
lim 500 xcodebuild -project Lunera.xcodeproj -scheme Lunera -destination "id=$erst" -derivedDataPath dd ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO \
  build-for-testing >"$L/bau.log" 2>&1 || { sag "Baufehler"; grep -E 'error:' "$L/bau.log" | sort -u | tee -a "$L/kurz.txt"; tail -5 "$L/bau.log"; exit 1; }
sag "Gebaut"; wait $h; sag "Simulator bereit"
# Faellt etwas weg, dann das Ende der Liste.
film film-ipad-hell "$ipad" testFilmIPad 260
film film-iphone-hell "$iphone" testFilmIPhone 260
film film-ipad-dunkel "$ipad" testFilmIPadDunkel 150
film film-iphone-dunkel "$iphone" testFilmIPhoneDunkel 150
sag "Ende, Ergebnis $ok"; exit $ok
