#!/usr/bin/env bash
# Baut Wuerfeltimer.apk ohne Gradle: aapt2 + javac + d8 + apksigner.
# Voraussetzungen: JDK 11+, Android Platform android-34 und Build-Tools 34.0.0
# Erwartete Struktur unter $ANDROID_HOME:
#   platforms/android-34/android.jar
#   build-tools/34.0.0/{aapt2,d8,zipalign,apksigner}
set -e
cd "$(dirname "$0")"

ANDROID_HOME="${ANDROID_HOME:?ANDROID_HOME setzen (Android SDK-Verzeichnis)}"
BT="$ANDROID_HOME/build-tools/34.0.0"
ANDROID_JAR="$ANDROID_HOME/platforms/android-34/android.jar"

mkdir -p build/classes build/dex

"$BT/aapt2" compile --dir res -o build/res.zip
"$BT/aapt2" link -o build/base.apk -I "$ANDROID_JAR" \
    --manifest AndroidManifest.xml -A app/src/main/assets build/res.zip

javac -source 8 -target 8 -nowarn -cp "$ANDROID_JAR" \
    -d build/classes app/src/main/java/de/wuerfeltimer/app/MainActivity.java

"$BT/d8" --lib "$ANDROID_JAR" --min-api 23 --output build/dex \
    build/classes/de/wuerfeltimer/app/*.class

cp build/base.apk build/app-unsigned.apk
(cd build/dex && zip -q "$OLDPWD/build/app-unsigned.apk" classes.dex)

if [ ! -f build/debug.keystore ]; then
    keytool -genkeypair -keystore build/debug.keystore -alias androiddebugkey \
        -storepass android -keypass android \
        -dname 'CN=Wuerfeltimer Debug, O=Lokal, C=DE' \
        -keyalg RSA -keysize 2048 -validity 10000
fi

"$BT/zipalign" -f 4 build/app-unsigned.apk build/app-aligned.apk
"$BT/apksigner" sign --ks build/debug.keystore --ks-pass pass:android \
    --key-pass pass:android --out Wuerfeltimer.apk build/app-aligned.apk
"$BT/apksigner" verify Wuerfeltimer.apk
echo "Fertig: Wuerfeltimer.apk"
