#!/bin/bash
# Sorgt fuer einen Retina-Hauptbildschirm: vorhandener HiDPI-Modus, sonst virtueller Bildschirm. Ausgabe in display.log
HERE=$(cd "$(dirname "$0")" && pwd)
D=${1:-/tmp/lunera-display}
mkdir -p "$D"
swiftc "$HERE/retina.swift" -o "$D/retina" && "$D/retina" | tee "$D/display.log"
if ! grep -q "HiDPI gesetzt" "$D/display.log"; then
  if clang -fobjc-arc -framework Foundation -framework CoreGraphics "$HERE/vdisplay.m" -o "$D/vdisplay"; then
    nohup "$D/vdisplay" > "$D/vdisplay.log" 2>&1 &
    sleep 6
    cat "$D/vdisplay.log"
  fi
fi
system_profiler SPDisplaysDataType | grep -i -E "resolution|looks like|retina|main display" || true
[ -n "${LUNERA_OHNE_RECHTE:-}" ] || osascript -e 'tell application "System Events" to tell every desktop to set picture to "/System/Library/Desktop Pictures/Solid Colors/Silver.png"' >/dev/null 2>&1 || true
defaults write com.apple.dock autohide -bool true; killall Dock 2>/dev/null || true
exit 0
