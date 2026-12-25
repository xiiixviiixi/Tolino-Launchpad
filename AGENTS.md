# AGENTS.md

apktool-based modding workspace for the Tolino Page 2 launcher (Tolino Launchpad). There is **no Gradle/Java project here**: the app is decompiled stock `de.telekom.epub`, rebuilt as `com.tsswco.tolinolauncher`, and all changes are Smali/XML inside `tolino_src/`.

## Layout
- Device (adb-connected): Android 4.4.2 / API 19, `armeabi-v7a`, 758×1024 @ 212 dpi.
- `news_src/` — Java source for the News RSS module (`de.telekom.epub.ui.news`). Run `bash news_src/build.sh` after Java changes; it compiles with `javac -encoding UTF-8`, runs `d8` + `baksmali`, and copies Smali to `tolino_src/smali_classes2/de/telekom/epub/ui/news/`. See `docs/NEWS_MODULE.md`.
- `manga_src/` — Java source for the Manga shelf, reader, settings, RakuYomi online client (`RakuClient`, `RakuBridge`, `RakuActivity`, `RakuDetailActivity`), and AniList integration (`AniListClient`, `AniListAuth`, `AniListSync`, `AniListQrDialog`). Run `bash manga_src/build.sh` after Java changes. Do not remove the RakuYomi source/settings repair logic or the blocked-source list.
- `zlib_src/` — Java source for the Z-Library module (`de.telekom.epub.ui.zlib`: `ZlibActivity`, `ZlibClient`, `ZlibPrefs`, `ZlibSettingsDialog`, `ZlibUi`). Run `bash zlib_src/build.sh`; downloads save to `/storage/sdcard1/Books`. The **Z-Library** tile opens it from Apps.
- `hardcover_src/` — Java source for Hardcover (`de.telekom.epub.ui.hardcover`: login dialog, settings dialog, client, prefs, background sync). Run `bash hardcover_src/build.sh`. Wired to the My accounts Hardcover row and Home resume; prefs file `tolino_hardcover`.
- `calc_src/` — Java source for the Calculator module (`de.telekom.epub.ui.calc`). Run `bash calc_src/build.sh` after Java changes; it copies Smali to `tolino_src/smali_classes2/de/telekom/epub/ui/calc/`. See `docs/CALC_MODULE.md`.
- `home_src/` — Java source for custom launcher and keeper classes, including `de.telekom.epub.keeper.AppDataKeeper` and `KeeperInitProvider`. Run `bash home_src/build.sh` after Java changes; it compiles with `tools/reader-java/android-19.jar` and copies Smali to `tolino_src/smali_classes2/`.
- `tolino_src/` — the only build source. `_stock_src/` — pristine decompile backup. `_res_v2_backup/` — API 21+ resources moved out of the build tree (used by `_fix_build.ps1`).
- `tools/` — local toolchain (JDK 17, apktool, Android build-tools). Gitignored, not in the repo.
- News module: `tolino_src/smali_classes2/de/telekom/epub/ui/news/` (`NewsFeedActivity`, `NewsReaderActivity`, `FeedRepository`, `RssParser`, `ImageLoader`, `Tls12SocketFactory`, `NewsHttp`, `FeedSettingsDialog`, `EinkRefresh`, `NewsUi`, `TimelineRail`). Layouts `activity_news_feed.xml`, `activity_news_reader.xml`, `dialog_manage_feeds.xml`; drawables `news_*.xml`, `ic_news_launchpad.png`; color `news_pill_text.xml`. Manifest entries are not exported; `AppsPage.drawerNews` opens `NewsFeedActivity` from the Apps page.
- Calculator module: `tolino_src/smali_classes2/de/telekom/epub/ui/calc/` (`CalcActivity`, `CalcEngine`, `CalcStore`, `CalcUi`, `CalcEink`). Layouts `activity_calc.xml`, `calc_history_card.xml`; drawables `calc_*.xml`, `ic_calc_launchpad.png`; asset font `fonts/calc_backspace.ttf`; color `calc_*.xml`. `CalcActivity` is not exported; `AppsCardView.collectApps` opens it from the **Calculator** tile in the Apps page. Logs use tag `TOLINO_CALC`. See `docs/CALC_MODULE.md`.
- 2048 module: `game2048_src/` Java source for `de.telekom.epub.ui.game2048` (`Game2048Activity`, `Game2048Engine`, `Game2048Store`, `Game2048Ui`, `Game2048Eink`, `Game2048Header`, `Game2048BoardView`). Run `bash game2048_src/build.sh` after Java changes; it copies Smali to `tolino_src/smali_classes2/de/telekom/epub/ui/game2048/`. Layout `activity_game2048.xml` (includes `chess_header.xml`); drawables `game2048_*.xml`, `ic_game2048_launchpad.png`; colors `game2048_*.xml`. `Game2048Activity` is not exported; `AppsCardView.collectApps` opens it from the **2048** tile in the Apps page. Logs use tag `TOLINO_2048`. See `docs/GAME2048_MODULE.md`.
- Custom code: `tolino_src/smali_classes2/de/telekom/epub/ui/activities/` (`CustomLauncherHelper` + inner `$*` listeners, `NavItem`, `AppsPage`, `NotesPage`, `NoteDrawView`, `FilesPage`, `MenuPage`, `ChromePage`, `CrashGuard`, `HomeHiddenHelper`, `HeadIcons`, `LightButton`, `LauncherNav`, `ReaderChrome`, `ReaderFastOpen`), `tolino_src/smali_classes2/de/telekom/epub/ui/utils/` (`ReadProgressBadge`, `ExternalSleepScreen`, `SleepCoverHighRes`), plus patched stock classes in `smali_classes3/`.
- No tests, lint, or CI. Verification is a successful build + adb checks on the physical device.
- Git repo: `origin` = `https://github.com/xiiixviiixi/Tolino-Launchpad.git`, branch `main`. Release `v18.0.0` has `TolinoLaunchpad.apk` and the separate RakuYomi helper `RakuyomiBridgeHeadless.apk`.
- Local-only files (see `.gitignore`): `/tools/`, `/.freebuff/`, `/.cloud-attachments/`, `tolino_custom.jks`, build output, logs, `TolinoLaunchpad_unsigned.apk`, `*.idsig`. Never commit the keystore.
- Docs: `README.md` (repo front page, logo and UI screenshots in `docs/assets/`), `tolino-agent-guide.md` (features, layout math, Smali patterns, verification), `docs/archive/` (historical notes; trust the code and current scripts over them).

