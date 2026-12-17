# Handoff Report — Tolino Custom Launcher (session on Linux box)

> **Historical notes (Dec 2026).** Some commands and feature notes here are stale. See `README.md`, `AGENTS.md`, and `tolino-agent-guide.md` for the current build, signing, and feature status.

Continue this work from the **Windows machine** (this Linux box has no java/adb; bundled tools are Windows .exe).

## Project layout
- Workspace root (Windows): `x:\Documents\The Standard Software Company\Tolino\Launcher\`
- All edits live in `Launcher/tolino_src/` (apktool output; Smali + XML, no Java sources)
- Guide: `Launcher/tolino-agent-guide.md`; repo guidance: `CLAUDE.md` at repo root
- Keystore: `tolino_custom.jks` (alias `tolino`, pass `tolino1234`)

## What was already done (previous Antigravity session, still in the tree)
- Package renamed `de.telekom.epub` → `com.tsswco.tolinolauncher`, `sharedUserId="android.uid.system"` removed
- Home: 3-page 2:3 bento grid (12 books), bottom bar with dots + library + app drawer, full-height app drawer (non-system apps only)
- Menu: family/shop/skoobe buttons hidden, battery/memory section added
- Local/Cloud mode: `CustomLauncherHelper.showCloudBooks` (false=Local default), `filterLibraryDeliverables` (Local=`hasLocalContent()`, Cloud=`isInCloud()`), `filterAuthors` (recomputes per-author counts incl. unknown-author row from filtered books), `filterCollections` (recomputes per-collection `setItemCount` from filtered books), toggle buttons `content_main_menu_button_local_cloud` (in `application_main_menu.xml`) and `home_activity_main_menu_button_local_cloud` (in `home_activity_main_menu.xml`) with `ic_cloud_mode.png`/`ic_local_mode.png`; `setupLibraryLocalCloudToggle` called in onResume of ContentActivity/AuthorsActivity/CollectionsOverviewActivity/AuthorContentActivity/CollectionContentActivity; `setupHomeLocalCloudToggle` via `setupAppBar`; `LocalCloudClickListener` reloads the current activity (updateContentList/refreshContentList) and HomeActivity.refreshContentList → initAppAreaAsync → AppAreaAsyncTask (already filters via filterLibraryDeliverables)

## What THIS session changed (uncommitted, in tolino_src)
1. `smali_classes2/de/telekom/epub/ui/activities/CustomLauncherHelper.smali` — `filterAuthors` `.locals 13` → `.locals 14` (register headroom).
2. `smali_classes2/de/telekom/epub/ui/activities/CustomLauncherHelper$AppClickListener.smali` — was a **0-byte file** while `createDrawerItem` referenced the class (would crash the app drawer). Rewritten as a real `View$OnClickListener`: `activity.startActivity(intent)` inside `try/catchall` logging `TOLINO_CRASH`.
3. `smali_classes3/de/telekom/epub/ui/activities/HomeActivity$DeliverableClickListener.smali` — wrapped `startReader(J, Activity, Z)` call in `try/catchall` logging `TOLINO_CRASH`. Reason: an uncaught throw in the HOME process freezes the whole system (the reported "open book → force restart" bug).

## Suspected remaining freeze causes to check on device (not yet fixed)
- `smali_classes3/de/telekom/epub/application/EpubApplicationInitializer$1$1.smali` `run()`: `monitor-enter storageMountMonitor` + loop on `Environment.getExternalStorageState().equals("mounted")` — when USB-connected the state is `shared`, loop is capped at 2 tries (already patched earlier), but verify the cap is intact.
- `DeliverableTransferManager.startTransfer` uses `CountDownLatch.await()` (line ~869) — only on download path (`needsDownload()`), shouldn't block for local books.
- Readium native lib: `org/readium/sdk/android/EPub3` `<clinit>` loads `epub3`; `lib/armeabi-v7a/` has `libreadium_profile_one.so` + `libjnidispatch.so` — note `epub3` lib itself is NOT in lib/, check what `loadLibrary("epub3")` resolves to (may be inside readium_profile_one or missing → UnsatisfiedLinkError on open).

## Build / sign / install (run from Launcher/ on Windows, PowerShell)
```powershell
if (Test-Path "tolino_src\build") { Remove-Item -Recurse -Force "tolino_src\build" }
& ".\tools\jdk\jdk-17.0.21.1+2\bin\java.exe" -jar ".\tools\apktool.jar" b tolino_src -o TolinoLaunchpad_unsigned.apk
& ".\tools\build-tools\android-14\zipalign.exe" -f 4 TolinoLaunchpad_unsigned.apk TolinoLaunchpad_aligned.apk
& ".\tools\jdk\jdk-17.0.21.1+2\bin\java.exe" -jar ".\tools\build-tools\android-14\lib\apksigner.jar" sign `
  --ks tolino_custom.jks --ks-key-alias tolino `
  --ks-pass pass:tolino1234 --key-pass pass:tolino1234 `
  --v1-signing-enabled true --v2-signing-enabled false --min-sdk-version 19 `
  --out TolinoLaunchpad_signed.apk TolinoLaunchpad_aligned.apk
adb install -r TolinoLaunchpad_signed.apk
```

## Device verification checklist (Tolino Page 2, USB)
```bash
adb shell "dumpsys power | grep mScreenOn"                      # wake E-Ink first
adb shell uiautomator dump /sdcard/ui.xml && adb pull /sdcard/ui.xml ui.xml
adb logcat -d -s TOLINO_CRASH:E AndroidRuntime:E                 # must be clean
```
1. Home header: local/cloud toggle visible; tap → bento grid swaps local↔cloud books, dots update.
2. My Books → Titles: toggle works (already verified earlier).
3. My Books → Authors: counts beside names change between local/cloud mode.
4. My Books → Collections: counts beside collections change between modes.
5. Tap a book cover on home → reader opens, NO system freeze. If it still freezes: `adb logcat -d` full (not just TOLINO_CRASH) + check `EPub3` native load; consider wrapping `OpenReaderHandler.getOpeningIntent` caller or forcing rendering engine pref away from Readium if `libepub3` is missing.

## Constraints (do not break)
- New Smali classes only in `smali_classes2/` (classes.dex at 64K limit)
- v1-only signing, `--min-sdk-version 19`
- Never re-add `sharedUserId="android.uid.system"`
- Never delete legacy view IDs stock code binds via findViewById — hide with `visibility="gone"`/`0.0dp`
- New resource refs in smali via `Resources.getIdentifier(name, type, packageName)`
- Device is armeabi-v7a 32-bit; no `cmd` on 4.4.2 (use `pm`, `am`, `dumpsys`)
