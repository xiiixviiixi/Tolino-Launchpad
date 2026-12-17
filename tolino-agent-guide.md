# Tolino Custom Launcher (`com.tsswco.tolinolauncher`) — Engineering Report & Agent Guide

**Target Device:** Tolino Page 2 (Android 4.4.2 KitKat / API 19, `armeabi-v7a`, `758×1024`, `212dpi` / `~1.33` density)  
**Source APK:** `TolinoStock.apk` (stock `de.telekom.epub`)  
**Output APK:** `TolinoLaunchpad_aligned.apk` (`com.tsswco.tolinolauncher`, label `"Tolino Custom"`)  
**Workspace:** `x:\Documents\The Standard Software Company\Tolino\Launcher\`

---

## 1. Tools & Environment Used

| Tool | Location / Version | Purpose |
| :--- | :--- | :--- |
| **Portable OpenJDK 17** | `tools\jdk\jdk-17.0.21.1+2\bin\java.exe` (`keytool.exe`) | Runs `apktool.jar`, `apksigner.jar`, and keystore generation |
| **Apktool** | `tools\apktool.jar` (v3.0.3) | Decompiles `TolinoStock.apk` to `tolino_src\` and rebuilds `TolinoLaunchpad_unsigned.apk` via `aapt2` |
| **Android Build-Tools 34** | `tools\build-tools\android-14\zipalign.exe` | 4-byte aligns APK entries (`-f 4`) before signing |
| **apksigner** | `tools\build-tools\android-14\lib\apksigner.jar` | Signs APK with **v1 JAR signing only** (`--v1-signing-enabled true --v2-signing-enabled false --min-sdk-version 19`) |
| **Keystore** | `tolino_custom.jks` (alias `tolino`, pass `tolino1234`) | Release/custom signing key for `com.tsswco.tolinolauncher` |
| **ADB** | `adb.exe` (Google Platform Tools in PATH) | Installs APK (`adb install -r`), launches activities, runs `uiautomator`, inspects `dumpsys` and `logcat` |
| **UI Automator** | `adb shell uiautomator dump` | Verifies exact pixel bounds, text values, and visibility states on the E-Ink display |
| **PowerShell + .NET `System.Drawing`** | Windows PowerShell 5.1 | Generates crisp 96×96 monochrome PNG icons (`ic_app_drawer.png`, `ic_app_drawer_close.png`, `ic_library.png`) |

---

## 2. Build, Sign & Install Pipeline

Always run this exact sequence from the workspace root (`x:\Documents\The Standard Software Company\Tolino\Launcher\`):

```powershell
# 1. Clean stale build output if any previous build failed or was interrupted
if (Test-Path "tolino_src\build") { Remove-Item -Recurse -Force "tolino_src\build" }

# 2. Rebuild APK with apktool
& ".\tools\jdk\jdk-17.0.21.1+2\bin\java.exe" -jar ".\tools\apktool.jar" b tolino_src -o TolinoLaunchpad_unsigned.apk

# 3. Zipalign (4-byte alignment)
& ".\tools\build-tools\android-14\zipalign.exe" -f 4 TolinoLaunchpad_unsigned.apk TolinoLaunchpad_aligned.apk

# 4. Sign with v1 JAR signing (required for Android 4.4.2 KitKat)
& ".\tools\jdk\jdk-17.0.21.1+2\bin\java.exe" -jar ".\tools\build-tools\android-14\lib\apksigner.jar" sign `
  --ks tolino_custom.jks --ks-key-alias tolino `
  --ks-pass pass:tolino1234 --key-pass pass:tolino1234 `
  --v1-signing-enabled true --v2-signing-enabled false --min-sdk-version 19 `
  --out TolinoLaunchpad_aligned.apk TolinoLaunchpad_aligned.apk

