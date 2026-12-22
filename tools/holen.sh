#!/bin/bash
# Holt die Ergebnis-Branches gleichzeitig nach aus/<branch>.
cd "$(dirname "$0")/.."
for b in ios-log ios-bilder ios-ipa ios-macprobe; do
  ( git fetch -q --depth 1 github "+refs/heads/$b:refs/ergebnis/$b" 2>/dev/null && mkdir -p "aus/$b" && git --work-tree="aus/$b" archive "refs/ergebnis/$b" | tar -x -C "aus/$b" && echo "$b $(git log -1 --format=%s "refs/ergebnis/$b")" ) &
done; wait
