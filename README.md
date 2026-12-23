<p align="center">
  <img src="docs/assets/logo-color.png" alt="Tolino Launchpad logo" width="160">
</p>

<h1 align="center">Tolino Launchpad</h1>

<p align="center">A custom home launcher for the Tolino Page 2 e-reader.</p>

Tolino Launchpad is a modified build of the stock Tolino app (`de.telekom.epub`). It is rebuilt with apktool and Smali patches, and it installs side by side with the stock app. It keeps the stock library and book formats while replacing the home screen, using a native EPUB reader, and adding integrated tools.

| Property | Value |
| :--- | :--- |
| Package | `com.tsswco.tolinolauncher` |
| Version | 17.0.0 (versionCode 37) |
| Platform | Android 4.4.2 (API 19), 32-bit `armeabi-v7a` |
| Display | 758 × 1024, 212 dpi |

## Screenshots

<table>
  <tr>
    <td align="center"><a href="docs/assets/screenshots/home.png"><img src="docs/assets/screenshots/home.png" width="220" alt="Home screen"></a><br><sub><b>Home</b> — bento bookshelf</sub></td>
    <td align="center"><a href="docs/assets/screenshots/reader.png"><img src="docs/assets/screenshots/reader.png" width="220" alt="Reader screen"></a><br><sub><b>Reader</b> — reading view with custom controls</sub></td>
    <td align="center"><a href="docs/assets/screenshots/apps.png"><img src="docs/assets/screenshots/apps.png" width="220" alt="Apps screen"></a><br><sub><b>Apps</b> — installed apps</sub></td>
  </tr>
  <tr>
    <td align="center"><a href="docs/assets/screenshots/notes.png"><img src="docs/assets/screenshots/notes.png" width="220" alt="Notes screen"></a><br><sub><b>Notes</b> — notes and checklists</sub></td>
    <td align="center"><a href="docs/assets/screenshots/menu.png"><img src="docs/assets/screenshots/menu.png" width="220" alt="Menu screen"></a><br><sub><b>Menu</b> — device and system controls</sub></td>
    <td align="center"><a href="docs/assets/screenshots/files.png"><img src="docs/assets/screenshots/files.png" width="220" alt="Files screen"></a><br><sub><b>Files</b> — file manager</sub></td>
  </tr>
</table>

## Current highlights

- The app label is **Tolino Launchpad** in all locales.
- The **Library** pages (My Books, Authors, Collections, Archive, and Search) keep the launcher header and bottom navigation bar.
- **My accounts** shows a scannable QR code for the tolino web library. The QR code scales to fit the free space. The login/logout button stays in the page header.
- Book covers show a **reading-progress percentage badge**.
- Sleep screen support is fixed for **Last book read** and **Own image**. High-resolution sleep covers load up to 768 × 1024.
- The **Local/Cloud mode button** stays hidden until setup is complete and the user is logged in. It shows only on Home and library pages while Wi-Fi is on.
- Built-in modules run inside the launcher process: **News**, **Calculator**, **Chess**, **2048**, **Manga**, and a **native EPUB reader** with dictionaries and translation.
- Legacy stock layouts and dormant launcher code were removed. Stock view IDs that stock code still binds are kept hidden to prevent crashes.
- **Built-in updates:** the launcher checks the latest GitHub release once a day and from **Menu → Information & help → Check for updates**. It downloads `TolinoLaunchpad.apk`, verifies its signing key, flushes the SD data backup, and opens the system installer. The in-place update keeps app data.

## Features

