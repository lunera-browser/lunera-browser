#!/bin/bash
# Neben den Tests laufen lassen: stapel.sh <ergebnisordner> &
# Steht der Hauptfaden der App laenger als 2 s, zeichnet es 2 s lang auf, was er tut und worauf er wartet.
# Dazu die Last des Rechners. Hoechstens 40 Aufzeichnungen, endet mit dem Skript, das es gestartet hat.
set -u
mkdir -p "$1" || exit 1
n=0; rm -f /tmp/lunera-haengt-*
while [ $n -lt 40 ] && kill -0 "$PPID" 2>/dev/null; do
  for f in /tmp/lunera-haengt-*; do
    [ -e "$f" ] || continue
    pid="${f##*-}"; rm -f "$f"; n=$((n + 1)); z="$1/stapel-$(printf %02d $n)-$(date +%H%M%S)"
    ps -Aro pcpu,state,time,comm | head -15 >"$z-last.txt"; uptime >>"$z-last.txt"
    sample "$pid" 2 -mayDie -file "$z.txt" >/dev/null 2>"$z-fehler.txt"
    [ -s "$z-fehler.txt" ] || rm -f "$z-fehler.txt"
  done
  sleep 0.3
done
