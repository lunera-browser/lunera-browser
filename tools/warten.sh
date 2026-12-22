#!/bin/bash
# Endet, sobald der Lauf zum aktuellen Commit fertig ist. Ein Abruf je Runde.
sha=$(git rev-parse HEAD); api=https://api.github.com/repos/lunera-browser/lunera-browser/actions
while :; do
  r=$(curl -s -m 20 "$api/runs?head_sha=$sha&per_page=1" | python -c "
import json,sys
try: r=json.load(sys.stdin)['workflow_runs'][0]; print(r['id'],r['status'],r['conclusion'])
except Exception: print('- unklar -')")
  case "$r" in *completed*) echo "$r"; break ;; esac
  sleep 75
done
