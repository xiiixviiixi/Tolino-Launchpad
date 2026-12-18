# AGENTS.md

apktool-based modding workspace for the Tolino Page 2 launcher (Tolino Launchpad). There is **no Gradle/Java project here**: the app is decompiled stock `de.telekom.epub`, rebuilt as `com.tsswco.tolinolauncher`, and all changes are Smali/XML inside `tolino_src/`.

## Layout
- Device (adb-connected): Android 4.4.2 / API 19, `armeabi-v7a`, 758×1024 @ 212 dpi.
- `tolino_src/` — the only build source. `_stock_src/` — pristine decompile backup. `_res_v2_backup/` — API 21+ resources moved out of the build tree (used by `_fix_build.ps1`).
- `tools/` — local toolchain (JDK 17, apktool, Android build-tools). Gitignored, not in the repo.
- Custom code: `tolino_src/smali_classes2/de/telekom/epub/ui/activities/` (`CustomLauncherHelper` + inner `$*` listeners, `NavItem`, `AppsPage`, `NotesPage`, `NoteDrawView`, `FilesPage`, `MenuPage`, `ChromePage`, `CrashGuard`, `HomeHiddenHelper`, `HeadIcons`, `LightButton`, `LauncherNav`, `ReaderChrome`, `ReaderFastOpen`), `tolino_src/smali_classes2/de/telekom/epub/ui/utils/` (`ReadProgressBadge`, `ExternalSleepScreen`, `SleepCoverHighRes`), plus patched stock classes in `smali_classes3/`.
- No tests, lint, or CI. Verification is a successful build + adb checks on the physical device.
- Git repo: `origin` = `https://github.com/xiiixviiixi/Tolino-Launchpad.git`, branch `main`. Release `v16.2.2` has the signed APK as `TolinoLaunchpad.apk`.
- Local-only files (see `.gitignore`): `/tools/`, `/.freebuff/`, `/.cloud-attachments/`, `tolino_custom.jks`, build output, logs, `TolinoLaunchpad_unsigned.apk`, `*.idsig`. Never commit the keystore.
- Docs: `README.md` (repo front page, logo and UI screenshots in `docs/assets/`), `tolino-agent-guide.md` (features, layout math, Smali patterns, verification), `docs/archive/` (historical notes; trust the code and current scripts over them).

## Build / sign / deploy
Preferred path (bash is not on PATH; Git Bash is installed):
```powershell
& "C:\Program Files\Git\bin\bash.exe" _deploy.sh
```
`_deploy.sh` removes `tolino_src/build`, builds `TolinoLaunchpad_unsigned.apk` with `tools/jdk17/.../java.exe -jar tools/apktool.jar`, checks the log for `Built apk into:` and tests the zip, signs `TolinoLaunchpad_aligned.apk` via `_sign.ps1`, checks for a signature and the `TOLINO_NAV` marker in `classes2.dex`, force-stops, **uninstalls**, installs clean, and prints `DEPLOY_OK (data wiped, run _setup.sh)`. It hardcodes the workspace path `X:/Documents/The Standard Software Company/Tolino/Launcher`; update the `cd`/`Set-Location` lines if the workspace moves.

- `_sign.ps1` runs `zipalign -f 4` then `apksigner.bat sign --ks tolino_custom.jks --ks-key-alias tolino --min-sdk-version 19 TolinoLaunchpad_aligned.apk` in place, then verifies. The keystore is not in the repo; its password is in `_sign.ps1`.
- Android 4.4.2 requires a v1 (JAR) signature. `--min-sdk-version 19` makes apksigner add v1 together with v2/v3, which is fine.
- A clean install wipes app data, the Thalia login, and first-run setup; `_setup.sh` automates the language and WLAN-skip taps. Log in again for cloud books.
- `adb install -r` on this device can keep the old code. Use the clean uninstall + install path in `_deploy.sh`.
- A build is only valid if its output contains `Built apk into:`. An interrupted `apktool b` leaves a truncated but plausible APK; delete `tolino_src/build` and rebuild.
- `_fix_build.ps1` re-applies the move of API 21+ resource dirs to `_res_v2_backup/` and prunes `res/values/public.xml` on `no definition for declared symbol`. `_fix_manifest.ps1` strips newer manifest attributes and saves a `.bak` copy in `_res_v2_backup/`.

Manual equivalent (if the scripts cannot run):
```powershell
Remove-Item -Recurse -Force tolino_src\build -ErrorAction SilentlyContinue
& .\tools\jdk17\jdk-17.0.21.1+2\bin\java.exe -jar .\tools\apktool.jar b tolino_src -o TolinoLaunchpad_unsigned.apk
.\_sign.ps1
adb uninstall com.tsswco.tolinolauncher
adb install TolinoLaunchpad_aligned.apk
```