- **Home screen:** 3-page bento grid of up to 12 book covers with a fixed 2:3 aspect ratio, page dots, reading-progress badges, and hidden items.
- **Bottom navigation:** five tabs: Home, Library, Apps, Notes, and Menu.
- **Library:** stock My Books, Authors, Collections, Archive, and Search pages with the launcher header and bottom bar. A Local/Cloud toggle filters books, authors, and collections by local or cloud content and updates the counts. Collection selection uses a compact select-all bar.
- **My accounts:** account and library rows with the login/logout button and a QR code for the tolino web library.
- **Notes:** in-launcher text notes, checklists, and drawings, stored on the device in `notes.dat`.
- **Apps:** grid of installed apps, without system apps. Built-in tiles: Browser, News, Calculator, Chess, 2048, and Manga.
- **News:** in-app RSS reader with Kagi News default feeds, library-style category tabs, a 3-card paginated feed, a text-only `Events` timeline for Today in History, a reader with takeaways and bookmarks, custom feed settings, image dithering for E-Ink, offline cache, and TLS 1.2 support for Android 4.4.2. See [`docs/NEWS_MODULE.md`](docs/NEWS_MODULE.md).
- **Calculator:** in-launcher E-Ink calculator with exact `BigDecimal` math, percent and sign keys, memory, and a saved history page. See [`docs/CALC_MODULE.md`](docs/CALC_MODULE.md).
- **Chess:** offline E-Ink chess with two-player mode, three CPU levels (Easy, Medium, Hard), color choice, and saved match history.
- **2048:** offline E-Ink 2048 puzzle with swipe input, Undo, New Game, score and best score, saved state, and win and game-over dialogs. See [`docs/GAME2048_MODULE.md`](docs/GAME2048_MODULE.md).
- **Manga:** offline comic shelf that scans `/storage/sdcard1/manga`. It shows a paginated series grid with All, Reading, Unread, and Finished filters, volume lists, reading progress, and a page reader. It supports CBZ, CBR, ZIP, EPUB, PDF, and image folders.
- **Reader:** native CREngine EPUB reader with a full-screen page view, custom top bar and menu, page taps, TOC, font settings, light, rotate, and fast opening with background preload. See [`docs/READER_UI_MASTER.md`](docs/READER_UI_MASTER.md).
- **Dictionary and translation:** select a word or passage in the reader to use StarDict dictionaries (stored in `/storage/sdcard1/Dictionaries`, with a download/settings screen) and a translation panel. The reader also supports user fonts and bundled font families.
- **Recent apps:** a Recent apps button in the Advanced settings header opens the Android recent apps panel.
- **Menu:** in-launcher page with Wi-Fi and flight mode, battery and memory info, File manager, Settings, My accounts, and Information & help. Stock shop, Skoobe, and browser rows are hidden.
- **Files:** file manager for `/sdcard` and `/storage/sdcard1`. Supports list and grid views, opening files, copy, move, delete, and sort. Deleting files shows a progress dialog.
- **Hide items:** hide books, authors, or collections from library context menus and from the home screen.
- **Sleep screen:** supports the stock sleep-screen choices, including Last book read, Own image, and the high-resolution cover path.
- **Crash recovery:** `CrashGuard` catches main-thread errors, restarts `HomeActivity` in the same process, and shows a "Launcher recovered" dialog. The launcher stays open instead of falling back to the stock launcher.

## Download and install

