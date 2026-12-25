#!/bin/bash
# mac15.sh: fertige DMG auf einem Leihrechner pruefen, nichts bauen. Reihenfolge: ueber 0.9.4 mit Ausfuellen, install, Update von 0.9.4 mit 12 normalen Enden, zuletzt die absichtliche Blockade.
# Haelt beim ersten echten Fehler an. Alles steht im Protokoll, bei einem Fehler auch bis zu drei kleine Bilder (Base64).
set -uo pipefail
H=$(cd "$(dirname "$0")" && pwd); SOLL=${SOLL_MACOS:-15}; NEU=0.9.5; ANFANG=$(date +%s); BIS=$((ANFANG + ${MINUTEN:-22} * 60)); ERG=
SHA=3c8e5613623e5ae17b76df586a641e373863caa062e64f492d63086891a3c0b3; VON=https://download.lunera.lu/Lunera-$NEU-macos-universal.dmg
h() { echo; echo "== $(date +%T) $* (Minute $(( ($(date +%s) - ANFANG) / 60 )))"; }
merke() { ERG="$ERG$1"$'\n'; echo ">>> $1"; }
ende() { h Ergebnis; printf '%s' "$ERG"; echo "Dauer: $(( $(date +%s) - ANFANG )) s"; exit "$1"; }
h Rechner; sw_vers; uname -m; sysctl -n machdep.cpu.brand_string
[ "$(sw_vers -productVersion | cut -d. -f1)" = "$SOLL" ] || { echo "ABBRUCH: falsches macOS, gebraucht wird $SOLL"; exit 1; }
[ "${CI:-}" = true ] || { echo "nur auf Leihrechnern"; exit 1; }
W=$(mktemp -d); V=$W/ergebnis; mkdir -p "$V" "$W/mnt" "$W/alt"
lim() { perl -e '$s = shift; $p = fork; if (!$p) { setpgrp(0, 0); exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", -$p) : kill("TERM", -$p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; $c = $?; kill("KILL", -$p) if $n; exit($n ? 142 : $c >> 8 || ($c ? 1 : 0))' "$@"; }
bilder() {
  local f i=0
  for f in $(find "$V" -name '*.png' -size +2k -exec stat -f '%m %N' {} + 2> /dev/null | sort -rn | cut -d' ' -f2- | head -3); do
    i=$((i + 1)); lim 30 /usr/bin/sips -Z 800 -s format jpeg -s formatOptions 35 "$f" --out "$W/b$i.jpg" > /dev/null 2>&1 || continue
    echo "BILD-ANFANG $(basename "$f") $(shasum -a 256 "$W/b$i.jpg" | cut -c1-16)"; base64 -i "$W/b$i.jpg" | fold -w 160; echo BILD-ENDE
  done
}
stopp() { merke "FEHLER $1"; h "Fehlerbilder"; bilder; ende 1; }

h "DMG laden"
curl -fsSL --retry 3 --max-time 240 -o "$W/neu.dmg" "$VON" || stopp "DMG nicht geladen"
IST=$(shasum -a 256 "$W/neu.dmg" | cut -d' ' -f1); echo "DMG geprueft: $IST, erwartet: $SHA"; [ "$IST" = $SHA ] || stopp "falsche Pruefsumme"
lim 90 /usr/bin/hdiutil verify "$W/neu.dmg" 2>&1 | grep VALID || stopp "hdiutil verify"
lim 90 /usr/bin/hdiutil attach "$W/neu.dmg" -nobrowse -readonly -mountpoint "$W/mnt" > /dev/null || stopp "DMG nicht eingehaengt"
APP=/Applications/Lunera.app; rm -rf "$APP"; ditto "$W/mnt/Lunera.app" "$APP" || stopp "Kopie nach Programme"; lim 60 /usr/bin/hdiutil detach "$W/mnt" -quiet
merke "ok DMG: Pruefsumme, hdiutil verify, Kopie nach Programme"

# teil <name> <fall> <hoechstens s> <Umgebung>...: ein Update-Weg. 0 bestanden, 1 echter Fehler, 2 nur die Blockade, 3 nur Ausfuellen ohne aktives Fenster
teil() {
  local n=$1 fall=$2 s=$3 r p=$W/$1.txt schlecht rest; shift 3; rest=$((BIS - $(date +%s))); [ $s -gt $rest ] && s=$rest; [ $s -ge 200 ] || { echo "keine Zeit mehr"; return 1; }
  h "$n"; env "$@" FALL="$fall" GRENZE=$((s - 90)) LUNERA_ALT="$W/alt" LUNERA_OHNE_SCHIRM=1 LUNERA_BLEIBT=1 bash "$H/update95.sh" "$APP" $NEU "$V/$n" "$s" 2>&1 | tee "$p"; r=${PIPESTATUS[0]}
  grep -E "^Update: [0-9]+ von" "$p" || return 1
  [ $r = 0 ] && return 0
  schlecht=$(grep -E "^NEIN" "$p"); [ -n "$schlecht" ] || return 1
  echo "$schlecht" | grep -qvE "^NEIN +Update: (Beenden waehrend der Zugriff haengt|danach alles da|danach Beenden)" || return 2
  [ "$(echo "$schlecht" | grep -c .)" = 1 ] && echo "$schlecht" | grep -q "Update: Ausfuellen" && grep "^FENSTER" "$p" | tail -n1 | grep -q False && return 3
  return 1
}
zahl() { grep -hE "^Update: [0-9]+ von" "$W/$1.txt" | tail -n1; }