## Build / sign / deploy
Preferred path (bash is not on PATH; Git Bash is installed):
```powershell
& "C:\Program Files\Git\bin\bash.exe" _deploy.sh
```
`_deploy.sh` removes `tolino_src/build`, builds `TolinoLaunchpad_unsigned.apk` with `tools/jdk17/.../java.exe -jar tools/apktool.jar`, checks the log for `Built apk into:` and tests the zip, signs `TolinoLaunchpad_aligned.apk` via `_sign.ps1`, checks for a signature and the `TOLINO_NAV` marker in `classes2.dex`, force-stops, installs in place with `adb install -r`, confirms `lastUpdateTime` changed, and prints `DEPLOY_OK (update installed in place, app data kept)`. If the in-place install fails, it falls back to a clean uninstall + install and prints `DEPLOY_OK (clean install; launch the app to restore data from SD backup)`. The scripts locate their own folder (for example a checkout at `path/to/Tolino-Launcher`); no hardcoded path edit is needed.

- `_sign.ps1` runs `zipalign -f 4` then `apksigner.bat sign --ks tolino_custom.jks --ks-key-alias tolino --min-sdk-version 19 TolinoLaunchpad_aligned.apk` in place, then verifies. The keystore is not in the repo; its password is in `_sign.ps1`.
- Android 4.4.2 requires a v1 (JAR) signature. `--min-sdk-version 19` makes apksigner add v1 together with v2/v3, which is fine.
- App data persists across updates and clean installs. `AppDataKeeper` (started by `KeeperInitProvider` in `tolino_src/AndroidManifest.xml` before `EPubApplication.onCreate()`) mirrors `shared_prefs`, `databases`, `files`, and `app_*` to `/sdcard/.tolino_launcher/backup`. It restores the backup when `shared_prefs/ePub.xml` or `databases/pageplace.db` is missing, and backs up changed files every 15s and on activity pause/stop (tracked in `keeper.state`). Restore needs `keeper.info`, `shared_prefs/ePub.xml`, and a valid SQLite `databases/pageplace.db`. The SD backup contains the login data; delete `/sdcard/.tolino_launcher` to remove it.
- `AppDataKeeper` also removes orphan caches in `/sdcard/.tolino` (`cover_images_original`, numeric `cover_images`, and `epub`) once per process, 20s after start, when setup is complete and the DB is readable. It keeps deliverable IDs, cover URL/hash names, and `contentPath` files, with a 3-minute grace on mtime. Logs use tag `TOLINO_KEEPER`.
- `adb install -r` works with the project key and keeps data. If it fails or does not install new code, `_deploy.sh` falls back to a clean install. After a clean install, launch the app once to restore the SD backup before judging setup state; `_setup.sh` is only for a first install with no backup.
- A build is only valid if its output contains `Built apk into:`. An interrupted `apktool b` leaves a truncated but plausible APK; delete `tolino_src/build` and rebuild.
- News module: run `bash news_src/build.sh` before `_deploy.sh` when `news_src/` changes. News logs use tag `TOLINO_NEWS`; see `docs/NEWS_MODULE.md`.
- Calculator module: run `bash calc_src/build.sh` before `_deploy.sh` when `calc_src/` changes. Its logs use tag `TOLINO_CALC`; see `docs/CALC_MODULE.md`.
- `_fix_build.ps1` re-applies the move of API 21+ resource dirs to `_res_v2_backup/` and prunes `res/values/public.xml` on `no definition for declared symbol`. `_fix_manifest.ps1` strips newer manifest attributes and saves a `.bak` copy in `_res_v2_backup/`.