# 5. Install on connected Tolino Page 2
adb install -r TolinoLaunchpad_aligned.apk
```

---

## 3. Report of Everything Implemented & Verified

### A. Side-by-Side Cloning & Android 4.4.2 Hardening
1. **Manifest & Package Rename (`tolino_src/AndroidManifest.xml`)**:
   - Renamed package from `de.telekom.epub` to `com.tsswco.tolinolauncher` (with matching provider authorities/permissions so it installs alongside stock `de.telekom.epub`).
   - Removed `android:sharedUserId="android.uid.system"` (required because third-party keys cannot use `android.uid.system`).
   - Preserved `CATEGORY_HOME` and `CATEGORY_DEFAULT` on `de.telekom.epub.ui.activities.HomeActivity` so Android recognizes **Tolino Custom** as a home launcher.
2. **App Labels & XML Namespaces**:
   - Updated `application_name` to `Tolino Custom` in `res/values/strings.xml` and `res/values-de/strings.xml`.
   - Updated 30 layout/resource XML files from `http://schemas.android.com/apk/res/de.telekom.epub` to `http://schemas.android.com/apk/res-auto`.
3. **USB Mass Storage Startup Deadlock Fix (`tolino_src/smali_classes3/de/telekom/epub/application/EpubApplicationInitializer$1$1.smali`)**:
   - Without `android.uid.system`, calling `disableUsbMassStorage()` throws `SecurityException`, which originally looped indefinitely on `"Please wait"`.
   - Capped the retry loop to 2 attempts (`1s`) so `HomeActivity` launches cleanly.
4. **Crash Logging (`tolino_src/smali/de/telekom/epub/application/EPubApplication.smali`)**:
   - Added `TOLINO_CRASH` `Log.e` inside `uncaughtException(Thread, Throwable)` for reliable ADB diagnostics.
5. **Multi-DEX Placement (`tolino_src/smali_classes2/`)**:
   - `classes.dex` (`smali/`) is at the 65,536 DEX method/field reference ceiling (`65539` hit if new classes are added there).
   - Placed all new helper classes (`CustomLauncherHelper.smali`, `CustomLauncherHelper$AppClickListener.smali`, `CustomLauncherHelper$AppDrawerClickListener.smali`, `CustomLauncherHelper$DotClickListener.smali`, `CustomLauncherHelper$ScrollClickListener.smali`) in `tolino_src/smali_classes2/`.

---

### B. Home Screen Redesign (3-Page 2:3 Bento Grid + Bottom Bar + Full-Page App Drawer)
1. **Header (`tolino_src/res/layout/home_activity_main_menu.xml`, `HomeActivity.smali`)**:
   - Kept `home_activity_main_menu_button_family_layout` hidden (`visibility="gone"` and `View.GONE`).
   - Removed the app drawer icon from the top header (moved to bottom-right).
2. **3-Page Bento Grid with Fixed 2:3 Aspect Ratio & Vertical Centering (`tolino_src/res/layout/home_activity_top_area.xml`)**:
   - Removed the stock Thalia store bottom shelf (`home_activity_app_area_bottom_part` hidden at `0.0dp` in `home_activity.xml`).
   - Configured `DbHelper.selectDeliverablesForHomescreen` (`tolino_src/smali/de/telekom/epub/persistence/db/DbHelper.smali`) to query up to `12` books (`3` pages × `4` books/page).
   - Wired `HomeActivity.findLibraryAreaViews()`, `initLibraryCovers(List)`, `initLibraryCoverSlot(...)`, and `HomeActivity$5.smali` swipe callbacks to `CustomLauncherHelper` (`filterBooksForPage`, `setBentoPage`, `navigateBentoPage`, `fixMissingCover`).
   - Centered `home_activity_bento_grid` vertically and horizontally (`layout_centerInParent="true"`) above the `48.0dp` bottom bar with exact **2:3** dp dimensions:
     - Left hero (`home_activity_app_area_last_read_cover`): `306.0dp × 459.0dp` (verified `405×608 px`, `w/h = 0.6661`)
     - Top-right (`home_activity_app_area_first_cover`): `202.0dp × 303.0dp` (verified `268×401 px`, `w/h = 0.6683`)
     - Bottom-right pair (`home_activity_app_area_second_cover`, `home_activity_app_area_book4_cover`): `96.0dp × 144.0dp` each (verified `127×191 px`, `w/h = 0.6649`)
     - `home_activity_bento_grid` bounds: `[33,231][725,839]` (`119px` equal top/bottom clearance between `y=112` and `y=958`).
