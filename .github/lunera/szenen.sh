#!/bin/bash
# szenen.sh <programm> <ordner> <unixzeit bis> <gruppe>: Aufnahmen der Szenenliste in Gruppen, nach jeder liegt alles Fertige in <ordner>.zip
set -uo pipefail
H=$(cd "$(dirname "$0")" && pwd); B=$1; O=$2; E=$3; mkdir -p "$O" szenen-work; Z=$(cd "$O/.." && pwd)/$(basename "$O").zip; export LUNERA_OHNE_RECHTE=${LUNERA_OHNE_RECHTE-1}
lim() { perl -e '$s = shift; $p = fork; if (!$p) { setpgrp(0, 0); exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", -$p) : kill("TERM", -$p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; $c = $?; kill("KILL", -$p) if $n; exit($n ? 142 : $c >> 8 || ($c ? 1 : 0))' "$@"; }
rest() { echo $((E - $(date +%s))); }
lauf() { # <name> <hoechstens s> <szenen>
  local r=$(rest); [ "$r" -gt 60 ] || { echo "Zeit ist um: $1"; return; }; [ "$r" -ge "$2" ] || set -- "$1" "$r" "$3"
  echo "$(date +%T) Gruppe $1, hoechstens $2 s"; lim "$2" python3 -u "$H/mac_szenen.py" --bin "$B" --out "$O" --work "$PWD/szenen-work/$1/p" --szenen "$3" --ende "$E" --zip "$Z" 2>&1 | tee -a "$O/protokoll.txt"
}
case "$4" in
  bild1) lauf bild1 300 1 ;;
  farbwahl) lim 120 python3 -u "$H/einfuehrung.py" --bin "$B" --lang en --scheme light --out "$O" --work "$PWD/szenen-work/farbwahl/p" --szene9 2>&1 | tee -a "$O/protokoll.txt" ;;
  karten) lauf karten 900 2,3,6,4,5,10,7; lauf privat 200 8; lauf vault 200 vault ;;
  filme) lauf film1 500 spaces; lauf film2 1400 oben,anheften,seite,farbe; lauf film3 200 vaultfilm ;;
esac
python3 "$H/packen.py" "$O" "$Z"; ls "$O" | head -90; exit 0
