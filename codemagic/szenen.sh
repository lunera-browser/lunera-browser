#!/bin/bash
# szenen.sh <holen|bild1|farbwahl|karten|filme|fazit>: Aufnahmen fuer die Website, zusammen hoechstens 32 Minuten
# DMG_URL und DMG_SHA: fertige DMG. Beide leer: die App wird im selben Lauf aus den uebersetzten Teilen gepackt (VON)
set -uo pipefail
L=$PWD/.github/lunera; E=$PWD/ergebnis; mkdir -p "$E"; A=$PWD/app/Lunera.app; export LUNERA_OHNE_RECHTE=1
case "$1" in
  holen)
    echo $(($(date +%s) + 1920)) > bis.txt; sw_vers; uname -m
    if [ -n "${DMG_URL:-}" ]; then
      curl -fsSL --retry 3 --max-time 240 -o neu.dmg "$DMG_URL" && echo "${DMG_SHA:?}  neu.dmg" | shasum -a 256 -c - || exit 1
    else
      bash codemagic/pack.sh holen && bash codemagic/pack.sh packen && mv "$E"/Lunera-*.dmg neu.dmg || exit 1
    fi
    mkdir -p mnt app; hdiutil attach neu.dmg -nobrowse -readonly -mountpoint "$PWD/mnt" > /dev/null && ditto mnt/Lunera.app "$A"; r=$?; hdiutil detach mnt -quiet; [ $r = 0 ] || exit 1
    codesign --verify --deep --strict "$A" || exit 1; /usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$A/Contents/Info.plist"
    # Fuer die Filme; laeuft nebenher, damit die Bilder nicht warten
    command -v ffmpeg || { HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1 nohup brew install -q ffmpeg > ffmpeg.txt 2>&1 & }
    bash "$L/display.sh" 2>&1 | tail -n 5 ;;
  bild1|farbwahl|karten|filme)
    [ "$1" != filme ] || for i in $(seq 40); do command -v ffmpeg && break; pgrep -x brew.sh ruby > /dev/null || pgrep -f "brew.* ffmpeg" > /dev/null || break; sleep 5; done
    bash "$L/szenen.sh" "$A/Contents/MacOS/lumen" "$E/szenen" "$(cat bis.txt)" "$1"; pkill -x lumen; exit 0 ;;
  fazit) grep -E "FEHLER|Zeit ist um|faellt weg|Zahl|Szene [0-9a-z]+: " "$E/szenen/protokoll.txt"; n=$(ls "$E"/szenen/*.png | wc -l); echo "$n Bilder, $(ls "$E"/szenen/*.mp4 2>/dev/null | wc -l) Filme"; [ "$n" -gt 0 ] ;;
esac