3. **Bottom Bar: Left Dots + Right Library & App Drawer Icons (`home_activity_top_area.xml`)**:
   - **Bottom-Left**: `home_activity_bento_dots_row` (`● ○ ○`, `[24,958][129,1022]`) with clickable dots (`DotClickListener`).
   - **Bottom-Right**:
     - `home_activity_app_area_library_button` (`[609,958][673,1022]`) displaying `ic_library.png`, opening `ContentActivity` (Tolino Library) while preserving the hidden `home_to_the_library_text` `TextView` required by `HomeActivity`.
     - `home_activity_main_menu_button_apps` (`[673,958][737,1022]`) to the right of the library button, displaying `ic_app_drawer.png`.
4. **Full-Height App Drawer Overlay (`home_activity.xml`, `CustomLauncherHelper.smali`)**:
   - `home_activity_app_drawer_page` (`ScrollView` + `TableLayout` `home_activity_app_drawer_grid`) overlays from the top of the screen (`y=34`, covering the header) down to `layout_marginBottom="48.0dp"` (top of the bottom bar).
   - Filters strictly to user-installed / downloaded / sideloaded apps (`(ApplicationInfo.flags & FLAG_SYSTEM) == 0`) plus the built-in `BrowserActivity`, excluding system apps (`Settings`, `MsgE 6`, `PowerEnhancer`, etc.).
   - Verified `showAppDrawer` / `closeAppDrawer` toggle:
     - When open: `home_activity_app_drawer_page` is `VISIBLE` (`[0,34][758,929]`), `home_activity_bento_dots_row` and `home_activity_app_area_library_button` are `GONE`, and the drawer button icon swaps to `ic_app_drawer_close.png`.
     - When closed: drawer is `GONE`, dots and library button are `VISIBLE`, and the icon restores to `ic_app_drawer.png`.

---

### C. Settings / Menu Page Updates (`menu_activity.xml`, `MenuActivity.smali`)
1. **Header Divider & Clean WLAN/Flight Mode Section**:
   - Restored `android:background="@drawable/application_head_menu_background"` on the header bar so the hairline divider below the menu header is visible.
   - Kept `@color/application_background_base` on `menu_activity_area_wifi_state` (`168.0dp` height) and added `@style/divider_secondary` dividers around the Battery/Memory section.
2. **Removed Thalia Shop & Skoobe Buttons**:
   - Set `menu_activity_shop_button` and `menu_activity_skoti_button` to `visibility="gone"` in `menu_activity.xml` and forced `View.GONE` (`0x8`) in `MenuActivity.smali` so runtime state checks never re-enable them.
3. **Battery & Internal Memory Section**:
   - Copied `device_info_activity_middleSection` (`176.0dp` height, two columns with `divider_secondary_vertical`) from `device_info_activity.xml` directly below `menu_activity_area_wifi_state`.
   - Implemented `CustomLauncherHelper.initMenuBatteryAndMemory(Activity)` + `getBatteryIconRes(int)` in `smali_classes2/` and hooked it into `MenuActivity.onResume()`.
   - Verified live values on device: `Battery:` (`100 %` + rotated icon), `Internal memory:` (`297.5 MB used`, `5.5 GB free`, `5.8 GB in total` at `[420,490][561,531]`), and all 4 menu rows (`Browser`..`Information and help`) visible with zero crashes.
