#!/bin/bash
# WebKit-Probe fuer den Mac: Programm fuer Intel und M-Chip bauen, Bilder aufnehmen.
set -uo pipefail
z="$PWD/aus/macprobe"; mkdir -p "$z/bilder"; name="Lunera WebKit-Probe"
bau() { xcodebuild -project Lunera.xcodeproj -scheme LuneraProbe -configuration "$1" -destination 'generic/platform=macOS,variant=Mac Catalyst' \
  -derivedDataPath "$2" ARCHS="$3" ONLY_ACTIVE_ARCH=NO CODE_SIGNING_ALLOWED=NO build >"aus/log/probe-$1.log" 2>&1 || {
  grep -E 'error:' "aus/log/probe-$1.log" | sort -u; tail -5 "aus/log/probe-$1.log"; return 1; }; }
bau Release dd-probe "arm64 x86_64" || exit 1
app="dd-probe/Build/Products/Release-maccatalyst/$name.app"
codesign --force --deep -s - "$app"; codesign --verify --deep --strict "$app" && lipo -archs "$app/Contents/MacOS/$name"
mkdir dmg; cp -R "$app" dmg/; ln -s /Applications dmg/Applications
hdiutil create -quiet -volname "$name" -srcfolder dmg -format UDZO "$z/Lunera-WebKit-Probe-0.1.0-universal.dmg"
bau Debug dd-probe "$(uname -m)" || exit 1
bash tools/mac/display.sh >aus/log/bildschirm.log 2>&1
swiftc tools/fenster.swift -o dd-probe/fenster || exit 1
python3 demo/server.py 8080 >/dev/null 2>&1 & server=$!; trap "kill $server 2>/dev/null" EXIT
prog="$PWD/dd-probe/Build/Products/Debug-maccatalyst/$name.app/Contents/MacOS/$name"
bild() {
  local datei="$1" z0="$PWD/aus/zeiten.txt"; shift; rm -f "$z0"
  env LUNERA_ZEITEN="$z0" LUNERA_DEMO=1 LUNERA_COUNT=6 "$@" "$prog" >>aus/log/probe-lauf.log 2>&1 & local pid=$! id=
  for _ in $(seq 20); do sleep 1; id=$(dd-probe/fenster $pid); [ -n "$id" ] && break; done
  case "$*" in *LUNERA_OPEN=*)
    for _ in $(seq 60); do grep -q "Inhalt da" "$z0" 2>/dev/null && break; sleep 1; done
    echo "Ladezeit $datei: $(paste -sd '|' "$z0" 2>/dev/null)" | tee -a aus/log/probe-zeiten.txt;;
  esac
  sleep 5
  [ -n "$id" ] && screencapture -x -o -l"$id" "$z/bilder/$datei.png" || { echo "Kein Fenster: $datei"; screencapture -x "$z/bilder/$datei-schirm.png"; }
  kill $pid; wait $pid 2>/dev/null
}
for look in light dark; do
  t=$([ $look = dark ] && echo dunkel || echo hell)
  bild start-$t-de LUNERA_LANG=de LUNERA_LOOK=$look
  bild seite-$t-de LUNERA_LANG=de LUNERA_LOOK=$look LUNERA_OPEN=http://localhost:8080/artikel
  bild bunt-$t-de LUNERA_LANG=de LUNERA_LOOK=$look LUNERA_OPEN=http://localhost:8080/bunt
  bild suche-$t-en LUNERA_LANG=en LUNERA_LOOK=$look LUNERA_PANEL=search
  bild einstellungen-$t-de LUNERA_LANG=de LUNERA_LOOK=$look LUNERA_PANEL=settings
done
ls -la "$z" "$z/bilder"