Manual equivalent (if the scripts cannot run):
```powershell
Remove-Item -Recurse -Force tolino_src\build -ErrorAction SilentlyContinue
& .\tools\jdk17\jdk-17.0.21.1+2\bin\java.exe -jar .\tools\apktool.jar b tolino_src -o TolinoLaunchpad_unsigned.apk
.\_sign.ps1
adb uninstall com.tsswco.tolinolauncher
adb install TolinoLaunchpad_aligned.apk
```

After a clean install, launch the app; `AppDataKeeper` restores data from `/sdcard/.tolino_launcher/backup` before the app starts.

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
- Logs: `adb logcat -d -s TOLINO_CRASH:E TOLINO_GUARD:E AndroidRuntime:E` and `adb logcat -d -s TOLINO_KEEPER:V` for backup/restore/cleanup.
- The app catches uncaught exceptions and shows its own error dialog, so look for `TOLINO_CRASH`; there may be no `FATAL EXCEPTION`.
- `CrashGuard` writes `TOLINO_GUARD` logs and stores a pending recovery message in SharedPreferences `tolino_guard`, key `pending_message`. Home shows a `Launcher recovered` dialog (Toast fallback) and clears the key.
- Mode toggling logs `TOLINO_MODE:lib in/out`, `TOLINO_MODE:auth in/out`, `TOLINO_MODE:coll in/out`, and `TOLINO_MODE:click`.
- `TOLINO_NAV` is leftover debug logging in `NavItem`/`AppsPage`; `_deploy.sh` also uses it as a fresh-code marker in `classes2.dex`, so keep it or update the script.
- After verification remove temporary files (local `ui.xml`, screenshots, logs; device `/sdcard/ui.xml` and `/sdcard/.tolino/lastCrash.txt` if created).

