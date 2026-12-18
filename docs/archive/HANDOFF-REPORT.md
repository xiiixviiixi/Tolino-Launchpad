# Historical Handoff Notes

> Archived notes from earlier development sessions. Some details are stale. For current build steps, constraints, and features, see [`README.md`](../../README.md), [`AGENTS.md`](../../AGENTS.md), and [`tolino-agent-guide.md`](../../tolino-agent-guide.md).

## Context

This project started on a Linux machine with no Java or ADB available and moved to a Windows machine with the bundled apktool, JDK, build-tools, and ADB toolchain. All edits live in `tolino_src/` as Smali and XML.

## Work completed in the earlier sessions

- Renamed the package from `de.telekom.epub` to `com.tsswco.tolinolauncher` and removed `android:sharedUserId="android.uid.system"`.
- Built the 3-page 2:3 bento home grid (12 books), page dots, and bottom bar.
- Added the Menu page with battery and memory information; hid the stock family, shop, Skoobe, and browser rows.
- Added the Local/Cloud mode filter for home deliverables, authors, and collections, with matching toggle buttons.
- Fixed the empty `CustomLauncherHelper$AppClickListener` class that broke the app drawer.
- Wrapped `HomeActivity$DeliverableClickListener.startReader` in a `try/catchall` that logs `TOLINO_CRASH`, to diagnose the opening freeze.
- Capped the USB storage retry loop in `EpubApplicationInitializer$1$1` so the launcher starts without the system UID.

## Issues checked at that time

- USB mass storage loop when the external storage state is `shared`.
- `DeliverableTransferManager.startTransfer` countdown latch on the download path.
- Readium native library loading for `epub3`.

## Lessons that remain relevant

- New Smali classes go only in `smali_classes2/`; `classes.dex` is at the 65,536 method-reference limit.
- Android 4.4.2 needs a v1 JAR signature (`--min-sdk-version 19` with apksigner).
- Never re-add `android:sharedUserId="android.uid.system"`.
- Do not delete stock view IDs that stock activities bind with `findViewById`; hide them and guard visibility calls.
- Resolve new resource IDs in Smali with `Resources.getIdentifier`.
- The device is 32-bit `armeabi-v7a`; `adb shell cmd` is not available on Android 4.4.2. Use `pm`, `am`, and `dumpsys`.
- Resolve the device state with `adb logcat -d -s TOLINO_CRASH:E TOLINO_GUARD:E AndroidRuntime:E` after each change.

## Current references

- Build and deploy: `_deploy.sh`, `_sign.ps1`, `_setup.sh`
- Feature guide: [`tolino-agent-guide.md`](../../tolino-agent-guide.md)
- Repository guide: [`AGENTS.md`](../../AGENTS.md)
- Public overview and screenshots: [`README.md`](../../README.md)
