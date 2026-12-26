#!/usr/bin/env bash
# 本地产出 APK：html5 构建 + WebView 壳 + aapt2/d8/apksigner 手工打包（不依赖 Gradle）
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SDK="${ANDROID_SDK_ROOT:?need ANDROID_SDK_ROOT}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
PLAT="$(ls -d "$SDK"/platforms/android-*/android.jar | sort -V | tail -1)"
echo "build-tools=$BT"; echo "android.jar=$PLAT"

cd "$ROOT"
mkdir -p "$ROOT/dist"
haxelib run lime build html5 -debug

rm -rf build/apk && mkdir -p build/apk/assets build/apk/classes build/apk/dex
cp -r bin/html5/bin build/apk/assets/www
cp tools/android/AndroidManifest.xml build/apk/
mkdir -p build/apk/src/online/th2l/merged07
cp tools/android/MainActivity.java build/apk/src/online/th2l/merged07/

cd build/apk
"$BT/aapt2" link -o base.apk -I "$PLAT" --manifest AndroidManifest.xml -A assets \
  --min-sdk-version 21 --target-sdk-version 33 --version-code 70 --version-name 0.7.0
javac -source 8 -target 8 -nowarn -bootclasspath "$PLAT" -d classes src/online/th2l/merged07/MainActivity.java
"$BT/d8" --lib "$PLAT" --min-api 21 --output dex $(find classes -name '*.class')
python3 - <<'PY'
import zipfile
src=zipfile.ZipFile('base.apk'); out=zipfile.ZipFile('unsigned.apk','w',zipfile.ZIP_DEFLATED)
for it in src.infolist(): out.writestr(it.filename, src.read(it.filename))
out.writestr('classes.dex', open('dex/classes.dex','rb').read()); out.close()
PY
"$BT/zipalign" -f -p 4 unsigned.apk aligned.apk
if [ ! -f "$ROOT/tools/th2l.keystore" ]; then
  keytool -genkeypair -keystore "$ROOT/tools/th2l.keystore" -storepass android -keypass android \
    -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 10000 \
    -dname "CN=Android Debug,O=Android,C=US"
fi
"$BT/apksigner" sign --ks "$ROOT/tools/th2l.keystore" --ks-pass pass:android --key-pass pass:android \
  --out "$ROOT/dist/TH2L-Merged-0.7.0.apk" aligned.apk
"$BT/apksigner" verify --print-certs "$ROOT/dist/TH2L-Merged-0.7.0.apk" | head -3
ls -lh "$ROOT/dist/TH2L-Merged-0.7.0.apk"
