#!/bin/bash
# universal.sh <x64.app> <arm64.app> <version> <ziel.dmg>: beide Chips in eine App, Name, Version, Signatur, DMG
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
export TOPSRC=$PWD
T=$(mktemp -d)
cp "$HERE/uni_buildconfig.py" "$T/buildconfig.py"
export PYTHONDONTWRITEBYTECODE=1 PYTHONPATH="$T:$TOPSRC/python/mozbuild:$TOPSRC/testing/mozbase/mozfile:$TOPSRC/third_party/python/six:$TOPSRC/third_party/python/packaging" LIPO=lipo

if [ -n "$2" ]; then
  # Beide Baue haben denselben Programmcode. Programmteile werden zusammengefuegt, der Rest gilt aus dem Intel-Bau.
  diff <(cd "$1" && find . -type f | sort) <(cd "$2" && find . -type f | sort) || { echo "Dateilisten verschieden"; exit 1; }
  (cd "$1" && find . -type f | sort) | while IFS= read -r f; do
    case "$(file -b "$1/$f")" in
      Mach-O*)
        case "$4" in *x86_64*) continue ;; esac
        x=$(lipo -archs "$1/$f"); y=$(lipo -archs "$2/$f")
        [ "$x" = x86_64 ] && [ "$y" = arm64 ] || { echo "Unerwartet: $f $x $y"; exit 1; }
        lipo -create "$1/$f" "$2/$f" -output "$T/lipo"; cat "$T/lipo" > "$1/$f"; echo "beide Chips: $f" ;;
      *) cmp -s "$1/$f" "$2/$f" && continue
        case "$f" in *omni.ja) python3 "$HERE/vergleich.py" "$1/$f" "$2/$f" ;; esac
        # Der Apple-Chip-Bau stammt vom neueren Stand: seine Oberflaeche gilt fuer beide
        if [ -z "${PATCH:-}" ]; then echo "Aus dem Apple-Chip-Bau: $f"; cat "$2/$f" > "$1/$f"; else echo "Aus dem Intel-Bau: $f"; fi ;;
    esac
  done
fi
A="$T/dmg/Lunera.app"
mkdir -p "$T/dmg"
ditto "$1" "$A"
P="$A/Contents/Info.plist"
pb() { /usr/libexec/PlistBuddy -c "$1" "$P"; }
pb "Set :CFBundleName Lunera"
pb "Add :CFBundleDisplayName string Lunera"
pb "Set :CFBundleShortVersionString $3"
pb "Set :CFBundleGetInfoString Lunera $3"
pb "Delete :MozillaDeveloperRepoPath" || true
pb "Delete :MozillaDeveloperObjPath" || true
perl -pi -e 's/Lunera Browser/Lunera/g' "$P"
pb "Add :CFBundleLocalizations array"
for l in en de nl fr es ja pl zh-Hans cs; do
  pb "Add :CFBundleLocalizations: string $l"
  mkdir -p "$A/Contents/Resources/$l.lproj"
  printf 'CFBundleName = "Lunera";\nCFBundleDisplayName = "Lunera";\n' | iconv -f utf-8 -t utf-16 > "$A/Contents/Resources/$l.lproj/InfoPlist.strings"
