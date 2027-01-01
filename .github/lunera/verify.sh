#!/bin/bash
# verify.sh <dmg> [install|de|en]: prueft die Datei so, wie ein Nutzer sie bekommt. Ergebnis in verify/
set -u
ABLAGE=${GH_TOKEN:-}; unset GH_TOKEN
HERE=$(cd "$(dirname "$0")" && pwd)
V=$PWD/verify
mkdir -p "$V"
# Alle 5 Minuten den Zwischenstand ablegen: faellt der Rechner aus, bleibt das Protokoll. Ausgabe nie ins Protokoll, sie enthaelt den Schluessel
if [ -n "$ABLAGE" ] && [ -n "${ZWEIG:-}" ]; then
  ( while sleep 300; do date > "$V/zwischenstand.txt"; GH_TOKEN=$ABLAGE perl -e 'alarm shift; exec @ARGV' 120 bash "$HERE/publish.sh" "$ZWEIG" "$V"; done ) > /dev/null 2>&1 < /dev/null & ablage=$!
  trap 'kill $ablage 2> /dev/null; rm -f "$V/zwischenstand.txt"' EXIT
fi
exec > >(tee "$V/protokoll.txt") 2>&1
T=${2:-alles}
DMG=$HOME/Downloads/$(basename "$1")
mkdir -p "$HOME/Downloads"; cp "$1" "$DMG"
# Im Packlauf koennen zwei DMG liegen: geprueft wird nur genau die, die veroeffentlicht werden soll
SOLL=$(cat "$HERE/dmgsha.txt" 2>/dev/null); IST=$(shasum -a 256 "$DMG" | cut -d' ' -f1); echo "DMG geprueft: $IST, erwartet: ${SOLL:-ohne Vorgabe}"
[ -z "$SOLL" ] || [ "$SOLL" = "$IST" ] || { echo "FALSCHE DMG"; exit 1; }
# Generalprobe fuer Codemagic: dasselbe Skript, hier auf macOS 26
[ "$T" = mac15 ] && { SOLL_MACOS=$(sw_vers -productVersion | cut -d. -f1) bash "$HERE/mac15.sh"; r=$?; echo "Ende: $r"; exit $r; }
[ "$T" = arm96probe ] && { CI=true PROBE="$DMG" AUS="$V/arm96" bash "$HERE/arm96.sh"; r=$?; echo "Ende: $r"; exit $r; }
h() { echo; echo "== $(date +%T) $* =="; }
# Kein Schritt darf haengen bleiben (Rueckfragen des Systems)
lim() { local s=$1; shift; perl -e 'alarm shift; exec @ARGV' "$s" "$@"; local r=$?; [ $r = 142 ] && echo "ZEITGRENZE $s s: $1"; return $r; }
osascript() { lim 45 /usr/bin/osascript "$@"; }
open() { lim 45 /usr/bin/open "$@"; }
spctl() { lim 60 /usr/sbin/spctl "$@"; }
log() { lim 60 /usr/bin/log "$@"; }
qlmanage() { lim 40 /usr/bin/qlmanage "$@"; }
screencapture() { lim 20 /usr/sbin/screencapture "$@"; }
hdiutil() { lim 90 /usr/bin/hdiutil "$@"; }
syspolicy_check() { lim 90 /usr/bin/syspolicy_check "$@"; }
n=0
pic() { n=$((n + 1)); screencapture -x "$V/$(printf %02d $n)-$1.png"; }
# Gleiche Pruefung auf mehreren Rechnern, jeder mit eigenem Ergebniszweig
case "$T" in laden[2-9]) T=laden ;; esac
FR=0
if [ "$T" = kurz ] || [ "$T" = glas ]; then
  h "Kurzer Startauftrag"; sw_vers; uname -m; sysctl -n machdep.cpu.brand_string; shasum -a 256 "$DMG"
  bash "$HERE/display.sh"
  xattr -w com.apple.quarantine "0083;$(printf %x $(date +%s));Safari;$(uuidgen)" "$DMG"
  mkdir -p mnt; /usr/bin/hdiutil attach "$DMG" -nobrowse -readonly -mountpoint "$PWD/mnt" > /dev/null || { xattr -d com.apple.quarantine "$DMG"; /usr/bin/hdiutil attach "$DMG" -nobrowse -readonly -mountpoint "$PWD/mnt" > /dev/null; }
  APP=/Applications/Lunera.app; ditto mnt/Lunera.app "$APP"; /usr/bin/hdiutil detach mnt -quiet
  lipo -archs "$APP/Contents/MacOS/lumen" "$APP/Contents/MacOS/XUL" 2>/dev/null || for f in lumen XUL; do lipo -archs "$APP/Contents/MacOS/$f"; done
  python3 -I "$HERE/pruefe-sprachdateien.py" "$APP/Contents/Resources/browser/omni.ja"
  codesign --verify --deep --strict --verbose=1 "$APP"; echo "codesign: $?"
  for c in x86_64 arm64; do codesign --verify --deep --strict --arch $c "$APP"; echo "codesign $c: $?"; done
  xattr -dr com.apple.quarantine "$APP"; sleep 3
  for i in 1 2; do
    open "$APP"; echo "open: $?"; sleep 20; pic start-$i
    PID=$(pgrep -f "$APP/Contents/MacOS/lumen" | head -1); echo "Prozess: ${PID:-keiner}"
    [ -n "$PID" ] && lim 60 /usr/bin/vmmap --summary "$PID" 2>/dev/null | grep "Code Type"
    osascript -e "tell application \"$APP\" to quit" || pkill -TERM -f "$APP/Contents/MacOS/lumen"; sleep 8; pgrep -f "$APP/Contents/MacOS" > /dev/null && echo "laeuft noch" || echo "sauber beendet"
  done
  [ "$T" = glas ] && { perl -e 'alarm shift; exec @ARGV' 1500 python3 -u "$HERE/mac_glas.py" --bin "$APP/Contents/MacOS/lumen" --out "$V/glas" --work "$PWD/glas-work/w"; echo "Ende: $?"; pkill -f "$APP/Contents/MacOS"
    F=$(grep -cE "^FEHLER|^Traceback|^(Ende|codesign): [1-9]" "$V/protokoll.txt"); echo "Fehlerzeilen: $F"; [ "$F" = 0 ]; exit; }
  for L in ${KURZ_LANGS:-de en}; do
    h "Funktionen kurz $L"; perl -e 'alarm shift; exec @ARGV' 700 python3 -u "$HERE/verify.py" --bin "$APP/Contents/MacOS/lumen" --lang $L --out "$V/kurz-$L" --work "$PWD/kurz-work-$L" --only "Echte Websites,Lunera Lock,Neustart,Menuesprache,Fehlerkonsole"; e=$?; [ $e = 0 ] || FR=1; echo "Ende: $e"; pkill -f "$APP/Contents/MacOS"; sleep 3
  done
  ls "$HOME/Library/Logs/DiagnosticReports" 2>/dev/null | grep -iE "lum|lun|plugin" || echo "keine Absturzberichte"
  rm -rf "$V"/kurz-*/ohne-schatten "$V"/kurz-*/render-2x; echo "Gesamt: $FR"; exit $FR