4. **Menu runs inside the launcher (2026-12-13)**:
   - The Menu tab no longer starts `MenuActivity`. `CustomLauncherHelper.showPage` page 4 calls `MenuPage.show(Activity)`, which inflates `menu_activity.xml` into `home_activity_content_area` with `FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT)`. The launcher header and bottom nav stay visible; `MenuPage.hide()` removes the page on tab switch.
   - Helper classes in `smali_classes2/`: `MenuPage`, `MenuPage$Click`, `MenuPage$Switch`.
   - The stock menu header row (back arrow, "Menu" title) is hidden. The stock "Setup now" / "Log in now" button moved to the My accounts page: `CustomLauncherHelper.initAccountLoginButton(Activity)` shows `account_menu_activity_login_button` with the stock label and wires `CustomLauncherHelper$LoginSetupClickListener` (setup flow while the config is missing, login flow afterwards). Hooked into `AccountMenuActivity.onCreate/onResume` after stock `initViewVisibility()`.
   - `menu_activity_browser_button` is `visibility="gone"` + `0.0dp`: Web browser row removed.
   - The page root is opaque and clickable so taps on empty areas cannot reach the bookshelf below.
5. **Library runs inside the launcher (2026-12-14)**: `NavItem` maps `nav_library` -> page 3 (nav order: Home 0, Library, Apps, Notes, Menu 4). `CustomLauncherHelper.showPage` page 3 calls `LibraryPage.show(Activity)`; page 0 keeps the stock bento bookshelf via `setBentoPage(activity, 0)`. `LibraryPage` inflates `library_page_page.xml` into `home_activity_content_area` (`My books` title, Titles/Authors/Collections tabs, `library_page_list` rows from `library_page_row.xml` filled via `fillBooks/fillAuthors/fillCollections`). Row taps use `LibraryPage$Open` -> stock `OpenReaderActivity`. `LibraryPage.hide()` runs on every tab switch. `ChromePage` (`attach`/`routeFromSubPage`/`applyPendingPage`) re-shows launcher chrome when returning from stock sub pages (Settings/My accounts/Information).
   - Verified on device 2026-12-14: tab 3 shows 8 book rows, Authors tab 9 rows, Collections 1 row (`English`), nav round-trip 4->0->3 clean, book tap opens `OpenReaderActivity`, zero `TOLINO_CRASH`.

---

### C2. Bottom Navigation Bar (five tabs, `home_activity_bottom_nav.xml`)
1. **Hosting**: five `NavItem`s inside `home_activity` between `home_activity_content_area` (`layout_weight="1.0"`) and the screen bottom. Taps route through `NavItem.onClick` -> `CustomLauncherHelper.showPage(activity, page)`.
2. **Geometry (fixed 2026-12-13)**: the root carried `android:paddingBottom="72.0dp"` (= 95 px at 212 dpi), which left a white band below the bar. Removed, and the `<include>` is now `layout_height="@dimen/application_head_menu_button_height"` so the bar is **exactly the same height as the header**: header `0,0–758,78`, content `0,78–758,946`, nav `0,946–758,1024` (78 px each, 868 px content area).
3. **Item sizes**: `NavItem` uses `layout_height="match_parent"`; icons are `34.0dp` (ImageView) / `26.0sp` (FontIconView) with a `10.0sp` label, so nothing clips inside 78 px.

---

### D. Device Diagnostics Findings (External to Launcher)
- **KOReader Crash**: Inspected `/data/app/org.koreader.launcher-2.apk` (`v2026.07.1`) and found it only bundles `lib/arm64-v8a/` native libraries, whereas the Tolino Page 2 ABI (`ro.product.cpu.abi`) is 32-bit `armeabi-v7a`. Installing an `armeabi-v7a` build of KOReader resolves this.
- **Book Covers**: Stock `de.telekom.epub` stores imported EPUBs under `/sdcard/.tolino/epub/`; `CustomLauncherHelper.fixMissingCover` extracts covers via `EpubParser` + `BitmapManager` when the EPUB exists at `contentPath`.

---

## 4. How Key Patterns Were Done

