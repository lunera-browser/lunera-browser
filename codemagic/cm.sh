#!/bin/bash
# cm.sh <holen|tresor|bilder motive sekunden [schema]|fazit|iphone>: Schritte fuer codemagic.yaml, Aufruf im geklonten Ordner
set -uo pipefail
L=$PWD/.github/lunera; E=$PWD/ergebnis; mkdir -p "$E"
DMG=$PWD/dmg/Lunera-0.8.9-macos-universal.dmg
SHA=6a8fc40a3dc67bbbe1a44edbeb3155c1e7b34589cd4979de18fcfeef02dce62a
VON=https://raw.githubusercontent.com/lunera-browser/lunera-browser/dmg-chiptest
lim() { perl -e 'alarm shift; exec @ARGV' "$@"; }
packen() { [ -d "$1" ] || return 0; rm -f "$E/$2.zip"; ditto -c -k "$1" "$E/$2.zip"; ls -la "$E/$2.zip"; }
app() { mkdir -p mnt "$1"; hdiutil attach "$DMG" -nobrowse -readonly -mountpoint "$PWD/mnt" > /dev/null && ditto mnt/Lunera.app "$1/Lunera.app"; r=$?; hdiutil detach mnt -quiet; [ $r = 0 ] || exit 1; }
# Der Browser zeichnet die Bilder selbst: kein osascript, kein screencapture, keine macOS-Erlaubnis
export LUNERA_OHNE_RECHTE=1
case "$1" in
  holen)
    sw_vers; uname -m; sysctl -n machdep.cpu.brand_string; df -h / | tail -1; du -sh .git
    mkdir -p dmg; for t in SHA256SUMS teil.aa teil.ab; do curl -fsSL --retry 3 --max-time 180 -o "dmg/$t" "$VON/$t" || exit 1; done
    (cd dmg && shasum -a 256 -c SHA256SUMS) || exit 1
    cat dmg/teil.aa dmg/teil.ab > "$DMG"; rm dmg/teil.*
    echo "$SHA  $DMG" | shasum -a 256 -c - ;;
  tresor)
    # Unveraenderte App: Konto, Eintrag, Beenden, Neustart, Eintrag noch da
    app "$PWD/original"; mkdir -p tresor
    lim 240 python3 -u "$L/verify.py" --bin "$PWD/original/Lunera.app/Contents/MacOS/lumen" --lang en --out tresor --work "$PWD/tresor-work" --only "Lunera Lock,Neustart,Fehlerkonsole" 2>&1 | tee tresor/protokoll.txt
    pkill -x lumen; packen tresor tresor
    echo "Tresor: $(grep -cE '^ok +(Lunera Lock|Neustart)' tresor/protokoll.txt) von 2 bestanden" ;;
  bilder)
    A=$PWD/obj-mac/dist/Lunera.app
    if [ ! -d "$A" ]; then
      app "$PWD/obj-mac/dist"
      python3 "$L/flicken.py" "$A/Contents/Resources/browser/omni.ja" "$PWD" || exit 1
      xattr -cr "$A"; codesign --force --deep --sign - "$A"; codesign --verify --deep "$A" || exit 1
    fi
    LUNERA_LANGS=en LUNERA_ONLY=$2 LUNERA_SCHEMES=${4:-light dark} lim "$3" bash "$L/screenshots.sh" website; r=$?
    pkill -x lumen; mv shots/website/render-2x/*.png shots/website/; { cat shots/protokoll-website.txt; echo "Ende $r"; } >> shots/protokoll.txt
    packen shots bilder
    [ "$2" = alltag ] && exit $r
    exit 0 ;;
  fazit)
    ls shots/website/*.png | wc -l; ! grep -E "FEHLER|Ende [1-9]" shots/protokoll.txt ;;
  iphone)
    # Nur die .ipa: Mac-Probe und Simulator weglassen
    grep -vE '^teil (WebKit-Probe|Simulator) ' "$L/ios_alles.sh" > ipa.sh; [ "$(grep -cE '^(if )?teil [A-Zi]' ipa.sh)" = 2 ] || { echo "alles.sh hat sich geaendert"; exit 1; }
    lim 4200 bash ipa.sh "$E/iphone"; r=$?; packen "$E/iphone" iphone; ls "$E"/iphone/ipa/*.ipa && exit $r; exit 1 ;;
esac