## Product notes
- Package `com.tsswco.tolinolauncher`, version `18.0.0`, versionCode `38` (`tolino_src/apktool.yml`), installed alongside stock `de.telekom.epub`. Helper package: `git.shin.rakuyomi_bridge.headless` (`RakuyomiBridgeHeadless.apk`, version 3.0.1).
- Home/launcher activity: `de.telekom.epub.ui.activities.HomeActivity` (has both `CATEGORY_HOME` and `CATEGORY_LAUNCHER`).
- Output APK: `TolinoLaunchpad_aligned.apk`. App label: `Tolino Launchpad` in both `values/strings.xml` and `values-de/strings.xml`.
- Bottom nav order (left to right): Home (`nav_bookshelf`), Library (`nav_library`), Apps (`nav_apps`), Notes (`nav_notes`), Menu (`nav_menu`).
  - `nav_bookshelf` -> page 0: Home bento bookshelf.
  - `nav_library` -> page 1: opens stock `ContentActivity` (the custom in-launcher LibraryPage was removed).
  - `nav_apps` -> page 2: `AppsPage` toggle (installed apps).
  - `nav_notes` -> page 3: `NotesPage` (notes, checklists, drawings; stored in `notes.dat`).
  - `nav_menu` -> page 4: `MenuPage` (battery/memory, Wi-Fi, flight mode, File manager, Settings, My accounts, Information & help).
  - `FilesPage` opens from the **Files** tile in Apps (`AppsSimpleView` / `AppsCardView`). The Menu page has Settings, My accounts, and Information & help.
