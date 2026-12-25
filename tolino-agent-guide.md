# Tolino Launchpad — Engineering Guide

Tolino Launchpad is a modified build of the stock Tolino app (`de.telekom.epub`) for the Tolino Page 2. It is rebuilt with apktool and Smali/XML edits, and it installs side by side with the stock app as `com.tsswco.tolinolauncher`.

| Item | Value |
| :--- | :--- |
| Target device | Tolino Page 2 — Android 4.4.2 / API 19, `armeabi-v7a`, 758 × 1024, 212 dpi |
| Source APK | `TolinoStock.apk` (stock `de.telekom.epub`) |
| Output APK | `TolinoLaunchpad_aligned.apk` (`com.tsswco.tolinolauncher`, version 18.0.0, versionCode 38) |
| Repository | <https://github.com/xiiixviiixi/Tolino-Launchpad> (`main`, release `v18.0.0`) |
| UI reference | `docs/assets/screenshots/` |

## 1. Tools and environment

| Tool | Location / version | Purpose |
| :--- | :--- | :--- |
| Portable OpenJDK 17 | `tools/jdk17/jdk-17.0.21.1+2/bin/java.exe` | Runs `apktool.jar` |
| apktool | `tools/apktool.jar` (3.0.3) | Rebuilds `tolino_src/` into `TolinoLaunchpad_unsigned.apk` |
| Android build-tools 34 | `tools/build-tools/android-14/` | `zipalign` (4-byte alignment) and `apksigner` |
| Keystore | `tolino_custom.jks` (alias `tolino`; not in the repo) | Signs `com.tsswco.tolinolauncher` |
| ADB | Android platform-tools in PATH | Install, launch, UI dumps, logcat |
| Shell | Windows PowerShell 5.1 and Git Bash | Runs build, sign, and deploy scripts |

`tools/` is local and gitignored.

## 2. Build, sign, and deploy

Run from the workspace root:

```bash
bash _deploy.sh
```

The script stops on the first failure:

1. Removes `tolino_src/build`.
2. Builds with apktool and checks the log for `Built apk into:`.
3. Tests the unsigned APK with `unzip -tq`.
4. Calls `_sign.ps1` to create `TolinoLaunchpad_aligned.apk`.
5. Checks for a `META-INF/*.RSA` entry and the `TOLINO_NAV` marker in `classes2.dex`.
6. Force-stops, installs in place with `adb install -r`, confirms `lastUpdateTime` changed, and prints `DEPLOY_OK (update installed in place, app data kept)`. If the in-place install fails, it falls back to a clean install and prints `DEPLOY_OK (clean install; launch the app to restore data from SD backup)`.

For a first install with no backup, run:

```bash
bash _setup.sh
```

`_setup.sh` starts the launcher and completes the language and WLAN-skip steps. Updates keep app data. `AppDataKeeper` mirrors `shared_prefs`, `databases`, `files`, and `app_*` to `/sdcard/.tolino_launcher/backup` and restores it before start when private data is missing, so a clean install does not rerun setup or the book import. It also removes orphan cover/epub caches in `/sdcard/.tolino`. Logs use tag `TOLINO_KEEPER`.

`_sign.ps1` performs:

```powershell
& "$bt\zipalign.exe" -f 4 TolinoLaunchpad_unsigned.apk TolinoLaunchpad_aligned.apk
& "$bt\apksigner.bat" sign --ks tolino_custom.jks --ks-key-alias tolino --min-sdk-version 19 TolinoLaunchpad_aligned.apk
& "$bt\apksigner.bat" verify --min-sdk-version 19 TolinoLaunchpad_aligned.apk
```

Important details:

- Signing is in place on `TolinoLaunchpad_aligned.apk`. `_deploy.sh` deletes any old aligned APK before signing.
- Android 4.4.2 requires a v1 (JAR) signature. `--min-sdk-version 19` makes apksigner add v1 together with v2/v3.
- `adb install -r` works with the project key and keeps app data. If it fails or does not install new code, `_deploy.sh` falls back to a clean install; launch the app once to restore the SD backup.
- The scripts locate their own folder (for example a checkout at `path/to/Tolino-Launcher`); no hardcoded path edit is needed.
- `_fix_build.ps1` moves API 21+ resource dirs to `_res_v2_backup/` and prunes stale `res/values/public.xml` entries. `_fix_manifest.ps1` strips newer manifest attributes.

