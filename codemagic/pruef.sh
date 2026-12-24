#!/bin/bash
# pruef.sh <holen|start|funktion|update|menue|fazit>: fertige DMG pruefen, nichts bauen. Schritte fuer codemagic.yaml, Aufruf im geklonten Ordner
# Jeder Teil legt sein Ergebnis sofort als zip nach ergebnis/. Ein Fehler steht in ergebnis/kurz.txt und haelt die anderen Teile nicht auf.
set -uo pipefail
L=$PWD/.github/lunera; E=$PWD/ergebnis; W=$PWD/pruefung; mkdir -p "$E" "$W"
NEU=${NEU:-0.9.4}; ALT=0.9.2
SHA=0f07f1883980d92a03edd1f9977603b2ce76895c8e92a8568535686f4bddb488; VON=https://download.lunera.lu/Lunera-$NEU-macos-universal.dmg
SHA_ALT=ad038ab89de462c5c4f7279b890e814d564825c99fc346751de4d33b8482a8f2; VON_ALT=https://download.lunera.lu/Lunera-$ALT-macos-universal.dmg
APP=$W/neu/Lunera.app; APP_ALT=$W/alt/Lunera.app
[ -f "$W/beginn" ] || date +%s > "$W/beginn"
# Selbst gesetztes Ende vor der Grenze von Codemagic, damit alles noch abgelegt wird
rest() { echo $(( $(cat "$W/beginn") + ${ENDE:-22} * 60 - $(date +%s) )); }
# Eigene Prozessgruppe: Nach Ablauf enden auch Kindprozesse, sonst wartet tee ewig. Ende 142 = Zeitgrenze
lim() { perl -e '$s = shift; $p = fork; if (!$p) { setpgrp(0, 0); exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", -$p) : kill("TERM", -$p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; $c = $?; kill("KILL", -$p) if $n; exit($n ? 142 : $c >> 8 || ($c ? 1 : 0))' "$@"; }
# teil <name> <hoechstens s> <befehl>: Protokoll, Ergebniszeile, zip
teil() {
  local n=$1 s=$2 r; shift 2; r=$(rest); [ "$r" -lt "$s" ] && s=$r
  if [ "$s" -lt 45 ]; then echo "NICHT GEPRUEFT $n: keine Zeit mehr" | tee -a "$E/kurz.txt"; return 0; fi
  mkdir -p "$W/$n"; local t=$SECONDS; lim "$s" "$@" 2>&1 | tee "$W/$n/protokoll.txt"; r=${PIPESTATUS[0]}
  pkill -x lumen; [ "$r" = 142 ] && echo "ZEITGRENZE $s s" | tee -a "$W/$n/protokoll.txt"
  if [ "$r" != 0 ] || grep -qE "^(NEIN|Traceback)" "$W/$n/protokoll.txt"; then r=FEHLER; else r=BESTANDEN; fi
  { echo "$r $n ($((SECONDS - t)) s)"; grep -E "^(NEIN|Traceback|ZEITGRENZE)" "$W/$n/protokoll.txt" | cut -c1-600; } | tee -a "$E/kurz.txt"
  rm -f "$E/$n.zip"; ditto -c -k "$W/$n" "$E/$n.zip"; return 0
}
raus() { local m; m=$(mktemp -d); hdiutil attach "$1" -nobrowse -readonly -mountpoint "$m" > /dev/null || return 1; mkdir -p "$2"; ditto "$m/Lunera.app" "$2/Lunera.app"; local r=$?; hdiutil detach "$m" -quiet; return $r; }
bin() { echo "$1/Contents/MacOS/lumen"; }
export LUNERA_OHNE_RECHTE=1