1. **Dynamic Resource Lookup in `CustomLauncherHelper.smali`**:
   - Instead of hardcoding `0x7f08xxxx` IDs in new helper classes (which shift if `aapt2` assigns new IDs), `CustomLauncherHelper` uses `Resources.getIdentifier(name, "id" | "drawable", packageName)` for all newly added views and icons (`home_activity_app_drawer_page`, `home_activity_bento_dots_row`, `ic_app_drawer`, `ic_app_drawer_close`, etc.).
2. **Safe View Removal via `visibility="gone"` + `0.0dp`**:
   - Stock Tolino `Activity` classes call `findViewById(...)` and immediately invoke `.setOnClickListener(...)`, `.setTypeface(...)`, or `.setVisibility(...)` without null checks. Keeping legacy IDs in XML as `0.0dp` + `visibility="gone"` (e.g., `home_to_the_library_text`, `menu_activity_shop_button`, `menu_activity_skoti_button`, `home_activity_app_area_bottom_part`) prevents `NullPointerException`s without rewriting dozens of stock Smali methods.
3. **2:3 Bento Aspect Ratio Math (`570dp` width on `758×1024` @ `~1.33` density)**:
   - Let small book width `W3 = 96dp` → `H3 = 144dp` (2:3).
   - Right column width `WR = 2×96 + 10 = 202dp` → top-right `W2 = 202dp`, `H2 = 303dp` (2:3).
   - Right column total height = `303 + 12 + 144 = 459dp`.
   - Left hero `H1 = 459dp` → `W1 = 459 / 1.5 = 306dp` (2:3).
   - Total grid = `522dp × 459dp`, leaving equal horizontal (`~24dp`) and vertical (`~90dp`) margins when centered.

---

## 5. Do's and Don'ts (Playbook for Future Work)

### What TO DO
- **DO put all new Smali classes and methods in `tolino_src/smali_classes2/`** to avoid exceeding the `classes.dex` 65,536-reference limit.
- **DO delete `tolino_src\build` before rebuilding** if a previous `apktool b` failed or was cancelled.
- **DO sign with `--v1-signing-enabled true --v2-signing-enabled false --min-sdk-version 19`**, because Android 4.4.2 (`dalvikvm`) rejects v2-only signatures.
- **DO check screen wake state (`adb shell "dumpsys power | grep mScreenOn"`)** before running `uiautomator dump` or `input tap`; Tolino E-Ink sleeps rapidly, and `uiautomator` returns `[0,0][0,0]` bounds when the screen is off.
- **DO verify UI layout bounds with `uiautomator dump` and errors with `adb logcat -d -s TOLINO_CRASH:E AndroidRuntime:E`** after every install.
- **DO wrap new Smali helper code in `try { ... } catch (Throwable t)`** when touching file paths, `PackageManager`, or `UsbUtils` so edge-case device states never crash the launcher.
- **DO use `Resources.getIdentifier(...)`** for newly added `@+id/...` and `@drawable/...` references inside `smali_classes2/`.

### What NOT TO DO
- **DO NOT re-add `android:sharedUserId="android.uid.system"`** to `AndroidManifest.xml` — installation will fail with `INSTALL_FAILED_SHARED_USER_INCOMPATIBLE` unless signed with the OEM platform key.
- **DO NOT delete stock XML view IDs that `HomeActivity` or `MenuActivity` still bind with `findViewById`** — hide them (`visibility="gone"`, `0.0dp`) and guard Smali `setVisibility` calls instead.
- **DO NOT add classes or large methods to `tolino_src/smali/` (`classes.dex`)** — it is at the 64K DEX reference limit.
- **DO NOT rely on `layout_weight` without explicit/matching container dimensions for `GridCoverImageView`**, or `fit_xy` covers will stretch to screen aspect ratios instead of `2:3`.
- **DO NOT install `arm64-v8a`-only APKs** (like 64-bit KOReader) onto the Tolino Page 2 — the device is `armeabi-v7a` (32-bit ARM).
- **DO NOT use `adb shell cmd package ...`** — `cmd` does not exist on Android 4.4.2; use `pm`, `am`, and `dumpsys` directly.
