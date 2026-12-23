# News module (RSS reader)

An in-app RSS news reader for Tolino Launchpad. It opens from the **News** cell in the
Apps page (`AppsPage`) and uses the stock launcher process. No extra APK.

## Files

| Path | Purpose |
| :--- | :--- |
| `news_src/src/de/telekom/epub/ui/news/NewsFeedActivity.java` | Paginated feed: page 1 has 1 hero + 2 compact cards (with summary text); later pages show 6 cards per page (2 rows x 3 cards). Category tabs, header with status icons, refresh, feed settings dialog, library-style page bar, swipe left/right to turn pages. Shows the text-only timeline for **Today in History**. |
| `news_src/src/de/telekom/epub/ui/news/RoundedImageView.java` | ImageView with 8dp rounded corners and optional fixed aspect ratio (reader lead image uses 16:9). |
| `news_src/src/de/telekom/epub/ui/news/TimelineRail.java` | Draws the dot and vertical line on the left of one timeline event row. |
| `news_src/src/de/telekom/epub/ui/news/TimelineDivider.java` | Draws the dashed divider between timeline events. |
| `news_src/src/de/telekom/epub/ui/news/NewsReaderActivity.java` | Article reader: launcher-style header (back icon, clock, light, Wi-Fi, battery, text size icon `ic_reader_font`), font cycle, lead image, takeaways box, serif body, edge-tap page turning. |
| `news_src/src/de/telekom/epub/ui/news/FeedRepository.java` | Default Kagi feeds + custom feeds and bookmarks in `SharedPreferences` (`tolino_news`), XML cache, offline fallback, background loading. |
| `news_src/src/de/telekom/epub/ui/news/RssParser.java` | `XmlPullParser` RSS 2.0 / Atom parser: title, link, source, date, image, body text, 2-3 takeaways. |
| `news_src/src/de/telekom/epub/ui/news/ImageLoader.java` | Background download, `inSampleSize` downsample, grayscale + 18% contrast + 16-level Bayer dithering, memory and disk cache. |
| `news_src/src/de/telekom/epub/ui/news/Tls12SocketFactory.java` | Forces TLS 1.2 and trusts system roots plus bundled ISRG Root X1 (Let's Encrypt) for Android 4.4.2. |
| `news_src/src/de/telekom/epub/ui/news/NewsHttp.java` | Shared HTTP fetch helper. |
| `news_src/src/de/telekom/epub/ui/news/FeedSettingsDialog.java` | Full-screen "Manage feeds" dialog: add, edit, delete custom feeds, reset to default Kagi feeds. |
| `news_src/src/de/telekom/epub/ui/news/EinkRefresh.java` | Reflection call to stock `ScreenHelper.refreshPartial` for a full E-Ink refresh. |
| `news_src/src/de/telekom/epub/ui/news/NewsUi.java` | Dynamic resource lookup, dp conversion, relative and absolute dates. |
| `news_src/build.sh` | Compiles `news_src` Java with `javac -encoding UTF-8`, converts with `d8` and `baksmali`, copies Smali to `tolino_src/smali_classes2/de/telekom/epub/ui/news/`. |
| `tolino_src/res/layout/activity_news_feed.xml` | Feed screen layout. |
| `tolino_src/res/layout/activity_news_reader.xml` | Reader screen layout. |
| `tolino_src/res/layout/dialog_manage_feeds.xml` | Feed settings layout. |
| `tolino_src/res/drawable/news_*.xml` | Card, pill, button, input, takeaway box, placeholder drawables. |
| `tolino_src/res/color/news_pill_text.xml` | Pill text color selector (white on black when selected). |
| `tolino_src/res/drawable-nodpi/ic_news_launchpad.png` | News icon for the Apps page (128px). `ic_app_browser.png`, `ic_app_settings.png`, `ic_app_koreader.png` are the other custom Apps page icons. |

## Integration

1. Build the News Smali after any Java change:
   ```bash
   bash news_src/build.sh
   ```
   It prints `NEWS_JAVA_OK` and writes the classes in `tolino_src/smali_classes2/de/telekom/epub/ui/news/`.
2. `tolino_src/AndroidManifest.xml` declares `NewsFeedActivity` and `NewsReaderActivity`
   (`portrait`, `singleTop`, theme `Theme.WhiteBackgroundNoStatus`). They are not exported,
   so only the launcher starts them.
3. `AppsPage.browserRow` adds the News cell through `AppsPage.drawerNews`. The cell uses
   `ic_news_launchpad` and opens `NewsFeedActivity`.
4. Build, sign and install as usual: `bash _deploy.sh` (run `bash _setup.sh` only for a first install with no backup).

## Behaviour

- Default feeds (Kagi News): World `world.xml`, Business `business.xml`, Technology `tech.xml`,
  Science `science.xml`, Sport `sports.xml`, Gaming `gaming.xml`, **Today in History** `onthisday.xml`.
- Category pills: `ALL`, `WORLD`, `BUSINESS`, `TECHNOLOGY`, `SCIENCE`, `SPORT`, `GAMING`,
  `TODAY IN HISTORY`, plus any custom categories. `ALL` sorts all items by date and does **not**
  include the Today in History feed.
- **Today in History** has no images. It shows a black-and-white timeline page:
  `Events` on the left and `ON THIS DAY` on the right; each event has a dot and vertical line
  on the far left, a bold year, then the description with bold links (no underline) and
  italic text from the HTML; dashed dividers separate the events. The font sizes are 23sp for
  the year and 17sp for the event text. A page shows as many events as fit in the available
  height; the rest continue on the next page. The old category name `History` maps to
  `Today in History`.
- Header matches the launcher header (`home_activity_main_menu.xml`): 10dp left padding,
  `ic_notes_back` (same back icon as the reader pages) left of the `TextClock`, then on the
  right the illumination (`light_button_in_home_activity` via `LightButton`), Wi-Fi
  (`head_wifi_*`), battery (`head_battery_*`), refresh (`ic_refresh`, 11dp padding so it is
  slightly smaller than the other icons) and settings (`menu_settings`) icons.
- Category tabs copy the library page tabs (`tab_button`): 17sp, 14dp/6dp padding, 6dp
  corners, 0.75dp border, 8dp gap, selected = black with white text. The scroller has no
  side padding; only the first tab has 20dp left and the last tab 20dp right space.
- Bottom page bar copies the library paging bar: white bar with 5dp side padding,
  `chevron_left_icon` / `chevron_right_icon` at the sides (hidden when disabled), centered
  `X of Y` text. Swipe left/right on the page content changes the page.
- Images use `RoundedImageView` (8dp corners); placeholder boxes use 8dp corners too.
- The provider name `Kagi News` is not shown on cards or in the reader; only custom feed
  sources appear.
- Only page 1 has the large hero card; its 2 compact cards show time, headline and a short
  summary (first takeaway or body snippet), with image height matching the card so top and
  bottom padding equal the side padding. Later pages show 6 cards per page (3 per row,
  2 rows), each with image, time, headline and summary (`news_grid_card.xml`).
- Settings icon: add or edit the URL and category of custom feeds, delete custom feeds,
  create new categories, and reset to the default Kagi feeds. Defaults cannot be deleted
  one by one; use reset.
- Feed XML is cached in `cache/news` and used when the device is offline or a fetch fails.
- Processed images are cached in `cache/news` and in a 4 MB memory cache.
- The feed XML and images use `Tls12SocketFactory`, which also handles Let's Encrypt
  certificates missing from the Android 4.4.2 trust store.
- Full E-Ink refresh runs every 4 page turns on the feed and in the reader, and tab or
  category switches update only the changed views.

## Verification

Verified on the Tolino Page 2:

- News cell shows next to Browser in the Apps page and opens the feed.
- All 7 default feeds load over HTTPS (75 items). `ALL` excludes Today in History (58 items).
- World category shows hero and compact images converted to dithered grayscale.
- Feed pagination (`NEXT`/`PREV`), refresh, category pills and full-refresh log
  `eink refresh mode=GLR16_FULL` work.
- Reader opens from a card; header matches the feed header with light, Wi-Fi, battery and
  text size icon (`ic_reader_font`); the icon cycles the body and key takeaways text size;
  the lead image is 16:9; edge taps turn pages; the back icon returns to the feed.
- Feed settings: add custom feed under a new category, edit (update), delete and reset work.
- No `TOLINO_CRASH`, `TOLINO_GUARD`, or `AndroidRuntime` errors during these checks.