fi
pgrep -x vdisplay >/dev/null || bash "$HERE/display.sh"
[ "$T" = umzug ] && . "$HERE/umzug.sh"
[ "$T" = frage ] && { mkdir -p mnt; hdiutil attach "$DMG" -nobrowse -readonly -mountpoint "$PWD/mnt" > /dev/null; ditto mnt/Lunera.app /Applications/Lunera.app; hdiutil detach mnt -quiet; perl -e 'alarm shift; exec @ARGV' 480 python3 -u "$HERE/mac_alltag.py" --bin /Applications/Lunera.app/Contents/MacOS/lumen --out "$V/alltag" --work "$PWD/ew-alltag"; r=$?; pkill -9 -x lumen; echo "Ende: $r"; exit $r; }
[ "$T" = einf ] && { . "$HERE/einf.sh"; sleep 2; F=$(grep -cE "^FEHLER|^Traceback|^(Ende|[a-z][a-z]|codesign): [1-9]" "$V/protokoll.txt"); echo "Fehlerzeilen: $F"; [ "$F" = 0 ]; exit; }
cat > winlist.swift <<'S'
import CoreGraphics
import Foundation
for w in CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] ?? [] {
  let b = w[kCGWindowBounds as String] as? [String: Double] ?? [:]
  if (w[kCGWindowLayer as String] as? Int ?? 0) < 25, (b["Width"] ?? 0) > 80 { print(w[kCGWindowOwnerName as String] ?? "", "|", w[kCGWindowName as String] ?? "", "|", b) }
}
S
swiftc -O winlist.swift -o winlist
says() {
  for p in CoreServicesUIAgent UserNotificationCenter SecurityAgent; do
    osascript -e "tell application \"System Events\" to if exists process \"$p\" then
      set r to \"\"
      repeat with w in windows of process \"$p\"
        repeat with s in static texts of w
          set r to r & \"TEXT: \" & (value of s as text) & linefeed
        end repeat
        repeat with b in buttons of w
          set r to r & \"KNOPF: \" & (name of b as text) & linefeed
        end repeat
      end repeat
      return r
    end if" 2>&1 | sed "s/^/[$p] /"
  done
}