Get the signed APK from the [latest release](https://github.com/xiiixviiixi/Tolino-Launchpad/releases/latest) (`TolinoLaunchpad.apk`). The signed build in this repository is `TolinoLaunchpad_aligned.apk`.

```bash
adb install TolinoLaunchpad.apk
```

For later updates, install over the old version:

```bash
adb install -r TolinoLaunchpad.apk
```

Updates keep app data. The launcher also mirrors its private data (setup state, login, library database, notes, and module settings) to `/sdcard/.tolino_launcher/backup`. If the app is reinstalled or its private data is wiped, the launcher restores that backup before start, so the setup steps and book import do not run again. The backup on `/sdcard` contains the login data; delete `/sdcard/.tolino_launcher` to remove it.

A first install with no backup shows the setup steps (language and WLAN skip). Log in to Thalia to use cloud books.

The launcher also removes old orphan cover caches from `/sdcard/.tolino` (`cover_images_original`, `cover_images`, and `epub`) after start, keeping only files that match books in the library.

After the first start, press Home and pick **Tolino Launchpad** as the home app.

The release APK is signed with the project key. A build signed with a different key needs an uninstall before install.

## Repository layout

| Path | Contents |
| :--- | :--- |
| `tolino_src/` | Build source: decompiled resources and Smali, plus custom code in `smali_classes2/` and `smali_classes3/`. This is the only build input. |
| `_stock_src/` | Pristine decompile of the stock Tolino app, kept for diffing. |
| `_res_v2_backup/` | API 21+ resources moved out of `tolino_src/res` so aapt2 accepts the API 19 build. |
| `docs/assets/` | Project logo and UI screenshots. |
| `docs/archive/` | Historical engineering notes from earlier development sessions. |
| `home_src/` | Java source for launcher helpers, updater, recent apps, keeper, and files UI. |
| `news_src/` | Java source for the News RSS module and the shared Apps card view. |
| `calc_src/` | Java source for the Calculator module. |
| `chess_src/` | Java source for the Chess module. |
| `game2048_src/` | Java source for the 2048 module. |
| `manga_src/` | Java source for the Manga module. |
| `reader_src/` | Java source for the native EPUB reader, dictionaries, translation, and user fonts. |
| `TolinoStock.apk` | Stock source APK. |
| `TolinoLaunchpad_aligned.apk` | Signed build, same file as the release APK. |
| `_deploy.sh` | Build, sign, and install or update on a connected device (keeps app data). |
| `_sign.ps1` | Zipalign and sign `TolinoLaunchpad_aligned.apk`. |
| `_setup.sh` | Start the launcher and finish the first-run flow (language, WLAN skip). |
| `_fix_build.ps1`, `_fix_manifest.ps1` | Build helpers: move API 21+ resources, prune `public.xml`, strip newer manifest attributes. |
| `tools/` | Local toolchain (JDK 17, apktool, Android build-tools). Not in the repo. |
| `tolino_custom.jks` | Signing key. Not in the repo. |

## Documentation

- [`tolino-agent-guide.md`](tolino-agent-guide.md) — engineering guide with features, implementation notes, layout math, Smali patterns, and verification steps.
- [`AGENTS.md`](AGENTS.md) — workspace rules, build steps, device checks, and product notes for developers and agents.
- [`docs/NEWS_MODULE.md`](docs/NEWS_MODULE.md) — News RSS module: files, integration, and verification.
- [`docs/CALC_MODULE.md`](docs/CALC_MODULE.md) — Calculator module files, integration, and behavior.
- [`docs/GAME2048_MODULE.md`](docs/GAME2048_MODULE.md) — 2048 module files, integration, and behavior.
- [`docs/READER_UI_MASTER.md`](docs/READER_UI_MASTER.md) — reader UI, gestures, menu panels, selection, dictionaries, translation, and fast open.
- [`docs/archive/HANDOFF-REPORT.md`](docs/archive/HANDOFF-REPORT.md) — historical handoff notes.
- [`docs/archive/REPORT_APPS_PAGE.md`](docs/archive/REPORT_APPS_PAGE.md) — historical Apps-page debugging notes.

## Build from source

No Gradle or Java project is used. Build inputs live in `tolino_src/`; Java module sources compile to Smali in `tolino_src/smali_classes2/`.

Requirements:

- Windows with Git Bash, PowerShell, and ADB
- JDK 17, apktool 3.0.3, and Android build-tools 34 (`zipalign`, `apksigner`)

Place the tools in `tools/`:

```text
tools/jdk17/jdk-17.0.21.1+2/bin/java.exe
tools/apktool.jar
tools/build-tools/android-14/zipalign.exe
tools/build-tools/android-14/apksigner.bat
```

The scripts use the workspace path `X:/Documents/The Standard Software Company/Tolino/Launcher`. Change it at the top of the scripts if your copy is in another folder.

Build, sign, and install:

```bash
bash _deploy.sh
```

The script removes `tolino_src/build`, builds `TolinoLaunchpad_unsigned.apk`, checks that the build finished, signs `TolinoLaunchpad_aligned.apk` with `_sign.ps1`, then installs the APK in place with `adb install -r`. It prints `DEPLOY_OK (update installed in place, app data kept)` on success. If in-place install is not possible, it does a clean install and the app restores its data from `/sdcard/.tolino_launcher/backup` on the next start. Run `bash _setup.sh` only for a first install with no backup.

The signing key is not in the repo. Put your own keystore in place and update `_sign.ps1`. Android 4.4.2 needs a v1 JAR signature; `_sign.ps1` passes `--min-sdk-version 19` so apksigner adds it.

## Notes

- There are no tests, lint, or CI. A build is valid only if apktool prints `Built apk into:` and the device checks pass.
- New classes go in `tolino_src/smali_classes2/`. `classes.dex` is at the 65,536 method-reference limit.
- Java module sources are in `home_src/`, `news_src/`, `calc_src/`, `chess_src/`, `game2048_src/`, `manga_src/`, and `reader_src/`. Each folder has a `build.sh` that compiles its Java to Smali in `tolino_src/smali_classes2/`. Run it after changing that module, before `bash _deploy.sh`.
- The app label is `Tolino Launchpad` in both the default and German resources. The APK name is `TolinoLaunchpad_aligned.apk`.
- Stock view IDs that stock activities bind with `findViewById` must stay in the layouts, hidden with `visibility="gone"` and `0.0dp`.

## Disclaimer

This is an unofficial hobby mod. It is not affiliated with or endorsed by Tolino, Thalia, or Deutsche Telekom. Use it at your own risk.
