#!/bin/bash
# Build, sign, install and prove that the device runs the new code.
# Updates in place so app data (setup, login, library) is kept. If an in-place
# install is not possible, falls back to a clean install; the app restores its
# private data from /sdcard/.tolino_launcher/backup on the next start.
cd "X:/Documents/The Standard Software Company/Tolino/Launcher" || exit 1
export MSYS2_ARG_CONV_EXCL='*'

echo "=== 1. BUILD ==="
rm -rf tolino_src/build
./tools/jdk17/jdk-17.0.21.1+2/bin/java.exe -jar tools/apktool.jar b tolino_src -o TolinoLaunchpad_unsigned.apk > build1.log 2>&1
rc=$?
if [ $rc -ne 0 ]; then
  echo "BUILD FAILED (code $rc)"
  grep -m5 "error:\|Caused by" build1.log
  exit 1
fi
grep -q "Built apk into" build1.log || { echo "BUILD INCOMPLETE (killed?)"; exit 1; }
unzip -tq TolinoLaunchpad_unsigned.apk > /dev/null 2>&1 || { echo "UNSIGNED APK IS CORRUPT"; exit 1; }
echo "build ok"

echo "=== 2. SIGN ==="
rm -f TolinoLaunchpad_aligned.apk
powershell.exe -NoProfile -ExecutionPolicy Bypass -File _sign.ps1 > sign.log 2>&1
unzip -l TolinoLaunchpad_aligned.apk > /dev/null 2>&1 || { echo "SIGN FAILED (no apk)"; tail -5 sign.log; exit 1; }
unzip -l TolinoLaunchpad_aligned.apk | grep -q "META-INF/.*\.RSA" || { echo "SIGN FAILED (unsigned)"; tail -5 sign.log; exit 1; }
unzip -p TolinoLaunchpad_aligned.apk classes2.dex | grep -a -q "TOLINO_NAV" || { echo "SIGN FAILED (code missing)"; exit 1; }
echo "sign ok"

echo "=== 3. INSTALL (keep app data) ==="
adb shell am force-stop com.tsswco.tolinolauncher
old_time=$(adb shell dumpsys package com.tsswco.tolinolauncher | grep -m1 "lastUpdateTime=" | tr -d '\r')
adb install -r TolinoLaunchpad_aligned.apk > install.log 2>&1
tail -1 install.log
new_time=$(adb shell dumpsys package com.tsswco.tolinolauncher | grep -m1 "lastUpdateTime=" | tr -d '\r')
if grep -q "Success" install.log \
  && adb shell pm path com.tsswco.tolinolauncher | grep -q com.tsswco.tolinolauncher \
  && [ -n "$new_time" ] && [ "$new_time" != "$old_time" ]; then
  echo "DEPLOY_OK (update installed in place, app data kept)"
  exit 0
fi

echo "In-place update not possible; doing a clean install"
echo "(app data will be restored from /sdcard/.tolino_launcher/backup if a backup exists)"
adb uninstall com.tsswco.tolinolauncher > /dev/null 2>&1
adb install TolinoLaunchpad_aligned.apk 2>&1 | tail -1 | grep -q Success || { echo "INSTALL FAILED"; exit 1; }
if adb shell pm path com.tsswco.tolinolauncher | grep -q com.tsswco.tolinolauncher; then
  echo "DEPLOY_OK (clean install; launch the app to restore data from SD backup)"
else
  echo "INSTALL MISSING"; exit 1
fi