h System; sw_vers; uname -m; sysctl -n machdep.cpu.brand_string
h Datei; ls -la "$DMG"; shasum -a 256 "$DMG"; hdiutil verify "$DMG" 2>&1 | tail -2; hdiutil imageinfo "$DMG" | grep -E "Format:|Compressed Ratio"
h "Gatekeeper-Zustand des Rechners"; spctl --status; sudo spctl --status --verbose 2>&1

# Update: altes DMG liegt in alt/ (LUNERA_ALT = Lauf), alte Fassung steht in dessen Info.plist
if [ "$T" = update ] || [ "$T" = sperren ]; then
  ALT=$(find "$PWD/alt" -name '*.dmg' | head -1); [ -n "$ALT" ] || { echo "FEHLER altes DMG fehlt"; exit 1; }
  for x in alt neu; do
    d=$DMG; [ $x = neu ] || d=$ALT
    mkdir -p mnt-$x app-$x; hdiutil attach "$d" -nobrowse -readonly -mountpoint "$PWD/mnt-$x" > /dev/null; ditto mnt-$x/Lunera.app app-$x/Lunera.app; hdiutil detach mnt-$x -quiet
  done
  ver() { /usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "app-$1/Lunera.app/Contents/Info.plist"; }
  if [ "$T" = sperren ]; then
    h "Dauer beim Sperren"; shasum -a 256 "$ALT"; LUNERA_OHNE_RECHTE=1 perl -e 'alarm shift; exec @ARGV' 1500 python3 -u "$HERE/mac_sperren.py" --alt "$PWD/app-alt/Lunera.app/Contents/MacOS/lumen" --bin "$PWD/app-neu/Lunera.app/Contents/MacOS/lumen" --out "$V/sperren" --work "$PWD/work-sperren/p"; r=$?
    pkill -9 -x lumen; echo "Ende: $r"; exit $r
  fi
  h "Update von $(ver alt) auf $(ver neu)"; grep -h BuildID app-*/Lunera.app/Contents/Resources/application.ini
  perl -e 'alarm shift; exec @ARGV' 900 python3 -u "$HERE/mac_update.py" --alt "$PWD/app-alt/Lunera.app/Contents/MacOS/lumen" --bin "$PWD/app-neu/Lunera.app/Contents/MacOS/lumen" --von "$(ver alt)" --auf "$(ver neu)" --out "$V/update" --work "$PWD/work-update/p"; r=$?
  h "Schluesselbund"; bash "$HERE/schluessel.sh" "$PWD/app-alt/Lunera.app/Contents/MacOS/lumen" "$PWD/app-neu/Lunera.app/Contents/MacOS/lumen" "$V/schluessel"; echo "Schluessel: $?"
  echo "Ende: $r"; exit $r
