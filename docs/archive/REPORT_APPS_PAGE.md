# Historical Report — Apps Page Debugging

> Archived notes from the Apps-page debugging sessions. For current status and build steps, see [`README.md`](../../README.md), [`AGENTS.md`](../../AGENTS.md), and [`tolino-agent-guide.md`](../../tolino-agent-guide.md). The in-launcher LibraryPage mentioned in older notes was later removed; the Library tab now opens stock `ContentActivity`.

## Original goal

The Apps button in the bottom bar should open a grid of user-installed apps without leaving the launcher. The Menu button should open the Menu page in place with the launcher header and bottom navigation visible.

## Final implementation

- `AppsPage` inflates a grid into `home_activity_content_area`.
- `MenuPage` inflates the stock `menu_activity` layout with `MATCH_PARENT` layout parameters, so the launcher chrome stays visible.
- `MenuPage.hide()` removes the page when another tab is selected.
- `MenuPage` hides the stock menu header row and moves the setup/login action to My accounts via `initAccountLoginButton` and `CustomLauncherHelper$LoginSetupClickListener`.
- `menu_activity.xml` marks `menu_activity_browser_button` as `visibility="gone"` and `0.0dp`.

## Bugs found and fixed

- `MenuPage.show` had an inverted guard (`if-eqz pageView, :done` skipped page creation). It now uses `if-nez`.
- Row dispatch used `if-ne` where `if-eq` was intended, so Settings opened My accounts.
- `bind()` had to run after the page was attached to the content area; otherwise `Activity.findViewById` could not see the inflated views.
- `menu_activity.xml` contains two views with the id `menu_activity_logged_in_at_bookseller_text`; both are `gone`, so it is harmless.

## Earlier behavior kept for history

The Menu tab once called `CustomLauncherHelper.openMenu`, which started the stock `MenuActivity`. That helper had two bugs: an inverted null guard (`if-nez p0, :done`) and log calls that passed the class name as the log tag. The helper is no longer used by the Menu tab and was later removed in the legacy UI cleanup.

## Verified behavior at the time

- Menu opens in place with the launcher header and bottom nav visible and no stock menu header row.
- Wi-Fi switch toggles Wi-Fi off and on.
- Settings opens `SettingsMenuActivity`.
- My accounts opens `AccountMenuActivity` and shows the setup action; the action starts the stock first-run setup.
- Information opens `DeviceInfoActivity`.
- The browser row is absent.
- No `TOLINO_CRASH` appears in logcat.

## Related current docs

- [`tolino-agent-guide.md`](../../tolino-agent-guide.md) — current Menu, Apps, Notes, and Files implementation notes.
- [`AGENTS.md`](../../AGENTS.md) — build, signing, and device verification rules.
