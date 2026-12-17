#!/bin/bash
# Start the launcher and complete the first-run flow (language, WLAN skip, tour).
cd "X:/Documents/The Standard Software Company/Tolino/Launcher" || exit 1
export MSYS2_ARG_CONV_EXCL='*'

adb shell am start -n com.tsswco.tolinolauncher/de.telekom.epub.ui.activities.HomeActivity \
  -a android.intent.action.MAIN -c android.intent.category.HOME > /dev/null
sleep 25
adb shell input tap 75 511     # language
sleep 4
adb shell input tap 379 976    # skip WLAN: "No WLAN? Set up eReader later." row
sleep 4
# The setup tour is skipped in the build, so there are no Next taps here.
sleep 12
adb shell dumpsys activity activities | grep -m1 mFocusedActivity