fi
# Pflichtfaelle blockieren den Schluesselbund einmal absichtlich, die Wiederholungen macht up-haenger. up-neu, up-094, up-092, up-ueber, up-haenger (zwoelfmal Haenger und Beenden): ein Fall je frischem Rechner, damit ein Haenger den naechsten nicht stoert
case "$T" in up-*) export FALL=${T#up-}; case $FALL in ueber|ueber[23]) FALL=ueber LUNERA_SCHLEIFE=0; export LUNERA_SCHLEIFE ;; 09[24]) export LUNERA_SCHLEIFE=0 ;; 095) export LUNERA_SCHLEIFE=0 LUNERA_OHNE_HAENGER=1 LUNERA_NORMAL=3 ;; haenger) export LUNERA_SCHLEIFE=12 LUNERA_GEGENPROBE=1 GRENZE=1900 ;; beenden) FALL=094; export LUNERA_NORMAL=12 LUNERA_OHNE_HAENGER=1 GRENZE=1900 ;; blockiert) export LUNERA_BLOCKIERT=1 GRENZE=2300 ;; esac; T=update95 ;; esac
if [ "$T" = update95 ] || [ "$T" = sichern ]; then
  mkdir -p mnt-neu app-neu; hdiutil attach "$DMG" -nobrowse -readonly -mountpoint "$PWD/mnt-neu" > /dev/null; ditto mnt-neu/Lunera.app app-neu/Lunera.app; hdiutil detach mnt-neu -quiet
  N=$PWD/app-neu/Lunera.app; VN=$(/usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$N/Contents/Info.plist"); h "$T mit $VN"
  if [ "$T" = update95 ]; then LUNERA_BLEIBT=1 LUNERA_SCHLEIFE=${LUNERA_SCHLEIFE:-5} bash "$HERE/update95.sh" "$N" "$VN" "$V/update95" 2700; r=$?
  else perl -e 'alarm shift; exec @ARGV' 600 python3 -u "$HERE/sichern.py" --bin "$N/Contents/MacOS/lumen" --out "$V/sichern" --work "$PWD/work-sichern/p"; r=$?; pkill -x lumen; fi
  echo "Ende: $r"; exit $r
fi
# Installieren und zweimal normal starten, auf einem Rechner ohne vorherigen Hinweis von macOS (der blockiert sonst jeden weiteren Start)
if [ "$T" = start ]; then
  mkdir -p mnt; hdiutil attach "$DMG" -nobrowse -readonly -mountpoint "$PWD/mnt" > /dev/null; ditto mnt/Lunera.app /Applications/Lunera.app; hdiutil detach mnt -quiet
  APP=/Applications/Lunera.app; h "Start nach der Installation"; xattr -l "$APP"; codesign --verify --deep --strict "$APP"; echo "codesign: $?"; gut=0
  for v in 1 2; do
    lim 45 open "$APP"; echo "open: $?"; w=; for i in $(seq 60); do sleep 1; ./winlist | grep -qi "^lun" && { w=$i; break; }; done
    if [ -n "$w" ]; then echo "ok   Start $v: Fenster nach $w s"; gut=$((gut + 1)); else echo "NEIN Start $v: kein Fenster"; fi
    sleep 12; ./winlist; pic "start-$v"; pgrep -x lumen > /dev/null || { echo "NEIN Start $v: laeuft nicht mehr"; gut=-9; }
    pkill -TERM -x lumen; for i in $(seq 40); do pgrep -x lumen > /dev/null || break; sleep 1; done; pgrep -x lumen > /dev/null && { echo "NEIN Start $v: beendet sich nicht"; gut=-9; } || echo "beendet nach $i s"; sleep 3
  done
  ls "$HOME/Library/Logs/DiagnosticReports" 2> /dev/null | grep -iE "^(lumen|lunera)" && gut=-9
  [ $gut = 2 ] && r=0 || r=1; echo "Ende: $r"; exit $r
fi
# Erster Download: 0.9.6 und veroeffentlichte 0.9.5 im Wechsel, eigener Zielordner und "Downloads"
if [ "$T" = ladenv ] || [ "$T" = ladenw ] || [ "$T" = ladenx ]; then
  mkdir -p mnt-neu app-neu mnt-alt app-alt; curl -fsSL --retry 3 --max-time 240 -o alt095.dmg https://download.lunera.lu/Lunera-0.9.5-macos-universal.dmg
  echo "3c8e5613623e5ae17b76df586a641e373863caa062e64f492d63086891a3c0b3  alt095.dmg" | shasum -a 256 -c - || { echo "FEHLER 0.9.5 nicht geladen"; exit 1; }
  for x in neu alt; do d=$DMG; [ $x = neu ] || d=alt095.dmg; hdiutil attach "$d" -nobrowse -readonly -mountpoint "$PWD/mnt-$x" > /dev/null; ditto mnt-$x/Lunera.app app-$x/Lunera.app; hdiutil detach mnt-$x -quiet; done
  z=neu; [ "$T" != ladenw ] || z=alt; dock=; [ "$T" != ladenx ] || dock=--dock; h "Erster Download, zuerst $z"
  python3 -u "$HERE/mac_laden.py" --neu "$PWD/app-neu/Lunera.app/Contents/MacOS/lumen" --alt "$PWD/app-alt/Lunera.app/Contents/MacOS/lumen" --zuerst $z $dock --out "$V/laden" --work "$PWD/work-laden"; r=$?
  rm -rf "$V"/laden/*/ohne-schatten "$V"/laden/*/render-2x; echo "Ende: $r"; exit $r
fi
funk() {
  local e
  for L in "$@"; do
    h "Funktionen $L"; perl -e 'alarm shift; exec @ARGV' 1700 python3 -u "$HERE/verify.py" --bin "$APP/Contents/MacOS/lumen" --lang $L --out "$V/funktionen-$L" --work "$PWD/verify-work-$L" ${NUR:+--only "$NUR"}; e=$?; [ $e = 0 ] || FR=1; [ $e != 142 ] || echo "FEHLER: Zeitgrenze, der Rest lief nicht mehr"; echo "Ende: $e"; pkill -f "$APP/Contents/MacOS"; sleep 3
  done
  ls "$HOME/Library/Logs/DiagnosticReports" 2>/dev/null
  rm -f "$V"/funktionen-*/druck.pdf; rm -rf "$V"/funktionen-*/ohne-schatten "$V"/funktionen-*/render-2x
}
if [ "$T" = de ] || [ "$T" = en ] || [ "$T" = vault ] || [ "$T" = vaultde ] || [ "$T" = kobalt ] || [ "$T" = laden ] || [ "$T" = rest ]; then
  mkdir -p mnt; hdiutil attach "$DMG" -nobrowse -readonly -mountpoint "$PWD/mnt" >/dev/null; ditto mnt/Lunera.app /Applications/Lunera.app; hdiutil detach mnt -quiet
  APP=/Applications/Lunera.app; [ "$T" = rest ] && { NUR="Echte Websites,PDF,Spaces,Einstellungen,uBlock,Lunera Lock,Neustart,Lock,Tastenkuerzel,Fensterknoepfe,Menueleiste,Fehlerkonsole"; T=de; }; [ "$T" = vault ] && { NUR="Echte Websites,Einstellungen,uBlock,Lunera Lock,Vault verdeckt,Neustart,Lock,Fehlerkonsole"; T=en; }; [ "$T" = kobalt ] && { h "Einfuehrung ueberall anfassbar"; if grep -q windowDraggingAllowed "$APP/Contents/Resources/browser/omni.ja"; then perl -e 'alarm shift; exec @ARGV' 700 python3 -u "$HERE/einfuehrung.py" --ziehen --bin "$APP/Contents/MacOS/lumen" --lang en --scheme light --out "$V/ziehen" --work "$PWD/zieh-work"; e=$?; [ $e = 0 ] || FR=1; echo "Ende: $e"; pkill -f "$APP/Contents/MacOS"; sleep 3; else echo "HINWEIS: in diesem Bau noch nicht enthalten"; fi; NUR="Kobalt,Echte Websites,Einstellungen,Fehlerkonsole"; T=en; }; [ "$T" = vaultde ] && { NUR="Lunera Lock,Vault verdeckt,Fehlerkonsole"; T=de; }; [ "$T" = laden ] && { NUR="Download-Feld,Download-Finder,Download-Dialog,Verlauf,Gegenprobe"; T=en; }; funk "$T"; echo "Gesamt: $FR"; exit $FR
fi

h "Als Download markieren und oeffnen"
xattr -w com.apple.quarantine "0083;$(printf %x "$(date +%s)");Safari;$(uuidgen)" "$DMG"; xattr -l "$DMG"
open "$DMG"; sleep 12; ./winlist; says; pic dmg-offen
VOL=$(hdiutil info | awk -F'\t' '/\/Volumes\//{print $NF}' | tail -1); echo "Volume: $VOL"
if [ -z "$VOL" ]; then
  echo "NEIN: heruntergeladene DMG laesst sich nicht direkt oeffnen, weiter mit eingehaengter Kopie"
  pkill -x CoreServicesUIAgent; cp "$DMG" kopie.dmg; xattr -c kopie.dmg; hdiutil attach kopie.dmg > /dev/null; sleep 5
  VOL=$(hdiutil info | awk -F'\t' '/\/Volumes\//{print $NF}' | tail -1); echo "Volume: $VOL"; pic dmg-eingehaengt
fi; ls -la "$VOL"; ls "$VOL/.background" 2>/dev/null
SRC=$(find "$VOL" -maxdepth 1 -name '*.app' | head -1); NAME=$(basename "$SRC"); APP="/Applications/$NAME"

h "Nach Programme ziehen (Finder)"
osascript -e "tell application \"Finder\" to duplicate (POSIX file \"$SRC\" as alias) to folder \"Applications\" of startup disk with replacing" 2>&1
[ -d "$APP" ] && echo "Finder-Kopie ging" || {
  pic finder-fehler; says
  echo "Gegenprobe: dieselbe App per Finder auf den Schreibtisch"; osascript -e "tell application \"Finder\" to duplicate (POSIX file \"$SRC\" as alias) to desktop with replacing" 2>&1; ls -d "$HOME/Desktop/$NAME" 2>&1; rm -rf "$HOME/Desktop/$NAME"
  mkdir -p gegen; printf 'on run\nend run\n' > gegen/a.applescript; osacompile -o gegen/Gegenprobe.app gegen/a.applescript
  echo "Gegenprobe: leere fremde App per Finder nach Programme"; osascript -e "tell application \"Finder\" to duplicate (POSIX file \"$PWD/gegen/Gegenprobe.app\" as alias) to folder \"Applications\" of startup disk with replacing" 2>&1; ls -d /Applications/Gegenprobe.app 2>&1; rm -rf /Applications/Gegenprobe.app
}
[ -d "$APP" ] || { echo "Finder-Kopie ging nicht, nehme ditto"; ditto "$SRC" "$APP"; }
xattr -p com.apple.quarantine "$APP" >/dev/null 2>&1 || xattr -w com.apple.quarantine "$(xattr -p com.apple.quarantine "$DMG")" "$APP"
xattr "$APP"; xattr -p com.apple.quarantine "$APP" 2>&1

h Info; P="$APP/Contents/Info.plist"
for k in CFBundleName CFBundleDisplayName CFBundleIdentifier CFBundleShortVersionString CFBundleVersion CFBundleGetInfoString LSMinimumSystemVersion CFBundleIconFile CFBundleIconName MozillaDeveloperRepoPath CFBundleLocalizations; do echo "$k: $(/usr/libexec/PlistBuddy -c "Print :$k" "$P" 2>&1 | tr '\n' ' ')"; done
grep -A3 '^\[App\]' "$APP/Contents/Resources/application.ini"; grep -E "BuildID|SourceRepo" "$APP/Contents/Resources/"*.ini; du -sh "$APP"
cat > carfarbe.swift <<'S'
import AppKit
let b = Bundle(path: CommandLine.arguments[1])!
guard let i = b.image(forResource: "AppIcon") else { print("Assets.car: AppIcon fehlt"); exit(1) }
let r = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 1024, pixelsHigh: 1024, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState(); NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: r); i.draw(in: NSRect(x: 0, y: 0, width: 1024, height: 1024)); NSGraphicsContext.restoreGraphicsState()
let c = r.colorAt(x: 512, y: 130)!
print(String(format: "Assets.car Grundfarbe: #%02X%02X%02X", Int(c.redComponent * 255 + 0.5), Int(c.greenComponent * 255 + 0.5), Int(c.blueComponent * 255 + 0.5)))
try! r.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[2]))
S
swiftc carfarbe.swift -o carfarbe && perl -e 'alarm shift; exec @ARGV' 60 ./carfarbe "$APP" "$V/symbol-assets-car.png"
sips -s format png "$VOL/.VolumeIcon.icns" --out "$V/symbol-dmg.png" >/dev/null 2>&1 || echo "HINWEIS: DMG-Symbol nicht lesbar"
qlmanage -t -s 512 -o "$V" "$APP" >/dev/null 2>&1; sips -s format png "$APP/Contents/Resources/firefox.icns" --out "$V/symbol.png" >/dev/null

