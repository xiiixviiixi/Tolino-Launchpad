# Calculator module

An in-launcher E-Ink calculator for Tolino Launchpad. It opens from the **Calculator**
tile in the Apps page and runs as `CalcActivity` inside the launcher process. No extra APK.

## Files

| Path | Purpose |
| :--- | :--- |
| `calc_src/src/de/telekom/epub/ui/calc/CalcActivity.java` | Calc and History modes: keypad wiring, memory row, display, history paging, tap-to-load, two-step CLEAR. |
| `calc_src/src/de/telekom/epub/ui/calc/CalcEngine.java` | Exact `BigDecimal` math engine: chaining, percent, sign, backspace, 15-digit input limit, `Error` on divide by zero, memory, display formatting. |
| `calc_src/src/de/telekom/epub/ui/calc/CalcStore.java` | SharedPreferences `tolino_calc` persistence: `history`, `next_index`, `memory` (JSON via `org.json`). |
| `calc_src/src/de/telekom/epub/ui/calc/CalcUi.java` | Dynamic resource lookup, crisp no-anti-alias text, instant press inversion, readout auto-fit. |
| `calc_src/src/de/telekom/epub/ui/calc/CalcEink.java` | Reflection call to stock `ScreenHelper.refreshPartial` for a full GC16 refresh; log tag `TOLINO_CALC`. |
| `calc_src/build.sh` | Compiles `calc_src` Java with `javac -encoding UTF-8`, converts with `d8` and `baksmali`, copies Smali to `tolino_src/smali_classes2/de/telekom/epub/ui/calc/`. |
| `tolino_src/res/layout/activity_calc.xml` | Calculator screen layout: top bar, Calc/History tabs, display, memory row, 4x5 keypad, History page, paging bar. |
| `tolino_src/res/layout/calc_history_card.xml` | One history entry card: monospace expression, bold result, order index and timestamp. |
| `tolino_src/res/drawable/calc_*.xml` | Key, accent, memory, tab, display, card, clear, badge, bar and icon-pressed drawables. |
| `tolino_src/res/color/calc_*.xml` | Text color selectors for keys, accent, tabs, CLEAR confirm and paging. |
| `tolino_src/res/drawable-nodpi/ic_calc_launchpad.png` | Apps page Calculator icon (128px). |
| `tolino_src/assets/fonts/calc_backspace.ttf` | Small DejaVu Sans subset with the U+232B `⌫` glyph (API 19 system fonts lack it); used only by the backspace key. |

## Integration

1. Build the Calculator Smali after any Java change:
   ```bash
   bash calc_src/build.sh
   ```
   It prints `CALC_JAVA_OK` and writes the classes in `tolino_src/smali_classes2/de/telekom/epub/ui/calc/`.
2. `tolino_src/AndroidManifest.xml` declares `CalcActivity` (`portrait`, `singleTop`,
   label `Calculator`, theme `Theme.WhiteBackgroundNoStatus`). It is not exported.
3. `AppsCardView.collectApps` adds the **Calculator** tile after News: label `Calculator`,
   subtitle `BigDecimal Math`, icon `ic_calc_launchpad`, action `CalcActivity`.
   Rebuild with `bash news_src/build.sh` after changing `AppsCardView.java`.
4. Build, sign and install as usual: `bash _deploy.sh` (run `bash _setup.sh` only for a first install with no backup).

## Behaviour

- Palette/geometry: `#FFFFFF` surface, `#000000` primary ink, `#444444` secondary text,
  no gradients or animations, 2px black borders, 3px hard offset shadows on keys, display,
  cards, CLEAR and app tiles. Keys, display and cards have rounded corners (11dp / 12dp);
  tabs are pill shaped; the operator column (`÷ × − +`) uses a light gray `#F0F0F0` fill.
- Touch targets are at least 64x64px. Pressed buttons and tabs invert at once
  (black fill, white text; the black `=` key and active tab invert to white fill, black text)
  and restore on release.
- Header copies the News app launcher-style header: back (`ic_notes_back`), clock, light
  button, Wi-Fi and battery status icons. The Calculator buttons sit in this header too: the
  memory badge `M` shows when memory is not zero, and refresh (`ic_refresh`) triggers a
  full-screen GC16 refresh (`TOLINO_CALC: eink refresh mode=FULL_REFRESH`).
- Layout below the header: display box first, then one 48dp row with pill tabs **Calc**
  and **History** on the left and the compact memory buttons `MC` `MR` `M-` `M+` on the
  right, then the keypad. Active tab = black/white, inactive = white with 2px stroke.
  In History mode the display and memory buttons are hidden, so the tab row sits directly
  under the header.
- Display box: monospace expression line (operators shown as `× ÷ − +`), `M` status tag,
  bold monospace readout that scales down on one line so it never clips or scrolls.
- Memory buttons: rounded white pills with 2px borders, grouped on the tab row; memory is
  saved on every change.
- Keypad 4x5: `C ⌫ % ÷` / `7 8 9 ×` / `4 5 6 −` / `1 2 3 +` / `± 0 . =`; `=` is solid black
  and the operator column is light gray (`calc_key_op_bg.xml`).
- Math: `BigDecimal` with 16-digit half-up division, plain decimal formatting, left-to-right
  chaining, `200 + 10 %` = 220, multiplicative percent = value/100, divide by zero shows
  `Error`, `C` or a digit clears the error, 15-digit input limit.
- History: newest first, 5 entries per page (no scrolling), `< PREV`, `Page X of Y`,
  `NEXT >`; each card shows expression, result, `#index` and `yyyy-MM-dd HH:mm`. Tapping a
  card loads its expression and result into Calc and switches to the Calc tab.
  `CLEAR` needs a second tap on `CONFIRM`; leaving History resets the confirmation.
  History and memory persist in SharedPreferences `tolino_calc` (max 200 entries).