## 3. Implemented features

### A. Side-by-side clone and Android 4.4.2 hardening

- **Package rename:** `tolino_src/AndroidManifest.xml` uses `com.tsswco.tolinolauncher`, with matching provider authorities and permissions. It keeps `CATEGORY_HOME` and `CATEGORY_DEFAULT` on `HomeActivity`.
- **System UID removed:** `android:sharedUserId="android.uid.system"` is removed. A third-party key cannot use it.
- **App label:** `application_name` is `Tolino Launchpad` in both `values/strings.xml` and `values-de/strings.xml`.
- **USB storage startup fix:** without the system UID, `disableUsbMassStorage()` throws `SecurityException`. `EpubApplicationInitializer$1$1` now caps the retry loop at 2 attempts so `HomeActivity` starts.
- **Crash logging:** `EPubApplication.uncaughtException` logs under `TOLINO_CRASH`.
- **Multi-DEX placement:** `smali/` (`classes.dex`) is at the 65,536 method-reference limit. New classes live in `smali_classes2/`; patched stock classes live in `smali_classes3/`.

### B. Home screen and bottom navigation

- **Bento grid:** 3 pages × 4 covers, up to 12 books. `DbHelper.selectDeliverablesForHomescreen` supplies the list; `HomeActivity` calls `CustomLauncherHelper` (`filterBooksForPage`, `setBentoPage`, `navigateBentoPage`, `fixMissingCover`).
- **Fixed 2:3 geometry:** verified on device:
  - Left hero (`home_activity_app_area_last_read_cover`): 405 × 608 px (0.6661)
  - Top-right (`home_activity_app_area_first_cover`): 268 × 401 px (0.6683)
  - Bottom-right pair (`home_activity_app_area_second_cover`, `home_activity_app_area_book4_cover`): 127 × 191 px each (0.6649)
  - Grid bounds: `[33,208][725,816]`.
- **Page dots:** `home_activity_bento_dots_row` shows `● ○ ○`; `DotClickListener` changes the page.
- **Header:** the family-sharing button stays hidden. `HeadIcons` updates Wi-Fi and battery icons; `LightButton` toggles the front light.
- **Bottom navigation:** five tabs in order: Home (`nav_bookshelf`), Library (`nav_library`), Apps (`nav_apps`), Notes (`nav_notes`), Menu (`nav_menu`). `LauncherNav` shows or hides the bar; `NavItem` manages the active tab.

### C. Local / Cloud mode and library

- `CustomLauncherHelper.showCloudBooks` is the shared flag (`false` = Local, the default).
- `filterLibraryDeliverables` keeps `hasLocalContent()` in Local mode and `isInCloud()` in Cloud mode.
- `filterAuthors` and `filterCollections` filter the lists and recompute item counts from the filtered books; the unknown-author row stays.
- Toggle views: `content_main_menu_button_local_cloud` (`application_main_menu.xml`) and `home_activity_main_menu_button_local_cloud` (`home_activity_main_menu.xml`), with `ic_cloud_mode.png` / `ic_local_mode.png`.
- `setupLibraryLocalCloudToggle` runs in `onResume` of `ContentActivity`, `AuthorsActivity`, `CollectionsOverviewActivity`, `AuthorContentActivity`, and `CollectionContentActivity`. `setupHomeLocalCloudToggle` runs from `setupAppBar`.
- `CustomLauncherHelper$LocalCloudClickListener` flips the flag, logs `TOLINO_MODE:click`, and calls `refreshForModeChange`. The cloud toast branch uses `if-nez`.
- **Visibility gate (`HeadIcons.syncMode`)**:
  - Hidden until setup is complete (`ApplicationEnviromentProperties.isConfigLoaded()`) and the user is logged in (`TokenManager.hasRefreshToken()`). Missing either condition forces Local mode and hides the button.
  - Hidden on pages other than Home and the library pages.
  - Hidden while Wi-Fi is off; Local mode is forced.
  - Visible only on Home and library pages while Wi-Fi is on and login is complete.
