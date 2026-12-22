#!/bin/bash
# Zeigt wartende und laufende Mac-Auftraege im Repo.
api=https://api.github.com/repos/lunera-browser/lunera-browser/actions
curl -s "$api/runs?per_page=15" | python -c "
import json,sys,urllib.request
for r in json.load(sys.stdin)['workflow_runs']:
    if r['status']=='completed' and r['head_branch']!='ios-build': continue
    js=json.load(urllib.request.urlopen('$api/runs/%s/jobs'%r['id']))['jobs']
    for j in js:
        if j['conclusion']!='skipped' and 'ubuntu-latest' not in j['labels']: print(r['id'],r['head_branch'],j['name'],j['status'],j['conclusion'],j['labels'],j['started_at'],[s['name'] for s in j['steps'] if s['status']=='in_progress'])"
