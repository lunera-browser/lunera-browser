#!/bin/bash
# Verpackt die App ohne Signatur: ipa.sh <Lunera.app> <zielordner>
set -euo pipefail
app="$1"; ziel="$(cd "$2" && pwd)"
# Jeder Bau bekommt eine hoehere Nummer (Datum und Uhrzeit, UTC), damit er sich ueber die vorhandene App installieren laesst.
/usr/libexec/PlistBuddy -c "Set :CFBundleVersion $(date -u +%y%m%d.1%H%M)" "$app/Info.plist"
v=$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$app/Info.plist")
t=$(mktemp -d); mkdir "$t/Payload"
cp -R "$app" "$t/Payload/"
rm -rf "$t/Payload/Lunera.app/_CodeSignature" "$t/Payload/Lunera.app/embedded.mobileprovision"
(cd "$t" && zip -qry "$ziel/Lunera-$v-unsigniert.ipa" Payload)
lipo -archs "$app/Lunera"
/usr/libexec/PlistBuddy -c Print "$app/Info.plist"
if strings - "$app/Lunera" | grep LUNERA_DEMO; then echo "Demo-Code in der App"; exit 1; fi
(cd "$ziel" && unzip -l ./*.ipa && shasum -a 256 ./*.ipa)
