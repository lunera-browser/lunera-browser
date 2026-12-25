#!/bin/bash
# sammel.sh <teil>: Schritte des Sammellaufs (ein Mac fuer Bilder, iPhone, Mac-Bau, Pruefung). ENDE = Sekunden, bis zu denen alles fertig sein muss
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd); C=/Users/runner/sccache-data
rest() { echo $(( (ENDE - $(date +%s)) / 60 )); }
lim() { perl -e 'alarm shift; exec @ARGV' "$@"; }
mkdir -p logs
case "$1" in
  platz)
    { date; df -h /; ls -d /Applications/Xcode_*.app; } | tee -a logs/system.txt
    [ "$(df -g / | awk 'NR==2 {print $4}')" -ge "${2:-15}" ] || { echo "Zu wenig Platz"; exit 1; } ;;
  aufraeumen)
    pkill -x lumen; pkill -x vdisplay; pkill -x Simulator; xcrun simctl shutdown all 2>/dev/null
    rm -rf mnt shots-work ~/Library/Developer/Xcode/DerivedData ~/Library/Developer/CoreSimulator/Caches
    [ "${2:-}" = xcode ] || exit 0
    sudo rm -rf ~/Library/Android
    X=$(readlink -f "$(xcode-select -p)/../..")
    for d in /Applications/Xcode_*.app; do [ -L "$d" ] || [ "$(readlink -f "$d")" = "$X" ] || sudo rm -rf "$d"; done
    true ;;
  app)
    rm -rf obj-mac; mkdir -p obj-mac/dist mnt
    hdiutil attach "$(find dmg -name '*.dmg' | head -1)" -nobrowse -readonly -mountpoint "$PWD/mnt" || exit 1
    cp -R mnt/*.app obj-mac/dist/; hdiutil detach mnt
    APP=$(find "$PWD/obj-mac/dist" -maxdepth 1 -name '*.app')
    python3 "$HERE/flicken.py" "$APP/Contents/Resources/browser/omni.ja" "$PWD" || exit 1
    xattr -cr "$APP"; codesign --force --deep --sign - "$APP"; codesign --verify --deep "$APP" ;;
  bilder-ablegen)
    [ -d shots ] || exit 0
    # Rohclips gleich mit ablegen, umgewandelt wird spaeter; GitHub nimmt keine Datei ueber 100 MB
    mkdir -p ablage; rm -rf ablage/shots; cp -R shots ablage/shots; find ablage/shots -type f -size +95M -print -delete
    bash "$HERE/publish.sh" mac-shots ablage/shots; rm -rf ablage ;;
  rust)
    rustup toolchain install 1.94.1 --profile minimal && rustup default 1.94.1 && rustup target add x86_64-apple-darwin aarch64-apple-darwin || exit 1
    B=$(rustc +1.94.1 --print sysroot)/bin
    echo "$B" >> "$GITHUB_PATH"; echo "RUSTC=$B/rustc" >> "$GITHUB_ENV"; echo "CARGO=$B/cargo" >> "$GITHUB_ENV"; "$B/rustc" -vV ;;
  bauen)
    A=$2; [ "$(rest)" -ge "$3" ] || { echo "Nur noch $(rest) min, $A wird nicht gebaut"; exit 1; }
    rm -rf obj-mac; mkdir -p "$MOZBUILD_STATE_PATH" "$C"
    cat > mozconfig <<EOF
ac_add_options --enable-application=browser
ac_add_options --target=$A-apple-darwin
ac_add_options --enable-bootstrap
ac_add_options --enable-optimize
ac_add_options --disable-debug
ac_add_options --disable-tests
ac_add_options --disable-crashreporter
ac_add_options --disable-updater
ac_add_options --disable-debug-symbols
ac_add_options --with-branding=browser/branding/lumen
ac_add_options --with-app-name=lumen
ac_add_options --with-distribution-id=lu.lunera
ac_add_options --with-ccache=sccache
mk_add_options MOZ_OBJDIR=@TOPSRCDIR@/obj-mac
EOF
    [ -f logs/bootstrap.txt ] || ./mach --no-interactive bootstrap --application-choice browser --no-system-changes 2>&1 | tee logs/bootstrap.txt || exit 1
    [ -f logs/icon.txt ] || bash "$HERE/icon.sh" 2>&1 | tee logs/icon.txt || exit 1
    ./mach configure 2>&1 | tee "logs/configure-$A.txt" || exit 1
    # Vor dem Ende bleibt Zeit, den Zwischenspeicher zu sichern
    lim $(( ($(rest) - 25) * 60 )) ./mach build > "logs/build-$A.txt" 2>&1; r=$?
    tail -n 30 "logs/build-$A.txt"; echo "Bau $A: Ende $r, noch $(rest) min" | tee -a logs/system.txt
    if [ $r != 0 ]; then pkill -f 'mach build'; for p in make gmake cargo rustc clang; do pkill -x $p; done; fi
    exit $r ;;
  paket)
    A=$2; lim 1500 ./mach package > "logs/package-$A.txt" 2>&1 || { tail -n 40 "logs/package-$A.txt"; exit 1; }
    mkdir -p "in/$A"; rm -rf "in/$A"/*.app; cp -R obj-mac/dist/lumen/*.app "in/$A/" || exit 1
    tar -cf "app-$A.tar" -C "in/$A" "$(basename "in/$A"/*.app)"; lipo -archs "in/$A"/*.app/Contents/MacOS/lumen ;;
  cache)
    S=$(find "$MOZBUILD_STATE_PATH" -name sccache -type f -perm -u+x | head -1)
    [ -z "$S" ] || { "$S" --show-stats > "logs/sccache-$2.txt" 2>&1; "$S" --stop-server > /dev/null 2>&1; }
    du -sh "$C" | tee -a logs/system.txt
    grep -n -E "error:|error\[|Error [0-9]|FATAL|fatal error|No space left|Killed" "logs/build-$2.txt" | tail -200 > "logs/fehler-$2.txt"
    tail -3000 "logs/build-$2.txt" > "logs/ende-$2.txt"; rm -f "logs/build-$2.txt"; cp obj-mac/config.log "logs/config-$2.log" 2>/dev/null; true ;;
  dmg)
    rm -rf "out/$2"; mkdir -p "out/$2"
    y=; [ "$2" = universal ] && y=$(ls -d in/aarch64/*.app)
    env -u PATCH bash "$HERE/universal.sh" "$(ls -d in/x86_64/*.app)" "$y" "$VERSION" "$PWD/out/$2/Lunera-$VERSION-macos-$2-neu.dmg" 2>&1 | tee "logs/dmg-$2.txt" ;;
  pruefen)
    [ "$(rest)" -ge 30 ] || { echo "Nur noch $(rest) min, keine Pruefung"; exit 1; }
    lim $(( ($(rest) - 10) * 60 )) bash "$HERE/verify.sh" "$(ls out/x86_64/*.dmg)" einf ;;
esac
