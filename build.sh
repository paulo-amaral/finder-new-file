#!/bin/sh
# Builds "Finder New File.app", installs it in ~/Applications and enables its Finder extension.
# "./build.sh test" only runs the tests.
# "./build.sh build" compiles, signs and zips into dist/, without installing (CI and releases).
set -eu
cd "$(dirname "$0")"

if [ "${1:-}" = test ]; then
  T="$(mktemp -d)/tests"
  xcrun swiftc -swift-version 6 Sources/Core/NewFile.swift Tests/main.swift -o "$T"
  exec "$T"
fi

ID=io.github.paulo-amaral.findernewfile
NAME="Finder New File"
if [ "${1:-}" = build ]; then OUT=dist; else OUT="$HOME/Applications"; fi
APP="$OUT/$NAME.app"
APPEX="$APP/Contents/PlugIns/FinderNewFile.appex"
TARGET="$(uname -m)-apple-macos14.0"

plist() { # path, executable, identifier, package type, extra keys
  cat > "$1" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleExecutable</key><string>$2</string>
  <key>CFBundleIdentifier</key><string>$3</string>
  <key>CFBundleName</key><string>$NAME</string>
  <key>CFBundleDisplayName</key><string>$NAME</string>
  <key>CFBundlePackageType</key><string>$4</string>
  <key>CFBundleShortVersionString</key><string>1.1.0</string>
  <key>CFBundleVersion</key><string>2</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundleDevelopmentRegion</key><string>en</string>
  <key>LSMinimumSystemVersion</key><string>14.0</string>
  $5
</dict>
</plist>
PLIST
}

[ "$OUT" = dist ] || pkill -f "$APPEX/Contents/MacOS/" || true
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources" "$APPEX/Contents/MacOS" "$APPEX/Contents/Resources"

xcrun swiftc -O -swift-version 6 -target "$TARGET" Sources/App/main.swift -o "$APP/Contents/MacOS/FinderNewFile"
xcrun swiftc -O -swift-version 6 -target "$TARGET" -parse-as-library -application-extension \
  -module-name FinderNewFileExtension -Xlinker -e -Xlinker _NSExtensionMain \
  Sources/Core/NewFile.swift Sources/Extension/FinderSync.swift -o "$APPEX/Contents/MacOS/FinderNewFileExtension"

ICONSET="$(mktemp -d)/AppIcon.iconset"
mkdir "$ICONSET"
for size in 16 32 128 256 512; do
  sips -z $size $size docs/icon.png --out "$ICONSET/icon_${size}x$size.png" >/dev/null
  sips -z $((size * 2)) $((size * 2)) docs/icon.png --out "$ICONSET/icon_${size}x$size@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns"
cp "$APP/Contents/Resources/AppIcon.icns" "$APPEX/Contents/Resources/"

cp -R Resources/*.lproj "$APP/Contents/Resources/"
cp -R Resources/*.lproj Resources/Templates/blank.* "$APPEX/Contents/Resources/"

plist "$APP/Contents/Info.plist" FinderNewFile "$ID" APPL ""
plist "$APPEX/Contents/Info.plist" FinderNewFileExtension "$ID.extension" 'XPC!' \
  "<key>NSExtension</key><dict><key>NSExtensionPointIdentifier</key><string>com.apple.FinderSync</string><key>NSExtensionPrincipalClass</key><string>FinderSync</string><key>NSExtensionAttributes</key><dict/></dict>"

codesign --force --sign - --entitlements Extension.entitlements "$APPEX"
codesign --force --sign - "$APP"
if [ "$OUT" = dist ]; then
  exec ditto -c -k --norsrc --keepParent "$APP" dist/FinderNewFile.zip
fi
# Without LaunchServices registration the extension disappears after a few minutes.
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f -R -trusted "$APP"
# Right after a rebuild pluginkit can drop the registration, so check and retry.
tries=0
until pluginkit -m -p com.apple.FinderSync | grep -q "$ID.extension"; do
  tries=$((tries + 1))
  [ "$tries" -le 15 ] || { echo "Could not register the extension" >&2; exit 1; }
  pluginkit -a "$APPEX"
  sleep 2
done
pluginkit -e use -i "$ID.extension"
echo "Installed $APP"
