# Tolino Launcher - Apps page: work report

> **Historical notes (Dec 2026).** This report records the Apps-page debugging history. For current status and build steps, see `README.md`, `AGENTS.md`, and `tolino-agent-guide.md`. The in-launcher LibraryPage mentioned in older notes was later removed (the Library tab opens stock `ContentActivity`).

Date: 2026-12-13
Goal: the Apps button in the bottom bar opens an Apps page that lists all installed apps.

## RESOLVED (2026-12-13, later the same day)

Root cause: every guard in the new Smali classes used `if-nez` where `if-eqz` was meant.
In Smali `if-nez vX, :label` branches when `vX` is **not** zero, so each "bail out if
null" guard actually returned early whenever the object was present. That is why
`AppsPage.toggle` logged `toggle entry` and then stopped, and why `showPage(null, …)`
ended in the `showPlaceholder` NPE: `NavItem.hostActivity` was never set because
`setupAppBar` returned at its own inverted guard, so `setupBottomNavFull` never ran.

Fixes applied (all in `tolino_src/smali_classes2/de/telekom/epub/ui/activities/`):

- `AppsPage.hide`: both guards flipped to `if-eqz`.
- `AppsPage.toggle`: now a thin wrapper that takes the Activity from the view context and
  delegates to the new `AppsPage.toggleActivity(Activity)`.
- `AppsPage.toggleActivity`: adds the page to `home_activity_content_area` (resolved with
  `Resources.getIdentifier`) with `FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT)`.
  The old root -> content -> child-index walk is gone.
- `AppsPage.build`: list/activityInfo/own-package guards flipped; rows are now started by
  child count instead of `index & 3`, so filtered entries cannot leave a null row.
- `AppsPage$Launcher`: intent guard flipped, so tiles actually launch.
- `NavItem`: resolves the five nav ids with `getIdentifier`, gets the Activity from
  `getContext()` (no static), and routes every item through `showPage`.
- `CustomLauncherHelper.showPage`: activity guard flipped; page 2 calls
  `AppsPage.toggleActivity`, pages 1 and 3 hide the grid before showing the placeholder,
  page 4 hides the grid.
- `CustomLauncherHelper.showPlaceholder`: guards flipped; the placeholder is added to the
  content area instead of `android.R.id.content`, so the nav bar stays usable.

Verified on the device (build 18:4x, clean install): Apps opens a 4-column grid of all
launcher activities (8 apps on the test device), a tile starts its app, a second tap
closes the grid, and Bookshelf/Notes/Files switch pages with no crash.

Still open: `setupAppBar`, `setupBottomNavFull`, `setupHeader`,
`filterAuthors` and `filterCollections` contain the same `if-nez …, :bailout` shape and are
believed to be dead or no-ops. Enabling `setupBottomNavFull` would overwrite `NavItem`'s
click listeners with `CustomLauncherHelper$NavClickListener`, whose page 2 was a no-op.

## Menu page (2026-12-13, in-launcher rewrite)

Menu is now a page inside `home_activity_content_area`, not a separate Activity. `showPage` page 4
calls `MenuPage.show(Activity)`. `MenuPage` inflates the stock `menu_activity` layout with
`FrameLayout.LayoutParams(MATCH_PARENT, MATCH_PARENT)`, so the custom header and the bottom nav
stay visible. `MenuPage.hide()` removes the page when another tab is picked.

New classes in `tolino_src/smali_classes2/de/telekom/epub/ui/activities/`:

- `MenuPage.smali` — inflates/attaches the layout, opaque background, click-swallowing root
  (a stray tap used to reach the bookshelf and open a book), `initMenuBatteryAndMemory` call,
  row wiring. The stock menu header row (back arrow, "Menu" title, Setup now button) is hidden:
  the launcher header and bottom nav are the navigation, and the Setup now button moved to the
  My accounts page.
- `MenuPage$Click.smali` — Settings / My accounts / Information & help rows, WLAN / Flight mode.
- `MenuPage$Switch.smali` — WLAN CheckBox → `WifiManager.setWifiEnabled`.
- `CustomLauncherHelper.initAccountLoginButton(Activity)` + `CustomLauncherHelper$LoginSetupClickListener`
  — the "Setup now" / "Log in now" button on `AccountMenuActivity`; stock setup flow
  (`ControllerApplicationSetup`) while the config is missing, stock login flow
  (`BaseActivity$StartLoginAction`) afterwards. Hooked into `AccountMenuActivity.onCreate/onResume`
  after stock `initViewVisibility()`.

