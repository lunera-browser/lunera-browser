#!/bin/bash
# pack.sh <holen|packen|pruefen>: fertig uebersetzte Lunera-Teile fuer Intel und Apple-Chip zu einer App und DMG packen, danach kurz pruefen. Uebersetzt nichts
# VON: Zweig mit den geteilten zips. Die Pruefsummen stammen aus der GitHub-Schnittstelle (Lauf 51589488674, app-x86_64 und app-aarch64)
set -uo pipefail
L=$PWD/.github/lunera; E=$PWD/ergebnis; W=$PWD/pruefung; mkdir -p "$E" "$W" in/x64 in/arm; V=0.9.4; DMG=$E/Lunera-$V-macos-universal.dmg
X64=41957f102fca5a356161077a143a69c0a0b2e53264e2c4442890db3f17fb5a2c; ARM=e0e03bcc963c775c75c94e4b612b242dd31fa1ccc63a403b8a37475922d48c24
[ -f "$W/beginn" ] || date +%s > "$W/beginn"
lim() { perl -e '$s = shift; $p = fork; if (!$p) { setpgrp(0, 0); exec @ARGV; exit 127 } $SIG{ALRM} = sub { $n++ ? kill("KILL", -$p) : kill("TERM", -$p); alarm 5 }; alarm $s; 1 while waitpid($p, 0) != $p; $c = $?; kill("KILL", -$p) if $n; exit($n ? 142 : $c >> 8 || ($c ? 1 : 0))' "$@"; }
hol() { # <ordner> <x64|arm> <pruefsumme>
  local t; : > "$1.zip"
  for t in aa ab; do curl -fsSL --retry 3 --max-time 180 "${VON:?}/$2.$t" >> "$1.zip" || return 1; done
  echo "$3  $1.zip" | shasum -a 256 -c - && unzip -q "$1.zip" -d "$1" && tar -xf "$1/app.tar" -C "$1" && rm "$1.zip" "$1/app.tar"
}
case "$1" in
  holen)
    sw_vers; uname -m; df -h / | tail -1
    hol in/x64 x64 $X64 && hol in/arm arm $ARM && ls -d in/x64/*.app in/arm/*.app ;;
  packen)
    P=; for p in python3.12 python3.13 python3.11 python3.10 python3; do command -v $p >/dev/null && $p -c 'import sys;sys.exit(not (3,10)<=sys.version_info[:2]<=(3,13))' && { P=$p; break; }; done
    [ -n "$P" ] || { HOMEBREW_NO_AUTO_UPDATE=1 lim 240 brew install -q python@3.12 && P=$(brew --prefix)/bin/python3.12; } || exit 1
    "$P" -m venv "$W/py" || exit 1; export PATH="$W/py/bin:$PATH" PATCH=liste; python3 --version
    lim 720 bash "$L/universal.sh" "$(ls -d in/x64/*.app)" "$(ls -d in/arm/*.app)" $V "$DMG" > "$E/packen.txt" 2>&1; r=$?
    tail -n 25 "$E/packen.txt"; [ $r = 0 ] && [ -s "$DMG" ] || { echo "Packen: Ende $r"; rm -f "$DMG"; exit 1; }
    (cd "$E" && shasum -a 256 "${DMG##*/}" | tee SHA256.txt; ls -l "${DMG##*/}") ;;
  pruefen) NEU=$V FERTIG=$DMG bash codemagic/pruef.sh fertig; bash codemagic/pruef.sh fazit ;;
esac