## Hard constraints
- **Never add classes/methods to `tolino_src/smali/`**: `classes.dex` is at the 64K method-reference limit (fails with `Unsigned short value out of range: 65536` in `com/ibm/icu/impl/BMPSet`). Put new classes in `smali_classes2/`.
- **Do not re-add `android:sharedUserId="android.uid.system"`** — a third-party key cannot use it (`INSTALL_FAILED_SHARED_USER_INCOMPATIBLE`).
- **Do not delete stock view IDs.** Stock activities call `findViewById(...)` and setters without null checks. Hide views with `visibility="gone"` + `0.0dp` (e.g. `home_to_the_library_text`, `menu_activity_shop_button`, `menu_activity_skoti_button`, `home_activity_app_area_empty_area_library_button`).
- Resolve newly added resource IDs from Smali with `Resources.getIdentifier(name, type, packageName)`; hardcoded `0x7f...` values shift on rebuild.
- Keep API 21+ resource dirs (`res/*-v21`, `*-v23`, `watch*`) out of `tolino_src/res`; they live in `_res_v2_backup/`.
- 4.4.2 has no `adb shell cmd`; use `pm`, `am`, `dumpsys`. The device has no `head`, `su`, or `adb exec-out`. In Git Bash use POSIX syntax and `MSYS2_ARG_CONV_EXCL='*'` for adb path arguments.
- Device is 32-bit `armeabi-v7a`; arm64-only APKs will not run.
- **Do not replace `CrashGuard` with a process kill + alarm restart.** That was tested and caused the system to show `ResolverActivity`/the stock HOME fallback while the process was dead. Recovery must stay in the same process.

## Verify on device
- Wake the E-Ink screen first; `uiautomator` returns `[0,0][0,0]` while asleep:
  `adb shell dumpsys power | findstr mScreenOn` (in Git Bash: `adb shell "dumpsys power | grep mScreenOn"`).
- UI bounds: `adb shell uiautomator dump /sdcard/ui.xml; MSYS2_ARG_CONV_EXCL='*' adb pull /sdcard/ui.xml ui.xml`. Delete `/sdcard/ui.xml` and any local dumps/screenshots when done.
- Logs: `adb logcat -d -s TOLINO_CRASH:E TOLINO_GUARD:E AndroidRuntime:E`.
- The app catches uncaught exceptions and shows its own error dialog, so look for `TOLINO_CRASH`; there may be no `FATAL EXCEPTION`.
- `CrashGuard` writes `TOLINO_GUARD` logs and stores a pending recovery message in SharedPreferences `tolino_guard`, key `pending_message`. Home shows a `Launcher recovered` dialog (Toast fallback) and clears the key.
- Mode toggling logs `TOLINO_MODE:lib in/out`, `TOLINO_MODE:auth in/out`, `TOLINO_MODE:coll in/out`, and `TOLINO_MODE:click`.
- `TOLINO_NAV` is leftover debug logging in `NavItem`/`AppsPage`; `_deploy.sh` also uses it as a fresh-code marker in `classes2.dex`, so keep it or update the script.
- After verification remove temporary files (local `ui.xml`, screenshots, logs; device `/sdcard/ui.xml` and `/sdcard/.tolino/lastCrash.txt` if created).

## Product notes
- Package `com.tsswco.tolinolauncher`, version `16.2.2`, versionCode `36` (`tolino_src/apktool.yml`), installed alongside stock `de.telekom.epub`.
- Home/launcher activity: `de.telekom.epub.ui.activities.HomeActivity` (has both `CATEGORY_HOME` and `CATEGORY_LAUNCHER`).
- Output APK: `TolinoLaunchpad_aligned.apk`. App label: `Tolino Launchpad` in both `values/strings.xml` and `values-de/strings.xml`.
- Bottom nav order (left to right): Home (`nav_bookshelf`), Library (`nav_library`), Apps (`nav_apps`), Notes (`nav_notes`), Menu (`nav_menu`).
  - `nav_bookshelf` -> page 0: Home bento bookshelf.
  - `nav_library` -> page 1: opens stock `ContentActivity` (the custom in-launcher LibraryPage was removed).
  - `nav_apps` -> page 2: `AppsPage` toggle (installed apps).
  - `nav_notes` -> page 3: `NotesPage` (notes, checklists, drawings; stored in `notes.dat`).
  - `nav_menu` -> page 4: `MenuPage` (battery/memory, Wi-Fi, flight mode, File manager, Settings, My accounts, Information & help).
  - `FilesPage` opens from the Menu row (`menu_activity_files_button`).
