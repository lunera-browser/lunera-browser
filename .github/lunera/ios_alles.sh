#!/bin/bash
# Baut iPhone-App und WebKit-Probe vollstaendig in einem eigenen Ordner, unabhaengig vom Aufrufer.
# Aufruf: bash alles.sh <ergebnisordner>   (braucht nur Xcode 26, git, python3)
# Mit GH_TOKEN und GITHUB_REPOSITORY legt es Fertiges sofort in ios-ipa, ios-macprobe, ios-bilder, ios-log ab.
set -uo pipefail
[ $# = 1 ] || { echo "Aufruf: alles.sh <ergebnisordner>"; exit 2; }
mkdir -p "$1"; ziel="$(cd "$1" && pwd)"
arbeit="$(mktemp -d "${RUNNER_TEMP:-${TMPDIR:-/tmp}}/lunera-ios.XXXXXX")"
quelle=https://github.com/lunera-browser/lunera-browser.git
xc() { xcodebuild -version 2>/dev/null | awk 'NR==1{print int($2)}'; }
if [ "$(xc)" != 26 ]; then
  x=$(ls -d /Applications/Xcode_26*.app /Applications/Xcode-26*.app 2>/dev/null | grep -vi beta | sort -V | tail -1)
  [ -n "$x" ] && export DEVELOPER_DIR="$x/Contents/Developer"
fi
[ "$(xc)" = 26 ] || { echo "Xcode 26 fehlt"; exit 1; }
if lsof -nP -iTCP:8080 -sTCP:LISTEN >/dev/null 2>&1; then echo "Port 8080 ist belegt"; exit 1; fi
git clone -q --depth 1 -b ios-quelle "$quelle" "$arbeit/ios" || exit 1
cd "$arbeit/ios" || exit 1
mkdir -p aus/log aus/bilder aus/ipa aus/macprobe
git log -1 --format="Stand: %h %s" | tee aus/log/ergebnis.txt
ablegen() {
  mkdir -p "$ziel/$2"; cp -R "aus/$2/." "$ziel/$2/"
  if [ -n "${GH_TOKEN:-}" ] && [ -n "${GITHUB_REPOSITORY:-}" ]; then bash tools/ablegen.sh "$1" "aus/$2" || echo "Nicht abgelegt: $1"; fi
}
teil() {
  local n="$1" t=$SECONDS r=0; shift
  echo "== $n"; "$@" || r=$?
  echo "$n: $([ $r = 0 ] && echo gut || echo "Fehler $r"), $(((SECONDS - t) / 60)) min" | tee -a aus/log/ergebnis.txt
  return $r
}
ende() {
  du -sh "$arbeit" 2>/dev/null | cut -f1 | sed 's/^/Platzbedarf: /' | tee -a aus/log/ergebnis.txt
  ablegen ios-log log
  xcrun simctl delete Lunera-Test Lunera-Klein >/dev/null 2>&1
  cd /; rm -rf "$arbeit"
}
trap ende EXIT
projekt() {
  { sw_vers; xcodebuild -version; uname -m; xcrun simctl list runtimes; df -h /; } | tee aus/log/system.txt
  curl -fsSL -o "$arbeit/xg.zip" https://github.com/yonaskolb/XcodeGen/releases/latest/download/xcodegen.zip &&
    unzip -q "$arbeit/xg.zip" -d "$arbeit/xg" && "$arbeit/xg/xcodegen/bin/xcodegen" generate
}
ipa() {
  xcodebuild -project Lunera.xcodeproj -scheme Lunera -configuration Release -sdk iphoneos -destination 'generic/platform=iOS' \
    -derivedDataPath dd-ipa CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY= build >aus/log/ipa.log 2>&1 || {
    grep -E 'error:' aus/log/ipa.log | sort -u; tail -5 aus/log/ipa.log; return 1; }
  bash tools/ipa.sh dd-ipa/Build/Products/Release-iphoneos/Lunera.app aus/ipa >aus/log/ipa-inhalt.txt 2>&1 || { tail -5 aus/log/ipa-inhalt.txt; rm -f aus/ipa/*; return 1; }
}
teil Projekt projekt || exit 1
ok=0
if teil iPhone-App ipa; then ablegen ios-ipa ipa; else ok=1; fi
teil WebKit-Probe bash tools/probe.sh || ok=1; ablegen ios-macprobe macprobe
teil Simulator bash tools/pruefen.sh || ok=1; ablegen ios-bilder bilder
exit $ok
