#!/bin/bash
# screenshots.sh <website|rest>: shots/website/ (Motive, Rohclips in roh/) oder shots/<en|de>/<light|dark>/*.png
set -u
ABLAGE=${GH_TOKEN:-}; unset GH_TOKEN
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

# Nur das Paket mit der vorgegebenen Summe aufnehmen
SOLL=$(cat "$HERE/dmgsha.txt" 2>/dev/null); IST=$(find "$ROOT/dmg" -name '*.dmg' 2>/dev/null | head -1 | while read -r f; do shasum -a 256 "$f" | cut -d' ' -f1; done)
echo "DMG geprueft: ${IST:-keine}, erwartet: ${SOLL:-ohne Vorgabe}"
[ -z "$SOLL" ] || [ "$SOLL" = "$IST" ] || { echo "Falsches Paket, keine Aufnahmen"; exit 1; }

echo "App: $APP"
for k in CFBundleName CFBundleDisplayName CFBundleIdentifier CFBundleIconFile CFBundleIconName; do
  echo "$k: $(/usr/libexec/PlistBuddy -c "Print :$k" "$APP/Contents/Info.plist" 2>/dev/null || echo -)"
done
pgrep -x vdisplay >/dev/null || bash "$HERE/display.sh"
echo "$(date +%T) Bildschirm bereit"

rc=0
case "${LUNERA_ONLY:-}" in szenen|szenenfilme|szenenvault|szenenklein|szenenkarten95|szenenfilme95|szenenfarbe95|szenendrei95|szenendesigns95|szeneneigene95|szenenreihe?96) SZ=1 ;; *) SZ= ;; esac
if [ -n "$SZ" ]; then
  export LUNERA_OHNE_RECHTE=; ende=$(($(date +%s) + 9000))
  [ "$LUNERA_ONLY" = szenen ] && gruppen="farbwahl bild1 karten filme" || gruppen=filme
  [ "$LUNERA_ONLY" = szenenvault ] && gruppen=vault95
  [ "$LUNERA_ONLY" = szenenklein ] && gruppen=klein95
  case "$LUNERA_ONLY" in *95) gruppen=${LUNERA_ONLY#szenen} ;; esac
  [ "$LUNERA_ONLY" = szenenfarbe95 ] && gruppen="start95 import95 farbwahl farbe95"
  [ "$LUNERA_ONLY" = szenenkarten95 ] && gruppen="start95 import95 farbwahl"
  case "$LUNERA_ONLY" in
    szenenreihe196) gruppen="designs96 farbwahl drei95 import95" ;;
    szenenreihe296) gruppen="eigene95 seite96 oben96 raeume96 vaultfilm96 schlaf96" ;;
    szenenreihe396) gruppen="blocker96 vault96" ;;
  esac
  # Ausgabe von publish.sh nie ins Protokoll, sie enthaelt den Schluessel. Nach jeder Szene ablegen: faellt der Rechner aus, bleibt das Fertige. Der Browser bekommt den Schluessel dafuer nicht zu sehen
  for g in $gruppen; do bash "$HERE/szenen.sh" "$BIN" "$ROOT/shots/szenen" $ende $g; pkill -x lumen
    [ -z "$ABLAGE" ] || [ ! -d shots/szenen ] || GH_TOKEN=$ABLAGE perl -e 'alarm shift; exec @ARGV' 180 bash "$HERE/publish.sh" mac-szenen shots/szenen > /dev/null 2>&1; [ $? = 0 ] && echo "Abgelegt nach $g" || echo "Ablage nach $g nicht gelungen"
  done; rm -f shots/szenen.zip
  n=$(find shots/szenen -name '*.png' 2>/dev/null | wc -l | tr -d ' '); echo "Szenen: $n Bilder"; [ "$n" -gt 0 ] || rc=1
elif [ "$PART" = website ]; then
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
    [ "$rc" = "$alt" ] || echo "Trailer: nicht alle Clips gelungen"; [ "$alt" = 0 ] && rc=0
    # Startseite fuer lunera.lu gleich mit
    LUNERA_OHNE_RECHTE= bash "$HERE/szenen.sh" "$BIN" "$ROOT/shots/szenen" $(($(date +%s) + 900)) start95; pkill -x lumen; rm -f shots/szenen.zip ;;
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