datei() {
  local f=$W/neu.dmg p r=0 v; p=$APP/Contents
  sw_vers; uname -m; sysctl -n machdep.cpu.brand_string
  hdiutil verify "$f" 2>&1 | tail -1 | grep VALID || { echo "NEIN hdiutil verify"; r=1; }
  codesign --verify --deep --strict --verbose=1 "$APP" && echo "ok codesign" || { echo "NEIN codesign"; r=1; }
  for a in x86_64 arm64; do codesign --verify --deep --strict --arch $a "$APP" && echo "ok codesign $a" || { echo "NEIN codesign $a"; r=1; }; done
  codesign -dv "$APP" 2>&1 | grep -E "^(Identifier|Signature|TeamIdentifier)"
  for x in lumen XUL; do v=" $(lipo -archs "$p/MacOS/$x") "; case "$v" in *" x86_64 "*) case "$v" in *" arm64 "*) echo "ok $x:$v" ;; *) echo "NEIN $x:$v"; r=1 ;; esac ;; *) echo "NEIN $x:$v"; r=1 ;; esac; done
  v=$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$p/Info.plist"); echo "Version $v"; [ "$v" = $NEU ] || { echo "NEIN Version"; r=1; }
  python3 -I "$L/pruefe-sprachdateien.py" "$p/Resources/browser/omni.ja" || { echo "NEIN Sprachdateien"; r=1; }
  return $r
}
start() {
  # Wie ein Nutzer: ueber LaunchServices, frisches Standardprofil, zweimal
  local i pid r=0
  for i in 1 2; do
    open "$APP" || { echo "NEIN open $i"; r=1; }
    sleep 20; pid=$(pgrep -f "$(bin "$APP")" | head -1)
    if [ -z "$pid" ]; then echo "NEIN Start $i: kein Prozess"; r=1; continue; fi
    vmmap --summary "$pid" 2>/dev/null | grep "Code Type" | tee "$W/code.txt"; grep -q "$([ "$(uname -m)" = arm64 ] && echo ARM64 || echo X86-64)" "$W/code.txt" && echo "ok Start $i, eigener Chip" || { echo "NEIN Start $i: falscher Chip oder nicht lesbar"; r=1; }
    kill -TERM "$pid"; for _ in $(seq 20); do pgrep -f "$APP/Contents/MacOS" > /dev/null || break; sleep 1; done
    pgrep -f "$APP/Contents/MacOS" > /dev/null && { echo "NEIN laeuft nach 20 s noch"; pkill -9 -f "$APP/Contents/MacOS"; r=1; } || echo "ok beendet"
    sleep 2
  done
  ls "$HOME/Library/Logs/DiagnosticReports" 2>/dev/null | grep -iE "lum|lun|plugin" && { echo "NEIN Absturzbericht"; r=1; } || echo "ok keine Absturzberichte"
  return $r
}
# Grundfarbe des App-Symbols aus Assets.car, firefox.icns und dem DMG-Symbol: ueberall Lunera-Blau #1C59D6
symbol() {
  local m r=0
  cat > "$W/farbe.swift" <<'S'
import AppKit
let a = CommandLine.arguments, i = a[1] == "app" ? Bundle(path: a[2])?.image(forResource: "AppIcon") : NSImage(contentsOfFile: a[2])
guard let i else { print("NEIN Symbol fehlt: \(a[3])"); exit(1) }
let r = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 1024, pixelsHigh: 1024, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: r); i.draw(in: NSRect(x: 0, y: 0, width: 1024, height: 1024)); NSGraphicsContext.restoreGraphicsState()
let c = r.colorAt(x: 512, y: 130)!, v = [c.redComponent, c.greenComponent, c.blueComponent].map { Int($0 * 255 + 0.5) }
let ok = zip(v, [0x1C, 0x59, 0xD6]).allSatisfy { abs($0 - $1) < 26 }
print((ok ? "ok" : "NEIN") + String(format: " Farbe %@: #%02X%02X%02X", a[3], v[0], v[1], v[2]))
try! r.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: a[4])); exit(ok ? 0 : 1)
S
  swiftc "$W/farbe.swift" -o "$W/farbe" || { echo "NEIN Farbprobe nicht gebaut"; return 1; }
  "$W/farbe" app "$APP" Assets.car "$W/symbol/assets-car.png" || r=1
  "$W/farbe" bild "$APP/Contents/Resources/firefox.icns" firefox.icns "$W/symbol/firefox-icns.png" || r=1
  m=$(mktemp -d); hdiutil attach "$W/neu.dmg" -nobrowse -readonly -mountpoint "$m" > /dev/null && { cp "$m/.VolumeIcon.icns" "$W/volume.icns"; hdiutil detach "$m" -quiet; }
  sips -s format png "$W/volume.icns" --out "$W/symbol/dmg.png" > /dev/null || r=1
  return $r
}
case "$1" in
  _datei) datei ;;
  _start) start ;;
  holen)
    curl -fsSL --retry 3 --max-time 240 -o "$W/neu.dmg" "$VON" || exit 1
    echo "$SHA  $W/neu.dmg" | shasum -a 256 -c - || exit 1
    raus "$W/neu.dmg" "$W/neu" || exit 1
    curl -fsSL --retry 3 --max-time 240 -o "$W/alt.dmg" "$VON_ALT" && echo "$SHA_ALT  $W/alt.dmg" | shasum -a 256 -c - && raus "$W/alt.dmg" "$W/alt" || echo "NICHT GEPRUEFT update: altes Lunera nicht geladen" | tee -a "$E/kurz.txt"
    [ -n "${NUR_LADEN:-}" ] || teil datei 180 bash codemagic/pruef.sh _datei ;;
  schluessel) teil schluessel 420 bash "$L/schluessel.sh" "$(bin "$APP_ALT")" "$(bin "$APP")" "$W/schluessel"; grep -hE "^(ERGEBNIS|STAND|KONSOLE)|keychainsecret|Zustand" "$W/schluessel/protokoll.txt" | tee -a "$E/kurz.txt" ;;
  _symbol) symbol ;;
  # Frisch gepackte DMG aus demselben Lauf
  fertig)
    cp "${FERTIG:?}" "$W/neu.dmg" && raus "$W/neu.dmg" "$W/neu" || { echo "FEHLER DMG nicht lesbar" | tee -a "$E/kurz.txt"; exit 1; }
    teil datei 180 bash codemagic/pruef.sh _datei; teil symbol 90 bash codemagic/pruef.sh _symbol; teil start 120 bash codemagic/pruef.sh _start ;;
  start) teil start 120 bash codemagic/pruef.sh _start ;;
  funktion)
    teil funktion 660 python3 -u "$L/verify.py" --bin "$(bin "$APP")" --lang en --out "$W/funktion" --work "$W/work-funktion/p" \
      --only "Echte Websites,Einstellungen,Updates,uBlock,Lunera Lock,Vault verdeckt,Neustart,Lock,Kobalt,Fehlerkonsole"
    for x in "Echte Websites" Einstellungen Updates uBlock "Lunera Lock" "Vault verdeckt" Neustart Kobalt "Lock aendern" "Lock Absturz" Fehlerkonsole; do grep -qE "^(ok|NEIN) +$x" "$W/funktion/protokoll.txt" || echo "NICHT GEPRUEFT $x" | tee -a "$E/kurz.txt"; done ;;
  # Kurzfassung ohne das, was die Aufnahmen schon zeigen
  knapp)
    teil funktion 330 python3 -u "$L/verify.py" --bin "$(bin "$APP")" --lang en --out "$W/funktion" --work "$W/work-funktion/p" --only "Echte Websites,uBlock,Lunera Lock,Neustart"
    for x in "Echte Websites" uBlock "Lunera Lock" Neustart; do grep -qE "^(ok|NEIN) +$x" "$W/funktion/protokoll.txt" || echo "NICHT GEPRUEFT $x" | tee -a "$E/kurz.txt"; done ;;
  update)
    [ -d "$APP_ALT" ] && teil update 330 python3 -u "$L/mac_update.py" --alt "$(bin "$APP_ALT")" --bin "$(bin "$APP")" --von $ALT --auf $NEU --out "$W/update" --work "$W/work-update/p" || true ;;
  menue) teil menue 150 python3 -u codemagic/menue.py --bin "$(bin "$APP")" --out "$W/menue" --work "$W/work-menue/p" ;;
  fazit) echo "== Ergebnis"; cat "$E/kurz.txt"; ls -la "$E"; ! grep -qE "^FEHLER" "$E/kurz.txt" ;;
esac
