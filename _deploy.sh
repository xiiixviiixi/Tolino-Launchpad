#!/bin/bash
# Build, sign, install and prove that the device runs the new code.
# Stops on the first failure. Prints DEPLOY_OK (data wiped, run _setup.sh) on success.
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

# `adb install -r` on this device can keep the old code, so always reinstall clean.
adb shell am force-stop com.tsswco.tolinolauncher
adb uninstall com.tsswco.tolinolauncher > /dev/null 2>&1
adb install TolinoLaunchpad_aligned.apk 2>&1 | tail -1 | grep -q Success || { echo "INSTALL FAILED"; exit 1; }
if adb shell pm path com.tsswco.tolinolauncher | grep -q com.tsswco.tolinolauncher; then
  echo "DEPLOY_OK (data wiped, run _setup.sh)"
else
  echo "INSTALL MISSING"; exit 1
fi
