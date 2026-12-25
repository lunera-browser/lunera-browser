#!/bin/bash
# teilen.sh <programm>: Teilen-Dienste ohne Lunera abfragen, dann in Lunera das echte Menue oeffnen
BIN=$1; O=$2; mkdir -p "$O"
cat > probe.swift <<'S'
import AppKit
let t = Date()
let s = NSSharingService.sharingServices(forItems: [URL(string: "https://example.com/")!])
print("Dienste:", s.map { $0.menuItemTitle }, String(format: "%.1f s", Date().timeIntervalSince(t)))
S
cat > icon.swift <<'S'
import AppKit
let t = Date()
let i = NSWorkspace.shared.icon(forFile: "/System/Applications/Notes.app")
var r = NSRect(x: 0, y: 0, width: 64, height: 64)
print("Symbol:", i.cgImage(forProposedRect: &r, context: nil, hints: nil) != nil, String(format: "%.1f s", Date().timeIntervalSince(t)))
S
swiftc -O probe.swift -o probe; swiftc -O icon.swift -o icon
run() { perl -e 'alarm shift; exec @ARGV' "$1" "$2" 2>&1 || echo "$2: keine Antwort in $1 s"; }
ps -axo pid,etime,%cpu,comm | grep -i iconserv | grep -v grep
echo "-- ohne Lunera, 1"; run 60 ./icon
./probe > p1.txt 2>&1 & P=$!; sleep 40
if kill -0 $P 2>/dev/null; then echo "Dienste: keine Antwort in 40 s"; sample $P 3 -mayDie > "$O/probe-sample.txt" 2>&1; A=$(pgrep -x iconservicesagent | head -1); sudo sample "$A" 3 -mayDie > "$O/symboldienst-sample.txt" 2>&1; else cat p1.txt; fi
echo "-- Lunera, Menue wirklich geoeffnet"
perl -e 'alarm shift; exec @ARGV' 400 python3 -u "$(dirname "$0")/verify.py" --bin "$BIN" --lang de --out "$O/lunera" --work "$PWD/w-teilen/w" --only "Teilen"
pkill -9 -f "$BIN"
cat p1.txt; kill -9 $P 2>/dev/null
echo "-- ohne Lunera, 2"; run 60 ./probe
echo "-- Symboldienst neu gestartet"; sudo pkill -9 iconservicesagent; sudo pkill -9 iconservicesd; sleep 5; run 60 ./icon; run 90 ./probe
echo "-- Lunera danach"
perl -e 'alarm shift; exec @ARGV' 400 python3 -u "$(dirname "$0")/verify.py" --bin "$BIN" --lang de --out "$O/lunera2" --work "$PWD/w-teilen2/w" --only "Teilen"
