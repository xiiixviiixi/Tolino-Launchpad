# AGENTS.md

apktool-based modding workspace for the Tolino Page 2 launcher. There is **no Gradle/Java project here**: the app is decompiled stock `de.telekom.epub`, rebuilt as `com.tsswco.tolinolauncher`, and all changes are Smali/XML inside `tolino_src/`.

## Layout
- Device (adb-connected): Android 4.4.2 / API 19, `armeabi-v7a`, 758×1024 @ 212 dpi.
- `tolino_src/` — the only build source. `_stock_src/` — pristine decompile backup.
- `_dx/`, `_fw/`, `_msg_src/`, `_pe_src/`, `_res_v2_backup/`, `build_tmp/` — scratch or other-app artifacts, not part of this build.
- Root `*.xml`, `*.png`, `*.log`, `*.txt` — one-off UI dumps, screenshots, and logs. Not source.
- Custom code: `tolino_src/smali_classes2/de/telekom/epub/ui/activities/` (`CustomLauncherHelper` + inner `$*ClickListener` classes, `NavItem`, `AppsPage`), plus patched stock classes in `smali_classes3/`.
- No tests, lint, or CI. Verification is a successful build + adb checks on the physical device.
- Not a git repository; do not rely on git history.

## Build / sign / deploy
Preferred path (bash is not on PATH; Git Bash is installed):
```powershell
& "C:\Program Files\Git\bin\bash.exe" _deploy.sh
```
`_deploy.sh` removes `tolino_src/build`, builds, validates the APK and the `Built apk into:` line, zipaligns + signs `TolinoLaunchpad_aligned.apk` in place via `_sign.ps1`, installs with `adb install -r`, force-stops the package, and verifies the package update time. Prints `DEPLOY_OK` or `STALE_INSTALL`.

Manual equivalent:
```powershell
Remove-Item -Recurse -Force tolino_src\build -ErrorAction SilentlyContinue
& .\tools\jdk\jdk-17.0.21.1+2\bin\java.exe -jar .\tools\apktool.jar b tolino_src -o TolinoLaunchpad_unsigned.apk
.\_sign.ps1
adb install -r TolinoLaunchpad_aligned.apk
adb shell am force-stop com.tsswco.tolinolauncher
```

- Deploy **`TolinoLaunchpad_aligned.apk`** (signed in place).
- A build is only valid if its output contains `Built apk into:`. An interrupted `apktool b` leaves a truncated but plausible APK; delete `tolino_src\build` and rebuild.
- Signing must include v1 (JAR) with `--min-sdk-version 19`; v2-only APKs will not install on 4.4.2. `_sign.ps1` yields v1+v2+v3, which is fine. Keystore `tolino_custom.jks`, alias `tolino`, password `tolino1234`.
- A clean install wipes app data and repeats first-run setup; `_setup.sh` automates the language/WLAN/tour taps. Prefer `install -r` when the build is fresh.

## Hard constraints
- **Never add classes/methods to `tolino_src/smali/`**: `classes.dex` is at the 64K method-reference limit (fails with `Unsigned short value out of range: 65536` in `com/ibm/icu/impl/BMPSet`). Put new classes in `smali_classes2/`.
- **Do not re-add `android:sharedUserId="android.uid.system"`** — a third-party key cannot use it (`INSTALL_FAILED_SHARED_USER_INCOMPATIBLE`).
- **Do not delete stock view IDs.** Stock activities call `findViewById(...)` and setters without null checks. Hide views with `visibility="gone"` + `0.0dp` (e.g. `home_to_the_library_text`, `menu_activity_shop_button`, `menu_activity_skoti_button`).
- Resolve newly added resource IDs from Smali with `Resources.getIdentifier(name, type, packageName)`; hardcoded `0x7f...` values shift on rebuild.
- Keep API 21+ resource dirs (`res/*-v21`, `*-v23`, `watch*`) out of `tolino_src/res`; they were moved to `_res_v2_backup/`. `_fix_build.ps1` re-applies the move and prunes `res/values/public.xml` when aapt2 reports `no definition for declared symbol`.
- 4.4.2 has no `adb shell cmd`; use `pm`, `am`, `dumpsys`.
- Device is 32-bit `armeabi-v7a`; arm64-only APKs will not run.

## Verify on device
- Wake the E-Ink screen first; `uiautomator` returns `[0,0][0,0]` while asleep:
  `adb shell dumpsys power | findstr mScreenOn`
- UI bounds: `adb shell uiautomator dump /sdcard/ui.xml; adb pull /sdcard/ui.xml ui.xml`
- Logs: `adb logcat -d -s TOLINO_CRASH:E AndroidRuntime:E`
- The app catches uncaught exceptions and shows its own error dialog, so look for `TOLINO_CRASH`; there may be no `FATAL EXCEPTION`. `TOLINO_NAV` is leftover debug logging in `NavItem`/`AppsPage`; `_deploy.sh` also uses it as a fresh-code marker in `classes2.dex`, so keep it or update the script.

## Product notes
- Package `com.tsswco.tolinolauncher`, version `16.2.2` (`tolino_src/apktool.yml`), installed alongside stock `de.telekom.epub`.
- Home/launcher activity: `de.telekom.epub.ui.activities.HomeActivity` (has both `CATEGORY_HOME` and `CATEGORY_LAUNCHER`).
- Local/Cloud mode: static flag `CustomLauncherHelper.showCloudBooks` (false = Local). Filtering is in `filterLibraryDeliverables` (Local = `hasLocalContent()`, Cloud = `isInCloud()`), plus `filterAuthors`/`filterCollections`; toggles are wired in `onResume` of Content/Authors/Collections/AuthorContent/CollectionContent activities and via `setupHomeLocalCloudToggle`.
- Default (`values/strings.xml`) app label is still `tolino`; only `values-de` says `Tolino Custom`. Update both when renaming.

## Existing docs
- `tolino-agent-guide.md` — implemented features, layout math, Smali patterns.
- `HANDOFF-REPORT.md` — open reader/freeze issues and a device checklist.
- `REPORT_APPS_PAGE.md` — Apps-page crash history and stale-install pitfalls.

Trust build scripts and current code over prose; several claims in these docs (signing flags, app label) are already stale.
