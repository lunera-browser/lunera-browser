#!/bin/bash
# arm96.sh: fertige DMG 0.9.6 auf einem Apple-Chip pruefen, nichts bauen. Nur start und laden. Haelt beim ersten Fehler an, klickt in keine Abfrage von macOS.
# PROBE=<dmg>: Generalprobe auf GitHub mit vorhandener Datei, dort zaehlt auch ein Intel-Rechner
set -uo pipefail
H=$(cd "$(dirname "$0")" && pwd); NEU=0.9.6; ANFANG=$(date +%s); BIS=$((ANFANG + ${MINUTEN:-13} * 60)); ERG=
SHA=5b832ed3c355e7080c6c059a7f4baeb64f970123ea092a26258e01649eea93cb
h() { echo; echo "== $(date +%T) $* (Sekunde $(( $(date +%s) - ANFANG )))"; }
merke() { ERG="$ERG$1"$'\n'; echo ">>> $1"; }
ende() { h Ergebnis; printf '%s' "$ERG"; echo "Dauer: $(( $(date +%s) - ANFANG )) s"; exit "$1"; }
h Rechner; sw_vers; uname -m; sysctl -n machdep.cpu.brand_string
[ "${CI:-}" = true ] || { echo "nur auf Leihrechnern"; exit 1; }
CHIP=$(uname -m); [ "$CHIP" = arm64 ] || [ -n "${PROBE:-}" ] || { echo "ABBRUCH: kein Apple-Chip"; exit 1; }
W=$(mktemp -d); V=${AUS:-$PWD/ergebnis}; mkdir -p "$V" "$W/mnt"
/usr/bin/caffeinate -dimsu -t 900 & WACH=$!; trap 'kill $WACH 2> /dev/null; pkill -9 -x lumen' EXIT
lim() { perl -e '$s = shift; $p = fork; if (!$p) { setpgrp(0, 0); exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", -$p) : kill("TERM", -$p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; $c = $?; kill("KILL", -$p) if $n; exit($n ? 142 : $c >> 8 || ($c ? 1 : 0))' "$@"; }
bilder() {
  local f i=0
  for f in $(find "$V" -name '*.png' -size +2k -exec stat -f '%m %N' {} + 2> /dev/null | sort -rn | cut -d' ' -f2- | head -2); do
    i=$((i + 1)); lim 30 /usr/bin/sips -Z 800 -s format jpeg -s formatOptions 35 "$f" --out "$W/b$i.jpg" > /dev/null 2>&1 || continue
    echo "BILD-ANFANG $(basename "$f") $(shasum -a 256 "$W/b$i.jpg" | cut -c1-16)"; base64 -i "$W/b$i.jpg" | fold -w 160; echo BILD-ENDE
  done
}
stopp() { merke "FEHLER $1"; h "Fehlerbilder"; bilder; ls "$HOME/Library/Logs/DiagnosticReports" 2> /dev/null | tail -5; ende 1; }

h "DMG laden"
if [ -n "${PROBE:-}" ]; then cp "$PROBE" "$W/neu.dmg"; else curl -fsSL --retry 2 --max-time 150 -o "$W/neu.dmg" "${VON:?Adresse fehlt}" || stopp "DMG nicht geladen"; fi
IST=$(shasum -a 256 "$W/neu.dmg" | cut -d' ' -f1); echo "DMG geprueft: $IST, erwartet: $SHA"; [ "$IST" = $SHA ] || stopp "falsche Pruefsumme"
lim 90 /usr/bin/hdiutil verify "$W/neu.dmg" 2>&1 | grep VALID || stopp "hdiutil verify"
lim 60 /usr/bin/hdiutil attach "$W/neu.dmg" -nobrowse -readonly -mountpoint "$W/mnt" > /dev/null || stopp "DMG nicht eingehaengt"
APP=/Applications/Lunera.app; rm -rf "$APP"; ditto "$W/mnt/Lunera.app" "$APP" || stopp "Kopie nach Programme"; lim 60 /usr/bin/hdiutil detach "$W/mnt" -quiet
for a in x86_64 arm64; do lim 90 /usr/bin/codesign --verify --deep --strict --arch $a "$APP"; r=$?; echo "codesign $a: $r"; [ $r = 0 ] || stopp "codesign $a"; done
v=$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$APP/Contents/Info.plist"); echo "Version $v"; [ "$v" = $NEU ] || stopp "Version $v"
merke "ok DMG: Pruefsumme, hdiutil verify, Kopie nach Programme, Signatur beider Teile, Version $v"

