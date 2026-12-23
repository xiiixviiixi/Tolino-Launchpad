# Tolino Launchpad Reader UI - Master Reference

This document describes the reader page that stock Tolino Launchpad shows while an
EPUB is open. The UI comes from the stock classes (`ReadiumViewerActivity`,
`BasicViewerActivity`, `ReaderChrome`, `TocListAdapter`, dialogs). The page content
comes from the native CREngine engine (`NativeReaderActivity`), not from Readium.

## 1. Screen layout (portrait)

- **Page area:** full-screen single page. The page bitmap is drawn by
  `NativeReaderView` inside the stock `@id/webview` FrameLayout. Background is
  white (content, margins and margins of cover pages). Text is black.
- **Cover page:** the first page (page 1) uses the EPUB cover image with no
  header. It keeps its aspect ratio at full screen height and the edge colors
  extend to fill the whole screen area.
- **Top bar (text pages):** CREngine draws the author/book title on the left and
  the progress gauge with chapter ticks as the divider line below inside the
  page bitmap. `NativeReaderView` draws the right side on top: `current / total`
  page number, a small black dot, then the clock (all 22 px serif), then the app-header battery icon
  (`head_battery_full`, `medium2`, `medium1`, `low`, `empty`, `charging`, drawn 32 px).
  The clock and battery update from the Android `ACTION_TIME_TICK` and
  `ACTION_BATTERY_CHANGED` broadcasts.
- The stock thin top and bottom strips are hidden. There is no separate bottom
  bar.
- Page margins are small: `24 + frameExtra` left/right and `12 + frameExtra / 2`
  top/bottom. The page buffer uses the full screen size.
- **Menu bar (top, thick, only when the menu is open):**
  back, rotate, content/TOC, `Aa` (font), light, Wi-Fi, battery, search icons.
  It opens as an overlay; the page below does not move down.
- **Stock Android action bar** (`Apology - Plato`) is visible in landscape mode.
- No stock view IDs are deleted. New IDs are resolved by name with
  `Resources.getIdentifier`.

## 2. Gestures

| Gesture | Result |
| --- | --- |
| Tap left 32% of page | Previous page |
| Tap right 32% of page | Next page |
| Tap center | No action (does not open the menu) |
| Swipe left | Next page (recommendations page after the last page) |
| Swipe right | Previous page |
| Swipe down from top edge | Show the header/menu overlay (`ReaderChrome.handleTopSwipe`); page stays in place |
| Tap center when menu is open | Close the menu |
| Tap left/right in landscape | Page turn works on the 944x646 landscape page |
| Long press (450 ms) on a word | Select the word, show the highlight, two black handle dots and the action bar (`Look up`, `Translate`, `Copy`) |
| Drag a handle dot | Extend the selection to the finger position, also across lines |
| Tap outside while text is selected | Clear the selection (no page turn) |
| Tap outside a popup panel | Close the popup |
| Back with a popup or selection open | Close the popup first, else clear the selection; the reader stays open |
| Back with nothing open | Finish the reader (stock behavior) |

Page turn renders the next CREngine page and updates the chrome counter. A page
turn, a style change, a page jump and closing the reader clear the selection
and close open popups.

## 3. Menu panels

- **Content (TOC):** opens the stock TOC dialog. Rows show chapter title and page
  number. Tapping a row jumps to that page. CREngine gives 0-based raw TOC pages;
  `NativeReaderActivity.parseToc` stores the raw page as a double and
  `TocListAdapter` (Readium flag) adds 1 for display. Example (Apology):
  rows `Apology 6`, `Translated by Benjamin Jowett 7`, `Contents 8`,
  `INTRODUCTION. 9`, `APOLOGY 71`, `THE FULL PROJECT GUTENBERG(TM) LICENSE 214`.
  Tapping `APOLOGY` jumps to page `71 / 264`.
- **Aa (font):** opens the stock font panel. `A-` / `A+` change the font size
  through `DocumentFontSettings` (`pt * 4/3` px). In the test, two `A+` taps
  changed size 31 -> 35 -> 41 px, pages 264 -> 341 -> 474, and kept the reading
  position (71/264 -> 92/341 -> 128/474). Line spacing, alignment, margin and
  font face choices are passed to CREngine through `tr_settings`, which applies
  the new style, re-paginates and keeps the relative position. The bottom of the
  panel has an extra `Dictionaries  Open` row (see section 4).
- **Light:** opens the stock `Illumination` / `Appearance` panel with the light
  switch and slider. `Bright` is selected by default, `Dark` is available.
- **Rotate:** reopens the page in landscape 944x646 and switches back to
  portrait 734x817, keeping the reading position (150/556 <-> 128/474).
- **Back:** closes an open popup or selection first. Otherwise it finishes the
  reader, saves progress and returns to Home. Home shows the reading progress
  (Apology 27% in the test). Reopening restores the page (128/474), font size
  (41 px) and style.

## 4. Selection, dictionary and translation

- **Selection:** a long press (450 ms) near a word box selects the word through
  CREngine (`engine.wordAt`). The highlight is 40% black text boxes; two black
  handle dots sit at the bottom corners of the first and last word box. Drag a
  handle to extend the selection (`engine.selectRange`). The action bar is a
  white bar with a 1 px black border above the text with serif 22 px buttons:
  `Look up`, `Translate`, `Copy`. `Copy` writes the selected text to the
  Android clipboard, shows `Copied` and clears the selection.