h "Architektur und fremde Pfade"
find "$APP" -type f -print0 | while IFS= read -r -d '' f; do case "$(file -b "$f")" in Mach-O*) echo "$f";; esac; done > macho.txt
while read -r f; do
  echo "$(lipo -archs "$f") | min $(vtool -show-build "$f" 2>/dev/null | awk '/minos|version 1/{print $2}' | sort -u | tr '\n' ' ') | ${f#"$APP"/}"
  otool -L "$f" | tail -n +2 | awk '{print $1}' | grep -vE '^(/usr/lib/|/System/|@|/Applications/)' | sed 's/^/   FREMD: /'
  otool -l "$f" | awk '/LC_RPATH/{r=1} r&&/ path /{print "   RPATH: "$2; r=0}' | sort -u
done < macho.txt
echo "Bau-Pfade in Dateien:"; grep -rlE "/Users/runner" "$APP" | sed "s|$APP/|   |"

h Signatur
codesign --verify --deep --strict --verbose=2 "$APP"; echo "codesign: $?"
codesign -dv --verbose=2 "$APP" 2>&1; codesign -d --entitlements - "$APP" 2>&1 | head
spctl -a -t exec -vv "$APP"; echo "spctl App: $?"; spctl -a -t open --context context:primary-signature -vv "$DMG"; echo "spctl DMG: $?"
[ -x /usr/bin/syspolicy_check ] && syspolicy_check distribution "$APP" 2>&1 | head -30