h start
cat > "$W/fenster.swift" <<'S'
import CoreGraphics
let w = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []
print(w.filter { (($0[kCGWindowOwnerName as String] as? String) ?? "").lowercased().hasPrefix("lun") && (($0[kCGWindowBounds as String] as? [String: Double])?["Width"] ?? 0) > 300 }.count)
S
lim 90 /usr/bin/swiftc -O "$W/fenster.swift" -o "$W/fenster" || stopp "Fensterprobe nicht gebaut"
soll=ARM64; [ "$CHIP" = arm64 ] || soll=X86-64
for i in 1 2; do
  lim 45 /usr/bin/open "$APP" || stopp "Start $i: open"; n=0; for s in $(seq 60); do sleep 1; n=$("$W/fenster"); [ "${n:-0}" -gt 0 ] && break; done
  p=$(pgrep -x lumen | head -1); echo "Start $i: Prozess ${p:+da}, Fenster ${n:-0} nach $s s"; { [ -n "$p" ] && [ "${n:-0}" -gt 0 ]; } || stopp "Start $i: kein Fenster"
  c=$(lim 60 /usr/bin/vmmap --summary "$p" 2> /dev/null | grep "Code Type"); echo "$c"; case "$c" in *"$soll"*) ;; *) stopp "Start $i: laeuft nicht als $soll" ;; esac
  sleep 8; pgrep -x lumen > /dev/null || stopp "Start $i: laeuft nicht mehr"
  pkill -TERM -x lumen; for s in $(seq 30); do pgrep -x lumen > /dev/null || break; sleep 1; done; pgrep -x lumen > /dev/null && stopp "Start $i: beendet sich nicht"; echo "beendet nach $s s"; sleep 2
done
ls "$HOME/Library/Logs/DiagnosticReports" 2> /dev/null | grep -iE "^(lumen|lunera)" && stopp "Absturzbericht nach dem Start"
merke "ok start: zwei Starts mit Fenster als $soll, sauber beendet"

rest=$((BIS - $(date +%s))); [ $rest -ge 150 ] || stopp "laden: keine Zeit mehr"
h "laden, hoechstens $rest s"
LUNERA_OHNE_RECHTE=1 lim $rest python3 -u "$H/verify.py" --bin "$APP/Contents/MacOS/lumen" --lang en --out "$V/laden" --work "$W/laden/p" --only "Download-Feld,Download-Finder,Download-Dialog,Verlauf,Gegenprobe" 2>&1 | tee "$W/laden.txt"; r=${PIPESTATUS[0]}
echo "Ende: $r"; rm -rf "$V/laden/ohne-schatten" "$V/laden/render-2x"
gut=$(grep -cE "^ok +(Download-Feld|Download-Finder|Download-Dialog|Verlauf)" "$W/laden.txt")
[ "$gut" = 4 ] || stopp "laden: $gut von 4 bestanden, Ende $r"
[ $r = 0 ] || grep -qE "^(ok|NEIN) +Gegenprobe" "$W/laden.txt" || merke "HINWEIS Gegenprobe nicht fertig, Ende $r"
grep -qE "^NEIN" "$W/laden.txt" && stopp "laden: $(grep -E '^NEIN' "$W/laden.txt" | head -1 | cut -c1-160)"
ls "$HOME/Library/Logs/DiagnosticReports" 2> /dev/null | grep -iE "^(lumen|lunera)" && stopp "Absturzbericht nach laden"
merke "ok laden: 4 von 4; $(grep -E 'Gegenprobe' "$W/laden.txt" | tail -1 | cut -c1-170)"
ende 0
