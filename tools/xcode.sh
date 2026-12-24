# Wird mit "." eingelesen: waehlt Xcode 26, falls ein anderes eingestellt ist.
xc() { xcodebuild -version 2>/dev/null | awk 'NR==1{print int($2)}'; }
if [ "$(xc)" != 26 ]; then
  x=$(ls -d /Applications/Xcode_26*.app /Applications/Xcode-26*.app 2>/dev/null | grep -vi beta | sort -V | tail -1)
  [ -n "$x" ] && export DEVELOPER_DIR="$x/Contents/Developer"
fi
[ "$(xc)" = 26 ]
