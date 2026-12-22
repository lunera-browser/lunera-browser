#!/bin/bash
# chiptest.sh <ordner>: legt die geprueften Teile der Universal-DMG einmalig in den Zweig dmg-chiptest. Ein vorhandener Zweig bleibt, wie er ist
set -euo pipefail
B=dmg-chiptest; U=https://github.com/$GITHUB_REPOSITORY.git
if [ -n "$(git ls-remote --heads "$U" "refs/heads/$B")" ]; then echo "$B gibt es schon, nichts zu tun"; exit 0; fi
D=$(find "$1" -name '*.dmg'); [ "$(echo "$D" | wc -l)" = 1 ]
echo "6a8fc40a3dc67bbbe1a44edbeb3155c1e7b34589cd4979de18fcfeef02dce62a  $D" | sha256sum -c -
T=$(mktemp -d); split -b 90m -a 2 "$D" "$T/teil."; cd "$T"
[ "$(ls teil.* | tr '\n' ' ')" = "teil.aa teil.ab " ]
sha256sum teil.aa teil.ab | tee SHA256SUMS
cat > README.md <<'E'
# Test build, not released

Lunera 0.8.9 for macOS (Intel and Apple silicon), split into two parts for an automated start test on Apple silicon.
This branch is temporary and will be removed after the test.

SHA-256 of the joined file: 6a8fc40a3dc67bbbe1a44edbeb3155c1e7b34589cd4979de18fcfeef02dce62a
E
git init -q -b "$B"; git config user.name lunera-browser; git config user.email 372012866+lunera-browser@users.noreply.github.com
git add -A -f; git commit -q -m "Test build, not released"; git config http.postBuffer 524288000
AUTH=$(printf 'x-access-token:%s' "$GH_TOKEN" | base64 | tr -d '\n'); echo "::add-mask::$AUTH"
git -c http.extraheader="AUTHORIZATION: basic $AUTH" push -q "$U" "HEAD:refs/heads/$B"; echo "Angelegt: $B"
