#!/bin/bash
# lock.sh <dmg> <durchlauf>... (de, en oder ohne-de, ohne-en): Kopie der App mit den Lock-Dateien dieses Standes, neu ad hoc signiert, dann der Lock-Test (de, en) und die Ordner
set -u
HERE=$(cd "$(dirname "$0")" && pwd); V=$PWD/lock; mkdir -p "$V" mnt app
exec > >(tee "$V/protokoll.txt") 2>&1
sw_vers; uname -m
hdiutil attach "$1" -nobrowse -readonly -mountpoint "$PWD/mnt" > /dev/null; cp -R mnt/*.app app/; hdiutil detach mnt -quiet
APP=$(find "$PWD/app" -maxdepth 1 -name '*.app'); BIN="$APP/Contents/MacOS/lumen"
python3 "$HERE/flicken.py" "$APP/Contents/Resources/browser/omni.ja" "$PWD" || exit 1
xattr -cr "$APP"; codesign --force --deep --sign - "$APP" 2>&1 | tail -1; codesign --verify --deep "$APP"; echo "codesign: $?"
pgrep -x vdisplay >/dev/null || bash "$HERE/display.sh"
DMG=$1; shift; K=0
if [ "${1:-}" = teilen ]; then bash "$HERE/teilen.sh" "$BIN" "$V/teilen"; exit 0; fi
for R in "$@"; do
  K=$((K + 1)); L=${R#ohne-}; L=${L#menue-}; N=$K-$R; O="Lunera Lock,Neustart,Lock,Fehlerkonsole"; [ "$R" = "$L" ] || O="Ohne Konto,Fehlerkonsole"; case "$R" in menue-*) O="Menuesprache,Fehlerkonsole";; esac
  echo "== $N"
  perl -e 'alarm shift; exec @ARGV' 470 python3 -u "$HERE/verify.py" --bin "$BIN" --lang "$L" --out "$V/$N" --work "$PWD/w-$N/w" --only "$O"
  pkill -9 -f "$BIN"; sleep 2
done
echo "== Ordner ohne Testvariable"
perl -e 'alarm shift; exec @ARGV' 120 python3 -u "$HERE/ordner.py" "$BIN" "$PWD/ordner"
rm -rf "$V"/*/ohne-schatten "$V"/*/render-2x
exit 0
