# Tolino Launchpad (`com.tsswco.tolinolauncher`) — Engineering Report & Agent Guide

**Target Device:** Tolino Page 2 (Android 4.4.2 KitKat / API 19, `armeabi-v7a`, `758×1024`, `212dpi` / `~1.33` density)  
**Source APK:** `TolinoStock.apk` (stock `de.telekom.epub`)  
**Output APK:** `TolinoLaunchpad_aligned.apk` (`com.tsswco.tolinolauncher`, version `16.2.2`, versionCode `36`)  
**Repository:** <https://github.com/xiiixviiixi/Tolino-Launchpad> (branch `main`, release `v16.2.2`)  
**Last updated:** 2026-12-17

---

## 1. Tools & Environment

| Tool | Location / Version | Purpose |
| :--- | :--- | :--- |
| **Portable OpenJDK 17** | `tools\jdk17\jdk-17.0.21.1+2\bin\java.exe` (also copied at `tools\jdk\...`) | Runs `apktool.jar` |
| **Apktool** | `tools\apktool.jar` (v3.0.3) | Rebuilds `tolino_src\` into `TolinoLaunchpad_unsigned.apk` via `aapt2` |
| **Android Build-Tools 34** | `tools\build-tools\android-14\` | `zipalign.exe` (4-byte alignment) and `apksigner.bat` |
| **Keystore** | `tolino_custom.jks` (alias `tolino`; not in the repo) | Signing key for `com.tsswco.tolinolauncher`; password is in `_sign.ps1` |
| **ADB** | `adb.exe` (Google Platform Tools in PATH) | Install, launch, `uiautomator`, `dumpsys`, `logcat` |
| **PowerShell + Git Bash** | Windows PowerShell 5.1, Git Bash | Runs build/sign scripts |
| **Tools folder** | `tools\` | Local only and gitignored; the repo does not include JDK/apktool/build-tools |

---

## 2. Build, Sign & Install Pipeline

Preferred path from the workspace root (`X:\Documents\The Standard Software Company\Tolino\Launcher\`):

```bash
bash _deploy.sh
```

`_deploy.sh` does this sequence and stops on the first failure:

1. Removes `tolino_src/build`.
2. Builds with `tools/jdk17/.../java.exe -jar tools/apktool.jar b tolino_src -o TolinoLaunchpad_unsigned.apk` and checks the log for `Built apk into:`.
3. Runs `unzip -tq` on the unsigned APK.
4. Calls `_sign.ps1` to produce `TolinoLaunchpad_aligned.apk`.
5. Checks for a `META-INF/*.RSA` entry and the `TOLINO_NAV` marker in `classes2.dex` (proves the fresh custom code is in the APK).
6. Force-stops, uninstalls, installs the APK cleanly, and prints `DEPLOY_OK (data wiped, run _setup.sh)` on success (or an error such as `INSTALL FAILED`).

Then run `bash _setup.sh` to start the launcher and complete the language and WLAN-skip steps. A clean install wipes app data and login; for cloud books, log in again.

`_sign.ps1` does:

```powershell
& "$bt\zipalign.exe" -f 4 TolinoLaunchpad_unsigned.apk TolinoLaunchpad_aligned.apk
& "$bt\apksigner.bat" sign --ks tolino_custom.jks --ks-key-alias tolino --min-sdk-version 19 TolinoLaunchpad_aligned.apk
& "$bt\apksigner.bat" verify --min-sdk-version 19 TolinoLaunchpad_aligned.apk
```

- Signing is **in place** on `TolinoLaunchpad_aligned.apk`. If a build fails, delete any old aligned APK; `_deploy.sh` deletes it before signing.
- Android 4.4.2 needs a **v1 (JAR) signature**. `--min-sdk-version 19` makes `apksigner` add v1 together with v2/v3, which is fine. A v2-only APK will not install on 4.4.2.
- `adb install -r` on this device can keep the old code. `_deploy.sh` always uninstalls and installs clean.
- Scripts contain hardcoded workspace paths (`X:/Documents/...`); update the `cd`/`Set-Location` lines if the workspace moves.
- The keystore is not in the repo. To build a fork, use your own key and update `_sign.ps1`.
- `_fix_build.ps1` moves API 21+ resource dirs to `_res_v2_backup/` and removes stale lines from `res/values/public.xml` when aapt2 reports `no definition for declared symbol`. `_fix_manifest.ps1` strips newer manifest attributes (`compileSdkVersion`, `appComponentFactory`, `networkSecurityConfig`, `directBootAware`).

---

## 3. Report of Implemented Features

### A. Side-by-Side Clone & Android 4.4.2 Hardening
1. **Manifest & Package Rename (`tolino_src/AndroidManifest.xml`)**:
   - Package changed from `de.telekom.epub` to `com.tsswco.tolinolauncher`, with matching provider authorities/permissions so it installs alongside stock `de.telekom.epub`.
   - Removed `android:sharedUserId="android.uid.system"` (third-party keys cannot use it).
   - Kept `CATEGORY_HOME` and `CATEGORY_DEFAULT` on `HomeActivity` so Android treats it as a home launcher.
2. **App Labels**:
   - Default `values/strings.xml` `application_name` is still `tolino`; `values-de/strings.xml` says `Tolino Custom`. The output APK was renamed to `TolinoLaunchpad_aligned.apk`; the in-app label was not changed.
   - Layout/resource XML files use `http://schemas.android.com/apk/res-auto`.
3. **USB Mass Storage Startup Deadlock Fix (`EpubApplicationInitializer$1$1.smali`)**:
   - Without `android.uid.system`, `disableUsbMassStorage()` throws `SecurityException` and the stock retry loop ran forever on "Please wait".
   - The loop is capped at 2 attempts (about 1 s) so `HomeActivity` starts.
4. **Crash Logging (`EPubApplication.smali`)**:
   - `uncaughtException(Thread, Throwable)` logs under `TOLINO_CRASH` for ADB diagnostics.
5. **Multi-DEX Placement (`tolino_src/smali_classes2/`)**:
   - `classes.dex` (`smali/`) is at the 65,536 method/field reference limit.
   - All new helper classes live in `tolino_src/smali_classes2/de/telekom/epub/ui/activities/`: `CustomLauncherHelper` and its `$*` inner listeners, `NavItem`, `AppsPage`, `NotesPage`, `NoteDrawView`, `FilesPage`, `MenuPage`, `ChromePage`, `CrashGuard`, `HomeHiddenHelper`, `HeadIcons`, `LightButton`, `LauncherNav`, `ReaderChrome`, `ReaderFastOpen`, and their inner classes.

### B. Home Screen (3-Page 2:3 Bento Grid, Bottom Bar, App Drawer)
1. **Header**: the family-sharing header button stays hidden. The stock Thalia store shelf (`home_activity_app_area_bottom_part`) is hidden in `home_activity.xml`.
2. **Bento grid**:
   - `DbHelper.selectDeliverablesForHomescreen` queries up to 12 books (3 pages × 4).
   - `HomeActivity` cover init/swipe code calls `CustomLauncherHelper` (`filterBooksForPage`, `setBentoPage`, `navigateBentoPage`, `fixMissingCover`).
   - `home_activity_bento_grid` is centered with fixed 2:3 dp sizes:
     - Left hero (`home_activity_app_area_last_read_cover`): `306×459 dp` (verified `405×608 px`, ratio `0.6661`)
     - Top-right (`home_activity_app_area_first_cover`): `202×303 dp` (verified `268×401 px`, ratio `0.6683`)
     - Bottom-right pair (`home_activity_app_area_second_cover`, `home_activity_app_area_book4_cover`): `96×144 dp` each (verified `127×191 px`, ratio `0.6649`)
     - Grid bounds: `[33,231][725,839]` (equal top/bottom clearance).
3. **Bottom bar (inside the home area)**:
   - Bottom-left page dots `home_activity_bento_dots_row` (`● ○ ○`) with `DotClickListener`.
   - Bottom-right library shortcut `home_activity_app_area_library_button` (`ic_library.png`) opens stock `ContentActivity`; it keeps the hidden `home_to_the_library_text` view that stock code binds. Next to it is the app drawer button (`ic_app_drawer.png` / `ic_app_drawer_close.png`).
4. **Full-height App Drawer** (`home_activity_app_drawer_page`, `ScrollView` + `TableLayout` grid):
   - Overlays from the top of the screen down to the bottom bar.
   - Lists user-installed/downloaded/sideloaded apps (`FLAG_SYSTEM == 0`) plus the built-in `BrowserActivity`; hides system apps.
   - `showAppDrawer`/`closeAppDrawer` swap the drawer visibility, hide/show the dots and library button, and swap the drawer icon.
5. **Empty home**: `setupHomeEmpty` handles the empty-library hint.
6. **Hide items**: `HomeHiddenHelper` stores hidden books, authors, and collections in SharedPreferences, filters them out of home deliverables (`HomeActivity$AppAreaAsyncTask`), and toggles hiding from the library context menus (`ContextMenuHandlerLibraryForDeliverables/ForAuthors/ForCollections`).

### B2. Local / Cloud Mode
- Static flag `CustomLauncherHelper.showCloudBooks` (`false` = Local, the default).
- `filterLibraryDeliverables`: Local keeps `hasLocalContent()`; Cloud keeps `isInCloud()`.
- `filterAuthors` and `filterCollections` filter their lists and recompute counts from the filtered books (keep the unknown-author row).
- Toggle buttons: `content_main_menu_button_local_cloud` (`application_main_menu.xml`) and `home_activity_main_menu_button_local_cloud` (`home_activity_main_menu.xml`), with `ic_cloud_mode.png` / `ic_local_mode.png`.
- Wired in `onResume` of `ContentActivity`, `AuthorsActivity`, `CollectionsOverviewActivity`, `AuthorContentActivity`, `CollectionContentActivity` (`setupLibraryLocalCloudToggle`), and through `setupAppBar` (`setupHomeLocalCloudToggle`).
- `CustomLauncherHelper$LocalCloudClickListener` flips the flag, logs `TOLINO_MODE:click`, and calls `refreshForModeChange` to reload the current page. Its toast branch must use `if-nez` to pick the cloud label (it was inverted once and showed the wrong label).
- Verified on device (final APK, 2026-12-17): Home local/cloud counts, Library Titles/Authors/Collections filters, and toggle round-trips work with the same process and no crash logs.

### C. Menu, Notes, Apps & Files Pages
1. **Menu (`MenuPage`)**: runs as a page inside `home_activity_content_area` with the launcher header and bottom nav still visible. The stock menu header row (back arrow, title, Setup now) is hidden; the root is opaque and consumes stray taps.
   - WiFi and flight mode rows (`menu_activity_wlan`, `menu_activity_flightmode`); `MenuPage$Wifi`/`MenuPage$Switch` drive `WifiManager` and log `TOLINO_WIFI`.
   - Battery and memory section (`initMenuBatteryAndMemory`, `getBatteryIconRes`) copied from the stock device-info layout; verified live values on device earlier (`100 %`, `297.5 MB used`, `5.5 GB free`, `5.8 GB in total`).
   - Rows: Settings (`SettingsMenuActivity`), My accounts (`AccountMenuActivity`), Information (`DeviceInfoActivity`), and Files (`menu_activity_files_button`, opens the Files page). Stock Thalia shop, Skoobe, and browser rows are hidden (`visibility="gone"` + `0.0dp` and forced `View.GONE`).
   - The "Setup now" / "Log in now" button moved to My accounts: `initAccountLoginButton` + `CustomLauncherHelper$LoginSetupClickListener` starts stock setup when config is missing, otherwise stock login. Hooked in `AccountMenuActivity.onCreate/onResume` after `initViewVisibility`.
2. **Notes (`NotesPage`, `NoteDrawView`)**: in-launcher page for text notes, checklists, and drawings; stored on device in `notes.dat`. Supports back handling (`handleBack`) and delete/discard confirmations. Reachable from the `nav_notes` tab (page 1).
3. **Apps (`AppsPage`, `AppsPage$Launcher`)**: 4-column grid of installed apps; tiles start the app; second tap or another tab closes it. Reachable from `nav_apps` (page 2). The old `if-nez`/`if-eqz` inverted-guard crashes are fixed (see `REPORT_APPS_PAGE.md`).
4. **Files (`FilesPage`)**: file manager rooted at `/sdcard` and `/storage/sdcard1`. Lists rows or grid, opens files via `ACTION_VIEW`, supports delete (recursive for folders), copy, and move (with destination picker). Opened as page 5 from the Menu Files row; `goUp` handles back.
5. **Library button / nav**: opens the stock `ContentActivity` ("My books"). The earlier custom in-launcher `LibraryPage` was removed; the Local/Cloud filters run inside the stock Content/Authors/Collections activities instead.

### C2. Bottom Navigation Bar (five tabs, `home_activity_bottom_nav.xml`)
- Five `NavItem`s hosted in `home_activity` between `home_activity_content_area` and the screen bottom.
- Geometry (fixed 2026-12-13): root has no extra bottom padding; the `<include>` height is `@dimen/application_head_menu_button_height`, so header `0,0–758,78`, content `0,78–758,946`, nav `0,946–758,1024` (78 px each). Icons are `34.0dp`/`26.0sp` with a `10.0sp` label so nothing clips.
- `NavItem.onClick` maps IDs by name, logs `TOLINO_NAV`, sets the active page, and calls `CustomLauncherHelper.showPage`:
  - `nav_bookshelf` -> page 0 Home bento
  - `nav_notes` -> page 1 Notes
  - `nav_apps` -> page 2 Apps
  - `nav_library` -> page 3 opens stock `ContentActivity`
  - `nav_menu` -> page 4 Menu
- Each tab switch hides the other in-launcher pages and closes the app drawer. `ChromePage` re-shows launcher chrome and routes back to the right page when returning from stock sub-pages (Settings, My accounts, Information).

### D. Reader Improvements
- `ReaderChrome`: custom in-reader chrome (header/bars, font and margin controls, fullscreen offset, active menu tracking, touch catcher, dropdown/divider drawables). Logs `TOLINO_GEST` and `TOLINO_SEL` for gesture/selection diagnostics.
- `ReaderFastOpen`: speeds up opening local books by passing a prebuilt Readium `Container` into `ReadiumViewerActivity` (`onResume`, `openLocalAsync`, `postOpen`, container handoff).
- `HeadIcons`: refreshes header WiFi, battery, and local/cloud mode icons. `LightButton`: front-light toggle.

### E. Crash Guard (2026-12-17)
- **Class:** `tolino_src/smali_classes2/de/telekom/epub/ui/activities/CrashGuard.smali` (implements `Thread$UncaughtExceptionHandler`).
- **Installed** in `CustomLauncherHelper.setupAppBar` and `setupHomeLocalCloudToggle` (`CrashGuard.install`). It also cancels any old alarm-based restart `PendingIntent` left by earlier builds.
- **Background-thread exceptions:** logged as `TOLINO_GUARD: background error contained` and swallowed.
- **Main-thread exceptions:**
  1. Log `TOLINO_CRASH` with the stack trace.
  2. Save `"The launcher hit an error and restarted safely."` in SharedPreferences `tolino_guard`, key `pending_message`.
  3. Start a new `HomeActivity` in the **same process** with `Intent` flags `0x10208000` (`NEW_TASK | RESET_TASK_IF_NEEDED | CLEAR_TASK`).
  4. Re-enter the main looper via `CrashGuard.runMainLoop()`, which runs `Looper.loop()` in a `try/catch (Throwable)`. A repeated error is caught there, logged as `TOLINO_GUARD`, and triggers another restart/loop.
- **Recovery dialog:** `CrashGuard.showRecoveryIfNeeded(Activity)` runs when Home sets up. It reads and clears `pending_message`, shows an `AlertDialog` titled `Launcher recovered` with an `OK` button, and falls back to a `Toast` if the dialog fails.
- **Why not kill/restart the process:** killing the process and relying on `AlarmManager`/HOME caused Android to show `ResolverActivity` or the stock launcher while the app was dead. Same-process recovery keeps the launcher on screen. Do not revert to the kill+alarm approach.
- **Verified:** with a temporary main-thread `RuntimeException` (removed afterwards), the same PID survived one and then repeated crashes, `HomeActivity` returned in about 0.7–0.9 s, no stock launcher/resolver started, the recovery dialog was visible, and closing `OK` did not crash. `TOLINO_CRASH`, `TOLINO_GUARD: recovering from main thread error`, and the re-entry stack trace were present in logcat.
- **Not directly reproduced:** the specific stock "Please wait" / "Note" dialogs. Behavior was tested through deliberate main-thread exceptions.

### F. Device Diagnostics (External to Launcher)
- **KOReader crash:** `/data/app/org.koreader.launcher-2.apk` (`v2026.07.1`) only bundles `lib/arm64-v8a/`, while the Page 2 is 32-bit `armeabi-v7a`. Install an `armeabi-v7a` build.
- **Book covers:** stock `de.telekom.epub` stores imported EPUBs under `/sdcard/.tolino/epub/`; `CustomLauncherHelper.fixMissingCover` extracts covers via `EpubParser` + `BitmapManager` when the EPUB is at `contentPath`.

---

## 4. How Key Patterns Were Done

1. **Dynamic Resource Lookup**: new helper classes resolve newly added views/icons with `Resources.getIdentifier(name, "id" | "drawable" | "string", packageName)` because numeric `0x7f...` IDs shift on rebuild.
2. **Safe View Removal**: stock activities call `findViewById(...)` and setters without null checks. Keep legacy IDs in XML at `0.0dp` + `visibility="gone"` (e.g. `home_to_the_library_text`, `menu_activity_shop_button`, `menu_activity_skoti_button`, `home_activity_app_area_bottom_part`, `menu_activity_browser_button`).
3. **2:3 Bento Math**: small book `96×144 dp`; right column `202 dp` wide (`2×96 + 10`), top-right `202×303`, bottom-right pair `96×144`; right column height `303 + 12 + 144 = 459`; left hero `306×459`; grid `522×459`.
4. **Same-Process Recovery**: catch at `Thread.setDefaultUncaughtExceptionHandler`, restart the activity with `NEW_TASK | RESET_TASK_IF_NEEDED | CLEAR_TASK` flags (`0x10208000`), then call `Looper.loop()` again inside a catch loop. Persist any toast/dialog text before restarting the activity.
5. **Smali Branch Sense**: `if-eqz` branches on zero/null; `if-nez` branches on non-zero/non-null. Many early bugs came from inverted guards (`if-nez` used as "bail out if null"). Check every guard and every `if-ne`/`if-eq` dispatch when adding code.

---

## 5. Do's and Don'ts (Playbook for Future Work)

### What TO DO
- **Put all new Smali classes and methods in `tolino_src/smali_classes2/`** to stay under the `classes.dex` 65,536-reference limit.
- **Delete `tolino_src\build` before rebuilding** if a previous `apktool b` failed or was cancelled.
- **Use `_sign.ps1` / `_deploy.sh`** so the APK is zipaligned and signed with a v1 signature (`--min-sdk-version 19`). Verify signing flags if you change the script; 4.4.2 rejects v2-only APKs.
- **Check `adb shell "dumpsys power | grep mScreenOn"`** before `uiautomator dump` or `input tap`; the E-Ink screen sleeps quickly and `uiautomator` returns `[0,0][0,0]` when asleep.
- **Verify UI bounds with `uiautomator dump`** and errors with `adb logcat -d -s TOLINO_CRASH:E TOLINO_GUARD:E AndroidRuntime:E` after every install.
- **Wrap new Smali helper code in `try { ... } catch (Throwable t)`** when touching file paths, `PackageManager`, `UsbUtils`, or other edge-case device state.
- **Use `Resources.getIdentifier(...)`** for newly added `@+id/...`, `@drawable/...`, and string references inside `smali_classes2/`.
- **Clean up after device tests**: remove local/device UI dumps, screenshots, crash files, and build logs; keep them out of git (see `.gitignore`).

### What NOT TO DO
- **Do not re-add `android:sharedUserId="android.uid.system"`** — install fails with `INSTALL_FAILED_SHARED_USER_INCOMPATIBLE` unless signed with the OEM platform key.
- **Do not delete stock XML view IDs** that stock activities bind with `findViewById` — hide them (`visibility="gone"`, `0.0dp`) and guard Smali visibility calls instead.
- **Do not add classes or large methods to `tolino_src/smali/`** (`classes.dex`).
- **Do not replace `CrashGuard` with a process kill/restart** — it drops back to the stock launcher during recovery.
- **Do not rely on `layout_weight` without explicit container dimensions for `GridCoverImageView`**, or `fit_xy` covers stretch away from 2:3.
- **Do not install `arm64-v8a`-only APKs** (such as 64-bit KOReader); the Page 2 is 32-bit `armeabi-v7a`.
- **Do not use `adb shell cmd ...`** — `cmd` does not exist on Android 4.4.2; use `pm`, `am`, and `dumpsys`.
- **Do not commit `tolino_custom.jks`, `tools/`, build logs, or device dumps.** The repo `.gitignore` keeps them out, and `/tools/` is anchored to the repo root so it does not match source folders named `tools` (such as the bundled Mozilla Rhino `tools` package).