`menu_activity.xml`: `menu_activity_browser_button` is `visibility="gone"` + `0.0dp`, so the Web
browser row is gone.

Verified on device: Menu opens in place with the launcher header and bottom nav visible and no
stock menu header row, WLAN switch toggles Wi-Fi off and on, Settings opens
`SettingsMenuActivity`, My accounts opens `AccountMenuActivity` and shows the "Setup now" button
(click starts the stock first-run setup), Information opens `DeviceInfoActivity`, the Browser row
is absent, and no `TOLINO_CRASH` appears.

Gotchas hit while building it:

- `MenuPage.show` had the same inverted guard as before (`if-eqz pageView, :done` skipped the
  build when the page did not exist yet). It must be `if-nez`.
- Row dispatch used `if-ne` where `if-eq` was meant, so Settings opened My accounts.
- `bind()` must run after the page is attached to the content area, otherwise
  `Activity.findViewById` cannot see the inflated views (this broke the back arrow first).
- `menu_activity.xml` has two views with the id `menu_activity_logged_in_at_bookseller_text`;
  both are `gone`, so it is harmless.

Earlier behaviour (kept for history): `showPage` page 4 called `CustomLauncherHelper.openMenu`,
which started the stock `de.telekom.epub.ui.activities.menu.MenuActivity` in this package.
`openMenu` itself needed two fixes: its guard was `if-nez p0, :done` (branches when the
activity is *present*, so the intent was never built), and its two log calls passed the class
name as the log tag. It now logs `openMenu` under `TOLINO_NAV` and starts the activity. The
method is kept but no longer used by the Menu tab.

## Earlier notes (pre-fix)

State: the page code exists and is installed, but the page does not open yet. The current
build has no crash. The last diagnostic build was installed at 17:52 and was not tested.

## Crash logs found (verbatim)

1. Old Apps code, from the stock launcher helper:

```
java.lang.NullPointerException
    at de.telekom.epub.ui.activities.CustomLauncherHelper.showAppDrawer(...)
    at android.view.View.performClick
```

2. First version of the new page, built with the stored Activity:

```
java.lang.NullPointerException
    at android.view.ViewConfiguration.get(ViewConfiguration.java:325)
    at android.view.View.<init>(View.java:3676)
    at android.view.ViewGroup.<init>(ViewGroup.java:471)
    at android.widget.ScrollView.<init>(ScrollView.java:166)
    at de.telekom.epub.ui.activities.AppsPage.build(AppsPage.java)
    at de.telekom.epub.ui.activities.AppsPage.toggle(AppsPage.java)
```

3. Mismatched method signature between caller and page:

```
java.lang.NoSuchMethodError: de.telekom.epub.ui.activities.AppsPage.toggle
    at de.telekom.epub.ui.activities.CustomLauncherHelper.showPage(Unknown Source)
    at de.telekom.epub.ui.activities.NavItem.onClick(NavItem.java)
```

4. Menu button, still open:

```
java.lang.NullPointerException
    at de.telekom.epub.ui.activities.CustomLauncherHelper.openMenu(...)
```

## What is proven on the device

- A tap at (375,886) hits the Apps item. Log: `click id=2131232567` = 0x7f080737 = `nav_apps`.
- The page number is correct. Log: `2`.
- The code reaches the Apps branch in `NavItem.onClick`. Log: `apps branch`.
- `AppsPage.toggle(View)` never prints its own log (`toggle entry`). The build that has
  this log was installed at 17:52 but the tap was never run on it. This is the open question.
- No crash on the current build.

## Live view tree (from `dumpsys activity top`)

```
home_activity                LinearLayout  0,0-758,1024   id 0x7f080358
  home_activity_content_area FrameLayout   0,78-758,844   id 0x7f080732
    home_activity_app_area_first_part_paging (SwipePagingLinearLayout)
      home_activity_bento_grid
  home_activity_bottom_nav   LinearLayout  0,844-758,1024 id 0x7f080730
```