- In-launcher pages (`MenuPage`, `NotesPage`, `AppsPage`, `FilesPage`) inflate into `home_activity_content_area`; each show/hide call hides the other pages. `ChromePage` re-attaches launcher chrome when returning from stock sub-pages (Settings, My accounts, Information).
- Local/Cloud mode: static flag `CustomLauncherHelper.showCloudBooks` (false = Local). Filtering is in `filterLibraryDeliverables` (Local = `hasLocalContent()`, Cloud = `isInCloud()`), plus `filterAuthors`/`filterCollections` (recompute counts from the filtered books; keep the unknown-author row). Toggle buttons: `content_main_menu_button_local_cloud`, `home_activity_main_menu_button_local_cloud`; icons `ic_cloud_mode.png`/`ic_local_mode.png`. Wired in `onResume` of Content/Authors/Collections/AuthorContent/CollectionContent activities and via `setupHomeLocalCloudToggle` from `setupAppBar`. `LocalCloudClickListener` switches the flag and reloads the activity/home. Do not invert its text branch: cloud label uses `if-nez`.
- Local/Cloud button visibility: `HeadIcons.syncMode` hides the button when setup is not complete (`ApplicationEnviromentProperties.isConfigLoaded()` false) or the user is not logged in (`TokenManager.hasRefreshToken()` false). It also hides the button on pages other than Home and the library pages, and forces Local mode while Wi-Fi is off.
- Home hidden items: `HomeHiddenHelper` filters hidden books/authors/collections from the home deliverables and supports toggling from the library context menus (prefs-backed).
- Reading progress badge: `GridCoverImageView.drawIndicator` calls `ReadProgressBadge.draw` instead of drawing the stock bookmark. `ReadProgressBadge.compute` derives 0–100 from `BeanDeliverable` progress or page numbers.
- Sleep screen: `SleepscreenUtil$1` calls `ExternalSleepScreen.sync(Context)`; the helper copies the selected image to `/sdcard/suspend_others.jpg` so the stock policy finds it. `LastReadBookSleepScreen` tries `SleepCoverHighRes.load(BeanDeliverable)` first, which reads `/sdcard/.tolino/cover_images_original/<id>` and scales to a maximum of 768×1024.
- `HeadIcons` updates header Wi-Fi/battery/mode icons; `LightButton` toggles the front light; `LauncherNav` shows/hides the bottom nav; `ReaderChrome` and `ReaderFastOpen` implement the in-reader chrome and local book opening.
- Crash guard: `CrashGuard.install(Context)` is called from `CustomLauncherHelper.setupAppBar` and `setupHomeLocalCloudToggle`. It sets the default uncaught exception handler. Background errors are logged (`TOLINO_GUARD: background error contained`) and swallowed. Main-thread errors: log `TOLINO_CRASH`, save the recovery message, start a new `HomeActivity` with flags `0x10208000` in the **same process**, then re-enter `Looper.loop()` via `CrashGuard.runMainLoop()`. Repeated errors are caught in `runMainLoop()`, logged under `TOLINO_GUARD`, and restart the activity again. `showRecoveryIfNeeded` shows the `Launcher recovered` dialog (Toast fallback).
- Crash recovery was verified with deliberate main-thread `RuntimeException`s (trigger removed): the PID survived one and repeated crashes, `HomeActivity` returned in under a second, no stock launcher/resolver started, and closing the recovery dialog did not crash. Specific stock "Please wait"/"Note" dialogs were not directly reproduced; behavior was tested through those deliberate exceptions.
- Legacy UI cleanup: old `home_activity_bottom_area*` layouts and old layout variants (`layout-h700dp-desk/home_activity_top_area.xml`, `layout-h850dp-desk/home_activity_top_area.xml`, `layout-h850dp/home_activity_bottom_area_recos.xml`) are removed. Unused old launcher listeners, placeholder/menu helpers, the debug button hook, and the old library overflow "Sync" stub are removed. Keep the hidden stock views that stock code still binds (`home_activity_app_area_empty_area_library_button`, `home_activity_app_area_library_button`, etc.).

## Existing docs
- `README.md` — public overview, logo, UI screenshots, install steps, repository layout, build instructions.
- `tolino-agent-guide.md` — implemented features, layout math, Smali patterns, crash guard, verification.
- `docs/archive/HANDOFF-REPORT.md` — historical handoff notes.
- `docs/archive/REPORT_APPS_PAGE.md` — historical Apps-page debugging notes.

Trust build scripts and current code over prose; `docs/archive/` files are historical and contain stale build/signing commands and removed features (v1-only signing, in-launcher LibraryPage, `TOLINO_NAV` removal step).
