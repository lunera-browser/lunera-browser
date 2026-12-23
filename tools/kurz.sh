#!/bin/bash
# Nur die unsignierte .ipa, im Klon von ios-quelle aufrufen: kurz.sh <ergebnisordner> [sekunden] [bild]
# Mit "bild" danach ein Startbild vom iPad-Simulator, das nicht ueber das Ergebnis entscheidet.
# Mit GH_TOKEN und GITHUB_REPOSITORY liegt die .ipa sofort auf ios-ipa.
set -uo pipefail
mkdir -p "$1"; ziel="$(cd "$1" && pwd)"; grenze="${2:-420}"; SECONDS=0
cd "$(dirname "$0")/.." || exit 1
L="$ziel/log"; mkdir -p "$L" "$ziel/ipa" "$ziel/bilder"
sag() { echo "$SECONDS s: $*" | tee -a "$L/kurz.txt"; }
rest() { local r=$((grenze - SECONDS)); [ $r -gt 5 ] && echo $r || echo 5; }
lim() { perl -e 'alarm shift; exec @ARGV' "$@"; }
xc() { xcodebuild -version 2>/dev/null | awk 'NR==1{print int($2)}'; }
if [ "$(xc)" != 26 ]; then
  x=$(ls -d /Applications/Xcode_26*.app /Applications/Xcode-26*.app 2>/dev/null | grep -vi beta | sort -V | tail -1)
  [ -n "$x" ] && export DEVELOPER_DIR="$x/Contents/Developer"
fi
[ "$(xc)" = 26 ] || { sag "Xcode 26 fehlt"; exit 1; }
sag "ios-quelle: $(git log -1 --format='%H %s')"
xg="$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/lunera-xg.XXXXXX")"
curl -fsSL --retry 3 --max-time 120 -o "$xg/xg.zip" https://github.com/yonaskolb/XcodeGen/releases/latest/download/xcodegen.zip &&
  unzip -q "$xg/xg.zip" -d "$xg" && "$xg/xcodegen/bin/xcodegen" generate >"$L/projekt.log" 2>&1 || { sag "Projekt nicht erzeugt"; exit 1; }
lim "$(rest)" xcodebuild -project Lunera.xcodeproj -scheme Lunera -configuration Release -sdk iphoneos -destination 'generic/platform=iOS' \
  -derivedDataPath dd-ipa CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY= build >"$L/ipa.log" 2>&1 &&
  bash tools/ipa.sh dd-ipa/Build/Products/Release-iphoneos/Lunera.app "$ziel/ipa" >"$L/ipa-inhalt.txt" 2>&1 || {
  rm -f "$ziel/ipa/"*; sag ".ipa fehlt"; grep -E 'error:' "$L/ipa.log" | sort -u | tee -a "$L/kurz.txt"; tail -5 "$L/ipa.log"
  [ -n "${GH_TOKEN:-}" ] && [ -n "${GITHUB_REPOSITORY:-}" ] && bash tools/ablegen.sh ios-log "$L"; exit 1; }
sag ".ipa gebaut"
if [ -n "${GH_TOKEN:-}" ] && [ -n "${GITHUB_REPOSITORY:-}" ]; then
  if bash tools/ablegen.sh ios-ipa "$ziel/ipa"; then sag ".ipa auf ios-ipa"; else sag "Nicht abgelegt"; exit 1; fi
fi
[ "${3:-}" = bild ] || exit 0

bild() {
  local rt g app
  rt=$(bash tools/laufzeit.sh); [ -n "$rt" ] || return 1
  g=$(xcrun simctl create Lunera-Kurz "$(bash tools/ipad.sh)" "$rt") || return 1
  xcrun simctl boot "$g"
  lim "$(rest)" xcodebuild -project Lunera.xcodeproj -scheme Lunera -configuration Debug -sdk iphonesimulator -destination "id=$g" -derivedDataPath dd \
    ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO build >"$L/bild.log" 2>&1 &&
    lim "$(rest)" xcrun simctl bootstatus "$g" -b >>"$L/bild.log" 2>&1 &&
    app=dd/Build/Products/Debug-iphonesimulator/Lunera.app && xcrun simctl install "$g" "$app" &&
    SIMCTL_CHILD_LUNERA_DEMO=1 SIMCTL_CHILD_LUNERA_LANG=de SIMCTL_CHILD_LUNERA_COUNT=8 SIMCTL_CHILD_LUNERA_ICONS=1 xcrun simctl launch "$g" lu.lunera.browser >>"$L/bild.log" 2>&1 &&
    sleep 12 && xcrun simctl io "$g" screenshot "$ziel/bilder/ipad-start.png" >>"$L/bild.log" 2>&1
  local r=$?
  # Laeuft die App nach dem Start noch?
  if [ $r = 0 ]; then xcrun simctl spawn "$g" launchctl list 2>/dev/null | grep lu.lunera.browser >/dev/null && sag "App laeuft auf dem iPad" || { sag "App ist auf dem iPad beendet"; r=1; }; fi
  xcrun simctl delete "$g" >/dev/null 2>&1
  return $r
}
if bild; then sag "Startbild fertig"; else sag "Startbild fehlt"; fi
exit 0