h "Erster Start als heruntergeladene App"
open "$APP"; echo "open: $?"; sleep 15; ./winlist; says; pic gatekeeper; pgrep -lf "$APP/Contents/MacOS" | head -5 || echo "laeuft nicht"
sleep 3; ./winlist
open "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Security"; sleep 10; pic datenschutz-sicherheit
osascript -e 'tell application "System Events" to tell process "System Settings"
set o to ""
repeat with e in (entire contents of window 1)
try
if role of e is "AXButton" or role of e is "AXStaticText" then set o to o & (name of e as text) & " / " & (value of e as text) & linefeed
end try
end repeat
return o
end tell' 2>&1 | grep -iE "lunera|anyway|blocked" | head; for i in 1 2 3; do osascript -e 'tell application "System Events" to key code 119' 2>/dev/null; sleep 1; done; pic dennoch-oeffnen
h "Dasselbe mit deutschem System"
osascript -e 'tell application "System Settings" to quit' 2>/dev/null; sleep 2
defaults write -g AppleLanguages -array de-DE en-US; defaults write -g AppleLocale de_DE; pkill -x CoreServicesUIAgent; sleep 3
open "$APP"; echo "open: $?"; sleep 12; says; pic gatekeeper-de
sleep 3
open "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Security"; sleep 10
for i in 1 2 3; do osascript -e 'tell application "System Events" to key code 119' 2>/dev/null; sleep 1; done; pic dennoch-oeffnen-de
# In Sicherheitsabfragen von macOS wird nie geklickt, auch nicht "Dennoch oeffnen"
defaults delete -g AppleLanguages; defaults delete -g AppleLocale; pkill -x CoreServicesUIAgent
osascript -e 'tell application "System Settings" to quit' 2>/dev/null
log show --last 2m --style compact --predicate 'subsystem == "com.apple.syspolicy" OR process == "syspolicyd"' 2>/dev/null | grep -iE "lun|lumen|deny|notar" | tail -15
pkill -x CoreServicesUIAgent; sleep 2