- Verified on device: hidden on a fresh non-logged-in Home with Wi-Fi on; Local/Cloud filters and toggle round-trips work in the same process with no crash logs.

### D. Library, Menu, Notes, Apps, and Files

- **Library:** the Library tab opens stock `ContentActivity` (the custom in-launcher LibraryPage was removed).
- **Menu (`MenuPage`):** runs inside `home_activity_content_area` with the launcher header and bottom nav visible. It hides the stock menu header row and consumes stray taps.
  - Wi-Fi and flight mode rows; `MenuPage$Wifi` / `MenuPage$Switch` drive `WifiManager` and log `TOLINO_WIFI`.
  - Battery and memory section from the stock device-info layout.
  - Rows: File manager (`menu_activity_files_button`), Settings, My accounts, and Information & help. Stock Thalia shop, Skoobe, and browser rows are hidden (`visibility="gone"` + `0.0dp`).
  - The "Setup now" / "Log in now" action moved to My accounts via `initAccountLoginButton` and `LoginSetupClickListener`.
- **Notes (`NotesPage`):** text notes, checklists, and a drawing view (`NoteDrawView`), stored in `notes.dat`. Inline editor saves text and checklist data; checklists convert to and from text.
- **Apps (`AppsPage`):** grid of installed apps, excluding system apps, plus the built-in `BrowserActivity`. Launches apps through `AppsPage$Launcher`. The page is built by `AppsCardView` (Java in `news_src/src/de/telekom/epub/ui/activities/`, called from `AppsPage.build`): header `Apps` (no subtitle), a `PAGE X / Y` pill, and a 2-column grid of 8 apps per page. Cards use `app_card_bg` (rounded 16dp, 1.5dp black border, offset black shadow, light gray fill), icon tiles use `app_icon_tile_bg`, names are 19sp bold and subtitles 14sp; swipe left/right or tap the pill to change page. Custom 128px icons in `res/drawable-nodpi/`: `ic_app_browser` (Browser), `ic_news_launchpad` (News), `ic_app_settings` (`com.android.settings`) and `ic_app_koreader` (any package whose name contains `koreader`).
- **Files (`FilesPage`):** file manager for `/sdcard` and `/storage/sdcard1`; list and grid views; open, copy, move, delete, sort, and dismiss.
- **Hide items:** `HomeHiddenHelper` stores hidden books, authors, and collections in SharedPreferences, filters home deliverables, and toggles hiding from library context menus.

### E. Reading progress badge

- `tolino_src/smali_classes2/de/telekom/epub/ui/utils/ReadProgressBadge.smali` computes progress 0–100 from `BeanDeliverable.getProgress()` or from `getCurrentDisplayedPageNumber() / getPageCount()` when progress is zero.
- `GridCoverImageView.setDeliverable` (patched in `smali_classes3/`) stores the computed value in `lastReadProgress`.
- `GridCoverImageView.drawIndicator` calls `ReadProgressBadge.draw(canvas, rectBoundsCover, lastReadProgress)` instead of drawing the stock bookmark indicator. The badge is a small rounded label with `%` text at the top-right corner of the cover.
- Verified visually on device earlier.

### F. Sleep screen and high-resolution covers

- `SleepscreenUtil$1` calls `ExternalSleepScreen.sync(Context)` after the sleep-screen path is selected.
- `ExternalSleepScreen` checks the configured sleep-screen setting and copies the selected file to `/sdcard/suspend_others.jpg`, the path the stock policy reads instead of `/data/data/de.telekom.epub/files/`. This fixes "Last book read" and "Own image" modes. Verified on device for all modes.
- `LastReadBookSleepScreen` calls `SleepCoverHighRes.load(BeanDeliverable)` before falling back to the stock cover. The helper reads the original cover from `/sdcard/.tolino/cover_images_original/<id>`, decodes bounds first, picks a power-of-2 `inSampleSize`, uses `RGB_565`, and scales to a maximum of 768 × 1024. Verified output: 682 × 1024, with log `TOLINO_SLEEP: External sleep image updated`.

