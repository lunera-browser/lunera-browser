# umzug.sh (aus verify.sh): Start aus der DMG, "Move to Applications" im eigenen Hinweis von Lunera, danach Signatur und Inhalt. Wartet auf den Neustart aus Programme statt auf eine feste Zeit
APP=/Applications/Lunera.app; SRC=/Volumes/Lunera/Lunera.app; rm -rf "$APP"; xattr -c "$DMG"; open "$DMG"; sleep 12; ls -d "$SRC"
P='(first process whose name is "Lunera" or name is "lumen")'; f=0; codesign --verify --deep --strict "$SRC"; echo "codesign in der DMG: $?"
h "Umzug nach Programme"; open "$SRC"; k=; for i in $(seq 40); do osascript -e "tell application \"System Events\" to tell $P to get name of buttons of window 1" 2> /dev/null | grep -q "Move to Applications" && { k=$i; break; }; sleep 3; done
if [ -z "$k" ]; then echo "NICHT GEPRUEFT Hinweis kam nicht"; f=1; pic umzug-fehlt; pgrep -lf lumen | cut -c1-200; osascript -e "tell application \"System Events\" to tell $P to get {name, title of windows, name of buttons of windows}" 2>&1; lim 40 /usr/bin/sample "$(pgrep -x lumen | head -1)" 3 -file "$V/stapel.txt" > /dev/null 2>&1; else
  osascript -e "tell application \"System Events\" to tell $P to click button \"Move to Applications\" of window 1"; A=$(date +%s); neu=
  for i in $(seq 75); do s=$(( $(date +%s) - A )); echo "$s s: $(du -sk "$APP" 2> /dev/null | cut -f1) KB, laeuft aus: $(pgrep -lf 'Contents/MacOS/lumen' | grep -oE '/(Volumes|Applications)[^ ]*Lunera.app' | sort -u | tr '\n' ' ')"
    pgrep -f "^$APP/Contents/MacOS/lumen" > /dev/null && { neu=$s; break; }; [ $s -gt 200 ] && break; sleep 2; done
  [ -n "$neu" ] && echo "ok   Neustart aus Programme nach $neu s" || { echo "NEIN kein Neustart aus Programme"; f=1; }; sleep 12; pic umzug
  codesign --verify --deep --strict --verbose=4 "$APP" 2>&1 | tail -5; codesign --verify --deep --strict "$APP" && echo "ok   Signatur nach dem Umzug" || { echo "NEIN Signatur nach dem Umzug"; f=1; }
  diff -rq "$SRC" "$APP" | head -20; [ -z "$(diff -rq "$SRC" "$APP" | head -1)" ] && echo "ok   Inhalt gleich" || { echo "NEIN Inhalt anders"; f=1; }; xattr -l "$APP" | cut -c1-160
fi
pkill -TERM -x lumen; sleep 5; echo "Ende: $f"; exit $f
