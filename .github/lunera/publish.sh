#!/bin/bash
# Legt einen Ordner als einzigen Commit in einen Branch: publish.sh <mac-shots|mac-log|mac-probe> <ordner>
set -eu
case "$1" in mac-shots|mac-szenen|mac-log-*|mac-verify-*|dmg-*) ;; *) echo "Branch nicht erlaubt: $1"; exit 1 ;; esac
[ -d "$2" ] || { echo "Ordner fehlt: $2"; exit 0; }
T=$(mktemp -d)
cp -R "$2/." "$T/"
cd "$T"
git init -q -b "$1"
git config user.name lunera-browser
git config user.email 372012866+lunera-browser@users.noreply.github.com
git add -A -f
git commit -q -m "$1 ${GITHUB_RUN_ID:-}"
git config http.postBuffer 524288000
AUTH=$(printf 'x-access-token:%s' "$GH_TOKEN" | base64 | tr -d '\n')
echo "::add-mask::$AUTH"
for v in 1 2 3 4 5; do
  git -c http.extraheader="AUTHORIZATION: basic $AUTH" push -q -f "https://github.com/$GITHUB_REPOSITORY.git" "HEAD:refs/heads/$1" && break
  [ $v -lt 5 ] || { echo "Hochladen fehlgeschlagen: $1"; exit 1; }
  sleep $((v * 15))
done
echo "Veroeffentlicht: $1 ($(git ls-files | wc -l | tr -d ' ') Dateien)"
