#!/bin/bash
# Holt die Ergebnis-Branches nach aus/<branch>.
cd "$(dirname "$0")/.."
for b in ios-log ios-bilder ios-ipa ios-macprobe; do
  git fetch -q --depth 1 github "+refs/heads/$b:refs/ergebnis/$b" 2>/dev/null || { echo "$b fehlt"; continue; }
  rm -rf "aus/$b"; mkdir -p "aus/$b"; git archive "refs/ergebnis/$b" | tar -x -C "aus/$b"
  git log -1 --format="%s, %cd" "refs/ergebnis/$b"
done