h "Gegenprobe: leere fremde App oeffnen"
[ -d gegen/Gegenprobe.app ] || { mkdir -p gegen; printf 'delay 5\n' > gegen/a.applescript; osacompile -o gegen/Gegenprobe.app gegen/a.applescript; }
open gegen/Gegenprobe.app; echo "open fremde App: $?"; ls -la@ /Applications | head -4; ls -t "$HOME/Library/Logs/DiagnosticReports" | grep -c iconservicesagent
h "Start nach Freigabe (Quarantaene dieser Kopie entfernt)"
pkill -f "$APP/Contents/MacOS"; sleep 3
xattr -dr com.apple.quarantine "$APP"
hdiutil detach "$VOL" -quiet
# Offenen Hinweis von macOS ohne Antwort beenden, sonst blockiert er den Start
for _ in 1 2 3; do pkill -x CoreServicesUIAgent; sleep 3; done; START=0
S="$HOME/Library/Application Support"; ls "$S" > before.txt; ls "$HOME/Library/Caches" > beforec.txt
start() { open "$APP"; for i in $(seq 40); do sleep 1; ./winlist | grep -qi "^lun" && { echo "Fenster nach $i s"; START=$((START + 1)); break; }; done; sleep 12; ./winlist; }
start; pic erster-start
osascript -e 'tell application "System Events" to get name of menu bar items of menu bar 1 of (first process whose frontmost is true)' 2>&1
echo "Neue Ordner:"; ls "$S" | comm -13 before.txt - ; ls "$HOME/Library/Caches" | comm -13 beforec.txt -; ls "$HOME/Library/Preferences" | grep -iE "lum|lun|moz"
find "$S" -maxdepth 4 -name prefs.js
osascript -e "tell application \"$APP\" to quit" 2>&1 || pkill -TERM -f "$APP/Contents/MacOS/lumen"; for i in $(seq 30); do pgrep -f "$APP/Contents/MacOS" >/dev/null || { echo "beendet nach $i s"; break; }; sleep 1; done; pgrep -lf "$APP/Contents/MacOS" || echo "keine Prozesse uebrig"
start; pic zweiter-start; find "$S" -maxdepth 4 -name prefs.js
defaults write com.apple.dock autohide -bool false; killall Dock; sleep 8; pic dock
open -R "$APP"; sleep 6; pic finder
osascript -e "tell application \"$APP\" to quit" || pkill -TERM -f "$APP/Contents/MacOS/lumen"; sleep 8; pgrep -lf "$APP/Contents/MacOS" || echo "sauber beendet"
ls "$HOME/Library/Logs/DiagnosticReports" /Library/Logs/DiagnosticReports 2>/dev/null | grep -iE "lum|lun|plugin" || echo "keine Absturzberichte"
h "Verbindungen im Leerlauf (frisches Profil, 90 s, ohne Zutun)"
mkdir -p nprof; MOZ_LOG="nsHostResolver:4,nsHttp:3" MOZ_LOG_FILE="$PWD/net" LUMEN_DATA_ROOT="$PWD/ndata" "$APP/Contents/MacOS/lumen" -profile "$PWD/nprof" -no-remote -new-instance > "$V/ausgabe.txt" 2>&1 &
NP=$!; sleep 90; screencapture -x "$V/leerlauf.png"; kill -TERM $NP; sleep 6
cat net*.moz_log* 2>/dev/null | grep -oE "uri=[a-z]+://[^/ ]+" | sort | uniq -c | sort -rn
echo "Namen: $(cat net*.moz_log* 2>/dev/null | grep -oiE "Resolving host \[?[a-z0-9.-]+|host \[[a-z0-9.-]+\]" | grep -oE "[a-z0-9-]+(\.[a-z0-9-]+)+" | sort -u | tr '\n' ' ')"

[ "$START" -ge 2 ] || { echo "NEIN Start nach Freigabe: Fenster kam nur $START von 2 Mal"; [ "$T" != install ] || exit 1; }
[ "$T" = install ] || funk de en
exit 0