`home_activity_content_area` is the correct place for the page. Its id is known and
confirmed. Do not walk child indexes to find it.

## Issues and fixes

### I1. Old code kept running after install - main cause of the loop
- `adb install -r` on this device can keep the old code.
- `_sign.ps1` writes `TolinoLaunchpad_aligned.apk` in place. If a build fails, the old signed
  APK stays and the next install is stale. An interrupted build also leaves a truncated
  `TolinoLaunchpad_unsigned.apk` that is not a valid zip.
- Fix: `_deploy.sh` now checks the build log for "Built apk into", tests the zip, deletes
  the old aligned APK, signs, and always does uninstall + install. It prints `DEPLOY_OK`.

### I2. Uninstall wipes data - setup flow repeats
- Cost per cycle: about 60 s. It is now automated in `_setup.sh`
  (language tap, WLAN skip, 5 tour taps).

### I3. `classes.dex` is at the 64K method limit
- Code added to `tolino_src/smali/` fails with
  `Unsigned short value out of range: 65536` in `com/ibm/icu/impl/BMPSet;-><init>`.
- Fix: all new classes live in `tolino_src/smali_classes2/`. Keep it that way.

### I4. The page used a stored Activity
- `NavItem.hostActivity` is set once. After the first-run tour the Activity is recreated,
  so the stored one is dead. View creation with it crashed (crash 2).
- Fix: `AppsPage.toggle(View)` uses the tapped view's context and `getRootView()`.

### I5. Signature mismatch (crash 3)
- `showPage` still called `toggle(Activity)` after the change.
- Fix: page 2 in `showPage` is a no-op; `NavItem.onClick` calls `toggle(View)`.

### I6. Wrong branch test
- `if-ne` jumped away on a match, so the page was never called. Changed to `if-eq`.

### I7. Menu still crashes
- `openMenu` NPEs. Page 4 is a no-op. The menu page must be rebuilt later with the same
  view-based pattern. **Resolved:** page 4 now uses `MenuPage.show(Activity)`, an in-content
  page in the same shape as `AppsPage`.

### I8. The app catches its own crashes
- It shows an "An error has occurred" dialog and keeps the process alive, so `logcat`
  shows no `FATAL EXCEPTION`. Always grep for `TOLINO_CRASH` too.

### I9. Debug logs still in the code
- `TOLINO_NAV` logs in `NavItem.onClick` and `AppsPage.toggle`. Remove them when the page works.

## Best next step

1. Run `bash _deploy.sh`, then `bash _setup.sh`, then tap (375,886).
2. Read the log: `adb logcat -d | grep TOLINO`.
   - If `toggle entry` appears but `apps:build` does not, the log shows which early exit runs.
   - If `toggle entry` does not appear, the call does not reach the class. Then check the
     dex with `unzip -p TolinoLaunchpad_aligned.apk classes2.dex | grep -a -c AppsPage`.
3. Replace the child-index walk in `AppsPage.toggle` with a direct lookup of the content
   area id `0x7f080732` (`root.findViewById(0x7f080732)`), cast to ViewGroup, and add the
   page to it. This removes the fragile child order logic.
4. Use `LinearLayout.LayoutParams`? No: the content area is a `FrameLayout`, so
   `FrameLayout.LayoutParams` (MATCH_PARENT, MATCH_PARENT) is correct.
5. When the grid shows, tap a tile and check that the app opens (`AppsPage$Launcher`).
6. Then remove all `TOLINO_NAV` logs.

## Files
- `tolino_src/smali_classes2/de/telekom/epub/ui/activities/AppsPage.smali` - the page
- `tolino_src/smali_classes2/de/telekom/epub/ui/activities/AppsPage$Launcher.smali` - tile click
- `tolino_src/smali_classes2/de/telekom/epub/ui/activities/NavItem.smali` - id to page, page 2 -> page
- `tolino_src/smali_classes2/de/telekom/epub/ui/activities/CustomLauncherHelper.smali` - showPage, page 2/4 no-op
- `_deploy.sh` - checked build, sign, clean install
- `_setup.sh` - start app and complete first-run flow
- `REPORT_APPS_PAGE.md` - this file
- `HANDOFF_PROMPT.md` - prompt for the next agent
