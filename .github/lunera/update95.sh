#!/bin/bash
# update95.sh <Lunera.app neu> <version> <ordner> [sekunden]: Update von 0.9.4, von 0.9.2 und 0.9.2 -> 0.9.4 -> neu, dazu eine neue Installation. Vault muss danach offen bleiben.
# Nur auf Leihrechnern: raeumt dort den Eintrag "Lunera Vault" aus dem Schluesselbund. Alte Fassungen und Profile liegen in einem Temp-Ordner, nicht im Ergebnis.
set -uo pipefail
H=$(cd "$(dirname "$0")" && pwd); APP=$1; NEU=$2; W=$3; ENDE=$(( $(date +%s) + ${4:-1500} )); mkdir -p "$W"; T=$(mktemp -d) || exit 1; export LUNERA_OHNE_RECHTE=1
[ "${CI:-}" = true ] || { echo "nur auf Leihrechnern"; exit 1; }
lim() { perl -e 'alarm shift; exec @ARGV' "$@"; }
b() { echo "$1/Contents/MacOS/lumen"; }
leer() { for _ in 1 2 3; do lim 10 /usr/bin/security delete-generic-password -a "Lunera Vault" < /dev/null > /dev/null 2>&1 || break; done; }
holen() {
  curl -fsSL --retry 3 --max-time 240 -o "$T/$1.dmg" "https://download.lunera.lu/Lunera-$1-macos-universal.dmg" && echo "$2  $T/$1.dmg" | shasum -a 256 -c - || return 1
  local r; mkdir -p "$T/mnt-$1" "$T/$1"; lim 90 /usr/bin/hdiutil attach "$T/$1.dmg" -nobrowse -readonly -mountpoint "$T/mnt-$1" > /dev/null || return 1
  ditto "$T/mnt-$1/Lunera.app" "$T/$1/Lunera.app"; r=$?; lim 60 /usr/bin/hdiutil detach "$T/mnt-$1" -quiet; return $r
}
f=0
# lauf <name> <befehl>...
lauf() {
  local n=$1 r s t=$SECONDS; shift; s=$((ENDE - $(date +%s))); [ $s -gt 330 ] && s=330
  if [ $s -lt 60 ]; then echo "NICHT GEPRUEFT $n: keine Zeit mehr"; f=1; return; fi
  echo; echo "== $(date +%T) $n"; leer
  MOZ_LOG="timestamp,append,keychainsecret:5" MOZ_LOG_FILE="$T/$n-log" lim $s python3 -u "$@" --out "$W/$n" --work "$T/work-$n/p"; r=$?; pkill -x lumen
  cat "$T/$n"-log* 2> /dev/null | grep -oE "keychainsecret .*" | sort | uniq -c | cut -c1-200
  [ $r = 0 ] || f=1; echo "ERGEBNIS $n: $([ $r = 0 ] && echo bestanden || echo "nicht bestanden ($r)"), $((SECONDS - t)) s"
}
holen 0.9.2 ad038ab89de462c5c4f7279b890e814d564825c99fc346751de4d33b8482a8f2 || { echo "FEHLER 0.9.2 nicht geladen"; exit 1; }
holen 0.9.4 0f07f1883980d92a03edd1f9977603b2ce76895c8e92a8568535686f4bddb488 || { echo "FEHLER 0.9.4 nicht geladen"; exit 1; }
A=$(b "$T/0.9.2/Lunera.app"); M=$(b "$T/0.9.4/Lunera.app"); N=$(b "$APP")
lauf von-094 "$H/mac_update.py" --alt "$M" --bin "$N" --von 0.9.4 --auf "$NEU"
lauf von-092 "$H/mac_update.py" --alt "$A" --bin "$N" --von 0.9.2 --auf "$NEU"
lauf ueber-094 "$H/mac_update.py" --alt "$A" --ueber "$M" --bin "$N" --von 0.9.2 --auf "$NEU"
lauf neu "$H/schluessel.py" --bin "$N"
exit $f