### G. Reader controls and crash recovery

- **Reader:** `ReaderChrome` draws the in-reader controls; `ReaderFastOpen` speeds up opening local books.
- **CrashGuard:**
  - Installed from `CustomLauncherHelper.setupAppBar` and `setupHomeLocalCloudToggle`; sets the default uncaught exception handler and cancels old alarm-based recovery intents.
  - Background errors: logged as `TOLINO_GUARD: background error contained` and swallowed.
  - Main-thread errors: log `TOLINO_CRASH`; save the recovery message in SharedPreferences `tolino_guard` key `pending_message`; start a new `HomeActivity` in the same process with flags `0x10208000` (`NEW_TASK | RESET_TASK_IF_NEEDED | CLEAR_TASK`); re-enter `Looper.loop()` through `CrashGuard.runMainLoop()`.
  - Repeated errors are caught in `runMainLoop()`, logged under `TOLINO_GUARD`, and restart the activity again.
  - `showRecoveryIfNeeded` shows the "Launcher recovered" dialog, with a Toast fallback.
- **Why same-process recovery:** killing the process and using `AlarmManager` caused Android to show `ResolverActivity` or the stock launcher while the app was dead. Do not revert to kill + alarm.
- **Verified:** deliberate main-thread `RuntimeException`s (trigger removed) showed the same PID surviving one and repeated crashes, `HomeActivity` returning in under a second, no stock launcher/resolver started, the recovery dialog visible, and no crash after tapping OK. The specific stock "Please wait" / "Note" dialogs were not directly reproduced.

### H. News RSS module

