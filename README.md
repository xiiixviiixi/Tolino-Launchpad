<p align="center">
  <img src="docs/assets/logo-color.png" alt="Tolino Launchpad logo" width="160">
</p>

<h1 align="center">Tolino Launchpad</h1>

<p align="center">A custom home launcher for the Tolino Page 2 e-reader.</p>

Tolino Launchpad is a modified build of the stock Tolino app (`de.telekom.epub`). It is rebuilt with apktool and Smali patches, and it installs side by side with the stock app. It keeps the stock library and book formats while replacing the home screen, using a native EPUB reader, and adding integrated tools, online manga, book downloads, and reading trackers.

| Property | Value |
| :--- | :--- |
| Package | `com.tsswco.tolinolauncher` |
| Version | 18.0.0 (versionCode 38) |
| Platform | Android 4.4.2 (API 19), 32-bit `armeabi-v7a` |
| Display | 758 × 1024, 212 dpi |

## Screenshots

<table>
  <tr>
    <td align="center"><a href="docs/assets/screenshots/home.png"><img src="docs/assets/screenshots/home.png" width="220" alt="Home screen"></a><br><sub><b>Home</b> — resume card and bookshelf</sub></td>
    <td align="center"><a href="docs/assets/screenshots/library.png"><img src="docs/assets/screenshots/library.png" width="220" alt="Library screen"></a><br><sub><b>Library</b> — covers with reading progress</sub></td>
    <td align="center"><a href="docs/assets/screenshots/reader.png"><img src="docs/assets/screenshots/reader.png" width="220" alt="Reader screen"></a><br><sub><b>Reader</b> — native EPUB reader</sub></td>
  </tr>
  <tr>
    <td align="center"><a href="docs/assets/screenshots/apps.png"><img src="docs/assets/screenshots/apps.png" width="220" alt="Apps screen"></a><br><sub><b>Apps</b> — built-in tools and installed apps</sub></td>
    <td align="center"><a href="docs/assets/screenshots/manga.png"><img src="docs/assets/screenshots/manga.png" width="220" alt="Manga shelf screen"></a><br><sub><b>Manga</b> — shelf, filters, and resume card</sub></td>
    <td align="center"><a href="docs/assets/screenshots/discover.png"><img src="docs/assets/screenshots/discover.png" width="220" alt="Manga Discover screen"></a><br><sub><b>Discover</b> — online manga via RakuYomi helper</sub></td>
  </tr>
  <tr>
    <td align="center"><a href="docs/assets/screenshots/zlibrary.png"><img src="docs/assets/screenshots/zlibrary.png" width="220" alt="Z-Library screen"></a><br><sub><b>Z-Library</b> — search and download books</sub></td>
    <td align="center"><a href="docs/assets/screenshots/hardcover.png"><img src="docs/assets/screenshots/hardcover.png" width="220" alt="Hardcover sync settings"></a><br><sub><b>Hardcover</b> — reading progress sync settings</sub></td>
    <td align="center"><a href="docs/assets/screenshots/manga_settings.png"><img src="docs/assets/screenshots/manga_settings.png" width="220" alt="Manga settings screen"></a><br><sub><b>Manga settings</b> — AniList, downloads, sleep cover, helper</sub></td>
  </tr>
  <tr>
    <td align="center"><a href="docs/assets/screenshots/menu.png"><img src="docs/assets/screenshots/menu.png" width="220" alt="Menu screen"></a><br><sub><b>Menu</b> — device and system controls</sub></td>
    <td align="center"><a href="docs/assets/screenshots/files.png"><img src="docs/assets/screenshots/files.png" width="220" alt="Files screen"></a><br><sub><b>Files</b> — file manager</sub></td>
    <td></td>
  </tr>
</table>

## Current highlights