- In-launcher pages (`MenuPage`, `NotesPage`, `AppsPage`, `FilesPage`) inflate into `home_activity_content_area`; each show/hide call hides the other pages. `ChromePage` re-attaches launcher chrome when returning from stock sub-pages (Settings, My accounts, Information).
- Local/Cloud mode: static flag `CustomLauncherHelper.showCloudBooks` (false = Local). Filtering is in `filterLibraryDeliverables` (Local = `hasLocalContent()`, Cloud = `isInCloud()`), plus `filterAuthors`/`filterCollections` (recompute counts from the filtered books; keep the unknown-author row). Toggle buttons: `content_main_menu_button_local_cloud`, `home_activity_main_menu_button_local_cloud`; icons `ic_cloud_mode.png`/`ic_local_mode.png`. Wired in `onResume` of Content/Authors/Collections/AuthorContent/CollectionContent activities and via `setupHomeLocalCloudToggle` from `setupAppBar`. `LocalCloudClickListener` switches the flag and reloads the activity/home. Do not invert its text branch: cloud label uses `if-nez`.
- Local/Cloud button visibility: `HeadIcons.syncMode` hides the button when setup is not complete (`ApplicationEnviromentProperties.isConfigLoaded()` false) or the user is not logged in (`TokenManager.hasRefreshToken()` false). It also hides the button on pages other than Home and the library pages, and forces Local mode while Wi-Fi is off.
- Home hidden items: `HomeHiddenHelper` filters hidden books/authors/collections from the home deliverables and supports toggling from the library context menus (prefs-backed).
- Reading progress badge: `GridCoverImageView.drawIndicator` calls `ReadProgressBadge.draw` instead of drawing the stock bookmark. `ReadProgressBadge.compute` derives 0–100 from `BeanDeliverable` progress or page numbers.
- Sleep screen: `SleepscreenUtil$1` calls `ExternalSleepScreen.sync(Context)`; the helper copies the selected image to `/sdcard/suspend_others.jpg` so the stock policy finds it. `LastReadBookSleepScreen` tries `SleepCoverHighRes.load(BeanDeliverable)` first, which reads `/sdcard/.tolino/cover_images_original/<id>` and scales to a maximum of 768×1024.
- `HeadIcons` updates header Wi-Fi/battery/mode icons; `LightButton` toggles the front light; `LauncherNav` shows/hides the bottom nav; `ReaderChrome` and `ReaderFastOpen` implement the in-reader chrome and local book opening.
- Online manga helper: `RakuBridge.validateApk` accepts either the launcher signing key or the official RakuYomi helper certificate SHA-256 (`00bc5ecaaca3aa481b2431e60c1af6793bd18b3e1173534e949823f940738c9a`, helper package `git.shin.rakuyomi_bridge.headless`). `RakuActivity` downloads the helper from the latest GitHub release asset `RakuyomiBridgeHeadless.apk` and starts/stops the bridge through `rakuyomi_bridge://start|stop` on `127.0.0.1:8787`. Keep the asset name exact.
- Update system: `home_src/src/de/telekom/epub/ui/activities/LauncherUpdater.java` (compiled to `smali_classes2`). `CustomLauncherHelper.setupAppBar` calls `LauncherUpdater.checkOnStart` on Home resume: checks GitHub `releases/latest` at most once a day and after a version change, reads asset `TolinoLaunchpad.apk`, verifies the package name, version and signing certificate match the installed app, flushes the `AppDataKeeper` SD backup, and opens the system installer (in-place update keeps data). If **Unknown sources** is off, it opens Security settings and opens the installer on return. `DeviceInfoActivity.initUpdateButton` calls `LauncherUpdater.installInfoButton`, which rewires the stock Information & help button `device_info_activity_update_button` (label `launcher_update_check_button` = "Check for updates") to `checkManual`. Logs use tag `TOLINO_UPDATE`; prefs file `tolino_update`; downloaded file is `TolinoLaunchpad-update.apk` in external `Download`.
- Crash guard: `CrashGuard.install(Context)` is called from `CustomLauncherHelper.setupAppBar` and `setupHomeLocalCloudToggle`. It sets the default uncaught exception handler. Background errors are logged (`TOLINO_GUARD: background error contained`) and swallowed. Main-thread errors: log `TOLINO_CRASH`, save the recovery message, start a new `HomeActivity` with flags `0x10208000` in the **same process**, then re-enter `Looper.loop()` via `CrashGuard.runMainLoop()`. Repeated errors are caught in `runMainLoop()`, logged under `TOLINO_GUARD`, and restart the activity again. `showRecoveryIfNeeded` shows the `Launcher recovered` dialog (Toast fallback).
- Crash recovery was verified with deliberate main-thread `RuntimeException`s (trigger removed): the PID survived one and repeated crashes, `HomeActivity` returned in under a second, no stock launcher/resolver started, and closing the recovery dialog did not crash. Specific stock "Please wait"/"Note" dialogs were not directly reproduced; behavior was tested through those deliberate exceptions.
- Legacy UI cleanup: old `home_activity_bottom_area*` layouts and old layout variants (`layout-h700dp-desk/home_activity_top_area.xml`, `layout-h850dp-desk/home_activity_top_area.xml`, `layout-h850dp/home_activity_bottom_area_recos.xml`) are removed. Unused old launcher listeners, placeholder/menu helpers, the debug button hook, and the old library overflow "Sync" stub are removed. Keep the hidden stock views that stock code still binds (`home_activity_app_area_empty_area_library_button`, `home_activity_app_area_library_button`, etc.).

## Existing docs
- `README.md` — public overview, logo, UI screenshots, install steps, repository layout, build instructions.
- `docs/CALC_MODULE.md` — Calculator module files, integration and behaviour.
- `tolino-agent-guide.md` — implemented features, layout math, Smali patterns, crash guard, verification.
- `docs/archive/HANDOFF-REPORT.md` — historical handoff notes.
- `docs/archive/REPORT_APPS_PAGE.md` — historical Apps-page debugging notes.

Trust build scripts and current code over prose; `docs/archive/` files are historical and contain stale build/signing commands and removed features (v1-only signing, in-launcher LibraryPage, `TOLINO_NAV` removal step).
