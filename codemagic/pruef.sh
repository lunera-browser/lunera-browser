#!/bin/bash
# pruef.sh <holen|start|funktion|update|menue|glas|bilder|fazit>: fertige DMG pruefen, nichts bauen. Schritte fuer codemagic.yaml, Aufruf im geklonten Ordner
# Jeder Teil legt sein Ergebnis sofort als zip nach ergebnis/. Ein Fehler steht in ergebnis/kurz.txt und haelt die anderen Teile nicht auf.
set -uo pipefail
L=$PWD/.github/lunera; E=$PWD/ergebnis; W=$PWD/pruefung; mkdir -p "$E" "$W"
NEU=0.9.2; ALT=0.8.9
SHA=ad038ab89de462c5c4f7279b890e814d564825c99fc346751de4d33b8482a8f2; VON=${PRUEF_VON:-https://raw.githubusercontent.com/lunera-browser/lunera-browser/dmg-chiptest}
SHA_ALT=6a8fc40a3dc67bbbe1a44edbeb3155c1e7b34589cd4979de18fcfeef02dce62a; VON_ALT=https://download.lunera.lu/Lunera-$ALT-macos-universal.dmg
APP=$W/neu/Lunera.app; APP_ALT=$W/alt/Lunera.app
[ -f "$W/beginn" ] || date +%s > "$W/beginn"
# Selbst gesetztes Ende vor der Grenze von Codemagic, damit alles noch abgelegt wird
rest() { echo $(( $(cat "$W/beginn") + 36 * 60 - $(date +%s) )); }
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
darf() { grep -q "bildschirm=1 bedienung=1 steuern=1" "$W/rechte.txt" 2>/dev/null; }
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
case "$1" in
  _datei) datei ;;
  _start) start ;;
  holen)
    for x in teil.aa teil.ab; do curl -fsSL --retry 3 --max-time 240 -o "$W/$x" "$VON/$x" || exit 1; done
    cat "$W/teil.aa" "$W/teil.ab" > "$W/neu.dmg"; rm "$W"/teil.a?
    echo "$SHA  $W/neu.dmg" | shasum -a 256 -c - || exit 1
    raus "$W/neu.dmg" "$W/neu" || exit 1
    curl -fsSL --retry 3 --max-time 240 -o "$W/alt.dmg" "$VON_ALT" && echo "$SHA_ALT  $W/alt.dmg" | shasum -a 256 -c - && raus "$W/alt.dmg" "$W/alt" || echo "NICHT GEPRUEFT update: altes Lunera nicht geladen" | tee -a "$E/kurz.txt"
    # Nur nachsehen, nichts anfordern
    open -gja "System Events"; sleep 2; lim 90 swift codemagic/rechte.swift | tee "$W/rechte.txt" "$E/rechte.txt"
    teil datei 180 bash codemagic/pruef.sh _datei ;;
  start) teil start 120 bash codemagic/pruef.sh _start ;;
  funktion)
    teil funktion 660 python3 -u "$L/verify.py" --bin "$(bin "$APP")" --lang en --out "$W/funktion" --work "$W/work-funktion/p" \
      --only "Echte Websites,Einstellungen,Updates,uBlock,Lunera Lock,Vault verdeckt,Neustart,Lock,Fehlerkonsole"
    for x in "Echte Websites" Einstellungen Updates uBlock "Lunera Lock" "Vault verdeckt" Neustart "Lock aendern" "Lock Absturz" Fehlerkonsole; do grep -qE "^(ok|NEIN) +$x" "$W/funktion/protokoll.txt" || echo "NICHT GEPRUEFT $x" | tee -a "$E/kurz.txt"; done ;;
  update)
    [ -d "$APP_ALT" ] && teil update 330 python3 -u "$L/mac_update.py" --alt "$(bin "$APP_ALT")" --bin "$(bin "$APP")" --von $ALT --auf $NEU --out "$W/update" --work "$W/work-update/p" || true ;;
  menue) teil menue 150 python3 -u codemagic/menue.py --bin "$(bin "$APP")" --out "$W/menue" --work "$W/work-menue/p" ;;
  glas)
    if darf; then unset LUNERA_OHNE_RECHTE; bash "$L/display.sh"; teil glas 480 python3 -u "$L/mac_glas.py" --bin "$(bin "$APP")" --out "$W/glas" --work "$W/work-glas/p"
    else echo "NICHT GEPRUEFT glas: der Rechner erlaubt keine Bildschirmfotos ($(cat "$W/rechte.txt"))" | tee -a "$E/kurz.txt"; fi ;;
  bilder)
    if darf; then
      unset LUNERA_OHNE_RECHTE; mkdir -p obj-mac/dist; ditto "$APP" obj-mac/dist/Lunera.app
      for m in tabs,kacheln,geteilt,vault,klein spaces-wechsel,clip-seite,clip-oben,clip-kacheln; do
        rm -rf shots shots-work; LUNERA_ONLY=bekannt,$m teil "bilder-${m%%,*}" 900 bash "$L/screenshots.sh" website
        [ -d shots/bekannt ] && ditto -c -k shots/bekannt "$E/bekannt-${m%%,*}.zip"
      done
    else echo "NICHT GEMACHT Bilder B und C: ohne Erlaubnis fuer Bildschirmfotos fehlen Fensterrahmen und Videos" | tee -a "$E/kurz.txt"; fi ;;
  fazit) echo "== Ergebnis"; cat "$E/kurz.txt"; ls -la "$E"; ! grep -qE "^FEHLER" "$E/kurz.txt" ;;
esac
