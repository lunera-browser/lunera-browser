# einf.sh (aus verify.sh): DMG-Fenster, Start aus der DMG, Einfuehrung, Import, Standardbrowser und Tasten
APP=/Applications/Lunera.app
xattr -c "$DMG"
schema() { osascript -e "tell application \"System Events\" to tell appearance preferences to set dark mode to $([ "$1" = dunkel ] && echo true || echo false)"; }
dlg() { osascript -e 'tell application "System Events" to tell (first process whose name is "Lunera" or name is "lumen")
set o to ""
repeat with w in windows
repeat with s in static texts of w
set o to o & "TEXT: " & (value of s as text) & linefeed
end repeat
repeat with b in buttons of w
set o to o & "KNOPF: " & (name of b as text) & linefeed
end repeat
end repeat
return o
end tell' 2>&1; }
druck() { osascript -e "tell application \"System Events\" to tell (first process whose name is \"Lunera\" or name is \"lumen\") to click button \"$1\" of window 1" 2>&1; }
weg() { osascript -e 'tell application "Lunera" to quit' >/dev/null 2>&1; sleep 4; pkill -f "Lunera.app/Contents/MacOS"; sleep 3; }

for s in hell dunkel; do
  h "DMG-Fenster $s"; schema $s; sleep 3; open "$DMG"; sleep 9; pic dmg-$s
  osascript -e 'tell application "Finder" to get {bounds of window 1, name of window 1}'
  osascript -e 'tell application "Finder" to eject disk "Lunera"'; sleep 4
done
schema hell
h "Start aus der DMG"; open "$DMG"; sleep 8; SRC=/Volumes/Lunera/Lunera.app
open "$SRC"; sleep 14; pic aus-dmg-frage; dlg
h "Nicht jetzt"; druck "Not Now"; sleep 12; pic aus-dmg-weiter; ls -d "$APP" 2>&1; pgrep -lf "Lunera.app/Contents/MacOS/lumen" | head -2; weg
h "In Programme bewegen"; open "$SRC"; sleep 12; druck "Move to Applications"; sleep 40; pic aus-programmen; ls -d "$APP"; pgrep -lf "Contents/MacOS/lumen" | head -2
codesign --verify --deep --strict "$APP"; echo "codesign: $?"; xattr "$APP"; weg
h "Vorhandene App bleibt"; xattr -w merker eins "$APP"; I1=$(stat -f %i "$APP"); open "$SRC"; sleep 12; pic vorhanden-frage; dlg; druck "Continue Here"; sleep 10
[ "$I1" = "$(stat -f %i "$APP")" ] && [ "$(xattr -p merker "$APP")" = eins ] && echo "OK: nicht ueberschrieben" || echo "FEHLER: veraendert"; weg
h "Download-Schutz bleibt"; xattr -w com.apple.quarantine "0083;$(printf %x "$(date +%s)");Safari;$(uuidgen)" "$APP"; Q=$(xattr -p com.apple.quarantine "$APP")
open "$SRC"; sleep 12; druck "Open Installed App"; sleep 12; pic schutz
[ -n "$(xattr -p com.apple.quarantine "$APP" 2>/dev/null)" ] && echo "OK: Merkmal noch da ($Q)" || echo "FEHLER: Merkmal entfernt"
pkill -x CoreServicesUIAgent; weg
# Fuer die folgenden Tests nur in dieser Testkopie: das oben selbst gesetzte Merkmal wieder weg
xattr -d com.apple.quarantine "$APP"; hdiutil detach /Volumes/Lunera -force
h "Einfuehrung"
for x in "de light" "de dark" "en light" "en dark"; do
  set -- $x; [ "$2" = dark ] && schema dunkel || schema hell
  lim 240 python3 -u "$HERE/einfuehrung.py" --bin "$APP/Contents/MacOS/lumen" --lang "$1" --scheme "$2" --out "$V/einfuehrung" --work "$PWD/ew-$1-$2"; echo "Ende: $?"; pkill -f "$APP/Contents/MacOS"; sleep 2
done
schema hell
for l in nl fr es ja pl zh cs; do
  lim 120 python3 -u "$HERE/einfuehrung.py" --bin "$APP/Contents/MacOS/lumen" --lang "$l" --scheme light --out "$V/einfuehrung" --work "$PWD/ew-$l" --texte; echo "$l: $?"; pkill -f "$APP/Contents/MacOS"; sleep 2
done
h "Import, Standardbrowser, Tasten"
lim 500 python3 -u "$HERE/mac_einf.py" --bin "$APP/Contents/MacOS/lumen" --out "$V/funktion" --work "$PWD/ew-funktion"; echo "Ende: $?"
for l in us de; do
  h "Kuerzel, Tastatur $l"; lim 600 python3 -u "$HERE/mac_tasten.py" --bin "$APP/Contents/MacOS/lumen" --layout $l --out "$V/tasten" --work "$PWD/ew-tasten-$l"; echo "Ende: $?"; pkill -f "$APP/Contents/MacOS"; sleep 2
done
h "Licht, Himmel, Erweiterungen, Tresor"; lim 600 python3 -u "$HERE/mac_neu.py" --bin "$APP/Contents/MacOS/lumen" --out "$V/neu" --work "$PWD/ew-neu"; echo "Ende: $?"; pkill -f "$APP/Contents/MacOS"
rm -rf "${V:?}"/*/render-2x "${V:?}"/*/ohne-schatten
ls "$HOME/Library/Logs/DiagnosticReports" 2>/dev/null | grep -iE "lum|lun|plugin" || echo "keine Absturzberichte"