done
{
  cat <<'S'
NSCameraUsageDescription = "Nur Websites, denen du es erlaubst, können die Kamera benutzen.";
NSMicrophoneUsageDescription = "Nur Websites, denen du es erlaubst, können das Mikrofon benutzen.";
NSLocationUsageDescription = "Nur Websites, denen du es erlaubst, können deinen Standort abfragen.";
NSLocationWhenInUseUsageDescription = "Nur Websites, denen du es erlaubst, können deinen Standort abfragen.";
NSLocationAlwaysAndWhenInUseUsageDescription = "Nur Websites, denen du es erlaubst, können deinen Standort abfragen.";
NSDownloadsFolderUsageDescription = "Lunera speichert hier deine Downloads.";
NSDocumentsFolderUsageDescription = "Lunera öffnet und speichert hier Dateien, wenn du es willst.";
CFBundleName = "Lunera";
CFBundleDisplayName = "Lunera";
S
} | iconv -f utf-8 -t utf-16 > "$A/Contents/Resources/de.lproj/InfoPlist.strings"
plutil -lint "$P" "$A"/Contents/Resources/*.lproj/InfoPlist.strings
touch "$A"

[ -z "${PATCH:-}" ] || python3 "$HERE/flicken.py" "$A/Contents/Resources/browser/omni.ja" "$TOPSRC" $([ "$PATCH" != liste ] || echo "$HERE/nur.txt")
python3 -I "$HERE/pruefe-sprachdateien.py" "$A/Contents/Resources/browser/omni.ja"
python3 -I "$HERE/ohne_schutz.py" "$A" $(cat "$HERE/schutz.txt")
if [ "${PATCH:-}" != oberflaeche ]; then
  # App-Symbol immer frisch: Assets.car aus firefox.icns, dazu die icns-Dateien. Der Linux-Bau bringt nur ein altes Assets.car aus 0.9.2 mit
  R="$A/Contents/Resources"; rm -f "$TOPSRC/browser/branding/lumen/Assets.car"
  mkdir -p "$TOPSRC/browser/app/macbuild/Contents"; [ -f "$TOPSRC/browser/app/macbuild/Contents/Info.plist.in" ] || : > "$TOPSRC/browser/app/macbuild/Contents/Info.plist.in"
  (cd "$TOPSRC" && bash "$HERE/icon.sh")
  [ -s "$TOPSRC/browser/branding/lumen/Assets.car" ] || { echo "Assets.car nicht gebaut"; exit 1; }
  for f in firefox.icns document.icns Assets.car; do [ -f "$R/$f" ] || { echo "Fehlt in der App: $f"; exit 1; }; cat "$TOPSRC/browser/branding/lumen/$f" > "$R/$f"; done
  shasum -a 256 "$R/firefox.icns" "$R/document.icns" "$R/Assets.car" "$TOPSRC/browser/branding/lumen/disk.icns"
fi
xattr -cr "$A"
find "$A" -type f -print0 | while IFS= read -r -d '' f; do
  m="$(dirname "$(dirname "$f")")/Info.plist"
  [ "$(basename "$(dirname "$f")")" = MacOS ] && [ "$(/usr/libexec/PlistBuddy -c 'Print :CFBundleExecutable' "$m" 2>/dev/null)" = "$(basename "$f")" ] && continue
  case "$(file -b "$f")" in Mach-O*) codesign --force --timestamp=none -s - "$f" ;; esac
done
find "$A/Contents" -depth \( -name '*.app' -o -name '*.framework' \) -type d -print0 | xargs -0 -I{} codesign --force --timestamp=none -s - {}
codesign --force --timestamp=none -s - "$A"
codesign --verify --deep --strict --verbose=2 "$A"
for c in $(lipo -archs "$A/Contents/MacOS/XUL"); do codesign --verify --deep --strict --arch $c "$A" && echo "Signatur $c gueltig"; done

B="$TOPSRC/browser/branding/lumen"
if [ -f "$B/background@2x.png" ]; then cp "$B/background.png" "$T/bild.png"; cp "$B/background@2x.png" "$T/bild@2x.png"; else swift "$HERE/dmg_bild.swift" "$T/bild.png" "$T/bild@2x.png"; fi
tiffutil -cathidpicheck "$T/bild.png" "$T/bild@2x.png" -out "$T/bild.tiff"
pip3 install -q --disable-pip-version-check --target "$T/pip" dmgbuild==1.6.7
cat > "$T/dmg.py" <<S
format = "ULMO"
filesystem = "HFS+"
files = ["$A"]
symlinks = {"Applications": "/Applications"}
icon = "$TOPSRC/browser/branding/lumen/disk.icns"
background = "$T/bild.tiff"
window_rect = ((240, 180), (660, 420))
icon_size = 128
text_size = 13
icon_locations = {"Lunera.app": (180, 190), "Applications": (480, 190)}
show_status_bar = show_tab_view = show_toolbar = show_pathbar = show_sidebar = False
default_view = "icon-view"
S
mkdir -p "$(dirname "$4")"
PYTHONPATH="$T/pip" python3 -m dmgbuild -s "$T/dmg.py" Lunera "$4"
hdiutil verify "$4"
# Nachweis an der fertigen DMG: die ausgetauschten Dateien stimmen Byte fuer Byte mit dem Quellstand ueberein, die Signatur gilt, keine private Erweiterung
if [ "${PATCH:-}" = liste ]; then
  mkdir "$T/probe"; hdiutil attach "$4" -nobrowse -readonly -mountpoint "$T/probe" > /dev/null
  python3 -I "$HERE/nachweis.py" "$T/probe/Lunera.app/Contents/Resources" "$TOPSRC" "$HERE/nur.txt" && codesign --verify --deep --strict "$T/probe/Lunera.app" && python3 -I "$HERE/ohne_schutz.py" "$T/probe/Lunera.app" $(cat "$HERE/schutz.txt") && r=0 || r=1
  hdiutil detach "$T/probe" -quiet || true; [ $r = 0 ] || { rm -f "$4"; echo "Nachweis an der DMG gescheitert"; exit 1; }
fi
ls -la "$4"; shasum -a 256 "$4"
