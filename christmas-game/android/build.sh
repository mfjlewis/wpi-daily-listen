#!/bin/bash
# Builds ChimneyDrop.apk. Needs: aapt apksigner zipalign dalvik-exchange android-sdk-platform-23 JDK zip
# Usage: build.sh KEYSTORE   (password read from $KEYPASS; keystore is created if missing)
set -euo pipefail
KS=$(realpath -m "$1"); : "${KEYPASS:?set KEYPASS}"
cd "$(dirname "$0")"
JAR=/usr/lib/android-sdk/platforms/android-23/android.jar
OUT=$(mktemp -d); trap 'rm -rf "$OUT"' EXIT
mkdir -p "$OUT/classes" "$OUT/assets"
cp ../index.html "$OUT/assets/"
javac --release 8 -cp "$JAR" -d "$OUT/classes" src/com/chimneydrop/game/*.java
dalvik-exchange --dex --min-sdk-version=24 --output="$OUT/classes.dex" "$OUT/classes"
aapt package -f -0 arsc -M AndroidManifest.xml -S res -A "$OUT/assets" -I "$JAR" -F "$OUT/app.apk"
(cd "$OUT" && zip -q app.apk classes.dex)
zipalign -f 4 "$OUT/app.apk" "$OUT/aligned.apk"
[ -f "$KS" ] || keytool -genkeypair -keystore "$KS" -storepass "$KEYPASS" -keypass "$KEYPASS" -alias app \
  -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Chimney Drop"
apksigner sign --ks "$KS" --ks-pass env:KEYPASS --out ../ChimneyDrop.apk "$OUT/aligned.apk"
rm -f ../ChimneyDrop.apk.idsig