- **Online manga with RakuYomi:** the **Manga** app now has a **Discover** page with manga search, AniList recommendations, manga sources, chapter downloads, and direct reading. The online engine runs in the separate **RakuyomiBridgeHeadless.apk** helper app. The launcher downloads and installs the helper from the latest release.
- **AniList tracking:** connect an AniList account in **Manga → Settings** with a QR code or token. Manga metadata, covers, and reading progress stay in sync over Wi-Fi.
- **Z-Library downloads:** the new **Z-Library** app tile signs in with your own Z-Library account, searches books, and downloads them directly to `/storage/sdcard1/Books`.
- **Hardcover tracking:** **My accounts → Hardcover** connects with a Hardcover API token and syncs reading status and progress. Options cover auto sync, unread books as Want to Read, privacy, and manual sync.
- **Manga upgrades:** resume card, filters, series and volume menus, swipe and continuous scroll, next-chapter download, AniList covers, auto-delete of read files, and a manga sleep screen cover.
- **Reader fonts:** bundled **Bariol** fonts and improved user-font loading with background preload.
- **Apps page:** grouped sections with dividers, new **Z-Library** tile, and **Files** as an app tile.
- **Modern TLS on Android 4.4.2:** Conscrypt adds TLS 1.2 and GCM support for GitHub, AniList, Z-Library, Hardcover, and the helper download.
- **Library pages** keep the launcher header and bottom navigation bar. Collection selection uses a compact **Select all / Cancel / Done** bar.
- **My accounts** shows a scannable QR code for the tolino web library; the QR code scales to fit the page.
- **Built-in updates:** the launcher checks the latest GitHub release once a day and from **Menu → Information & help → Check for updates**. It downloads `TolinoLaunchpad.apk`, verifies the package and signing key, flushes the SD data backup, and opens the system installer. In-place updates keep app data.

## Features

- **Home screen:** 3-page bento grid of up to 12 book covers with a fixed 2:3 aspect ratio, page dots, reading-progress badges, hidden items, and a resume card.
- **Bottom navigation:** five tabs: Home, Library, Apps, Notes, and Menu.
- **Library:** stock My Books, Authors, Collections, Archive, and Search pages with the launcher header and bottom bar. A Local/Cloud toggle filters books, authors, and collections and updates the counts. Book covers show a reading-progress percentage badge.
- **My accounts:** account and library rows with the login/logout button, a tolino web-library QR code, and the **Hardcover** row.
- **Hardcover:** API-token login from **My accounts**. If enabled, background sync runs when the launcher opens on Wi-Fi. Sync options: auto sync, unread books as Want to Read, privacy (Public, Followers, Private), **Sync now**, and last-sync status.
- **Notes:** in-launcher text notes, checklists, and drawings, stored on the device in `notes.dat`.
- **Apps:** grouped tiles for installed apps and built-in tools: Apps (Browser, Calculator, Files, Settings), Reading (KOReader, Manga, News, Z-Library), and Games (2048, Chess). Swipe or tap the page pill to change pages.
- **Manga shelf and reader:** scans `/storage/sdcard1/manga` and downloaded helper files. Supports CBZ, CBR, ZIP, EPUB, PDF, and image folders. Shows a resume card, reading filters, volume lists, reading progress, AniList metadata and covers, swipe or tap page turns, continuous scroll, and a next-chapter download button.
- **Online manga (RakuYomi):** open **Manga → Discover**. Search or browse recommendations, open a series, add it to the library, choose a source, and download chapters. Downloads go to `/storage/sdcard1/koreader/rakuyomi/downloads` and appear with the local manga library. The helper starts while Discover is open or a chapter is downloading, and stops when done. Manga settings manage sources, the helper update, auto-delete, cover download, and AniList login.
- **AniList:** connect with the QR code flow or a token (or import a token with `anilist_config.json` over USB). Manga metadata, covers, and completed-chapter progress queue offline and sync when Wi-Fi is on.
- **Z-Library:** sign in with your own Z-Library account, search by title or author, and download books directly to `/storage/sdcard1/Books`. Search results show title, author, file format, size, and a **DOWNLOAD** action. The profile button opens account sign-out. It supports the Z-Library eapi and resolves working library domains.
- **News:** in-app RSS reader with Kagi News default feeds, library-style category tabs, a 3-card paginated feed, a text-only `Events` timeline for Today in History, a reader with takeaways and bookmarks, custom feed settings, image dithering for E-Ink, offline cache, and TLS 1.2 support. See [`docs/NEWS_MODULE.md`](docs/NEWS_MODULE.md).
- **Calculator:** in-launcher E-Ink calculator with exact `BigDecimal` math, percent and sign keys, memory, and a saved history page. See [`docs/CALC_MODULE.md`](docs/CALC_MODULE.md).
- **Chess:** offline E-Ink chess with two-player mode, three CPU levels (Easy, Medium, Hard), color choice, and saved match history.
- **2048:** offline E-Ink 2048 puzzle with swipe input, Undo, New Game, score and best score, saved state, and win and game-over dialogs. See [`docs/GAME2048_MODULE.md`](docs/GAME2048_MODULE.md).
- **Reader:** native CREngine EPUB reader with a full-screen page view, custom top bar and menu, page taps and swipes, TOC, font settings, light, rotate, and fast opening with background preload. Bundled Bariol fonts and user fonts are supported. See [`docs/READER_UI_MASTER.md`](docs/READER_UI_MASTER.md).
- **Dictionary and translation:** select a word or passage in the reader to use StarDict dictionaries (stored in `/storage/sdcard1/Dictionaries`, with a download/settings screen) and a translation panel.
- **Recent apps:** a Recent apps button in the Advanced settings header opens the Android recent apps panel.
- **Menu:** in-launcher page with Wi-Fi and flight mode, battery and memory info, Settings, My accounts, and Information & help. Stock shop, Skoobe, and browser rows are hidden.
- **Files:** file manager for `/sdcard` and `/storage/sdcard1`, opened from the **Files** tile in Apps. Supports list and grid views, opening files, copy, move, delete, and sort. Deleting files shows a progress dialog.
- **Hide items:** hide books, authors, or collections from library context menus and from the home screen.
- **Sleep screen:** supports the stock sleep-screen choices, including Last book read, Own image, the high-resolution cover path, and an optional last-read manga cover.
- **Crash recovery:** `CrashGuard` catches main-thread errors, restarts `HomeActivity` in the same process, and shows a "Launcher recovered" dialog. The launcher stays open instead of falling back to the stock launcher.