- Opens from the **News** cell in the Apps page (`AppsPage.drawerNews`), next to the built-in browser. Classes live in `tolino_src/smali_classes2/de/telekom/epub/ui/news/` and are built from `news_src/` Java by `bash news_src/build.sh` (`javac -encoding UTF-8`, `d8`, `baksmali`).
- `NewsFeedActivity`: fixed pages (no scrolling): page 1 has 1 hero card + 2 compact cards with time, headline and a short summary; later pages show 6 cards per page (2 rows x 3 cards, `news_grid_card.xml`) with image, time, headline and summary. Category tabs (`ALL` plus World, Business, Technology, Science, Sport, Gaming, Today in History and custom categories) match the library tabs (`tab_button`: 17sp, 14dp/6dp padding, 6dp corners, 0.75dp border); the scroller has no side padding, only 20dp before the first tab and after the last. Launcher-style header with 10dp left padding: back icon `ic_notes_back`, `TextClock`, then illumination (`light_button_in_home_activity` via `LightButton`), Wi-Fi, battery, refresh `ic_refresh` (11dp padding, slightly smaller than the other icons) and settings `menu_settings` icons. Bottom page bar matches the library paging bar (`chevron_left_icon` / `chevron_right_icon` hidden when disabled, centered `X of Y`, 5dp side padding); swipe left/right on the page content changes the page (`dispatchTouchEvent`). Images use `RoundedImageView` (8dp corners); the `Kagi News` source name is hidden on cards and in the reader.
- **Today in History** (`onthisday.xml`): the old pill label `History` is renamed to `TODAY IN HISTORY` (prefs alias `History` maps to it). `ALL` skips this feed. This category shows no images and uses a different page: a black-and-white timeline with `Events` left and `ON THIS DAY` right; each event has a dot and vertical line on the far left (`TimelineRail`), a bold year, a description with bold links (URLSpan removed, no underline) and italic HTML text, dashed dividers (`TimelineDivider`), larger text (year 23sp, event 17sp), and as many events per page as fit in the available height (rows are measured in `NewsFeedActivity` before splitting pages); same page bar.
- `NewsReaderActivity`: launcher-style header like the feed (back icon `ic_notes_back`, clock, light, Wi-Fi, battery, and text size icon `ic_reader_font` instead of refresh/settings; tap cycles body and key takeaways font size saved in prefs), 16:9 lead image, headline and date, `KEY TAKEAWAYS` box, serif body with 1.45 line spacing, and left/right edge taps that scroll one page.
- `FeedRepository`: 7 hard-coded Kagi News feeds (`https://news.kagi.com/{world,business,tech,science,sports,gaming,onthisday}.xml`), custom feeds and bookmarks in SharedPreferences `tolino_news`, feed XML cached in `cache/news` with offline fallback, background loading on one executor.
- `FeedSettingsDialog` (`dialog_manage_feeds.xml`): add, edit (update) and delete custom feeds, assign them to an existing category or a new category, and `RESET TO DEFAULT KAGI FEEDS`. Defaults are always present.
- `RssParser`: `XmlPullParser` RSS/Atom parsing, HTML stripping, first `<img>` / enclosure / `media:*` image extraction, `<li>` bullets or first sentences as takeaways, relative/absolute dates.
- `ImageLoader`: `inSampleSize` downsampling, grayscale with +18% contrast and 16-level Bayer dithering, 4 MB memory cache and PNG disk cache in `cache/news`.
- `Tls12SocketFactory`: enables TLS 1.2 and trusts the system roots plus a bundled ISRG Root X1 certificate (Let's Encrypt is not in the Android 4.4.2 trust store). `news.kagi.com` validates on the device; `kagiproxy.com` image hosts validate through the system GlobalSign root.
- `EinkRefresh`: calls stock `ScreenHelper.refreshPartial(view, true, GLR16_FULL)` through reflection every 4 page turns in the feed and the reader. Logs `TOLINO_NEWS` (`eink refresh mode=GLR16_FULL`).
- Cards without images show a solid black typographic placeholder (category label) instead of blank space.
- Verification on device: all 7 feeds loaded (75 items), World category images dithered, pagination and full refresh, reader font/star/page turn, add/edit/delete/reset custom feeds; no `TOLINO_CRASH`/`TOLINO_GUARD`/`AndroidRuntime` errors.

### I. Online manga, Z-Library, AniList, and Hardcover (18.0.0)

- **Online manga (RakuYomi):** `manga_src` adds `RakuClient` (HTTP/JSON to the helper on `127.0.0.1:8787`), `RakuBridge` (finds/downloads/validates/installs `RakuyomiBridgeHeadless.apk`, starts and stops the helper, repairs incompatible source/settings files), `RakuActivity` (Discover search and recommendations), `RakuDetailActivity` (series details and chapter downloads), and `MangaSettingsActivity` (sources, helper control, auto-delete, sleep cover, AniList). The helper package is `git.shin.rakuyomi_bridge.headless`. `RakuBridge.validateApk` accepts either the launcher key or the official RakuYomi helper certificate (`00bc5ecaaca3aa481b2431e60c1af6793bd18b3e1173534e949823f940738c9a`).
- **AniList:** `AniListAuth`, `AniListClient`, `AniListDiscover`, `AniListQr`, `AniListQrDialog`, `AniListStore`, and `AniListSync` handle QR/token login, metadata and cover fetch, and queued progress sync over Wi-Fi. `anilist_config.json` is a public client-ID template for USB token import; the token moves to private app storage and is left out of the SD backup.
- **Z-Library:** `zlib_src/` compiles to `de.telekom.epub.ui.zlib` (`ZlibActivity`, `ZlibClient`, `ZlibPrefs`, `ZlibSettingsDialog`, `ZlibUi`). Uses the user's own account, searches with pagination, and saves downloads to `/storage/sdcard1/Books`. Opened by the **Z-Library** tile in Apps.
- **Hardcover:** `hardcover_src/` compiles to `de.telekom.epub.ui.hardcover`. `HardcoverAccount.wire` adds the **My accounts** row and settings button; `HardcoverSync` reads the launcher library database and pushes reading status/progress. `HardcoverAccount.onHomeResume` runs throttled auto sync on Wi-Fi. Prefs file `tolino_hardcover`; logs use tag `TOLINO_HARDCOVER`.
- **Apps and TLS:** the Apps page uses section dividers and adds the Z-Library tile (Files is now an Apps tile; Menu shows Settings, My accounts, and Information & help). Conscrypt (`libconscrypt_jni.so`) enables TLS 1.2/GCM on Android 4.4.2 for the new online modules and the helper download.

### J. Legacy UI cleanup

Removed from the build and APK:

- Stock bottom-area layouts: `home_activity_bottom_area.xml`, `home_activity_bottom_area_activation.xml`, `home_activity_bottom_area_recos.xml`.
- Old layout variants: `layout-h700dp-desk/home_activity_top_area.xml`, `layout-h850dp-desk/home_activity_top_area.xml`, `layout-h850dp/home_activity_bottom_area_recos.xml`.
- Dormant launcher helpers in `CustomLauncherHelper`: `setupBottomNavFull`, `setupHeader`, `createNavButton`, `showPlaceholder`, `openMenu`, `navBuilt`, and `placeholderView`.
- Unused old click listeners: `NavClickListener`, `HeaderClickListener`, `DebugButtonClickListener`, and `OverflowSyncClickListener`.
- The old debug-button hook in `HomeActivity` and `LauncherNav.hide`.
- The old library overflow "Sync" stub, its handler code, layout button, ID, and string.
- The hidden empty-library pill view and unused `library_page_empty` string.

Stock views that stock code still binds are kept hidden. For example, `home_activity_app_area_empty_area_library_button` is required by `HomeActivity.findLibraryAreaViews`; deleting it causes a `NullPointerException` at startup. Keep required stock IDs in XML even when they are not visible.

## 4. Engineering patterns

1. **Dynamic resource lookup:** new Smali code resolves added IDs, drawables, and strings with `Resources.getIdentifier(name, type, packageName)`. Numeric `0x7f...` IDs change on rebuild.
2. **Safe view removal:** hide stock views with `visibility="gone"`, `0.0dp`, and guarded Smali visibility calls. Never delete an ID that stock code binds.
3. **Bento math:** small book 96 × 144 dp; right column 202 dp wide (2 × 96 + 10); top-right 202 × 303; bottom-right pair 96 × 144; right column height 303 + 12 + 144 = 459; left hero 306 × 459; grid 522 × 459.
4. **Same-process recovery:** catch at the default uncaught exception handler, restart the activity with `0x10208000`, then call `Looper.loop()` again inside a catch loop. Save dialog text before restarting.
5. **Smali branch sense:** `if-eqz` branches on zero/null; `if-nez` branches on non-zero/non-null. Check every guard and every `if-ne`/`if-eq` dispatch.
6. **API 19 limits:** no `adb shell cmd`; no `head`, `su`, or `adb exec-out` on the device; use `pm`, `am`, `dumpsys`, and POSIX commands in Git Bash.

## 5. Verification checklist

- Build output must contain `Built apk into:`; `_deploy.sh` must print `DEPLOY_OK (update installed in place, app data kept)` (or the clean-install fallback message).
- After an update, start the app and check that `HomeActivity` opens directly (no setup screen) and `TOLINO_KEEPER` logs the backup/cleanup. Run `bash _setup.sh` only for a first install with no backup.
- Wake the screen before UI actions: `adb shell "dumpsys power | grep mScreenOn"`.
- UI bounds: `adb shell uiautomator dump /sdcard/ui.xml; MSYS2_ARG_CONV_EXCL='*' adb pull /sdcard/ui.xml ui.xml`.
- Logs: `adb logcat -d -s TOLINO_CRASH:E TOLINO_GUARD:E AndroidRuntime:E` — expect no new app crash; `adb logcat -d -s TOLINO_KEEPER:V` shows restore, backup, and cache cleanup.
- Check removed UI is gone from the APK: `unzip -l TolinoLaunchpad_aligned.apk | grep -E 'home_activity_bottom_area|layout-h700dp-desk/home_activity_top_area|layout-h850dp-desk/home_activity_top_area'` returns nothing.
- Clean up local and device dumps, screenshots, and logs when done.

Trust the build scripts and current code over prose. Files in `docs/archive/` are historical and may contain stale commands or removed features.
