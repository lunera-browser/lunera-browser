#!/bin/bash
# Legt einen Ordner als einzigen Commit in einen Branch: ablegen.sh <ios-log|ios-bilder|ios-ipa> <ordner>
set -eu
case "$1" in ios-log|ios-bilder|ios-ipa|ios-macprobe) ;; *) echo "Branch nicht erlaubt: $1"; exit 1 ;; esac
[ -n "$(ls -A "$2" 2>/dev/null)" ] || { echo "Leer: $2"; exit 0; }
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
git -c http.extraheader="AUTHORIZATION: basic $AUTH" push -q -f "https://github.com/$GITHUB_REPOSITORY.git" "HEAD:refs/heads/$1"
echo "Abgelegt: $1"