## Download and install

Get the signed APK from the [latest release](https://github.com/xiiixviiixi/Tolino-Launchpad/releases/latest). Each release includes two APKs:

- **`TolinoLaunchpad.apk`** — the launcher. The signed build in this repository is `TolinoLaunchpad_aligned.apk`.
- **`RakuyomiBridgeHeadless.apk`** — the separate RakuYomi online manga helper app (`git.shin.rakuyomi_bridge.headless`, version 3.0.1). It is an optional helper for the Discover page.

Install the launcher:

```bash
adb install TolinoLaunchpad.apk
```

For later updates, install over the old version:

```bash
adb install -r TolinoLaunchpad.apk
```

You can install the downloaded manga helper by hand:

```bash
adb install -r RakuyomiBridgeHeadless.apk
```

Or open **Apps → Manga → Discover** and tap **INSTALL HELPER**. The launcher downloads `RakuyomiBridgeHeadless.apk` from the latest GitHub release, checks the package name and signing key, and opens the Android installer. Turn on **Unknown sources** when Android asks. The helper needs about 40 MB of storage and uses about 30 MB of RAM while Discover is open. Check for helper updates in **Manga → Settings → Online helper → CHECK FOR UPDATE**.

Updates keep app data. The launcher also mirrors its private data (setup state, login, library database, notes, and module settings) to `/sdcard/.tolino_launcher/backup`. If the app is reinstalled or its private data is wiped, the launcher restores that backup before start, so the setup steps and book import do not run again. The backup on `/sdcard` contains login data; delete `/sdcard/.tolino_launcher` to remove it. The AniList token is kept out of the readable SD backup.

A first install with no backup shows the setup steps (language and WLAN skip). Log in to Thalia to use cloud books.

The launcher also removes old orphan cover caches from `/sdcard/.tolino` (`cover_images_original`, `cover_images`, and `epub`) after start, keeping only files that match books in the library.

After the first start, press Home and pick **Tolino Launchpad** as the home app.

The launcher APK is signed with the project key. The helper accepts the project key or the official RakuYomi helper signing key. A build signed with a different key needs an uninstall before install.

## Repository layout

| Path | Contents |
| :--- | :--- |
| `tolino_src/` | Build source: decompiled resources and Smali, plus custom code in `smali_classes2/` and `smali_classes3/`. This is the only build input. |
| `_stock_src/` | Pristine decompile of the stock Tolino app, kept for diffing. |
| `_res_v2_backup/` | API 21+ resources moved out of `tolino_src/res` so aapt2 accepts the API 19 build. |
| `docs/assets/` | Project logo and current UI screenshots. |
| `docs/archive/` | Historical engineering notes from earlier development sessions. |
| `home_src/` | Java source for launcher helpers, updater, recent apps, keeper, and files UI. |
| `news_src/` | Java source for the News RSS module and the shared Apps card view. |
| `calc_src/` | Java source for the Calculator module. |
| `chess_src/` | Java source for the Chess module. |
| `game2048_src/` | Java source for the 2048 module. |
| `manga_src/` | Java source for the Manga shelf, reader, settings, RakuYomi client, and AniList integration. |
| `zlib_src/` | Java source for the Z-Library search and download module. |
| `hardcover_src/` | Java source for Hardcover login and reading-progress sync. |
| `reader_src/` | Java source for the native EPUB reader, dictionaries, translation, and user fonts. |
| `anilist_config.json` | Public AniList client ID template for USB token import. |
| `TolinoStock.apk` | Stock source APK. |
| `TolinoLaunchpad_aligned.apk` | Signed build, same file as `TolinoLaunchpad.apk` in releases. |
| `_deploy.sh` | Build, sign, and install or update on a connected device (keeps app data). |
| `_sign.ps1` | Zipalign and sign `TolinoLaunchpad_aligned.apk`. |
| `_setup.sh` | Start the launcher and finish the first-run flow (language, WLAN skip). |
| `_fix_build.ps1`, `_fix_manifest.ps1` | Build helpers: move API 21+ resources, prune `public.xml`, strip newer manifest attributes. |
| `tools/` | Local toolchain (JDK 17, apktool, Android build-tools). Not in the repo. |
| `tolino_custom.jks` | Signing key. Not in the repo. |

The `RakuyomiBridgeHeadless.apk` helper is a separate app from the RakuYomi project; it is attached to releases and is not built by `_deploy.sh`.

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

Put the repository in a folder such as `path/to/Tolino-Launcher`. The scripts locate their own folder, so no path edit is needed.

Build, sign, and install:

```bash
bash _deploy.sh
```

The script removes `tolino_src/build`, builds `TolinoLaunchpad_unsigned.apk`, checks that the build finished, signs `TolinoLaunchpad_aligned.apk` with `_sign.ps1`, then installs the APK in place with `adb install -r`. It prints `DEPLOY_OK (update installed in place, app data kept)` on success. If in-place install is not possible, it does a clean install and the app restores its data from `/sdcard/.tolino_launcher/backup` on the next start. Run `bash _setup.sh` only for a first install with no backup.

The signing key is not in the repo. Put your own keystore in place and update `_sign.ps1`. Android 4.4.2 needs a v1 JAR signature; `_sign.ps1` passes `--min-sdk-version 19` so apksigner adds it. To update the order for a new release, use the same project key as the installed app.

Java module changes need their module build script before `_deploy.sh`:

```bash
bash home_src/build.sh
bash news_src/build.sh
bash calc_src/build.sh
bash chess_src/build.sh
bash game2048_src/build.sh
bash manga_src/build.sh
bash zlib_src/build.sh
bash hardcover_src/build.sh
bash reader_src/build.sh
```

## Notes

- There are no tests, lint, or CI. A build is valid only if apktool prints `Built apk into:` and the device checks pass.
- New classes go in `tolino_src/smali_classes2/`. `classes.dex` is at the 65,536 method-reference limit.
- Java module sources are in `home_src/`, `news_src/`, `calc_src/`, `chess_src/`, `game2048_src/`, `manga_src/`, `zlib_src/`, `hardcover_src/`, and `reader_src/`. Each folder has a `build.sh` that compiles its Java to Smali in `tolino_src/smali_classes2/`. Run it after changing that module, before `bash _deploy.sh`.
- The app label is `Tolino Launchpad` in both the default and German resources. The APK name is `TolinoLaunchpad_aligned.apk`.
- Stock view IDs that stock activities bind with `findViewById` must stay in the layouts, hidden with `visibility="gone"` and `0.0dp`.
- Online manga sources, Z-Library domains, AniList, and Hardcover are third-party services. They can change or stop working without notice.

## Credits and third-party projects

- **RakuYomi** by **yuuki-kagura** — the manga engine behind the online manga helper: <https://github.com/yuuki-kagura/rakuyomi>. Many thanks to the author and contributors for this project. `RakuyomiBridgeHeadless.apk` is the separate headless helper app for RakuYomi.
- **Z-Library** — book search and download uses your own Z-Library account. Z-Library is a third-party service and is not owned or operated by this project.
- **AniList** — manga metadata, cover images, and progress tracking. AniList is a third-party service and is not owned or operated by this project.
- **Hardcover** — reading status and progress tracking. Hardcover is a third-party service and is not owned or operated by this project.

## Disclaimer

This is an unofficial hobby mod. It is not affiliated with or endorsed by Tolino, Thalia, or Deutsche Telekom.

Tolino Launchpad does not own or develop these plugins, helper apps, or services. RakuYomi, RakuyomiBridgeHeadless, manga sources, Z-Library, AniList, and Hardcover come from their own developers and projects. They keep their own licenses, terms, accounts, and availability. This project does not host or distribute manga, books, or other content. You use your own accounts and you are responsible for following the law where you live. Use it at your own risk.