- **Dictionaries:** StarDict files are read from `<external storage>/Dictionaries`
  (`/storage/sdcard1/Dictionaries` on the device); the app ships no
  dictionaries. Supported files: `.ifo`, `.idx`, `.dict` and `.dict.dz` (dictzip
  with random access). Supported article types: m/l/w/k/t/y plain, h HTML,
  g/x markup. Lookup tries the exact word (case-insensitive binary search), then
  simple suffix fallbacks (`'s`, `s`, `es`, `ies`, `ed`, `d`, `ing`, `ly`).
  Entries from all enabled dictionaries are shown in order as `book name` plus
  entry text, separated by a blank line. Missing word: `No entry for “word”.`
  No dictionaries: hint with the folder path.
- **Panels:** dim background and a centered white panel with a 1 px black border,
  serif text. The header has the title (word or selected text) and `Close`.
  `Close`, Back or a tap outside the panel closes it.
- **Dictionary settings:** the font (`Aa`) dialog gets a `Dictionaries  Open` row
  at its bottom. Tapping it closes the font dialog and opens the `Dictionaries`
  panel. Each dictionary row has `Up` / `Down` (order) and `On` / `Off` (bold =
  On). Order and enabled state are stored in SharedPreferences
  `native_reader_dicts` (`order`, `disabled`); lookup follows the order and
  skips `Off` dictionaries.
- **Translation:** the panel shows the selected text as title, the text and the
  translation, or `Translation failed. Check the internet connection.` The
  footer row `Translate to:` has `English` / `Deutsch` buttons (bold = active).
  `TranslateClient` calls
  `https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=<lang>&dt=t&q=<text>`
  and caches results in memory (max 32). The target is stored in
  `native_reader_prefs` key `translate_lang` (default: device language `de` →
  `de`, else `en`). The client uses a custom SSLSocketFactory that enables
  TLSv1.2/1.1/1 on Android 4.4.
- **Native engine functions:** `tr_word_at(x, y)` returns the word box at a
  page point; `tr_select(x0, y0, x1, y1)` returns the text and word boxes of a
  range; `tr_search(text)` returns search hits (page, boxes);
  `tr_clear_selection()` clears the CREngine selection.

## 5. Native engine

- `NativeReaderActivity extends ReadiumViewerActivity`; the Readium entry
  points are unconditional no-ops. KOReader's `libluajit.so` and
  `libkoreader-monolibtic.so` are loaded via JNA.
- `assets/native-reader/engine.lua` runs CREngine:
  - `tr_init`: loads the CREngine module, cache, hyphenation and registers the
    56 system fonts.
  - `tr_open`: loads the EPUB in PAGE view mode with CREngine's top page header
    enabled (`setHeaderInfo(76)`: author/title and chapter marks/progress gauge),
    sets background white, applies style (font, size, line spacing, margins,
    alignment) and paginates once. The clock, page number and custom battery
    icon are drawn by `NativeReaderView`. `tr_battery(state)` forwards the
    Android battery state to CREngine. The CSS also resets book
    `html`/`body` margins and padding to zero. `tr_cover` returns the EPUB cover
    image bytes; `NativeReaderActivity` draws page 1 from it full-screen (aspect
    kept, edge colors extended), so page 1 has no header.
  - `tr_render`: draws the current page to a 32-bit RGBA BlitBuffer without
    changing pixel values. The page background is white via
    `setBackgroundColor(0xFFFFFF)` and CSS; cover wrapper backgrounds are
    overridden in CSS so book image and diagram pixels stay unchanged.
  - `tr_goto`, `tr_settings`, `tr_toc`, `tr_close`, `tr_perf`.
- Settings mapping: font size `pt * 4/3`; line spacing `mult * 100`; page margins
  `24 + frameExtra` left/right and `12 + extra / 2` top/bottom; align from
  `TextAlignType`. Page area is the full screen width by height.
- Progress and last style are stored in SharedPreferences
  `native_reader_progress` (`<path>:page`, `<path>:count`, `last_*`).
- Protected (LCP/DRM) or unreadable books cannot be opened by CREngine; the
  reader shows the stock error text in the page area.

## 6. Fast open (preload)

Problem: stock `QuicklyOpenedBookFaker` paints the cover/screenshot to the
framebuffer at once; the real page and the reader bars appeared only after the
engine opened and paginated the book (about 1.8 s open + render), giving a
two-stage open.

Fix:

- `NativeReaderPreloader` keeps one `NativeEpubEngine` in the process and opens
  the book on a background thread.
- Hooked in `CustomLauncherHelper.setupAppBar` (`preloadLast`) so Home warms
  the engine and reopens the last-read book with its saved style and page.
- Hooked in `OpenReaderActivity.startReader`, `showEpub3WarningDialog` and
  `startOpenReaderActivity(Context, String, ...)` (`preloadForDeliverable` /
  `preloadForPath`) so the tapped book starts opening while the reader activity
  starts.
- `NativeReaderActivity.acquire()` waits for a running preload and reuses its
  page buffer; `noteOpenedPage()` keeps the current page cached for the next
  open. `release()` unlocks after the activity finishes. `busy` serializes
  engine access.
- Measured (Apology, 264 pages): cold preloaded open reused page 1
  (`preloaded=true reusedPage=true`); warm reopen `openMs=0`, total visible
  page about 0.5-0.6 s after the tap; open from Home reused page 128 and restored
  the 474-page 41 px style instantly.

## 7. Known limits

- Landscape uses CREngine's page mode at 944x646 (two columns visible).
- DRM-protected books are not supported by the native engine.
- Readium JS assets are still present in `assets/` even though all Readium
  paths are disabled.
