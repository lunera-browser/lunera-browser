#!/bin/bash
# screenshots.sh <website|rest>: shots/website/ (Motive, Rohclips in roh/) oder shots/<en|de>/<light|dark>/*.png
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$PWD
PART=${1:-website}
APP=$(find obj-mac/dist -maxdepth 2 -name "*.app" -type d | head -1)
BIN="$ROOT/$APP/Contents/MacOS/lumen"
if [ ! -x "$BIN" ]; then
  echo "Browser nicht gefunden: $BIN"
  exit 1
fi
mkdir -p shots/website shots-work
exec > >(tee "shots/protokoll-$PART.txt") 2>&1

take() {
  echo "$(date +%T) $*"
  perl -e 'alarm shift; exec @ARGV' "$LIMIT" python3 -u "$@"
  local c=$?
  echo "$(date +%T) Ende $c"
  [ "$c" = 0 ] || { rc=1; [ -n "${LUNERA_OHNE_RECHTE:-}" ] || screencapture -x "shots/fehler-$(date +%H%M%S).png"; }
  pkill -x lumen && sleep 3
  return 0
}

echo "App: $APP"
for k in CFBundleName CFBundleDisplayName CFBundleIdentifier CFBundleIconFile CFBundleIconName; do
  echo "$k: $(/usr/libexec/PlistBuddy -c "Print :$k" "$APP/Contents/Info.plist" 2>/dev/null || echo -)"
done
pgrep -x vdisplay >/dev/null || bash "$HERE/display.sh"
echo "$(date +%T) Bildschirm bereit"

rc=0
if [ "$PART" = website ]; then
  LIMIT=660; script=website.py
  case "${LUNERA_ONLY:-}" in alltag*) script=alltag.py; LIMIT=1200;; esac
  cp "$HERE/stand.txt" shots/website/stand.txt 2>/dev/null
  # "bekannt" vorn: nur die bekannten Websites, dahinter wahlweise einzelne Motive
  [ "${LUNERA_ONLY%%,*}" = bekannt ] || for lang in ${LUNERA_LANGS:-en de}; do
    for scheme in ${LUNERA_SCHEMES:-light dark}; do
      take "$HERE/$script" --bin "$BIN" --lang "$lang" --scheme "$scheme" --out shots/website --work "shots-work/web-$lang-$scheme"
    done
  done
  # Clips fuer den Trailer: nur en und hell; ein Ausfall macht die Bilder nicht ungueltig
  case ",${LUNERA_ONLY:-}," in *,alltag-film,*)
    LIMIT=3000; alt=$rc
    LUNERA_ONLY=alltag-film take "$HERE/mac_film.py" --bin "$BIN" --lang en --scheme light --out shots/website --work shots-work/film
    [ "$rc" = "$alt" ] || echo "Trailer: nicht alle Clips gelungen"; [ "$alt" = 0 ] && rc=0 ;;
  esac
  # Bekannte Websites fuer lunera.lu, eigener Ordner wegen gleicher Dateinamen; faellt ein Motiv aus, zaehlen die uebrigen
  case ",${LUNERA_ONLY:-}," in *,bekannt,*)
    LIMIT=6000; alt=$rc; mkdir -p shots/bekannt; motive=bekannt
    case "$LUNERA_ONLY" in bekannt,*) motive=${LUNERA_ONLY#bekannt,};; esac
    case ",$motive," in *,bekannt,*|*,farbauswahl,*)
      for scheme in light dark; do take "$HERE/einfuehrung.py" --bin "$BIN" --lang en --scheme $scheme --out shots/bekannt --work "shots-work/farbauswahl-$scheme" --farben; done ;;
    esac
    for scheme in light dark; do
      case ",$motive," in *,nurhell,*) [ $scheme = dark ] && continue;; esac
      LUNERA_ONLY=bekannt take "$HERE/mac_bekannt.py" --bin "$BIN" --lang en --scheme $scheme --motive "$motive" --out shots/bekannt --work "shots-work/bekannt-$scheme"
    done
    rc=$alt; ls shots/bekannt/*.png >/dev/null 2>&1 || [ "${LUNERA_ONLY%%,*}" != bekannt ] || rc=1
    echo "Bekannte Websites: $(ls shots/bekannt/*.png 2>/dev/null | wc -l | tr -d ' ') Bilder, $(ls shots/bekannt/roh/*.mov 2>/dev/null | wc -l | tr -d ' ') Rohclips" ;;
  esac
else
  LIMIT=480
  for lang in ${LUNERA_LANGS:-en de}; do
    for scheme in ${LUNERA_SCHEMES:-light dark}; do
      take "$HERE/screenshots.py" --bin "$BIN" --lang "$lang" --scheme "$scheme" --out "shots/$lang/$scheme" --work "shots-work/$lang-$scheme"
    done
  done
fi

find shots -name '*.png' | sort | while read -r f; do
  echo "$f $(sips -g pixelWidth -g pixelHeight "$f" | awk '/pixel/ {printf "%s ", $2}')"
done
ls -la shots/website/roh 2>/dev/null
exit $rc
