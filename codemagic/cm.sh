#!/bin/bash
# cm.sh <holen|start|bilder motive sekunden|videos|iphone>: Schritte fuer codemagic.yaml, Aufruf im geklonten Ordner
set -uo pipefail
L=$PWD/.github/lunera; E=$PWD/ergebnis; mkdir -p "$E"
DMG=$PWD/dmg/Lunera-0.8.9-macos-universal.dmg
SHA=6a8fc40a3dc67bbbe1a44edbeb3155c1e7b34589cd4979de18fcfeef02dce62a
VON=https://raw.githubusercontent.com/lunera-browser/lunera-browser/dmg-chiptest
lim() { perl -e 'alarm shift; exec @ARGV' "$@"; }
packen() { [ -d "$1" ] || return 0; rm -f "$E/$2.zip"; ditto -c -k "$1" "$E/$2.zip"; ls -la "$E/$2.zip"; }
case "$1" in
  holen)
    sw_vers; uname -m; sysctl -n machdep.cpu.brand_string; df -h / | tail -1; du -sh .git
    mkdir -p dmg; for t in SHA256SUMS teil.aa teil.ab; do curl -fsSL --retry 3 --max-time 180 -o "dmg/$t" "$VON/$t" || exit 1; done
    (cd dmg && shasum -a 256 -c SHA256SUMS) || exit 1
    cat dmg/teil.aa dmg/teil.ab > "$DMG"; rm dmg/teil.*
    echo "$SHA  $DMG" | shasum -a 256 -c - ;;
  start)
    KURZ_LANGS=en lim 600 bash "$L/verify.sh" "$DMG" kurz; r=$?
    pkill -f Lunera.app/Contents/MacOS; packen verify start-apple-chip
    n=$(grep -cE "^Prozess: [0-9]+" verify/protokoll.txt); m=$(grep -c "ARM64" verify/protokoll.txt)
    echo "Gestartet: $n von 2, als Apple-Chip-Programm: $m (Ende $r)"; [ "$n" = 2 ] ;;
  bilder)
    A=$PWD/obj-mac/dist/Lunera.app
    if [ ! -d "$A" ]; then
      mkdir -p mnt obj-mac/dist; hdiutil attach "$DMG" -nobrowse -readonly -mountpoint "$PWD/mnt" > /dev/null || exit 1
      ditto mnt/Lunera.app "$A"; hdiutil detach mnt -quiet
      python3 "$L/flicken.py" "$A/Contents/Resources/browser/omni.ja" "$PWD" || exit 1
      xattr -cr "$A"; codesign --force --deep --sign - "$A"; codesign --verify --deep "$A" || exit 1
    fi
    LUNERA_LANGS=en LUNERA_ONLY=$2 lim "$3" bash "$L/screenshots.sh" website; r=$?
    pkill -x lumen; packen shots bilder; exit $r ;;
  videos)
    ls shots/website/roh/*.mov > /dev/null 2>&1 || { echo "Keine Rohclips"; exit 0; }
    command -v ffmpeg > /dev/null || HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1 lim 240 brew install -q ffmpeg || exit 1
    lim 300 bash "$L/clips.sh"; r=$?; rm -rf shots/website/roh; packen shots bilder; exit $r ;;
  iphone)
    # Nur die .ipa: Mac-Probe und Simulator weglassen
    grep -vE '^teil (WebKit-Probe|Simulator) ' "$L/ios_alles.sh" > ipa.sh; [ "$(grep -cE '^(if )?teil [A-Zi]' ipa.sh)" = 2 ] || { echo "alles.sh hat sich geaendert"; exit 1; }
    lim 4200 bash ipa.sh "$E/iphone"; r=$?; packen "$E/iphone" iphone; ls "$E"/iphone/ipa/*.ipa && exit $r; exit 1 ;;
esac