teil ueber ueber 540 LUNERA_OHNE_HAENGER=1; r=$?
if [ $r = 3 ]; then merke "HINWEIS ueber 0.9.4: Fenster war nicht vorn, ein zweiter Versuch"; teil ueber ueber 540 LUNERA_OHNE_HAENGER=1; r=$?; fi
[ $r = 0 ] || stopp "Update 0.9.2, 0.9.4, $NEU: $(zahl ueber)"
merke "ok Update 0.9.2, 0.9.4, $NEU mit Ausfuellen: $(zahl ueber)"

h install; P=$APP/Contents; f=
codesign --verify --deep --strict --verbose=1 "$APP"; r=$?; echo "codesign: $r"; [ $r = 0 ] || f="$f codesign"
for a in x86_64 arm64; do codesign --verify --deep --strict --arch $a "$APP"; r=$?; echo "codesign $a: $r"; [ $r = 0 ] || f="$f codesign-$a"; done
codesign -dv "$APP" 2>&1 | grep -E "^(Identifier|Signature|TeamIdentifier)"
for x in lumen XUL; do v=" $(lipo -archs "$P/MacOS/$x") "; echo "$x:$v"; case "$v" in *" x86_64 "*) ;; *) f="$f $x-x86_64" ;; esac; case "$v" in *" arm64 "*) ;; *) f="$f $x-arm64" ;; esac; done
v=$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$P/Info.plist"); echo "Version $v"; [ "$v" = $NEU ] || f="$f Version"
python3 -I "$H/pruefe-sprachdateien.py" "$P/Resources/browser/omni.ja" || f="$f Sprachdateien"
echo "Gatekeeper (Ablehnung ist ohne Apple-Signatur erwartet):"; lim 60 /usr/sbin/spctl -a -t exec -vv "$APP" 2>&1 | head -3
cat > "$W/fenster.swift" <<'S'
import CoreGraphics
let w = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? []
print(w.filter { (($0[kCGWindowOwnerName as String] as? String) ?? "").lowercased().hasPrefix("lun") && (($0[kCGWindowBounds as String] as? [String: Double])?["Width"] ?? 0) > 300 }.count)
S
swiftc -O "$W/fenster.swift" -o "$W/fenster" || f="$f Fensterprobe"
for i in 1 2; do
  lim 45 /usr/bin/open "$APP" || f="$f open-$i"; n=0; for s in $(seq 40); do sleep 1; n=$("$W/fenster"); [ "${n:-0}" -gt 0 ] && break; done
  p=$(pgrep -x lumen | head -1); echo "Start $i: Prozess ${p:+da}, Fenster ${n:-0} nach $s s"; { [ -n "$p" ] && [ "${n:-0}" -gt 0 ]; } || f="$f Start-$i"
  [ -z "$p" ] || lim 60 /usr/bin/vmmap --summary "$p" 2> /dev/null | grep "Code Type"
  sleep 8; pkill -TERM -x lumen; for s in $(seq 20); do pgrep -x lumen > /dev/null || break; sleep 1; done; pgrep -x lumen > /dev/null && { f="$f Ende-$i"; pkill -9 -x lumen; }; sleep 2
done
ls "$HOME/Library/Logs/DiagnosticReports" 2> /dev/null | grep -iE "lum|lun|plugin" && f="$f Absturzbericht" || echo "keine Absturzberichte"
[ -z "$f" ] || stopp "install:$f"
merke "ok install: codesign 0, beide Chips, Version, Sprachdateien, zwei Starts mit Fenster"

teil beenden 094 660 LUNERA_NORMAL=12; r=$?
case $r in 0) merke "ok Update von 0.9.4, 12 normale Enden, Blockade: $(zahl beenden)" ;; 2) merke "ok Update von 0.9.4 und 12 normale Enden; nur nach der absichtlichen Blockade: $(zahl beenden)" ;; *) stopp "Update von 0.9.4 mit Beenden: $(zahl beenden)" ;; esac
ende 0
