#!/bin/bash
# schluessel.sh <lumen 0.9.2> <lumen 0.9.4> <ordner>: Bleibt der Vault nach dem Neustart offen, und was antwortet der Schluesselbund?
# Nur auf Leihrechnern. Zeigt nie Inhalte. Eintrag "Lunera Vault" stammt dort immer aus dieser Pruefung.
set -uo pipefail
H=$(cd "$(dirname "$0")" && pwd); ALT=$1; NEU=$2; W=$3; mkdir -p "$W"; export LUNERA_OHNE_RECHTE=1
[ "${CI:-}" = true ] || { echo "nur auf Leihrechnern"; exit 1; }
lim() { perl -e 'alarm shift; exec @ARGV' "$@"; }
command -v security > /dev/null && MAC=1 || MAC=
sec() { [ -n "$MAC" ] || return 1; lim 10 /usr/bin/security "$@" < /dev/null 2>&1; }
bund() {
  echo "Schluesselbund Standard: $(sec default-keychain)"; echo "Liste: $(sec list-keychains | tr -s ' \n' ' ')"
  local k; k=$(sec default-keychain | sed 's/^ *"//; s/"$//'); echo "Zustand: $(sec show-keychain-info "$k")"
}
da() { sec find-generic-password -a "Lunera Vault" > /dev/null && echo ja || echo nein; }
leer() { for _ in 1 2 3; do sec delete-generic-password -a "Lunera Vault" > /dev/null || break; done; echo "Alter Eintrag nach dem Aufraeumen noch da: $(da)"; }
# lauf <name> <lumen> [--anlegen]
lauf() {
  local n=$1 b=$2 r t=$SECONDS; shift 2; echo; echo "== $(date +%T) $n"
  echo "Eintrag vorher da: $(da)"
  (while :; do pgrep -x SecurityAgent > /dev/null && echo x >> "$W/$n-abfrage.txt"; sleep 2; done) & local p=$!
  MOZ_LOG="timestamp,append,keychainsecret:5" MOZ_LOG_FILE="$W/$n-log" lim 190 python3 -u "$H/schluessel.py" --bin "$b" --out "$W/$n" --work "$W/work-$n/p" "$@"; r=$?
  kill $p 2> /dev/null; wait $p 2> /dev/null; pkill -x lumen
  echo "Schluesselbund meldet:"; cat "$W/$n"-log* 2> /dev/null | grep -oE "keychainsecret .*" | sort | uniq -c | cut -c1-200
  echo "Abfragefenster des Systems aktiv: $(cat "$W/$n-abfrage.txt" 2> /dev/null | wc -l | tr -d ' ') mal"
  echo "Eintrag nachher da: $(da)"; rm -rf "$W/work-$n"
  echo "ERGEBNIS $n: $([ $r = 0 ] && echo bestanden || echo "nicht bestanden ($r)"), $((SECONDS - t)) s"; return $r
}
bund; leer
lauf 1-alt-leer "$ALT"; a=$?; leer
lauf 2-neu-leer "$NEU"; n=$?
if [ $a = 0 ] && [ $n = 0 ]; then
  # Wie nach einem Update: Der Eintrag der alten Version liegt noch im Schluesselbund
  leer; lauf 3-alt-anlegen "$ALT" --anlegen; lauf 4-neu-nach-alt "$NEU"; n=$?
elif [ -n "$MAC" ]; then
  k="$W/probe.keychain-db"; s=$(sec default-keychain | sed 's/^ *"//; s/"$//'); leer
  sec create-keychain -p "" "$k"; sec set-keychain-settings "$k"; sec unlock-keychain -p "" "$k"; sec list-keychains -d user -s "$k"; sec default-keychain -d user -s "$k"; bund
  lauf 5-neu-eigener-bund "$NEU"
  sec default-keychain -d user -s "$s"; sec list-keychains -d user -s "$s"; sec delete-keychain "$k"
fi
exit $((a + n > 0))
