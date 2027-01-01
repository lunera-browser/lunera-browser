#!/bin/bash
# Baut Assets.car aus dem Lunera-Icon (firefox.icns im Branding-Ordner). macOS nimmt das Symbol zuerst aus Assets.car.
# Klappt das nicht, faellt CFBundleIconName weg und macOS nimmt firefox.icns.
set -u
BRAND=browser/branding/lumen
PLIST=browser/app/macbuild/Contents/Info.plist.in
T=$(mktemp -d)
SET="$T/Media.xcassets/AppIcon.appiconset"

make_car() {
  mkdir -p "$SET" "$T/out" || return 1
  iconutil -c iconset "$BRAND/firefox.icns" -o "$T/icon.iconset" || return 1
  local big="$T/icon.iconset/icon_512x512@2x.png" images="" s
  [ -f "$big" ] || return 1
  echo '{"info":{"author":"xcode","version":1}}' > "$T/Media.xcassets/Contents.json"
  for s in 16 32 128 256 512; do
    sips -z $s $s "$big" --out "$SET/$s.png" >/dev/null || return 1
    sips -z $((s * 2)) $((s * 2)) "$big" --out "$SET/$s@2x.png" >/dev/null || return 1
    images="$images{\"idiom\":\"mac\",\"scale\":\"1x\",\"size\":\"${s}x${s}\",\"filename\":\"$s.png\"},"
    images="$images{\"idiom\":\"mac\",\"scale\":\"2x\",\"size\":\"${s}x${s}\",\"filename\":\"$s@2x.png\"},"
  done
  echo "{\"images\":[${images%,}],\"info\":{\"author\":\"xcode\",\"version\":1}}" > "$SET/Contents.json"
  xcrun actool "$T/Media.xcassets" --compile "$T/out" --platform macosx --minimum-deployment-target 10.15 \
    --app-icon AppIcon --output-partial-info-plist "$T/partial.plist" || return 1
  [ -s "$T/out/Assets.car" ] || return 1
  cp "$T/out/Assets.car" "$BRAND/Assets.car"
}

if make_car; then
  echo "Assets.car aus dem Lunera-Icon gebaut"
  xcrun assetutil --info "$BRAND/Assets.car" | grep -c '"Name" : "AppIcon"' || true
else
  echo "Assets.car nicht gebaut, macOS nimmt firefox.icns"
  perl -0pi -e 's{\s*<key>CFBundleIconName</key>\s*<string>[^<]*</string>}{}' "$PLIST"
  ! grep -q CFBundleIconName "$PLIST"
fi
