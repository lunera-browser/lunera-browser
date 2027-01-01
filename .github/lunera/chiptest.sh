#!/bin/bash
# chiptest.sh <ordner>: legt die geprueften Teile der Universal-DMG einmalig in den Zweig dmg-<version>. Ein vorhandener Zweig bleibt, wie er ist
set -euo pipefail
V=0.9.2; X=ad038ab89de462c5c4f7279b890e814d564825c99fc346751de4d33b8482a8f2; B=dmg-$V; U=https://github.com/$GITHUB_REPOSITORY.git
if [ -n "$(git ls-remote --heads "$U" "refs/heads/$B")" ]; then echo "$B gibt es schon, nichts zu tun"; exit 0; fi
D=$(find "$1" -name '*.dmg'); [ "$(echo "$D" | wc -l)" = 1 ]
echo "$X  $D" | sha256sum -c -
T=$(mktemp -d); split -b 90m -a 2 "$D" "$T/teil."; cd "$T"
[ "$(ls teil.* | tr '\n' ' ')" = "teil.aa teil.ab " ]
sha256sum teil.aa teil.ab | tee SHA256SUMS
cat > README.md <<E
# Lunera $V for macOS

Universal app for Intel and Apple silicon, split into two parts.

SHA-256 of the joined file: $X
E
git init -q -b "$B"; git config user.name lunera-browser; git config user.email 372012866+lunera-browser@users.noreply.github.com
git add -A -f; git commit -q -m "Lunera $V for macOS"; git config http.postBuffer 524288000
AUTH=$(printf 'x-access-token:%s' "$GH_TOKEN" | base64 | tr -d '\n'); echo "::add-mask::$AUTH"
git -c http.extraheader="AUTHORIZATION: basic $AUTH" push -q "$U" "HEAD:refs/heads/$B"; echo "Angelegt: $B"
